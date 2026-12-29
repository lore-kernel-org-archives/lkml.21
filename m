Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579995;
	b=vg7ulU59N9p31ZTyM+rZQlsYV8uXyLOP9QgZ6b3oiVYQyrNcrc2NYvL+3YLi9e8czTuU
	 HuOG9a2Rjrh7YeGktOBtjlokIRbpRnEvd1BovppaBDqr3RkVmQoXFYANBmin7eNrTXnmr
	 rn2M1+rYHE+Bj8S+UyWDFarshj8AbNUujyYs5HIFRj6OHZ83obN0yF4bx/79hdoLNK11W
	 XSuCSMk+X/hso9bEKpr2sX68gZrTh32YuvW4YLUpJe8UzsqiZ6bXDiBVANEmKtIQ1P82l
	 3yIF7DN6K3oIDfd0fhJRa/HleyK3MfNwjgMT4oUwDMRh9dCYiXEFQNQzT49K0oZf+TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579995;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=F2ZxZXPQBUnJAuPvOYkeZp6QtAe4nXO2pyEHlqs8LE0=;
	b=Q+8im1clUpvfAJ64wCy5zsXmKizKUpuMWkv/bDyWHUICaDU9pmv60akY2mOO9EXerK9I
	 UJMNaT9VbIj+5px4kIwYEOUr3bE4HBGgWQdkS6t+cEyUO/Cr5L7hfNJTQkYy5xOJhVXqe
	 jXbGBWALxlh1xYyrk2Qj3M7gDNg6XoXkdTniSFaJ0Jrok9lxT+0DteQDVW0uGTjL0Y6x/
	 F6CcWyJ3AVEvfCf9rxAy0hDbDZa+0hxfd3YtdM4Pi/lUPaboOpQaJYCc5fyFirmL0+KOT
	 aQcRPXvaiI14U7dxYDVR67RARcrW++I49tKbi5P2sg5Phujsj3Dna1j+I5EydRAQkFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=qfar9Ocm;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F1E2606A683;
	Tue, 29 Dec 2026 21:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1E2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=qfar9Ocm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=F2ZxZ
	XPQBUnJAuPvOYkeZp6QtAe4nXO2pyEHlqs8LE0=; b=qfar9OcmQv2RaxQ4EJP5k
	gi7kILImiFjt7uEfFnNcuB2lU0T6dADTZQdSf63LgEo5x5Ns51YCmsUqiNgwGgxc
	e+ys9I/bFDzeXo9k7RKTuqF0xVDiCyPD2+vX3quxchPgqPyiER6QySXqojT6PXSm
	K/Lpv2PzYcGLIfwtw5XjBU=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQBHzLcSJzRrKWhYAA--.45357S2;
	Wed, 30 Dec 2026 05:33:06 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Alex Austin <alex.austin@amd.com>,
	Andy Moreton <andy.moreton@amd.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Edward Cree <ecree.xilinx@gmail.com>,
	linux-net-drivers@amd.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] sfc: avoid device_lock and rtnl_lock deadlock on MCDI timeout FLR
Date: Wed, 30 Dec 2026 05:33:05 +0800
Message-ID: <20261229213305.9908-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yAQGZQBHzLcSJzRrKWhYAA--.45357S2
X-Coremail-Antispam: 1UD129KBjvAXoW3Cw48XFyDGF4UXr1DCr4kZwb_yoW8Jw48Zo
	Z3Zw13XrW8Cr95t3ykCr97WFy7XFZ7Wws8Xr4ruw4kW39IgFyfXFnrKw13Jr1jqr1ftr43
	Z3WrA3WrAFyxXwn7n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYE7k0a2IF6w4kM7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj4
	1l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0
	I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE
	52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXV
	WUAwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAK
	I48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwV
	WxMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_
	Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x
	0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8
	JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIx
	AIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5_DG7UUUUU=
	=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgYQCWszunZJDAADsP

When an MCDI command times out in sfc (EF10) or sfc/siena,
efx_reset_work() acquires rtnl_lock() and invokes efx_reset() /
efx_siena_reset() -> efx_mcdi_reset() / efx_siena_mcdi_reset() with
RESET_TYPE_MCDI_TIMEOUT, which calls blocking
pci_reset_function(efx->pci_dev) and waits on
device_lock(&efx->pci_dev->dev).

Concurrently, PCI driver unbind/removal (efx_pci_remove()), system
shutdown (efx_pci_shutdown() -> efx_pm_freeze()), PM freeze/poweroff,
and SR-IOV sysfs callbacks enter with device_lock(&efx->pci_dev->dev)
held and acquire rtnl_lock() (with efx_pci_remove_main() also cancelling
efx->reset_work via efx_flush_reset_workqueue()). Because sfc and the
split sfc/siena driver share the same MCDI timeout FLR architecture from
commit e283546c0465 ("sfc:On MCDI timeout, issue an FLR (and mark MCDI
to fail-fast)"), both variants invert rtnl_lock() against
device_lock(&efx->pci_dev->dev) and deadlock.

Simply failing inside efx_mcdi_reset() after efx_reset_down() has run
would leave the NIC permanently in STATE_DISABLED whenever
device_lock(&efx->pci_dev->dev) is transiently contended. Instead,
convert efx->reset_work to a delayed_work, acquire device_trylock() on
the upstream bridge (when a parent bus reset may be used)
and &efx->pci_dev->dev before rtnl_lock() on non-EF100
RESET_TYPE_MCDI_TIMEOUT resets (retrying after 10 ms while active if
contended), call pci_reset_function_locked() under the matching
pci_cfg_access_lock() scope in both sfc and sfc/siena, and flush
efx->reset_work in ef100_pci_remove() after ef100_remove_netdev().

A static concurrency/deadlock analysis tool flagged the rtnl_lock and
device_lock inversion between efx_reset_work() and PCI teardown, and we
manually reviewed drivers/net/ethernet/sfc/efx.c, efx_common.c, mcdi.c,
ef100.c, and drivers/net/ethernet/sfc/siena/efx.c, efx_common.c, and
mcdi.c. This issue has not been observed organically on physical
Solarflare NICs or production workloads; it was reproduced in a 5-vCPU
SMP QEMU VM (CONFIG_PROVE_LOCKING=y) using an out-of-tree kernel test
module that queues efx_reset_work() concurrently with efx_pci_remove()
under device_lock(&pdev->dev), blocking both tasks beyond the 4.5 s
watchdog and hung-task detector:

  Call Trace:
   __mutex_lock+0x559/0xd10
   pci_reset_function+0xc0/0x180
   efx_mcdi_reset+0x28/0x100
   efx_ef10_reset+0x14/0x50
   efx_reset+0x8d/0x1f0
   efx_reset_work+0x7c/0xb0

  Call Trace:
   __mutex_lock+0x559/0xd10
   rtnl_lock+0x12/0x20
   efx_pci_remove+0x26/0x1a0

Not tested on real Solarflare sfc or Siena hardware (and hardware
kselftests were not run without physical Solarflare NICs); tested with
W=1 and sparse (C=1) builds (with both CONFIG_SFC=y and
CONFIG_SFC_SIENA=y enabled), checkpatch.pl --strict, and 5-vCPU SMP QEMU
(CONFIG_PROVE_LOCKING=y) concurrency regression runs on emulated PCIe
devices exercising EF10 and Siena remove teardown, active-state EF100
removal with reset_work in flight and workqueue flush completion, and
directly measured rc=0 FLR retry completion after transient
bridge/device_lock() contention without deadlock or lockdep warnings.

Fixes: e283546c0465 ("sfc:On MCDI timeout, issue an FLR (and mark MCDI to fail-fast)")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/net/ethernet/sfc/ef100.c            |  1 +
 drivers/net/ethernet/sfc/efx_common.c       | 42 ++++++++++++++++++---
 drivers/net/ethernet/sfc/mcdi.c             | 13 ++++++-
 drivers/net/ethernet/sfc/net_driver.h       |  2 +-
 drivers/net/ethernet/sfc/siena/efx_common.c | 39 ++++++++++++++++---
 drivers/net/ethernet/sfc/siena/mcdi.c       | 13 ++++++-
 drivers/net/ethernet/sfc/siena/net_driver.h |  2 +-
 7 files changed, 98 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/sfc/ef100.c b/drivers/net/ethernet/sfc/ef100.c
index 0dd5364506d7..943624467a98 100644
--- a/drivers/net/ethernet/sfc/ef100.c
+++ b/drivers/net/ethernet/sfc/ef100.c
@@ -430,6 +430,7 @@ static void ef100_pci_remove(struct pci_dev *pci_dev)
 
 	probe_data = container_of(efx, struct efx_probe_data, efx);
 	ef100_remove_netdev(probe_data);
+	efx_flush_reset_workqueue(efx);
 #ifdef CONFIG_SFC_SRIOV
 	efx_fini_struct_tc(efx);
 #endif
diff --git a/drivers/net/ethernet/sfc/efx_common.c b/drivers/net/ethernet/sfc/efx_common.c
index 3afaec36642f..cf318d71fd6c 100644
--- a/drivers/net/ethernet/sfc/efx_common.c
+++ b/drivers/net/ethernet/sfc/efx_common.c
@@ -117,14 +117,16 @@ int efx_create_reset_workqueue(void)
 	return 0;
 }
 
+#define EFX_RESET_WORK_RETRY_DELAY msecs_to_jiffies(10)
+
 void efx_queue_reset_work(struct efx_nic *efx)
 {
-	queue_work(reset_workqueue, &efx->reset_work);
+	queue_delayed_work(reset_workqueue, &efx->reset_work, 0);
 }
 
 void efx_flush_reset_workqueue(struct efx_nic *efx)
 {
-	cancel_work_sync(&efx->reset_work);
+	cancel_delayed_work_sync(&efx->reset_work);
 }
 
 void efx_destroy_reset_workqueue(void)
@@ -854,9 +856,12 @@ int efx_reset(struct efx_nic *efx, enum reset_type method)
  */
 static void efx_reset_work(struct work_struct *data)
 {
-	struct efx_nic *efx = container_of(data, struct efx_nic, reset_work);
-	unsigned long pending;
+	struct efx_nic *efx = container_of(data, struct efx_nic,
+					   reset_work.work);
+	struct pci_dev *bridge = NULL;
 	enum reset_type method;
+	unsigned long pending;
+	bool need_dev_lock;
 
 	pending = READ_ONCE(efx->reset_pending);
 	method = fls(pending) - 1;
@@ -872,6 +877,27 @@ static void efx_reset_work(struct work_struct *data)
 	if (!pending)
 		return;
 
+	need_dev_lock = method == RESET_TYPE_MCDI_TIMEOUT &&
+			efx_nic_rev(efx) != EFX_REV_EF100;
+	if (need_dev_lock) {
+		bridge = (!(efx->pci_dev->dev_flags &
+			    PCI_DEV_FLAGS_NO_BUS_RESET) &&
+			  !efx->pci_dev->is_virtfn) ?
+			 pci_upstream_bridge(efx->pci_dev) : NULL;
+		if (bridge && !device_trylock(&bridge->dev))
+			goto retry_reset;
+		if (!device_trylock(&efx->pci_dev->dev)) {
+			if (bridge)
+				device_unlock(&bridge->dev);
+retry_reset:
+			if (efx_net_active(READ_ONCE(efx->state)))
+				mod_delayed_work(reset_workqueue,
+						 &efx->reset_work,
+						 EFX_RESET_WORK_RETRY_DELAY);
+			return;
+		}
+	}
+
 	rtnl_lock();
 
 	/* We checked the state in efx_schedule_reset() but it may
@@ -882,6 +908,12 @@ static void efx_reset_work(struct work_struct *data)
 		(void)efx_reset(efx, method);
 
 	rtnl_unlock();
+
+	if (need_dev_lock) {
+		device_unlock(&efx->pci_dev->dev);
+		if (bridge)
+			device_unlock(&bridge->dev);
+	}
 }
 
 void efx_schedule_reset(struct efx_nic *efx, enum reset_type type)
@@ -969,7 +1001,7 @@ int efx_init_struct(struct efx_nic *efx, struct pci_dev *pci_dev)
 #ifdef CONFIG_SFC_MTD
 	INIT_LIST_HEAD(&efx->mtd_list);
 #endif
-	INIT_WORK(&efx->reset_work, efx_reset_work);
+	INIT_DELAYED_WORK(&efx->reset_work, efx_reset_work);
 	INIT_DELAYED_WORK(&efx->monitor_work, efx_monitor);
 	efx_selftest_async_init(efx);
 	efx->pci_dev = pci_dev;
diff --git a/drivers/net/ethernet/sfc/mcdi.c b/drivers/net/ethernet/sfc/mcdi.c
index b806d3d90c42..de600a860e93 100644
--- a/drivers/net/ethernet/sfc/mcdi.c
+++ b/drivers/net/ethernet/sfc/mcdi.c
@@ -1905,11 +1905,22 @@ enum reset_type efx_mcdi_map_reset_reason(enum reset_type reason)
 
 int efx_mcdi_reset(struct efx_nic *efx, enum reset_type method)
 {
+	struct pci_dev *bridge;
 	int rc;
 
 	/* If MCDI is down, we can't handle_assertion */
 	if (method == RESET_TYPE_MCDI_TIMEOUT) {
-		rc = pci_reset_function(efx->pci_dev);
+		bridge = (!(efx->pci_dev->dev_flags &
+			    PCI_DEV_FLAGS_NO_BUS_RESET) &&
+			  !efx->pci_dev->is_virtfn) ?
+			 pci_upstream_bridge(efx->pci_dev) : NULL;
+		if (bridge)
+			pci_cfg_access_lock(bridge);
+		pci_cfg_access_lock(efx->pci_dev);
+		rc = pci_reset_function_locked(efx->pci_dev);
+		pci_cfg_access_unlock(efx->pci_dev);
+		if (bridge)
+			pci_cfg_access_unlock(bridge);
 		if (rc)
 			return rc;
 		/* Re-enable polled MCDI completion */
diff --git a/drivers/net/ethernet/sfc/net_driver.h b/drivers/net/ethernet/sfc/net_driver.h
index 71144bb4c6c8..1e3b94039569 100644
--- a/drivers/net/ethernet/sfc/net_driver.h
+++ b/drivers/net/ethernet/sfc/net_driver.h
@@ -1019,7 +1019,7 @@ struct efx_nic {
 	bool eeh_disabled_legacy_irq;
 	struct workqueue_struct *workqueue;
 	char workqueue_name[16];
-	struct work_struct reset_work;
+	struct delayed_work reset_work;
 	resource_size_t membase_phys;
 	void __iomem *membase;
 
diff --git a/drivers/net/ethernet/sfc/siena/efx_common.c b/drivers/net/ethernet/sfc/siena/efx_common.c
index f91e5f8c0b35..bcb5c10a61f7 100644
--- a/drivers/net/ethernet/sfc/siena/efx_common.c
+++ b/drivers/net/ethernet/sfc/siena/efx_common.c
@@ -121,14 +121,16 @@ int efx_siena_create_reset_workqueue(void)
 	return 0;
 }
 
+#define EFX_RESET_WORK_RETRY_DELAY msecs_to_jiffies(10)
+
 void efx_siena_queue_reset_work(struct efx_nic *efx)
 {
-	queue_work(reset_workqueue, &efx->reset_work);
+	queue_delayed_work(reset_workqueue, &efx->reset_work, 0);
 }
 
 void efx_siena_flush_reset_workqueue(struct efx_nic *efx)
 {
-	cancel_work_sync(&efx->reset_work);
+	cancel_delayed_work_sync(&efx->reset_work);
 }
 
 void efx_siena_destroy_reset_workqueue(void)
@@ -878,9 +880,11 @@ int efx_siena_reset(struct efx_nic *efx, enum reset_type method)
  */
 static void efx_reset_work(struct work_struct *data)
 {
-	struct efx_nic *efx = container_of(data, struct efx_nic, reset_work);
-	unsigned long pending;
+	struct efx_nic *efx = container_of(data, struct efx_nic,
+					   reset_work.work);
+	struct pci_dev *bridge = NULL;
 	enum reset_type method;
+	unsigned long pending;
 
 	pending = READ_ONCE(efx->reset_pending);
 	method = fls(pending) - 1;
@@ -896,6 +900,25 @@ static void efx_reset_work(struct work_struct *data)
 	if (!pending)
 		return;
 
+	if (method == RESET_TYPE_MCDI_TIMEOUT) {
+		bridge = (!(efx->pci_dev->dev_flags &
+			    PCI_DEV_FLAGS_NO_BUS_RESET) &&
+			  !efx->pci_dev->is_virtfn) ?
+			 pci_upstream_bridge(efx->pci_dev) : NULL;
+		if (bridge && !device_trylock(&bridge->dev))
+			goto retry_reset;
+		if (!device_trylock(&efx->pci_dev->dev)) {
+			if (bridge)
+				device_unlock(&bridge->dev);
+retry_reset:
+			if (READ_ONCE(efx->state) == STATE_READY)
+				mod_delayed_work(reset_workqueue,
+						 &efx->reset_work,
+						 EFX_RESET_WORK_RETRY_DELAY);
+			return;
+		}
+	}
+
 	rtnl_lock();
 
 	/* We checked the state in efx_siena_schedule_reset() but it may
@@ -906,6 +929,12 @@ static void efx_reset_work(struct work_struct *data)
 		(void)efx_siena_reset(efx, method);
 
 	rtnl_unlock();
+
+	if (method == RESET_TYPE_MCDI_TIMEOUT) {
+		device_unlock(&efx->pci_dev->dev);
+		if (bridge)
+			device_unlock(&bridge->dev);
+	}
 }
 
 void efx_siena_schedule_reset(struct efx_nic *efx, enum reset_type type)
@@ -995,7 +1024,7 @@ int efx_siena_init_struct(struct efx_nic *efx,
 #ifdef CONFIG_SFC_SIENA_MTD
 	INIT_LIST_HEAD(&efx->mtd_list);
 #endif
-	INIT_WORK(&efx->reset_work, efx_reset_work);
+	INIT_DELAYED_WORK(&efx->reset_work, efx_reset_work);
 	INIT_DELAYED_WORK(&efx->monitor_work, efx_monitor);
 	efx_siena_selftest_async_init(efx);
 	efx->pci_dev = pci_dev;
diff --git a/drivers/net/ethernet/sfc/siena/mcdi.c b/drivers/net/ethernet/sfc/siena/mcdi.c
index 048c1e6017c0..a963a2b1572a 100644
--- a/drivers/net/ethernet/sfc/siena/mcdi.c
+++ b/drivers/net/ethernet/sfc/siena/mcdi.c
@@ -1865,11 +1865,22 @@ enum reset_type efx_siena_mcdi_map_reset_reason(enum reset_type reason)
 
 int efx_siena_mcdi_reset(struct efx_nic *efx, enum reset_type method)
 {
+	struct pci_dev *bridge;
 	int rc;
 
 	/* If MCDI is down, we can't handle_assertion */
 	if (method == RESET_TYPE_MCDI_TIMEOUT) {
-		rc = pci_reset_function(efx->pci_dev);
+		bridge = (!(efx->pci_dev->dev_flags &
+			    PCI_DEV_FLAGS_NO_BUS_RESET) &&
+			  !efx->pci_dev->is_virtfn) ?
+			 pci_upstream_bridge(efx->pci_dev) : NULL;
+		if (bridge)
+			pci_cfg_access_lock(bridge);
+		pci_cfg_access_lock(efx->pci_dev);
+		rc = pci_reset_function_locked(efx->pci_dev);
+		pci_cfg_access_unlock(efx->pci_dev);
+		if (bridge)
+			pci_cfg_access_unlock(bridge);
 		if (rc)
 			return rc;
 		/* Re-enable polled MCDI completion */
diff --git a/drivers/net/ethernet/sfc/siena/net_driver.h b/drivers/net/ethernet/sfc/siena/net_driver.h
index 4cf556782133..d796dcebd51d 100644
--- a/drivers/net/ethernet/sfc/siena/net_driver.h
+++ b/drivers/net/ethernet/sfc/siena/net_driver.h
@@ -947,7 +947,7 @@ struct efx_nic {
 	bool eeh_disabled_legacy_irq;
 	struct workqueue_struct *workqueue;
 	char workqueue_name[16];
-	struct work_struct reset_work;
+	struct delayed_work reset_work;
 	resource_size_t membase_phys;
 	void __iomem *membase;
 
-- 
2.25.1

