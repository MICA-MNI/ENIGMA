.. _install_page:

.. title:: Install me

Installation
==============================

**ENIGMA TOOLBOX** is available in Python and MATLAB!

.. tabs::

    .. tab:: Python

        Dependencies
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

        **ENIGMA TOOLBOX** requires Python 3.10 and the following dependencies:

        - `numpy <https://numpy.org/>`_
        - `matplotlib <https://matplotlib.org/>`_
        - `vtk <https://vtk.org/>`_ (9.3.1)
        - `nibabel <https://nipy.org/nibabel/index.html>`_
        - `nilearn <https://nilearn.github.io/>`_
        - `pillow <https://pillow.readthedocs.io/en/stable/>`_
        - `pandas <https://pandas.pydata.org/>`_
        - `scipy <https://www.scipy.org/>`_
        - `scikit-learn <https://scikit-learn.org/stable/>`_

        .. important::

            We strongly recommend installing **ENIGMA TOOLBOX** in a dedicated
            Conda environment with Python 3.10 and VTK 9.3.1 to ensure
            compatibility with the visualization functions.

        Option 1. Install from PyPI (recommended)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

        Create and activate a dedicated Conda environment, then install
        **ENIGMA TOOLBOX** using pip:

        .. code-block:: bash

            conda create -n enigma310 -c conda-forge python=3.10 vtk=9.3.1 pip
            conda activate enigma310
            python -m pip install enigmatoolbox

        Option 2. Install from GitHub
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

        To install the latest development version of **ENIGMA TOOLBOX**,
        clone the GitHub repository and create the environment using the
        provided YAML file:

        .. code-block:: bash

            git clone https://github.com/MICA-MNI/ENIGMA.git
            cd ENIGMA
            conda env create -f environment_all_py3.10.yml
            conda activate enigma310

        The environment file automatically installs the required dependencies
        and **ENIGMA TOOLBOX**.

        Verify your installation
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

        Launch Python and run the following:

        .. code-block:: python

            from enigmatoolbox.datasets import load_summary_stats

            # Load summary statistics for ENIGMA-Schizophrenia
            sum_stats = load_summary_stats('schizophrenia')

            # Display available summary statistics
            print(sum_stats.keys())

        .. tip::

            Remember to activate your environment each time you start
            a new terminal session:

            .. code-block:: bash

                conda activate enigma310

    .. tab:: MATLAB

        **ENIGMA TOOLBOX** was originally tested with MATLAB R2017b.

        Installation
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

        Download and unzip the latest version of the toolbox from
        `GitHub <https://github.com/MICA-MNI/ENIGMA/releases/latest>`_
        or clone the repository by running the following command in
        your terminal:

        .. code-block:: bash

            git clone https://github.com/MICA-MNI/ENIGMA.git

        Once you have the toolbox on your computer, add it to your
        MATLAB path:

        .. code-block:: matlab

            addpath(genpath('/path/to/ENIGMA/matlab/'))

        Replace ``/path/to/ENIGMA/`` with the location of the downloaded
        repository on your computer.

        Verify your installation
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

        Run the following commands in MATLAB:

        .. code-block:: matlab

            % Load summary statistics for ENIGMA-Schizophrenia
            sum_stats = load_summary_stats('schizophrenia');

            % Display available summary statistics
            fieldnames(sum_stats)

        .. tip::

            To avoid adding the toolbox to your MATLAB path each time
            you launch MATLAB, save your updated path using:

            .. code-block:: matlab

                savepath