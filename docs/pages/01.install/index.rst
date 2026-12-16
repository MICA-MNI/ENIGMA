.. _install_page:

.. title:: Installation

Installation
============

Choose your language, then select **one** installation method.

.. tabs::

    .. tab:: Python

        **Choose one option below.** Both create a Conda environment named
        ``enigma310`` with Python 3.10 and VTK 9.3.1 and install the toolbox
        and its dependencies. You need Conda for either option.

        .. tabs::

            .. tab:: Option 1 – Stable release (recommended)

                Choose this option for the latest stable release of ENIGMA Toolbox. Run these
                commands in your terminal.

                .. code-block:: bash

                    conda create -n enigma310 -c conda-forge python=3.10 vtk=9.3.1 pip
                    conda activate enigma310
                    python -m pip install enigmatoolbox

            .. tab:: Option 2 – Development version

                Choose this option for the latest changes on GitHub.
                You also need Git. Run these commands in your terminal.

                .. code-block:: bash

                    git clone https://github.com/MICA-MNI/ENIGMA.git
                    cd ENIGMA
                    conda env create -f environment_all_py3.10.yml
                    conda activate enigma310

        **After either option – Verify your installation**

        Start Python in the activated environment and run the following code.
        You should see the available schizophrenia table names.

        .. code-block:: python

            from enigmatoolbox.datasets import load_summary_stats

            sum_stats = load_summary_stats('schizophrenia')
            print(sum_stats.keys())

        .. tip::

            In a new terminal, run ``conda activate enigma310`` before starting
            Python. You only need to install the toolbox once.

        **Dependencies (installed automatically)**

        - `numpy <https://numpy.org/>`_
        - `matplotlib <https://matplotlib.org/>`_
        - `vtk <https://vtk.org/>`_ (9.3.1)
        - `nibabel <https://nipy.org/nibabel/index.html>`_
        - `nilearn <https://nilearn.github.io/>`_
        - `pillow <https://pillow.readthedocs.io/en/stable/>`_
        - `pandas <https://pandas.pydata.org/>`_
        - `scipy <https://www.scipy.org/>`_
        - `scikit-learn <https://scikit-learn.org/stable/>`_

    .. tab:: MATLAB

        ENIGMA Toolbox was originally tested with MATLAB R2017b.

        **Choose one way to get the toolbox.** After downloading or cloning
        it, follow the MATLAB path instructions below.

        .. tabs::

            .. tab:: Option 1 – Download ZIP (recommended)

                Open the `latest GitHub release <https://github.com/MICA-MNI/ENIGMA/releases/latest>`_
                and select **Source code (zip)** under **Assets**.
                Unzip the archive and locate the ``matlab`` folder inside it.

            .. tab:: Option 2 – Clone with Git

                To get the latest development version, run this command
                in your terminal.

                .. code-block:: bash

                    git clone https://github.com/MICA-MNI/ENIGMA.git

        **After either option – Add the toolbox to your MATLAB path**

        In MATLAB, replace the example path with the full path to the
        ``matlab`` folder you downloaded or cloned.

        .. code-block:: matlab

            addpath(genpath('/path/to/ENIGMA/matlab/'))

        **Verify your installation**

        Run these commands in MATLAB. You should see the available
        schizophrenia table names.

        .. code-block:: matlab

            sum_stats = load_summary_stats('schizophrenia');
            fieldnames(sum_stats)

        .. tip::

            To keep the updated path for future MATLAB sessions, run
            ``savepath`` once.
