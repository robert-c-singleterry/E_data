# Description

This project reads the MCNP6 flux data (mctal file format in flux = particles/cm^2/MeV) and the Sato Coefficients for dose equivalent (pSv/flux) with a mean and standard deviation value for each energy, particle, organ, and gender. Organ weights are read from the effective.dat file for male and female.  This data is then combined to generate effective dose values (pSv) for each NCRP organ.  Some organs have a zero weight value due to effective.dat organs not included in the NCRP organs.

Male Organs:
| NCRP Organs      | NCRP Organ Weights | Sato Organs           | Effective.dat Organs | Weights          |
| :---             | :---               | :---                  | :---                 | :---             |
| Bladder          | 0.05               | Urinary Bladder       | Bladder              | 0.05             |
| Bone Surface     | 0.01               | Endosteum             | Bone                 | 0.01             |
| Brain            | 0.01               | Brain                 | Brain                | 0.0055555555556  |
| Breasts          | 0.05               | Breasts               | Breasts              | 0.05             |
| Colon            | 0.12               | Colon                 | Colon                | 0.1255555555556  |
| Gonads           | 0.20               | Gonads                | Testes               | 0.2              |
| Liver            | 0.05               | Liver                 | Liver                | 0.05             |
| Lungs            | 0.12               | Lungs                 | Lungs                | 0.12             |
| Oesophagus       | 0.05               | Oesophagus            | Esophagus            | 0.05             |
| Red Bone Marrow  | 0.12               | Red Bone Marrow       | BFO                  | 0.12             |
| Salivary Glands  | 0.01               | Salivary              | Salivary glands      | 0.0              |
| Skin             | 0.01               | Skin                  | Skin                 | 0.01             |
| Stomach          | 0.12               | Stomach               | Stomach              | 0.12             |
| Thyroid          | 0.05               | Thyroid               | Thyroid              | 0.05             |
| Remainder Organs | 0.05               | Remainder Tissues     |                      |                  |
|                  |                    | Adrenals              | Adrenals             | 0.0055555555556  |
|                  |                    | Extrathoratice Region | Trachea              | 0.0              |
|                  |                    | Gall Bladder          |                      |                  |
|                  |                    | Heart                 | Heart                | 0.0              |
|                  |                    | Kidneys               | Kidneys              | 0.0055555555556  |
|                  |                    | Lymphatic nodes       |                      |                  |
|                  |                    | Muscle                | Muscle               | 0.0055555555556  |
|                  |                    | Oral mucosa           |                      |                  |
|                  |                    | Pancreas              | Pancreas             | 0.0055555555556  |
|                  |                    | Prostate              | Prostate             | 0.0              |
|                  |                    | Small intestine       | Small intestine      | 0.0055555555556  |
|                  |                    | Spleen                | Spleen               | 0.0055555555556  |
|                  |                    | Thymus                | Thymus               | 0.0055555555556  |
|                  |                    |                       | Hippocampus          | 0.0              |
|                  |                    |                       | Lens                 | 0.0              |
|                  |                    |                       | Retina               | 0.0              |

Female Organs:
| NCRP Organs      | NCRP Organ Weights | Sato Organs           | Effective.dat Organs | Weights          |
| :---             | :---               | :---                  | :---                 | :---             |
| Bladder          | 0.05               | Urinary Bladder       | Bladder              | 0.05             |
| Bone Surface     | 0.01               | Endosteum             | Bone                 | 0.01             |
| Brain            | 0.01               | Brain                 | Brain                | 0.005            |
| Breasts          | 0.05               | Breasts               | Breasts              | 0.05             |
| Colon            | 0.12               | Colon                 | Colon                | 0.125            |
| Gonads           | 0.20               | Gonads                | Ovaries              | 0.2              |
| Liver            | 0.05               | Liver                 | Liver                | 0.05             |
| Lungs            | 0.12               | Lungs                 | Lungs                | 0.12             |
| Oesophagus       | 0.05               | Oesophagus            | Esophagus            | 0.05             |
| Red Bone Marrow  | 0.12               | Red Bone Marrow       | BFO                  | 0.12             |
| Salivary Glands  | 0.01               | Salivary              | Salivary glands      | 0.0              |
| Skin             | 0.01               | Skin                  | Skin                 | 0.01             |
| Stomach          | 0.12               | Stomach               | Stomach              | 0.12             |
| Thyroid          | 0.05               | Thyroid               | Thyroid              | 0.05             |
| Remainder Organs | 0.05               | Remainder Tissues     |                      |                  |
|                  |                    | Adrenals              | Adrenals             | 0.005            |
|                  |                    | Extrathoratice Region | Trachea              | 0.0              |
|                  |                    | Gall Bladder          |                      |                  |
|                  |                    | Heart                 | Heart                | 0.0              |
|                  |                    | Kidneys               | Kidneys              | 0.005            |
|                  |                    | Lymphatic nodes       |                      |                  |
|                  |                    | Muscle                | Muscle               | 0.005            |
|                  |                    | Oral mucosa           |                      |                  |
|                  |                    | Pancreas              | Pancreas             | 0.005            |
|                  |                    | Uterus&Cervix         | Uterus               | 0.005            |
|                  |                    | Small intestine       | Small intestine      | 0.005            |
|                  |                    | Spleen                | Spleen               | 0.005            |
|                  |                    | Thymus                | Thymus               | 0.005            |
|                  |                    |                       | Hippocampus          | 0.0              |
|                  |                    |                       | Lens                 | 0.0              |
|                  |                    |                       | Retina               | 0.0              |

# Objects Created

Objects created
- E_Data

Public functions
- Generate_Data ( DIR, FILE, EFFFILE, Tally_Num, debug )
   * DIR      - char(len=*): the directory where the sato coefficient data exists
   * FILE     - char(len=*): the MCTAL file name
   * EFFFILE  - char(len=*): the effective.dat file name
   * Tally_Num - ikind: The starting tally number for the tallies of interest in the MCTAL file
   * debug     - logical: debug output flag
   * Results   - logical: .true. if sucessful, .false. if not
- get_Number_Eff_Organs ( )
   * Results - ikind: the number of reduced effective.dat organs
- get_Number_Sato_Organs ( )
   * Results - ikind: the number of Sato organs
- get_Number_Genders ( )
   * Results - ikind: the number of genders
- get_Eff_Organs_Name_4 (  organ, gender )
   * organ   - ikind: the index of the effective.dat organ wanted
   * gender  - ikind: the index of the gender wanted
   * Results - char(len=4): 4 character abbrivation of the organ name
- get_Eff_Organ_Name ( organ, gender )
   * organ   - ikind: the index of the effective.dat organ wanted
   * gender  - ikind: the index of the gender wanted
   * Results - char(len=16): 16 character full organ name
- get_Gender_Name ( gender )
   * gender  - ikind: the index of the genbder wanted
   * Results - char(len=6): the name of the gender: Male or Female
- get_Gender_Indx ( gender )
   * gender  - ikind: the index of the gender wanted
   * Results - ikind: the index of the gender based on what is dwefined in the Coeff_Data type
- get_Sato_Organ_Index ( organ, gender )
   * organ   - ikind: the index of the effective.dat organ wanted
   * gender  - ikind: the index of the gender wanted
   * Results - ikind: the Sato organ index
- get_W_Organ_Mean ( )
   * Results - rkind,alloc,dimen(:,:): the mean weights for each effective.dat organ and gender
- get_W_Organ_Mean ( organ, gender )
   * organ   - ikind: the index of the effective.dat organ wanted
   * gender  - ikind: the index of the gender wanted
   * Results - rkind: the mean weight for each effective.dat organ and gender
- get_W_Organ_STD ( )
   * Results - rkind,alloc,dimen(:,:): the standard deviation weights for each effective.dat organ and gender (set to 0.0)
- get_W_Organ_STD ( organ, gender )
   * organ   - ikind: the index of the effective.dat organ wanted
   * gender  - ikind: the index of the gender wanted
   * Results - rkind: the standard deviation weights for each effective.dat organ and gender (set to 0.0)
- get_H_Organ_Mean ( )
   * Results - rkind,alloc,dimen(:,:): the mean dose equivalents for each effective.dat organ and gender
- get_H_Organ_Mean ( organ, gender )
   * organ   - ikind: the index of the effective.dat organ wanted
   * gender  - ikind: the index of the gender wanted
   * Results - rkind: the mean dose equivalent for each effective.dat organ and gender
- get_H_Organ_STD ( )
   * Results - rkind,alloc,dimen(:,:): the stadard deviation dose equivalents for each effective.dat organ and gender
- get_H_Organ_STD ( organ, gender )
   * organ   - ikind: the index of the effective.dat organ wanted
   * gender  - ikind: the index of the gender wanted
   * Results - rkind: the stadard deviation dose equivalents for each effective.dat organ and gender
- get_E_Organ_Mean ( )
   * Results - rkind,alloc,dimen(:,:): the mean effective dose for each effective.dat organ and gender
- get_E_Organ_Mean ( organ, gender )
   * organ   - ikind: the index of the effective.dat organ wanted
   * gender  - ikind: the index of the gender wanted
   * Results - rkind: the mean effective dose for each effective.dat organ and gender
- get_E_Organ_STD ( )
   * Results - rkind,alloc,dimen(:,:): the standard deviation effective dose for each effective.dat organ and gender
- get_E_Organ_STD ( organ, gender )
   * organ   - ikind: the index of the effective.dat organ wanted
   * gender  - ikind: the index of the gender wanted
   * Results - rkind: the standard deviation effective dose for each effective.dat organ and gender
- get_E_Mean ( )
   * Results - rkind,alloc,dimen(:,:): the mean effective dose for each effective.dat gender
- get_E_Mean ( gender )
   * gender  - ikind: the index of the gender wanted
   * Results - rkind: the mean effective dose for each effective.dat gender
- get_E_STD ( )
   * Results - rkind,alloc,dimen(:,:): the standard deviation effective dose for each effective.dat gender
- get_E_STD ( gender )
   * gender  - ikind: the index of the gender wanted
   * Results - rkind: the standard deviation effective dose for each effective.dat gender

Public subroutines

- none

Public Data

- none

# Use

```fortran
Use kind_parameters_mod
Use e_data_mod
!
Integer(KIND=ikind)                            :: Tally_Number, gender
Character(LEN=1024)                            :: DIR, FILE
Character(LEN=1024), Allocatable, Dimension(:) :: EFFFILE
Logical                                        :: Success, debug = .true.
Type ( E_Data )                                :: ED
!
! Get the base tally number to get data from ( 0 means tally numbers < 1000, 1000 means tally numbers between 1000 and 2000, etc )
! Get the directory name of where the spreadsheets (csv) for each isotope is (Sato data)
! Get MCNP mctal file name ( FILE )
! Get effective.dat file for male and female, Allocate ( EFFFILE(2) )
!
Success = ED%Generate_Data ( DIR, FILE, EFFFILE, Tally_Num, debug )
!
If ( Success ) Then
   Do gender = 1, ED%get_Number_Genders()
      Write (*,*) ED%get_Gender_Name(gender), ED%get_E_Mean(gender), ED%get_E_STD(gender)
   End Do
Else
   Write (*,*) 'An error occured in generating thge Effective Dose Data'
End If
```

# Called Objects

- kind_parameters_mod
- statistical_math_data_mod
- h_data_mod
- coeff_data_mod
- string_data_mod

# Testing

- Two GCR and one SPE data sets are used for testing.  Intermediate output files are created for specific values.  No other testing is used.

# Left to do

1. add more Sato organs to the effective.dat organs - currently a 1 to 1 organ match which is not accurate!
