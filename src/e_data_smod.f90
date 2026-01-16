Submodule ( e_data_mod ) e_data_smod
!
  Implicit None
!
Contains
!
!****************************************************************************************************
! Main Routine
!****************************************************************************************************
!
  Module Procedure Generate_Data
!
     Use coeff_data_mod
     Use h_data_mod
!
     Type ( Coeff_Data ) :: CD
     Type ( H_Data )     :: HD
!
     Success = .false.
!
     Success = HD%Generate_Data ( DIR, FILE, Tally_Num, debug )
     Call ED%Initialize ( CD )
     Call ED%Get_Weights_H ( HD, EFFFILE )
     ED%E_Organ = ED%W_Organ * ED%H_Organ
     ED%E = ED%E_Organ%Sum_Reduce_21 ( .true., .false. )
!
     ED%E_set = .true.
     Success = ED%E_set
!
  End Procedure Generate_Data
!
!****************************************************************************************************
! Initialize things needed
!****************************************************************************************************
!
  Module Procedure Initialize
!
     Use string_data_mod
!
     Integer(KIND=ikind)  :: organ, gender, indx
     Type ( String_Data ) :: SD
!
! Fill size, name, and index data
!
     ED%Number_Genders     = CD%get_Number_Genders()
     ED%Number_Sato_Organs = CD%get_Number_Organs()
     ED%Number_Eff_Organs  = 27
     Allocate ( ED%Gender_Names(ED%Number_Genders) )
     Allocate ( ED%Gender_Indx (ED%Number_Genders) )
     ED%Gender_Indx(CD%get_Male_Index  ()) = CD%get_Male_Index  ()
     ED%Gender_Indx(CD%get_Female_Index()) = CD%get_Female_Index()
     ED%Gender_Names(ED%Gender_Indx(CD%get_Male_Index  ())) = CD%get_Gender_Name(CD%get_Male_Index  ())
     ED%Gender_Names(ED%Gender_Indx(CD%get_Female_Index())) = CD%get_Gender_Name(CD%get_Female_Index())
!
! Set the effective.dat data first 4 characters to sum weights ("None" means the effective.dat data is zero as the Sato data does not have that organ)
!
     Allocate ( ED%Eff_Organ_Names_4(ED%Number_Eff_Organs,ED%Number_Genders), source = Reshape ( [                                                         &
                                                                                                   "Adre", "BFO_", "Blad", "Bone", "Brai", "Brea", "Colo", &
                                                                                                   "Esop", "Hear", "None", "Kidn", "None", "Live", "Lung", &
                                                                                                   "Musc", "Panc", "Pros", "None", "Sali", "Skin", "Smal", &
                                                                                                   "Sple", "Stom", "Test", "Thym", "Thyr", "None",         &
                                                                                                   "Adre", "BFO_", "Blad", "Bone", "Brai", "Brea", "Colo", &
                                                                                                   "Esop", "Hear", "None", "Kidn", "None", "Live", "Lung", &
                                                                                                   "Musc", "Ovar", "Panc", "None", "Sali", "Skin", "Smal", &
                                                                                                   "Sple", "Stom", "Thym", "Thyr", "None", "Uter"          &
                                                                                                 ], [ ED%Number_Eff_Organs,ED%Number_Genders ] ) )
!
     Allocate ( ED%Eff_Organ_Names(ED%Number_Eff_Organs,ED%Number_Genders), source = Reshape ( [                                                                                 &
                                                                                                 "Adrenals        ", "BFO             ", "Bladder         ", "Bone            ", &  !  1- 4
                                                                                                 "Brain           ", "Breast          ", "Colon           ", "Esophagus       ", &  !  5- 8
                                                                                                 "Heart           ", "Hippocampus     ", "Kidneys         ", "Lens            ", &  !  9-12
                                                                                                 "Liver           ", "Lungs           ", "Muscle          ", "Pancreas        ", &  ! 13-16
                                                                                                 "Prostate        ", "Retina          ", "Salivary_Glands ", "Skin            ", &  ! 17-20
                                                                                                 "Small_Intestine ", "Spleen          ", "Stomach         ", "Testes          ", &  ! 21-24
                                                                                                 "Thymus          ", "Thyroid         ", "Trachea         ",                     &  ! 25-27
                                                                                                 "Adrenals        ", "BFO             ", "Bladder         ", "Bone            ", &  !  1- 4
                                                                                                 "Brain           ", "Breast          ", "Colon           ", "Esophagus       ", &  !  5- 8
                                                                                                 "Heart           ", "Hippocampus     ", "Kidneys         ", "Lens            ", &  !  9-12
                                                                                                 "Liver           ", "Lungs           ", "Muscle          ", "Ovaries         ", &  ! 13-16
                                                                                                 "Pancreas        ", "Retina          ", "Salivary_Glands ", "Skin            ", &  ! 17-20
                                                                                                 "Small_Intestine ", "Spleen          ", "Stomach         ", "Thymus          ", &  ! 21-24
                                                                                                 "Thyroid         ", "Trachea         ", "Uterus          "                      &  ! 25-27
                                                                                               ], [ ED%Number_Eff_Organs,ED%Number_Genders ] ) )
!
! Sato Organ Indices for effective.dat organs - 0 mean no Sato organ exists
!
     Allocate ( ED%Sato_Organ_Index(ED%Number_Eff_Organs,ED%Number_Genders), source = Reshape ( [                      &
          16,  1, 10, 11, 12,  2,  3,  8, 19,  0, 20,  0,  7,  4, 22, 24, 25,  0, 13, 14, 26, 27,  5,  6, 28,  9, 17,  &
          16,  1, 10, 11, 12,  2,  3,  8, 19,  0, 20,  0,  7,  4, 22,  6, 24,  0, 13, 14, 26, 27,  5, 28,  9, 17, 25   &
                                                                                                ], [ ED%Number_Eff_Organs,ED%Number_Genders ] ) )
!
! Set up W_Organ, H_Organ, and E_Organ
!
     Call ED%W_Organ%set_mean ( constant=0.0_rkind, mean_shape=[ED%Number_Eff_Organs,ED%Number_Genders] )
     Call ED%W_Organ%set_std  ( constant=0.0_rkind )
     Call ED%H_Organ%set_mean ( constant=0.0_rkind, mean_shape=[ED%Number_Eff_Organs,ED%Number_Genders] )
     Call ED%H_Organ%set_std  ( constant=0.0_rkind )
     Call ED%E_Organ%set_mean ( constant=0.0_rkind, mean_shape=[ED%Number_Eff_Organs,ED%Number_Genders] )
     Call ED%E_Organ%set_std  ( constant=0.0_rkind )
!
  End Procedure Initialize
!
!****************************************************************************************************
! get the weights (effective.dat) and H into an E based organ
!****************************************************************************************************
!
  Module Procedure Get_Weights_H
!
     Use string_data_mod
!
     Integer(KIND=ikind)                            :: organ, gender, indx, eff_indx
     Real(KIND=rkind)                               :: m, s
     Real(KIND=rkind),    Allocatable, Dimension(:) :: w, weights, h_mean, h_std
     Character(LEN=1024), Allocatable, Dimension(:) :: name
!
     Type ( Statistical_Math_Data_2 )               :: h_sato
     Type ( String_Data )                           :: SD
!
! Get H data from Sato in stat_math_2 format (ED%Number_Sato_Organs,ED%Number_Genders) by sum reducing energy and particle
!
     h_Sato = HD%get_Reduce_EP()
!
! Loop over the number of genders
!
     Do gender = 1, ED%Number_Genders
!
! Get name/w from effective.dat file
!
        Call ED%Get_EFF_Weights ( EFFFILE(gender), name, w )
!
! Add up w for each unique organ name
!
        Allocate ( weights(ED%Number_Eff_Organs), source=0.0_rkind )
        Do indx = 1, ED%Number_Eff_Organs
           Do organ = 1, Size(name)
              If ( SD%String_Compare ( name(organ)(1:4), ED%Eff_Organ_Names_4(indx,gender) ) ) Then
                 weights(indx) = weights(indx) + w(organ)
              End If
           End Do
        End Do
!
! Check that the weights still sum to 1.0
!
        If ( abs(sum(weights(:))-1.0_rkind) .gt. 1.0e-7_rkind ) Then
           Write (*,'(2a,1pe14.7)') ED%Gender_Names(gender), ': Sum of weights = ', sum(weights(:))
           Error Stop "Get_Weights_H: Weights do not sum to 1.0000000"
        End If
!
! Store the weights in the W_Organ structure (STD are already zero)
!
        Call ED%W_Organ%set_mean ( .true., .false., gender, weights )
!
! Allocate h_mean and h_std
!
        Allocate ( h_mean(ED%Number_Eff_Organs), source=0.0_rkind )
        Allocate ( h_std (ED%Number_Eff_Organs), source=0.0_rkind )
!
! Add up H for each effective.dat organ from the sato organs
!
        Do indx = 1, ED%Number_Eff_Organs
           Do organ = 1, Size(name)
              If ( SD%String_Compare ( name(organ)(1:4), ED%Eff_Organ_Names_4(indx,gender) ) ) Then
                 If ( ED%Sato_Organ_Index(indx,gender) .eq. 0 ) Then
                    m = 0.0_rkind
                    s = 0.0_rkind
                 Else
                    Call h_sato%get_mean(ED%Sato_Organ_Index(indx,gender),gender,m)
                    Call h_sato%get_std (ED%Sato_Organ_Index(indx,gender),gender,s)
                 End If
                 h_mean(indx) =        h_mean(indx) + m
                 h_std (indx) = sqrt ( h_std(indx)**2 + s**2 )
              End If
           End Do
        End Do
!
! Deallocate memory
!
        Deallocate ( name, w, weights )
!
! Store the h_mean/h_std in the H_Organ structure
!
        Call ED%H_Organ%set_mean ( .true., .false., gender, h_mean )
        Call ED%H_Organ%set_std  ( .true., .false., gender, h_std  )
!
! Deallocate memory
!
        Deallocate ( h_mean, h_std )
!
     End Do
!
  End Procedure Get_Weights_H
!
!****************************************************************************************************
!
!****************************************************************************************************
!
  Module Procedure Get_EFF_Weights
!
     Integer(KIND=ikind)                            :: LU, i, j, num, idum
     Real(KIND=rkind)                               :: t
     Character(LEN=1024)                            :: ct
     Logical                                        :: swapped
!
! Read the data
!
     Open ( newunit=LU, file=FILE, status='old' )
     Read ( unit=LU, fmt=* ) num
     Allocate ( w(num) )
     Allocate ( name(num) )
     Do i = 1, num
        Read ( unit=LU, fmt=* ) name(i), idum, w(i)
     End Do
     Close ( unit=LU )
!
! Sort the data (bubble)
!
     Do i = 1, num - 1
        swapped = .false.
        Do j = 1, num - i
           If ( name(j) .gt. name(j+1) ) Then
              ct        = name(j)
              name(j)   = name(j+1)
              name(j+1) = ct
              t         = w(j)
              w(j)      = w(j+1)
              w(j+1)    = t
              swapped   = .true.
           End If
        End Do
        If ( .not. swapped ) Exit
     End Do
!
  End Procedure Get_EFF_Weights
!
!****************************************************************************************************
!
!****************************************************************************************************
!
End Submodule e_data_smod
