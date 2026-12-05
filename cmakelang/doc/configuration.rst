.. _configuration:

=============
Configuration
=============

The different tools utilize a common parsing core and so share a
common configuration system and in fact can share the same configuration
file(s).

The tools accept configuration files in yaml, json, or python format.
We recommend YAML or JSON (see the security warning below).

.. warning:: **Python configuration files run as code.**

  A Python-format configuration file is loaded with ``exec()``. It runs with
  the full permissions of whoever runs ``cmake-format`` or ``cmake-lint``.
  Configuration files are detected automatically, so running these tools on a
  checkout of an untrusted repository (a pull request from a stranger, a
  downloaded source archive) can run that repository's code on your machine
  or CI runner. This happens when the repository, or any parent directory of
  the files you format, contains ``.cmake-format``, ``.cmake-format.py``,
  ``cmake-format.py``, or a file referenced by ``include``.

  In practice:

  * Prefer ``.cmake-format.yaml`` or ``.cmake-format.json``. They are parsed
    as data and never executed.
  * When formatting or linting untrusted code, for example in CI on pull
    requests from forks, pass your own trusted configuration explicitly with
    ``--config-file`` instead of relying on automatic detection.
  * A file whose name has no extension (such as ``.cmake-format``) is tried
    as JSON, then YAML, and then as Python. So it can also run code.

.. note::

  In order to read your configuration files in YAML format, the
  tools require the ``pyyaml`` python package to be installed. This
  dependency is not enforced by default during installation since this
  is an optional feature. It can be enabled by installing with a
  command like ``pip install cmake-format-ng[YAML]``. Or you can install
  ``pyyaml`` manually.


You may specify a path to one or more configuration files with the
``--config-file`` (``--config-files``) command line option. Otherwise, the
tools will search the ancestry of each source file looking for a configuration
file to use. If no configuration file is found it will use sensible defaults.

Automatically detected configuration files may have any name that matches
``\.?cmake-format(.yaml|.json|.py)``.

If you'd like to create a new configuration file, ``cmake-format`` can help
by dumping out the default configuration in your preferred format. You can run
``cmake-format --dump-config [python|json|yaml]`` to print the default
configuration to ``stdout`` and use that as a starting point.

.. warning::

  ``cmake-format`` will detect and load an automatic configuration file, even
  when executing ``--dump-config``. This is so that you can debug the *active*
  configuration from a certain location in your tree. If you have a corrupt /
  un-parsable configuration file in an automatic location ``--dump-config`` may
  fail. You can always ``cd`` to a clean location (``/`` or ``/tmp``) and
  execute ``--dump-config`` to get a default configuration.

Here is an example python-style configuration file with the default options and
help-text. Some detailed explanation and examples can be found at
:ref:`configopts`.

.. literalinclude:: bits/configbits.py
