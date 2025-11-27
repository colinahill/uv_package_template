Template for a Python package using Astral UV.

Replace instances of `uv-package-template` and `uv_package_template` with the desired package name. This can be achieved with `sed` on the command line:

```
sed -i '' 's/uv-package-template/<my-package-name>/g' pyproject.toml
sed -i '' 's/uv_package_template/<my_package_name>/g' pyproject.toml Makefile
```