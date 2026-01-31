# ShopStream: Microservices Infrastructure & Deployment Progress

## 🏗️ Phase 1: Planning Done✅
I began by cloning the repository of project & immediately shifted focus to the core infrastructure. I checked the files & scripts that teacher shared with us. 

## 🏗️ Phase 2 & 3: Infrastructure Done✅
**Key Steps Completed:**
Okaaaaay lets start with implementing docker swarm on three nodes. I have 3 VMs now: ava1(manager), ava2, ava3 =)

at this part I should build custom images... well there is a services folder and I put my Dockerfile on each microservice folder & built them.

```bash
docker build -t shopstream/frontend:1.0.0 ./frontend
docker build -t shopstream/api-gateway:1.0.0 ./api-gateway
docker build -t shopstream/auth-service:1.0.0 ./auth-service
docker build -t shopstream/product-service:1.0.0 ./product-service
docker build -t shopstream/order-service:1.0.0 ./order-service
docker build -t shopstream/notification-service:1.0.0 ./notification-service
```

one issue raises here because workers node should have access to these images, to satisfying this I created a local registry on manager node, I used the IP of this node + suitable tag for them and by using a script (registry.sh) implemented it but every time I turn on vm should perform it :) it's not permanent. and yes I know with volume concept I can make in permanent registry.

now it's time to build networks :)

So I built the **Overlay Networks** (traefik-public, backend, data) to allow cross-node communication between `ava1`, `ava2`, `ava3`.

```bash
docker network create --driver overlay traefik-public #Public-facing (for Traefik)
docker network create --driver overlay frontend #Frontend services
docker network create --driver overlay --internal backend #API and microservices (Internal)
docker network create --driver overlay --internal data # Database tier (Internal)
docker network create --driver overlay monitoring #Monitoring
```

* **Secrets & Security:** I executed the script to create the **Secrets** required for secure service interaction.

* **Persistence:** I configured the **Volumes** needed to keep database data permanent.
```bash
docker volume create mariadb-data
docker volume create redis-data
docker volume create elasticsearch-data
docker volume create rabbitmq-data
docker volume create minio-data
docker volume create prometheus-data
docker volume create grafana-data
docker volume create loki-data
```

* **Create the Configs** I created configs by running these commands on main project folder (where the configs and services folders are visible).
```bash
docker config create prometheus_config configs/prometheus/prometheus.yml
docker config create loki_config configs/loki/loki.yml
docker config create promtail_config configs/promtail/promtail.yml
docker config create grafana_datasources configs/grafana/provisioning/datasources/datasources.yml
docker config create mariadb_init configs/mariadb/init.sql
docker config create nginx_config services/frontend/nginx.conf
```

To sum up what I've done so far:  
✅Linked the nodes (Manager + 2 Workers).  
✅Built the roads 4 communication (Networks).  
✅Filled the vault (Secrets).  
✅Written the manuals (Configs).  
✅Built the warehouses (Volumes).  
✅Opened the distribution center (Registry).

---

## 🚀 Phase 4: Deployment (Current Step)
With the foundation in place, I moved into the deployment phase using a Docker Stack file. I prioritized the core "ingredients" of the system first.

### ✅ What is Working:
* **Data Tier:** MariaDB & Minio & Traefic are successfully deployed and running. Redis was functioning correctly yesterday, but the image fails to pull now that I want to capture the output :|
* **Auth Tier:** The Auth-Service is fully operational and successfully connecting to the database.
* **Infrastructure Layer:** The registry and foundational networks are stable.

### ⚠️ Current Challenges (Work in Progress):
I am currently deep in the **Deploy Part** and working through several technical hurdles:
* **Service Inter-dependency:** The **API Gateway** and other services are highly dependent on each other. I am currently troubleshooting the "domino effect" where the Gateway struggles to stay up until the Product and Order services pass their health checks.
* **Connection Stability:** I encountered some intermittent internet issues and internal DNS resolution problems between nodes that I am currently resolving.

---

## 📝 Project Summary so far:
1. **Planning:** Done  
2. **Infrastructure:** Done  
3. **Custom Images:** Done  
4. **Deployment:** In Progress (solving service dependencies)

*Thank U 4 reviewing my progress...* :)
