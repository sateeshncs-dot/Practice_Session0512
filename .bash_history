cd 
sudo subscription-manager register
dspmq
ip r
df -hT
free -h
top
cd
ip r
exit
cd
ip r
systemctl stop firewalld
ping 192.168.10.129
ip r
hostname 
ip r
sudo subscription-manager repos --enable=rhel-8-for-x86_64-highavailability-rpms
sudo dnf clean all
sudo dnf makecache
sudo dnf install -y pacemaker corosync pcs fence-agents-all
sudo systemctl enable pcsd
sudo systemctl start pcsd
sudo passwd hacluster
sudo pcs host auth 192.168.10.128 192.168.10.129 -u hacluster -p sarasu10
systemctl stop firewalld
systemctl status firewalld
sudo pcs host auth 192.168.10.128 192.168.10.129 -u hacluster -p sarasu10
sudo systemctl status pcsd
sudo systemctl disable firewalld
sudo pcs host auth 192.168.10.128 192.168.10.129 -u hacluster -p sarasu10
ping 192.168.10.129
sudo pcs host auth 192.168.10.128 192.168.10.129 -u hacluster -p sarasu10
hostname
sudo pcs host auth 192.168.10.128 192.168.10.129 -u hacluster -p sarasu10
sudo passwd hacluster
sudo hostnamectl set-hostname mqha2
hostname 
sudo pcs host auth 192.168.10.128 192.168.10.129 -u hacluster -p sarasu10
vi /etc/hosts 
hostname 
init 6
cd
rpm -qa | gerp MQSeries | xargs rpm -ev 
rpm -qa | grep MQSeries | xargs rpm -ev 
dspmq
cd /opt/mqm/
ll
cd MQ9.4.1.0
ll
cd MQServer/
ll
./mqlicense.sh 
rpm -ivh MQSeriesRuntime-9.4.1-0.x86_64.rpm MQSeriesJava-9.4.1-0.x86_64.rpm MQSeriesSDK-9.4.1-0.x86_64.rpm MQSeriesServer-9.4.1-0.x86_64.rpm MQSeriesJRE-9.4.1-0.x86_64.rpm MQSeriesSamples-9.4.1-0.x86_64.rpm MQSeriesGSKit-9.4.1-0.x86_64.rpm MQSeriesClient-9.4.1-0.x86_64.rpm
cd /opt/mqm/bin/
pwd
./setmqinst -i -p /opt/mqm/
dspmqver
dspmq
./mqconfig 
dspmqver 
cd ..
cd mqm/
ll
cd MQ9.4.3.0
ll
cd MQServer/
ll
./mqlicense.sh 
ll
rpm -Uvh --prefix /opt/mqm MQSeriesRuntime-9.4.3-0.x86_64.rpm MQSeriesJava-9.4.3-0.x86_64.rpm MQSeriesSDK-9.4.3-0.x86_64.rpm MQSeriesServer-9.4.3-0.x86_64.rpm MQSeriesJRE-9.4.3-0.x86_64.rpm MQSeriesSamples-9.4.3-0.x86_64.rpm MQSeriesGSKit-9.4.3-0.x86_64.rpm MQSeriesClient-9.4.3-0.x86_64.rpm
ulimit -n 
ulimit -n 65536
ulimit -n 
cd /opt/mqm/bin/
ll
./mqconfig 
cd
cat /proc/sys/kernel/threads-max 
vi /proc/sys/kernel/threads-max
su - mqm
ll
vi linbit.repo 
dspmq
hostname 
ip r
rsync -avz /var/mqm/qmgrs/QM1/ mqha1:/var/mqm/qmgrs/QM1/
rsync -avz /var/mqm/log/QM1/ mqha1:/var/mqm/log/QM1/
cd
pcs resource create MQ-VIP ocf:heartbeat:IPaddr2 ip=192.168.10.150 cidr_netmask=24 op monitor interval=30s
pcs resource create MQ-QueueManager systemd:mqm@QM1 --group MQ-GROUP op monitor interval=30s
pcs constraint colocation add MQ-QueueManager with MQ-VIP INFINITY
pcs constraint order MQ-VIP then MQ-QueueManager
pcs property set stonith-enabled=false
pcs property set no-quorum-policy=ignore
dspmq
strmqm QM1
pcs status 
ip r
dspmq
ip r
init 6
cd
ip r
hostname
systemctl stop firewalld
systemctl disable firewalld
sudo pcs host auth 192.168.10.128 192.168.10.129 -u hacluster -p sarasu10 
sudo pcs host auth mqha1 mqha2 -u hacluster -p sarasu10
sudo pcs host auth 192.168.10.128 192.168.10.129 -u hacluster -p sarasu10 
pcs cluster setup --name mqcluster 192.168.10.128 192.168.10.129
sudo pcs cluster setup mqcluster 192.168.10.128 192.168.10.129
sudo pcs cluster start --all
sudo pcs cluster enable --all
pcs status
sudo dnf install -y drbd drbd-utils kmod-drbd
sudo dnf install -y epel-release
curl -o /etc/yum.repos.d/linbit.repo https://packages.linbit.com/linbit.repo
sudo dnf clean all
sudo dnf makecache
sudo dnf install -y drbd-utils kmod-drbd-9
sudo curl -Lo /etc/yum.repos.d/linbit.repo https://packages.linbit.com/rpm/linbit.repo
cat /etc/yum.repos.d/linbit.repo
sudo vi /etc/yum.repos.d/linbit.repo
sudo dnf clean all
sudo dnf makecache
sudo dnf install -y drbd-utils kmod-drbd-9
sudo rm -f /etc/yum.repos.d/linbit.repo
cd /etc/yum.repos.d/
ll -l linbit.repo
pwd
ll
vi linbit.repo
ll
cd
sudo dnf clean all
sudo dnf makecache
sudo dnf clean all
sudo dnf makecache
sudo dnf clean all
sudo dnf makecache
ping -c 3 google.com 
curl -I https://download.opensuse.org/repositories/network:/ha-clustering:/drbd:/9/RHEL_8/repodata/repomd.xml
sudo dnf install -y https://www.elrepo.org/elrepo-release-8.el8.elrepo.noarch.rpm
sudo dnf install -y centos-release-gluster
pcs cluster 
pcs status 
id mqm
ls -ld /var/mqm/
su - mqm
ip r
cd
vi /etc/hosts
ip r
su - mqm
cd
ip r
hostname 
ip r
hostname 
systemctl status firewalld
mount -t nfs4 -o hard,intr 192.168.10.134:/ /MQHA
df -hT 
ip r
su - mqm
mount -t nfs4 -o hard,intr 192.168.10.134:/ /MQHA
df -hT 
su - mqm
cd
mount -t nfs4 -o hard,intr 192.168.10.134:/ /MQHA 
df -hT 
dspmq
strmqm -x QM2
su
