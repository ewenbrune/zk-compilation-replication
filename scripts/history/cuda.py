import json,sys,hashlib,pathlib,subprocess,urllib.request
from concurrent.futures import ThreadPoolExecutor
B="https://developer.download.nvidia.com/compute/cuda/redist/"
d=json.load(open(sys.argv[1])); z=pathlib.Path.home()/"zk-chibicc"; dest=z/"cuda"; dest.mkdir(exist_ok=True)
def f(k):
    x=d[k]["linux-x86_64"]; p=z/"telecharge"/x["relative_path"].split("/")[-1]
    urllib.request.urlretrieve(B+x["relative_path"],p)
    assert hashlib.sha256(p.read_bytes()).hexdigest()==x["sha256"],k
    return p
with ThreadPoolExecutor() as ex: ps=list(ex.map(f,("cuda_nvcc","cuda_cudart","cuda_cccl","cuda_cuxxfilt")))
for p in ps: subprocess.run(["tar","xJf",p,"-C",dest,"--strip-components=1"],check=True)
print("empreintes conformes")
