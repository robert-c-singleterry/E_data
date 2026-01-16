Program test
!
  Use kind_parameters_mod
  Use string_data_mod
  Use e_data_mod
!
  Use command_line_argument_data_mod
  Use statistical_math_data_mod
  Use coeff_data_mod
  Use mcnp_data_mod
  Use h_data_mod
!
  Implicit None
!
  Integer(KIND=ikind), Parameter                       :: MAX_BC = 3
!
  Integer(KIND=ikind)                                  :: LU, energy, particle, organ, gender, i, j, indx, num, idum, ind, bc
  Real(KIND=rkind)                                     :: mr1, sr1, mr2, sr2, rt
  Real(KIND=rkind),    Allocatable, Dimension(:)       :: w, E1M, E1S
  Real(KIND=rkind),    Allocatable, Dimension(:,:)     :: expt_mean, expt_std, B2M, B2S, F2M, F2S, tH2M, tH2S, H2M, H2S, W2M, W2S, E2M, E2S
  Real(KIND=rkind),    Allocatable, Dimension(:,:,:,:) :: C4M, C4S, D4M, D4S, CD4M, CD4S, F4M, F4S, tH4M, tH4S
  Character(LEN=1024)                                  :: DIR, FILE, string, ct, cp, aaa
  Character(LEN=1024), Allocatable, Dimension(:)       :: EFFFILE, name
  Logical                                              :: debug = .true., swapped, Error, Success
!
  Type ( Coeff_Data )                                  :: CD
  Type ( MCNP_Data )                                   :: MD
  Type ( H_Data )                                      :: HD
  Type ( E_Data )                                      :: ED
!
  Type ( Statistical_Math_Data_4 )                     :: C, H, D
  Type ( Statistical_Math_Data_3 )                     :: T, Y
  Type ( Statistical_Math_Data_2 )                     :: B, M, N
  Type ( Statistical_Math_Data_1 )                     :: S, X
!
  Type ( String_Data )                                 :: SD
  Type ( Command_Line_Argument_Data )                  :: CLAD
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Expected data
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
! Allocate data
!
  Allocate ( expt_mean ( CD%get_Number_Genders(), MAX_BC ), source=0.0_rkind )
  Allocate ( expt_std  ( CD%get_Number_Genders(), MAX_BC ), source=0.0_rkind )
!
! GCR E expected data
!
  expt_mean (1,1) = 1826881509.88831_rkind
  expt_std  (1,1) = 306473.720926131_rkind
  expt_mean (2,1) = 1819928865.47832_rkind
  expt_std  (2,1) = 407050.381901157_rkind
!
! SPE E expected data
!
  expt_mean (1,2) = 646059808234.892_rkind
  expt_std  (1,2) = 214947273.866082_rkind
  expt_mean (2,2) = 645655644964.524_rkind
  expt_std  (2,2) = 737362308.360461_rkind
!
! GCR00 E expected data
!
  expt_mean (1,3) = 1826881082.78041_rkind
  expt_std  (1,3) = 306473.333379318_rkind
  expt_mean (2,3) = 1819928351.22685_rkind
  expt_std  (2,3) = 407049.255727650_rkind
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Get coeff directory
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Error = CLAD%Command_Line_Argument ( 1, DIR )
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Get MCTAL file name
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Error = CLAD%Command_Line_Argument ( 2, FILE )
  ind = index ( trim(FILE), '.m' )
  bc = 0_ikind
  If ( FILE(ind-3_ikind:ind-1_ikind) .eq. 'gcr' ) bc = 1_ikind
  If ( FILE(ind-3_ikind:ind-1_ikind) .eq. 'spe' ) bc = 2_ikind
  If ( FILE(ind-3_ikind:ind-1_ikind) .eq. 'r00' ) bc = 3_ikind
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Allocate EFFFILE
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Allocate ( EFFFILE(2) )
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Get Male effective.dat file name
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Error = CLAD%Command_Line_Argument ( 3, EFFFILE(CD%get_Male_Index()) )
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Get Female effective.dat file name
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Error = CLAD%Command_Line_Argument ( 4, EFFFILE(CD%get_Female_Index()) )
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Read Coeff Data (MeV,[pSv|pGy|pGy]*cm^2)
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Call CD%Get_Coeff_Data ( DIR, debug )
  C = CD%get_H    (     )
  Call C%get_Mean ( C4M )
  Call C%get_STD  ( C4S )
!
! Tests for Get_Coeff_Data and get_D
!
  If ( Any ( absolute ( CD%get_H_Mean(), C4M ) ) ) Error Stop "Get_Coeff_Data and get_H Mean failed"
  If ( Any ( absolute ( CD%get_H_STD (), C4S ) ) ) Error Stop "Get_Coeff_Data and get_H STD failed"
!
  If ( debug ) Then
     Open ( newunit=LU, file='CD_H_EPOG.dat', status='replace' )
     Do gender = 1, CD%get_Number_Genders()
        Do organ = 1, CD%get_Number_Organs()
           Write (LU,1)
           Do particle = 1, CD%get_Number_Particles()
              Do energy = 1, CD%get_Number_Energies(particle)
                 Write (LU,2) CD%get_Gender_Name(gender), CD%get_Organ_Name(organ,gender), CD%get_Particle_Name(particle), CD%get_Energy(energy,particle),                                                           &
                                     CD%get_H_Mean(energy,particle,organ,gender), C4M(energy,particle,organ,gender),                 CD%get_H_STD(energy,particle,organ,gender), C4S(energy,particle,organ,gender),  &
                      .not. absolute(CD%get_H_Mean(energy,particle,organ,gender), C4M(energy,particle,organ,gender)), .not. absolute(CD%get_H_STD(energy,particle,organ,gender), C4S(energy,particle,organ,gender))
              End Do
              T = CD%get_H_Reduce_E()
              Call T%get_mean(particle,organ,gender,mr1)
              Call T%get_std (particle,organ,gender,sr1)
              Y = C%Sum_Reduce_43(.true.,.false.,.false.,.false.)
              Call Y%get_mean(particle,organ,gender,mr2)
              Call Y%get_std (particle,organ,gender,sr2)
              Write (LU,3) CD%get_Gender_Name(gender), CD%get_Organ_Name(organ,gender), CD%get_Particle_Name(particle), 'Total', mr1, sr1, mr2, sr2
           End Do
           M = CD%get_H_Reduce_EP()
           Call M%get_mean(organ,gender,mr1)
           Call M%get_std (organ,gender,sr1)
           N = C%Sum_Reduce_42(.true.,.true.,.false.,.false.)
           Call N%get_mean(organ,gender,mr2)
           Call N%get_std (organ,gender,sr2)
           Write (LU,11) CD%get_Gender_Name(gender), CD%get_Organ_Name(organ,gender), 'Total', mr1, sr1, mr2, sr2
        End Do
        Write (LU,*)
     End Do
     Close ( unit=LU )
  End If
!           123456 12345678901234567890 1234 12345678901234 12345678901234 12345678901234 12345678901234 12345678901234 1 1
1 Format ( 'Gender Sato Organ Name      Part Energy          Coefficient M  get_H Coeff M  Coefficient S  get_H Coeff S Compare'   )
2 Format ( a6, 1x, a20, 1x,          a4, 1x, 1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7, 1x,   L1, 1x, L1 )
3 Format ( a6, 1x, a20, 1x,          a4, 1x, a14,     1x,   1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7                   )
11 Format( a6, 1x, a20, 1x,          5x,     a14,     1x,   1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7                   )
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Read MCTAL file (MeV,particles/cm^2)
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Call MD%Get_MCNP_Data ( FILE, CD, 0_ikind, debug )
  B = MD%get_Flux ( CD  )
  Call B%get_Mean ( B2M )
  Call B%get_STD  ( B2S )
!
! Tests for Get_MCNP_Data and get_Flux
!
  If ( Any ( absolute ( MD%get_Flux_Mean(), B2M ) ) ) Error Stop "Get_MCNP_Data and get_Flux Mean failed"
  If ( Any ( absolute ( MD%get_Flux_STD (), B2S ) ) ) Error Stop "Get_MCNP_Data and get_Flux STD failed"
!
  If ( debug ) Then
     Open ( newunit=LU, file='MD_Flux_EP.dat', status='replace' )
     Do particle = 1, MD%get_Number_Particles()
        Write (LU,7)
        Do energy = 1, MD%get_Number_Energies(particle)
           Write (LU,8) MD%get_ZAID(particle), MD%get_Energy(energy,particle),                                                                                    &
                               MD%get_Flux_mean(energy,particle), B2M(energy,particle),                 MD%get_Flux_std (energy,particle), B2S(energy,particle),  &
                .not. absolute(MD%get_Flux_mean(energy,particle), B2M(energy,particle)), .not. absolute(MD%get_Flux_std (energy,particle), B2S(energy,particle))
        End Do
        S = MD%get_Flux_Reduce_Energy()
        Call S%get_mean(particle,mr1)
        Call S%get_std (particle,sr1)
        X = B%Sum_Reduce_21(.true.,.false.)
        Call X%get_mean(particle,mr2)
        Call X%get_std (particle,sr2)
        Write (LU,9) MD%get_ZAID(particle), 'Total', mr1, sr1, mr2, sr2
     End Do
     Close ( unit=LU )
  End If
!           12345 12345678901234 12345678901234 12345678901234 12345678901234 12345678901234 1 1
7 Format ( 'Part   Energy         Flux Mean     get_Flux Mean   Flux Std Dev   get_Flux STD  Compare' )
8 Format ( i5, 1x, 1pe14.7, 1x,  1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7,       L1, 1x, L1 )
9 Format ( i5, 1x, a14,     1x,  1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7                   )
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Test dimensional values
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  If ( bc .eq. 2_ikind ) Then
     If ( MD%get_Number_Particles() .ne. 6                         ) Error Stop "Coefficients and MCNP number of particles are not equal"
  Else
     If ( MD%get_Number_Particles() .ne. CD%get_Number_Particles() ) Error Stop "Coefficients and MCNP number of particles are not equal"
  End If
  Do particle = 1, MD%get_Number_Particles()
     If ( MD%get_Number_Energies(particle) .ne. CD%get_Number_Energies(particle) ) Then
        Write ( cp, '(i7)' ) particle
        string = 'Coefficients and MCNP number of energies are not equal for particle ' // trim(cp) // ' or ' // CD%get_Particle_Name(particle)
        Error Stop string
     End If
  End Do
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Generate H data (pSv)
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Success = HD%Generate_Data ( DIR, FILE, 0_ikind, debug )
  H = CD%get_H ( ) * MD%get_Flux ( CD )
  Call H%get_Mean ( D4M )
  Call H%get_STD  ( D4S )
!
! Tests for Get_Coeff_Data and get_H
!
  If ( Any ( absolute ( HD%get_Mean(), D4M ) ) ) Error Stop "HD%Generate_Data and get_H*get_Flux Mean failed"
  If ( Any ( absolute ( HD%get_STD (), D4S ) ) ) Error Stop "HD%Generate_Data and get_H*get_Flux STD failed"
!
  If ( debug ) Then
     Open ( newunit=LU, file='ED_H_Organ_EPOG.dat', status='replace' )
     Do gender = 1, CD%get_Number_Genders()
        Do organ = 1, CD%get_Number_Organs()
           Write (LU,4)
           Do particle = 1, MD%get_Number_Particles()
              Do energy = 1, CD%get_Number_Energies(particle)
                 Write (LU,2) CD%get_Gender_Name(gender), CD%get_Organ_Name(organ,gender), CD%get_Particle_Name(particle), MD%get_Energy(energy,particle),                                                     &
                                  HD%get_Mean(energy,particle,organ,gender), D4M(energy,particle,organ,gender),                 HD%get_STD (energy,particle,organ,gender), D4S(energy,particle,organ,gender),  &
                   .not. absolute(HD%get_Mean(energy,particle,organ,gender), D4M(energy,particle,organ,gender)), .not. absolute(HD%get_STD (energy,particle,organ,gender), D4S(energy,particle,organ,gender))
              End Do
              T = HD%get_Reduce_Energy ()
              Call T%get_mean(particle,organ,gender,mr1)
              Call T%get_std (particle,organ,gender,sr1)
              Y = H%Sum_Reduce_43(.true.,.false.,.false.,.false.)
              Call Y%get_mean(particle,organ,gender,mr2)
              Call Y%get_std (particle,organ,gender,sr2)
              Write (LU,3) CD%get_Gender_Name(gender), CD%get_Organ_Name(organ,gender), CD%get_Particle_Name(particle), 'Total', mr1, sr1, mr2, sr2
           End Do
           Write (LU,*)
        End Do
        Write (LU,*)
     End Do
     Close ( unit=LU )
  End If
!           123456 12345678901234567890 1234 12345678901234 12345678901234 12345678901234 12345678901234 12345678901234 1 1
4 Format ( 'Gender Sato Organ Name      Part Energy             H Mean      get_H*get_F M    H Std Dev    get_H*get_F S Compare' )
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Generate E data (pSv)
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Success = ED%Generate_Data ( DIR, FILE, EFFFILE, 0_ikind, debug )
!
! Write out Weights, H, and E by Organ (pSv) and then the gender based values
!
  If ( debug ) Then
     Open ( newunit=LU, file='ED_E.dat', status='replace' )
     Do gender = 1, ED%get_Number_Genders()
        Write ( LU, 5 )
        Do organ = 1, ED%get_Number_Eff_Organs()
           If ( ED%get_Sato_Organ_Index(organ,gender) .eq. 0 ) Then
              mr1 = 0.0_rkind
              sr1 = 0.0_rkind
              aaa = 'No Sato Organ'
           Else
              Call M%get_mean        (ED%get_Sato_Organ_Index(organ,gender),gender,mr1)
              Call M%get_std         (ED%get_Sato_Organ_Index(organ,gender),gender,sr1)
              aaa = CD%get_Organ_Name(ED%get_Sato_Organ_Index(organ,gender),gender    )
           End If
           Write ( LU, 6 ) ED%get_Gender_Name(gender), ED%get_Eff_Organ_Name(organ,gender), ED%get_W_Organ_Mean(organ,gender),                                   &
                                                                                            ED%get_H_Organ_Mean(organ,gender), ED%get_H_Organ_STD(organ,gender), &
                                                                                            mr1,                               sr1,                              &
                                                                                            ED%get_E_Organ_Mean(organ,gender), ED%get_E_Organ_STD(organ,gender), aaa
        End Do
        Write ( LU, 10 ) ED%get_Gender_Name(gender), ED%get_E_Mean(gender), ED%get_E_STD(gender)
        Write ( LU, * )
     End Do
     Close ( unit=LU )
  End If
!            123456 12345678901234567890 12345678901234 12345678901234 12345678901234 12345678901234 12345678901234 12345678901234 12345678901234 12345678901234567890
5 Format  ( 'Gender      Organ Name          Weight      H Mean (pSv)   H STD  (pSv)    CD%H Mean      CD%H STD      E Mean (pSv)   E STD  (pSv)    Sato Organ Name' )
6 Format  ( a6, 1x, a20, 1x,             1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7, 1x,   1pe14.7, 1x,   a20                )
10 Format ( a6, 1x, 21x,                 15x,           15x,           15x,           15x,           15x,           1pe14.7, 1x,   1pe14.7                           )
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Testing single output
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Do gender = 1, CD%get_Number_Genders()
     If ( absolute ( ED%get_E_Mean(ED%get_Gender_Indx(gender)), expt_mean(gender,bc) ) ) Error Stop "Male or Female E mean failed"
     If ( absolute ( ED%get_E_STD (ED%get_Gender_Indx(gender)), expt_std (gender,bc) ) ) Error Stop "Male or Female E std failed"
  End Do
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Calculate ED%E by hand
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
! Allocate data
!
!
  Allocate ( F4M       ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(),     ED%get_Number_Genders() ), source=0.0_rkind )
  Allocate ( F4S       ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(),     ED%get_Number_Genders() ), source=0.0_rkind )
!
  Allocate ( tH4M      ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(),     ED%get_Number_Genders() ), source=0.0_rkind )
  Allocate ( tH4S      ( CD%get_MAX_Number_Energies(), CD%get_Number_Particles(), CD%get_Number_Organs(),     ED%get_Number_Genders() ), source=0.0_rkind )
  Allocate ( tH2M      (                                                          CD%get_Number_Organs(),     ED%get_Number_Genders() ), source=0.0_rkind )
  Allocate ( tH2S      (                                                          CD%get_Number_Organs(),     ED%get_Number_Genders() ), source=0.0_rkind )
  Allocate ( H2M       (                                                          ED%get_Number_Eff_Organs(), ED%get_Number_Genders() ), source=0.0_rkind )
  Allocate ( H2S       (                                                          ED%get_Number_Eff_Organs(), ED%get_Number_Genders() ), source=0.0_rkind )
!
  Allocate ( W2M       (                                                          ED%get_Number_Eff_Organs(), ED%get_Number_Genders() ), source=0.0_rkind )
  Allocate ( W2S       (                                                          ED%get_Number_Eff_Organs(), ED%get_Number_Genders() ), source=0.0_rkind )
!
  Allocate ( E2M       (                                                          ED%get_Number_Eff_Organs(), ED%get_Number_Genders() ), source=0.0_rkind )
  Allocate ( E2S       (                                                          ED%get_Number_Eff_Organs(), ED%get_Number_Genders() ), source=0.0_rkind )
  Allocate ( E1M       (                                                                                      ED%get_Number_Genders() ), source=0.0_rkind )
  Allocate ( E1S       (                                                                                      ED%get_Number_Genders() ), source=0.0_rkind )
!
! Get dose effective coefficients (EP,Number_Sato_Organs,G)
!
  CD4M = CD%get_H_Mean()
  CD4S = CD%get_H_STD ()
!
! Get the MCNP fluxes (EP)
!
  F2M = MD%get_Flux_Mean()
  F2S = MD%get_Flux_STD ()
!
! Convert Flux 2D arrays to 4D arrays
!
  Do gender = 1, CD%get_Number_Genders()
     Do organ = 1, CD%get_Number_Organs()
        F4M(:,:,organ,gender) = F2M
        F4S(:,:,organ,gender) = F2S
     End Do
  End Do
!
! Calculate H (EP,Number_Sato_Organs,G) = CD4 * F4
!
  tH4M = CD4M * F4M
  Where     ( F4M .eq. 0.0_rkind )
     tH4S = 0.0_rkind
  ElseWhere ( CD4M .eq. 0.0_rkind )
     tH4S = 0.0_rkind
  ElseWhere ( F4M .ne. 0.0_rkind  .and.  CD4M .ne. 0.0_rkind )
     tH4S = tH4M * SQRT ( (F4S/F4M)**2 + (CD4S/CD4M)**2 )
  End Where
!
! Test tH4M/S against HD%get_H
!
  D = CD%get_H() * MD%get_Flux(CD)
  Do gender = 1, CD%get_Number_Genders()
     Do organ = 1, CD%get_Number_Organs()
        Do particle = 1, CD%get_Number_Particles()
           Do energy = 1, CD%get_Number_Energies(particle)
              Call D%get_mean(energy,particle,organ,gender,mr1)
              Call D%get_std (energy,particle,organ,gender,sr1)
              If ( absolute ( mr1, tH4M(energy,particle,organ,gender) ) ) Error Stop "CD%get_H*MD%get_Flux not equal to tH4M"
              If ( absolute ( sr1, tH4S(energy,particle,organ,gender) ) ) Error Stop "CD%get_H*MD%get_Flux not equal to tH4S"
           End Do
        End Do
     End Do
  End Do
!
! Reduce H values from (EP,Number_Sato_Organs,G) to (Number_Sato_Organs,G)
!
  Do gender = 1, CD%get_Number_Genders()
     Do organ = 1, CD%get_Number_Organs()
        Do particle = 1, CD%get_Number_Particles()
           Do energy = 1, CD%get_Number_Energies(particle)
              tH2M(organ,gender) =        tH2M(organ,gender)    + tH4M(energy,particle,organ,gender)
              tH2S(organ,gender) = sqrt ( tH2S(organ,gender)**2 + tH4S(energy,particle,organ,gender)**2 )
           End Do
        End Do
     End Do
  End Do
!
! Test tH2M/S against HD%get_Reduce_EP
!
  M = HD%get_Reduce_EP()
  Do gender = 1, CD%get_Number_Genders()
     Do organ = 1, CD%get_Number_Organs()
        Call M%get_mean(organ,gender,mr1)
        Call M%get_std (organ,gender,sr1)
        If ( absolute ( mr1, tH2M(organ,gender) ) ) Error Stop "HD%get_Reduce_EP not equal to tH2M"
        If ( absolute ( sr1, tH2S(organ,gender) ) ) Error Stop "HD%get_Reduce_EP not equal to tH2S"
     End Do
  End Do
!
! get and reduce weights and H from effective.dat file
!
  Do gender = 1, ED%get_Number_Genders()
!
! get effective.dat weights (Number_EFF_Organs,G)
!
     Open ( newunit=LU, file=EFFFILE(gender), status='old' )
     Read ( unit=LU, fmt=* ) num
     Allocate ( name(num), w(num) )
     Do indx = 1, num
        Read ( unit=LU, fmt=* ) name(indx), idum, w(indx)
     End Do
     Close ( unit=LU )
!
! sort the name and w
!
     Do i = 1, num - 1
        swapped = .false.
        Do j = 1, num - i
           If ( name(j) .gt. name(j+1) ) Then
              ct        = name(j)
              name(j)   = name(j+1)
              name(j+1) = ct
              rt        = w(j)
              w(j)      = w(j+1)
              w(j+1)    = rt
              swapped   = .true.
           End If
        End Do
        If ( .not. swapped ) Exit
     End Do
!
! Reduce effective.dat weights from (Number_Eff_Organs,G) to (Number_Organs,G)
!
     Do indx = 1, ED%get_Number_Eff_Organs()
        Do organ = 1, Size(name)
           If ( SD%String_Compare ( name(organ)(1:4), ED%get_Eff_Organ_Name_4(indx,gender) ) ) Then
              W2M(indx,gender) = W2M(indx,gender) + w(organ)
           End If
        End Do
     End Do
!
! Reduce H values from (Number_Sato_Organs,G) to (Number_Eff_Organs,G)
!
     Do indx = 1, ED%get_Number_Eff_Organs()
        Do organ = 1, Size(name)
           If ( SD%String_Compare ( name(organ)(1:4), ED%get_Eff_Organ_Name_4(indx,gender) ) ) Then
              If ( ED%get_Sato_Organ_Index(indx,gender) .eq. 0 ) Then
                 mr1 = 0.0_rkind
                 sr1 = 0.0_rkind
              Else
                 mr1 = tH2M(ED%get_Sato_Organ_Index(indx,gender),gender)
                 sr1 = tH2S(ED%get_Sato_Organ_Index(indx,gender),gender)
              End If
              H2M(indx,gender) =        H2M(indx,gender)    + mr1
              H2S(indx,gender) = sqrt ( H2S(indx,gender)**2 + sr1**2 )
           End If
        End Do
     End Do
!
! Deallocate name and w
!
     Deallocate ( name, w )
!
  End Do
!
! Test W_Organ against W2M/S  and  H_Organ against H2M/S
!
  If ( Any ( absolute ( ED%get_W_Organ_Mean(), W2M ) ) ) Error Stop "W_Organ vs W2M failed"
  If ( Any ( absolute ( ED%get_W_Organ_STD (), W2S ) ) ) Error Stop "W_Organ vs W2S failed"
  If ( Any ( absolute ( ED%get_H_Organ_Mean(), H2M ) ) ) Error Stop "H_Organ vs H2M failed"
  If ( Any ( absolute ( ED%get_H_Organ_STD (), H2S ) ) ) Error Stop "H_Organ vs H2S failed"
!
! Calculate E = Reduce H times Reduced weights
!
  E2M = H2M * W2M 
  Where     ( H2M .eq. 0.0_rkind )
     E2S = 0.0_rkind
  ElseWhere ( W2M .eq. 0.0_rkind )
     E2S = 0.0_rkind
  ElseWhere ( H2M .ne. 0.0_rkind  .and.  W2M .ne. 0.0_rkind )
     E2S = E2M * SQRT ( (H2S/H2M)**2 + (W2S/W2M)**2 )
  End Where
!
! Test E_Organ against E2M/S
!
  If ( Any ( absolute ( ED%get_E_Organ_Mean(), E2M ) ) ) Error Stop "E_Organ vs E2M failed"
  If ( Any ( absolute ( ED%get_E_Organ_STD (), E2S ) ) ) Error Stop "E_Organ vs E2S failed"
!
! Calculate E = sum over organs
!
  Do gender = 1, ED%get_Number_Genders()
     E1M(gender) = sum(E2M(:,gender))
     Do organ = 1, ED%get_Number_Eff_Organs()
        E1S(gender) = sqrt ( E1S(gender)**2 + E2S(organ,gender)**2 )
     End Do
  End Do
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Testing
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Do gender = 1, ED%get_Number_Genders()
     If ( absolute ( E1M(gender), expt_mean(gender,bc) ) ) Error Stop "Calculated Male or Female E mean failed"
     If ( absolute ( E1S(gender), expt_std (gender,bc) ) ) Error Stop "Calculated Male or Female E std failed"
  End Do
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Everything passed
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Print *, 'Test passed.'
!
Contains
!
  elemental function absolute ( val, expect ) result ( failed )
!
    implicit none
!
    real(KIND=rkind), Intent(in) :: val, expect
    logical                      :: failed
    real(KIND=rkind)             :: re, tol
!
    tol = 1.0e-7_rkind
!
    if ( expect .ne. 0.0_rkind ) Then
       re = abs(val-expect)/expect
    else
       re = abs(val-expect)
    end if
!
    if ( re .le. tol ) then
       failed = .false.
    else
       failed = .true.
    end If
!
 end function absolute
!
End Program test
