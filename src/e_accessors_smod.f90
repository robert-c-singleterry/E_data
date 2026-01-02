Submodule ( e_data_mod ) e_accessors_smod
!
  Implicit None
!
Contains
!
!****************************************************************************************************
! get organ information
!****************************************************************************************************
!
  Module Procedure get_Number_Sato_Organs
     num = ED%Number_Sato_Organs
  End Procedure get_Number_Sato_Organs
!
  Module Procedure get_Number_Eff_Organs
     num = ED%Number_Eff_Organs
  End Procedure get_Number_Eff_Organs
!
  Module Procedure get_Eff_Organ_Name_4
     name = ED%Eff_Organ_Names_4(organ,gender)
  End Procedure get_Eff_Organ_Name_4
!
  Module Procedure get_Eff_Organ_Name
     name = ED%Eff_Organ_Names(organ,gender)
  End Procedure get_Eff_Organ_Name
!
!****************************************************************************************************
! get gender information
!****************************************************************************************************
!
  Module Procedure get_Number_Genders
     num = ED%Number_Genders
  End Procedure get_Number_Genders
!
  Module Procedure get_Gender_Name
     name = ED%Gender_Names(gender)
  End Procedure get_Gender_Name
!
  Module Procedure get_Gender_Indx
     indx = ED%Gender_Indx(gender)
  End Procedure get_Gender_Indx
!
  Module Procedure get_Sato_Organ_Index
     indx = ED%Sato_Organ_Index(organ,gender)
  End Procedure get_Sato_Organ_Index
!
!****************************************************************************************************
! get_W_Organ
!****************************************************************************************************
!
  Module Procedure get_W_Organ_Mean_array
     Call ED%W_Organ%get_mean(array)
  End Procedure get_W_Organ_Mean_array
!
  Module Procedure get_W_Organ_STD_array
     Call ED%W_Organ%get_std(array)
  End Procedure get_W_Organ_STD_array
!
  Module Procedure get_W_Organ_Mean_element
     Call ED%W_Organ%get_mean(organ,gender,element)
  End Procedure get_W_Organ_Mean_element
!
  Module Procedure get_W_Organ_STD_element
     Call ED%W_Organ%get_std(organ,gender,element)
  End Procedure get_W_Organ_STD_element
!
!****************************************************************************************************
! get_H_Organ
!****************************************************************************************************
!
  Module Procedure get_H_Organ_Mean_array
     Call ED%H_Organ%get_mean(array)
  End Procedure get_H_Organ_Mean_array
!
  Module Procedure get_H_Organ_STD_array
     Call ED%H_Organ%get_std(array)
  End Procedure get_H_Organ_STD_array
!
  Module Procedure get_H_Organ_Mean_element
     Call ED%H_Organ%get_mean(organ,gender,element)
  End Procedure get_H_Organ_Mean_element
!
  Module Procedure get_H_Organ_STD_element
     Call ED%H_Organ%get_std(organ,gender,element)
  End Procedure get_H_Organ_STD_element
!
!****************************************************************************************************
! get_E_Organ
!****************************************************************************************************
!
  Module Procedure get_E_Organ_Mean_array
     Call ED%E_Organ%get_mean(array)
  End Procedure get_E_Organ_Mean_array
!
  Module Procedure get_E_Organ_STD_array
     Call ED%E_Organ%get_std(array)
  End Procedure get_E_Organ_STD_array
!
  Module Procedure get_E_Organ_Mean_element
     Call ED%E_Organ%get_mean(organ,gender,element)
  End Procedure get_E_Organ_Mean_element
!
  Module Procedure get_E_Organ_STD_element
     Call ED%E_Organ%get_std(organ,gender,element)
  End Procedure get_E_Organ_STD_element
!
!****************************************************************************************************
! get_E
!****************************************************************************************************
!
  Module Procedure get_E_Mean_array
     Call ED%E%get_mean(array)
  End Procedure get_E_Mean_array
!
  Module Procedure get_E_STD_array
     Call ED%E%get_std(array)
  End Procedure get_E_STD_array
!
  Module Procedure get_E_Mean_element
     Call ED%E%get_mean(gender,element)
  End Procedure get_E_Mean_element
!
  Module Procedure get_E_STD_element
     Call ED%E%get_std(gender,element)
  End Procedure get_E_STD_element
!
End Submodule e_accessors_smod
