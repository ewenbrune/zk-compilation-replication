import json,sys,collections
d=sys.argv[1]
for a in json.load(open(d+"/adv.json")):
    print("##",a["ghsa_id"],a["cve_id"],a["severity"],a["published_at"][:10],a["summary"])
    for v in a["vulnerabilities"]: print("   ",v["package"]["name"],v["vulnerable_version_range"],"->",v["patched_versions"])
    if "2.0" in str([v["vulnerable_version_range"] for v in a["vulnerabilities"]]): print("   ",a["description"][:1800])
t=json.load(open(d+"/tree0.json")); print("tronque",t["truncated"])
P=("risc0/zkvm/","risc0/binfmt/","risc0/zkp/","risc0/core/","risc0/groth16/","risc0/circuit/rv32im/","risc0/circuit/recursion/","risc0/circuit/keccak/")
c=collections.Counter()
for e in t["tree"]:
    if e["type"]=="blob":
        c["tout"]+=e["size"]
        for p in P:
            if e["path"].startswith(p): c[p]+=e["size"]
print({k:round(v/1e6,2) for k,v in c.items()}, "Mo ; utile",round(sum(v for k,v in c.items() if k!="tout")/1e6,1))
