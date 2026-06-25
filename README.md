# Towards Reliable Transient Stability Prediction of Power Systems: A CNN-based Deep Ensemble Model with Optimized Class-Specific Thresholds

This repository provides the MATLAB implementation associated with the paper:

**Towards Reliable Transient Stability Prediction of Power Systems: A CNN-based Deep Ensemble Model with Optimized Class-Specific Thresholds**

## Overview

This repository contains the MATLAB codes used for reliable transient stability prediction. The codes are organized according to different test systems, including the 16-machine system and the 48-machine system.

The repository also provides shared MATLAB functions for data processing, threshold-based decision-making, performance evaluation, optimization, and plotting.

## Repository Structure

The repository is organized as follows:

```text
.
├── 16m
├── 48m
├── script
└── README.md
```

### `16m`
MATLAB codes and related files for the 16-machine system.
### `48m`
MATLAB codes and related files for the 48-machine system.
### `script`
Shared MATLAB auxiliary functions used by the codes in different systems.

## Environment
The code is recommended to run under the following environment:
- MATLAB R2024b or a similar version
- Deep Learning Toolbox
- Statistics and Machine Learning Toolbox
- Parallel Computing Toolbox, optional for GPU-based training

## Data
The complete dataset is not included in this repository due to file size limitations.
The dataset can be accessed via Baidu Netdisk:
- Link: https://pan.baidu.com/s/1uoHD-UcgU0ZN_33p1kvZng
- Extraction code: i749
Please download the dataset and prepare it locally before running the code. The data-loading paths in the scripts should be modified according to your local environment.

## Usage
A general workflow is as follows:
1. Open MATLAB.
2. Set the root directory of this repository as the current working directory.
3. Select the corresponding folder according to the test system:
    - `16m` for the 16-machine system
    - `48m` for the 48-machine system
4. Run the relevant MATLAB scripts.
5. Shared functions in the script folder will be called when needed.
6. Modify the data-loading paths according to your local environment.

## Notes
1. Please make sure that the required MATLAB version and toolboxes are available before running the code.
2. Please modify the data-loading paths according to your local environment.
3. Some codes may rely on GPU acceleration. If GPU is not available, the corresponding training settings may need to be adjusted.
4. Due to differences in hardware, software versions, random seeds, and GPU computation settings, the experimental results may vary slightly across different computers.

## Paper Information
** Title **
Towards Reliable Transient Stability Prediction of Power Systems: A CNN-based Deep Ensemble Model with Optimized Class-Specific Thresholds

** Authors **
Zhen Chen, Qiyu Liu, Hangtian Xiong, Chang Liu, Yankai Xing*
\* Corresponding author

## Citation
If you find this repository useful in your research, please cite the corresponding paper. The citation information will be updated after publication.

``` bibtex
@misc{chen2026reliabletsp,
  title={Towards Reliable Transient Stability Prediction of Power Systems: A CNN-based Deep Ensemble Model with Optimized Class-Specific Thresholds},
  author={Chen, Zhen and Liu, Qiyu and Xiong, Hangtian and Liu, Chang and Xing, Yankai},
  year={2026},
  note={Manuscript Pending review}
}
```

## Contact
For questions or suggestions, please open an issue in this repository.
