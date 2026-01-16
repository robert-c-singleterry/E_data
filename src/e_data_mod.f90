Module e_data_mod
!
! Unita of 
!    W_Organ = unitless
!    H_Organ = pSv/organ
!    E_Organ = pSv/organ
!    H       = pSv
!    E       = pSv
!
  Use kind_parameters_mod
  Use coeff_data_mod
  Use h_data_mod
  Use statistical_math_data_mod
!
  Implicit None
!
  Private
  Public :: E_Data
!
  Type E_Data
!
     Private
!
     Integer(KIND=ikind)                              :: Number_Eff_Organs, Number_Sato_Organs, Number_Genders
     Integer(KIND=ikind), Allocatable, Dimension(:)   :: Gender_Indx                          !                    Number_Genders
     Integer(KIND=ikind), Allocatable, Dimension(:,:) :: Sato_Organ_Index                     ! Number_Eff_Organs, Number_Genders
!
     Character(LEN=4),    Allocatable, Dimension(:,:) :: Eff_Organ_Names_4                    ! Number_Eff_Organs, Number_Genders
     Character(LEN=16),   Allocatable, Dimension(:,:) :: Eff_Organ_Names                      ! Number_Eff_Organs, Number_Genders
     Character(LEN=64),   Allocatable, Dimension(:,:) :: Organ_Names                          ! Number_Eff_Organs, Number_Genders
     Character(LEN=6),    Allocatable, Dimension(:)   :: Gender_Names                         !                    Number_Genders
!
     Logical                                          :: E_set = .false.
!
     Type ( Statistical_Math_Data_2 )                 :: W_Organ, H_Organ, E_Organ            ! Number_Eff_Organs, Number_Genders
     Type ( Statistical_Math_Data_1 )                 :: E                                    !                    Number_Genders
!
  Contains
!
    Procedure, Public  :: Generate_Data
    Procedure, Private :: Initialize
    Procedure, Private :: Get_Weights_H
    Procedure, Private :: Get_EFF_Weights
!
    Procedure, Public  :: get_Number_Eff_Organs
    Procedure, Public  :: get_Number_Sato_Organs
    Procedure, Public  :: get_Eff_Organ_Name_4
    Procedure, Public  :: get_Eff_Organ_Name
!
    Procedure, Public  :: get_Number_Genders
    Procedure, Public  :: get_Gender_Name
    Procedure, Public  :: get_Gender_Indx
    Procedure, Public  :: get_Sato_Organ_Index
!
    Procedure, Private ::                        get_W_Organ_Mean_array,    get_W_Organ_Mean_element
    Generic,   Public  :: get_W_Organ_Mean    => get_W_Organ_Mean_array,    get_W_Organ_Mean_element
    Procedure, Private ::                        get_H_Organ_Mean_array,    get_H_Organ_Mean_element
    Generic,   Public  :: get_H_Organ_Mean    => get_H_Organ_Mean_array,    get_H_Organ_Mean_element
    Procedure, Private ::                        get_E_Organ_Mean_array,    get_E_Organ_Mean_element
    Generic,   Public  :: get_E_Organ_Mean    => get_E_Organ_Mean_array,    get_E_Organ_Mean_element
    Procedure, Private ::                        get_E_Mean_array,          get_E_Mean_element
    Generic,   Public  :: get_E_Mean          => get_E_Mean_array,          get_E_Mean_element
!
    Procedure, Private ::                        get_W_Organ_STD_array,     get_W_Organ_STD_element
    Generic,   Public  :: get_W_Organ_STD     => get_W_Organ_STD_array,     get_W_Organ_STD_element
    Procedure, Private ::                        get_H_Organ_STD_array,     get_H_Organ_STD_element
    Generic,   Public  :: get_H_Organ_STD     => get_H_Organ_STD_array,     get_H_Organ_STD_element
    Procedure, Private ::                        get_E_Organ_STD_array,     get_E_Organ_STD_element
    Generic,   Public  :: get_E_Organ_STD     => get_E_Organ_STD_array,     get_E_Organ_STD_element
    Procedure, Private ::                        get_E_STD_array,           get_E_STD_element
    Generic,   Public  :: get_E_STD           => get_E_STD_array,           get_E_STD_element
!
  End Type E_Data
!
  Interface
!
!****************************************************************************************************
! Generate the E values
!****************************************************************************************************
!
     Module Function Generate_Data ( ED, DIR, FILE, EFFFILE, Tally_Num, debug ) Result ( Success )
       Implicit None
       Class ( E_Data ),                            Intent(inout) :: ED
       Character(LEN=*),                            Intent(in)    :: DIR, FILE
       Character(LEN=*), Allocatable, Dimension(:), Intent(in)    :: EFFFILE
       Integer(KIND=ikind),                         Intent(in)    :: Tally_Num
       Logical,                                     Intent(in)    :: debug
       Logical                                                    :: Success
     End Function Generate_Data
!
     Module Subroutine Initialize ( ED, CD )
       Implicit None
       Class ( E_Data ),     Intent(inout) :: ED
       Type  ( Coeff_Data ), Intent(in)    :: CD
     End Subroutine Initialize
!
     Module Subroutine Get_Weights_H ( ED, HD, EFFFILE )
       Implicit None
       Class ( E_Data ),                            Intent(inout) :: ED
       Type  ( H_Data ),                            Intent(in)    :: HD
       Character(LEN=*), Allocatable, Dimension(:), Intent(in)    :: EFFFILE
     End Subroutine Get_Weights_H
!
     Module Subroutine Get_EFF_Weights ( ED, FILE, name, w )
       Implicit None
       Class ( E_Data ),                               Intent(inout) :: ED
       Character(LEN=*),                               Intent(in)    :: FILE
       Character(LEN=1024), Allocatable, Dimension(:), Intent(out)   :: name
       Real(KIND=rkind),    Allocatable, Dimension(:), Intent(out)   :: w
     End Subroutine Get_EFF_Weights
!
!****************************************************************************************************
! Get Organ Information
!****************************************************************************************************
!
     Module Function get_Number_Eff_Organs ( ED ) Result ( num )
       Implicit None
       Class ( E_Data ),    Intent(inout) :: ED
       Integer(KIND=ikind)                :: num
     End Function get_Number_Eff_Organs
!
     Module Function get_Number_Sato_Organs ( ED ) Result ( num )
       Implicit None
       Class ( E_Data ),    Intent(inout) :: ED
       Integer(KIND=ikind)                :: num
     End Function get_Number_Sato_Organs
!
     Module Function get_Eff_Organ_Name_4 ( ED, organ, gender ) Result ( name )
       Implicit None
       Class ( E_Data ),    Intent(inout) :: ED
       Integer(KIND=ikind), Intent(in)    :: organ, gender
       Character(LEN=4)                   :: name
     End Function get_Eff_Organ_Name_4
!
     Module Function get_Eff_Organ_Name ( ED, organ, gender ) Result ( name )
       Implicit None
       Class ( E_Data ),    Intent(inout) :: ED
       Integer(KIND=ikind), Intent(in)    :: organ, gender
       Character(LEN=16)                  :: name
     End Function get_Eff_Organ_Name
!
!****************************************************************************************************
! Get Gender Information
!****************************************************************************************************
!
     Module Function get_Number_Genders ( ED ) Result ( num )
       Implicit None
       Class ( E_Data ),    Intent(inout) :: ED
       Integer(KIND=ikind)                :: num
     End Function get_Number_Genders
!
     Module Function get_Gender_Name ( ED, gender ) Result ( name )
       Implicit None
       Class ( E_Data ),    Intent(inout) :: ED
       Integer(KIND=ikind), Intent(in)    :: gender
       Character(LEN=6)                   :: name
     End Function get_Gender_Name
!
     Module Function get_Gender_Indx ( ED, gender ) Result ( indx )
       Implicit None
       Class ( E_Data ),    Intent(inout) :: ED
       Integer(KIND=ikind), Intent(in)    :: gender
       Integer(KIND=ikind)                :: indx
     End Function get_Gender_Indx
!
     Module Function get_Sato_Organ_Index ( ED, organ, gender ) Result ( indx )
       Implicit None
       Class ( E_Data ),    Intent(inout) :: ED
       Integer(KIND=ikind), Intent(in)    :: organ, gender
       Integer(KIND=ikind)                :: indx
     End Function get_Sato_Organ_Index
!
!****************************************************************************************************
! Get mean and std values for W_Organ
!****************************************************************************************************
!
     Module Function get_W_Organ_Mean_array ( ED ) Result ( array )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Real(KIND=rkind), Allocatable, Dimension(:,:) :: array
     End Function get_W_Organ_Mean_array
!
     Module Function get_W_Organ_Mean_element ( ED, organ, gender ) Result ( element )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Integer(KIND=ikind),            Intent(in)    :: organ, gender
       Real(KIND=rkind)                              :: element
     End Function get_W_Organ_Mean_element
!
     Module Function get_W_Organ_STD_array ( ED ) Result ( array )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Real(KIND=rkind), Allocatable, Dimension(:,:) :: array
     End Function get_W_Organ_STD_array
!
     Module Function get_W_Organ_STD_element ( ED, organ, gender ) Result ( element )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Integer(KIND=ikind),            Intent(in)    :: organ, gender
       Real(KIND=rkind)                              :: element
     End Function get_W_Organ_STD_element
!
!****************************************************************************************************
! Get mean and std values for H_Organ
!****************************************************************************************************
!
     Module Function get_H_Organ_Mean_array ( ED ) Result ( array )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Real(KIND=rkind), Allocatable, Dimension(:,:) :: array
     End Function get_H_Organ_Mean_array
!
     Module Function get_H_Organ_Mean_element ( ED, organ, gender ) Result ( element )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Integer(KIND=ikind),            Intent(in)    :: organ, gender
       Real(KIND=rkind)                              :: element
     End Function get_H_Organ_Mean_element
!
     Module Function get_H_Organ_STD_array ( ED ) Result ( array )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Real(KIND=rkind), Allocatable, Dimension(:,:) :: array
     End Function get_H_Organ_STD_array
!
     Module Function get_H_Organ_STD_element ( ED, organ, gender ) Result ( element )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Integer(KIND=ikind),            Intent(in)    :: organ, gender
       Real(KIND=rkind)                              :: element
     End Function get_H_Organ_STD_element
!
!****************************************************************************************************
! Get mean and std values for E_Organ
!****************************************************************************************************
!
     Module Function get_E_Organ_Mean_array ( ED ) Result ( array )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Real(KIND=rkind), Allocatable, Dimension(:,:) :: array
     End Function get_E_Organ_Mean_array
!
     Module Function get_E_Organ_Mean_element ( ED, organ, gender ) Result ( element )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Integer(KIND=ikind),            Intent(in)    :: organ, gender
       Real(KIND=rkind)                              :: element
     End Function get_E_Organ_Mean_element
!
     Module Function get_E_Organ_STD_array ( ED ) Result ( array )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Real(KIND=rkind), Allocatable, Dimension(:,:) :: array
     End Function get_E_Organ_STD_array
!
     Module Function get_E_Organ_STD_element ( ED, organ, gender ) Result ( element )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Integer(KIND=ikind),            Intent(in)    :: organ, gender
       Real(KIND=rkind)                              :: element
     End Function get_E_Organ_STD_element
!
!****************************************************************************************************
! Get mean and std values for E
!****************************************************************************************************
!
     Module Function get_E_Mean_array ( ED ) Result ( array )
       Implicit None
       Class ( E_Data ),             Intent(inout) :: ED
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_E_Mean_array
!
     Module Function get_E_Mean_element ( ED, gender ) Result ( element )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Integer(KIND=ikind),            Intent(in)    :: gender
       Real(KIND=rkind)                              :: element
     End Function get_E_Mean_element
!
     Module Function get_E_STD_array ( ED ) Result ( array )
       Implicit None
       Class ( E_Data ),             Intent(inout) :: ED
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_E_STD_array
!
     Module Function get_E_STD_element ( ED, gender ) Result ( element )
       Implicit None
       Class ( E_Data ),               Intent(inout) :: ED
       Integer(KIND=ikind),            Intent(in)    :: gender
       Real(KIND=rkind)                              :: element
     End Function get_E_STD_element
!
  End Interface
!
End Module e_data_mod
