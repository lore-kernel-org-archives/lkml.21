Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579988;
	b=KDnf0zNmvwhUBD8UQBuJJgYjVeOsL+E5Y0oSDmJSGK4qaKc7A0NzpNny6Hr1pebmpHJl
	 2jRLHNzIcsi5sQ4P93no60ECcZKJdS+fRd3nVS8dLRS6vBwRAOsmBw7/oJAPVqE6usAjm
	 59zIs4rqnHPq1s6Qn2Kwg6z0KZX4n3MvV/0TooDgtrYgph1rebFvUAb+zzfWZJ30ewbVE
	 7eJBA/FACXhepBk9fpXlegumix8Ijm+B5ZsFx5WDpKLaIc/vJuxcq4f+B7f9DwgRtNk56
	 hpMqp6VrBwh4ErEBjmwIrY7G6kFiluBTTqnKBtOES5f2bG/tdqP0GAbW2jgogEjBxpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579988;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kv4el3RDdxgY4DsJia3OWp8k1i9aUnmI7UMicaD8Zbs=;
	b=Rz/dtD8xdg2XzkmZp7xc3j+B+HTGRFTk2cfx97EpNjgmo59v/Yh3ODsUVYQfYBNsI08y
	 1nOYdUCjalllNZKEJNvphl/6sfoWMKX6y1acsnaa99/bdhDfQO+Z4DaxnYPCjlLvIuMEs
	 eSpYnrnh3lkU6VLecLDzOkOPg8pIAbeBWzBIiFBAD4UPIRa8tgxcesPs4m7HV+T0BtDrN
	 6jktrpMwt3cS7eAVs8fj2afIxgRlrmPIPXcvI1xvVXfxMonNA6QtbXFT0GX/179sv+joc
	 cogZE+3HV2oJ8lGht7E7Y8pVLgGzU1S89od53WmSZPEkbFJTiAPh6FSk8tQS+Mv5xFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b="i5U/zEh0";
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A06C4606A693;
	Tue, 29 Dec 2026 21:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06C4606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=i5U/zEh0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=kv4el
	3RDdxgY4DsJia3OWp8k1i9aUnmI7UMicaD8Zbs=; b=i5U/zEh0hVpQRTXPc7sl2
	X+JZusn1H1J3oQvNm3s6ww5V5rT0+O5U7sFiVve92qOJSC1cDp+9FP/kdpy9DFaz
	D6hYLMxwpRmbtH2gCNvybZOPbYJx3beI47qoiDQKTyme/lYKd9pWbs/DcGWuo7Xl
	lLb7ODNp0olTd5DErdFXHk=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQDnb7sJJzRr_2dYAA--.5692S2;
	Wed, 30 Dec 2026 05:32:57 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Arthur Kiyanovski <akiyano@amazon.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: ena-linux-upstream-maintainers@amazon.com,
	David Arinzon <darinzon@amazon.com>,
	Frank Liang <xiliang@redhat.com>,
	Jiri Pirko <jiri@resnulli.us>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: ena: fix devl_lock deadlocks with PHC devlink param updates
Date: Wed, 30 Dec 2026 05:32:55 +0800
Message-ID: <20261229213255.9878-1-wang-p23@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yAQGZQDnb7sJJzRr_2dYAA--.5692S2
X-Coremail-Antispam: 1UD129KBjvJXoWxtFyUCrWxXF4DGF45Zw1UKFg_yoWfGr47pF
	ZrWa45try7Xr4qvr1kXw4rAFy3Wa18K3y8K343Kw1Fgas5Jr1vqFWkGFyaga1YyFZ5W3WI
	qr1UCw17ur43KFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
	15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6F
	4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUysaBUUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgYQCWszunZJDAACsO

Commit 8da901ffe497 ("net/ena: fix missing lock when update devlink
params") added devl_lock(devlink) around devl_param_driverinit_value_set()
in ena_devlink_disable_phc_param(). Because ena_phc_init() invokes
ena_devlink_disable_phc_param() whenever PHC is unsupported, disabled by
default, or fails initialization, calling ena_device_init() from
ena_restore_device() introduces two deadlocks:

1. Deterministic single-thread self-deadlock on devl_lock(devlink):
   devlink core holds devl_lock(devlink) across ena_devlink_reload_up(),
   which calls ena_restore_device() -> ena_device_init() ->
   ena_phc_init() -> ena_devlink_disable_phc_param() ->
   devl_lock(devlink).
2. AB-BA deadlock between devl_lock(devlink) and rtnl_lock:
   ena_devlink_reload_down() and ena_devlink_reload_up() acquire
   rtnl_lock() under devl_lock(devlink), whereas ena_fw_reset_device(),
   ena_close(), ena_update_queue_params(), and ena_resume() call
   ena_restore_device() under rtnl_lock() and then acquire
   devl_lock(devlink) in ena_devlink_disable_phc_param(). Those
   non-reload paths also called devl_param_driverinit_value_get()
   without devl_lock(devlink) held.

Since enable_phc is a DEVLINK_PARAM_CMODE_DRIVERINIT parameter whose
initial value is configured in ena_devlink_configure_params() during
probe and only staged/applied on devlink reload, move
ena_devlink_params_get() and ena_devlink_disable_phc_param() into
ena_devlink_reload_up() where devl_lock(devlink) is already held and
assert the lock with devl_assert_locked(). Only reset the driverinit
parameter to false when restoration succeeds (!err) with PHC disabled,
and if a concurrent reset already brought the device back up before
reload_up() acquired rtnl_lock() with a different enable_phc setting,
tear down and restore the device so the new driverinit parameter takes
effect safely after hardware reset. Non-reload resets reuse the runtime
adapter->phc_info->enabled flag under rtnl_lock().

A static concurrency/deadlock analysis tool flagged the devl_lock and
rtnl_lock deadlocks around ena_devlink_disable_phc_param(), and we
manually reviewed drivers/net/ethernet/amazon/ena/ena_devlink.c,
drivers/net/ethernet/amazon/ena/ena_netdev.c, and
drivers/net/ethernet/amazon/ena/ena_phc.c. This issue has not been
observed organically on EC2 ENA instances or production workloads; it
was reproduced in a 5-vCPU SMP QEMU VM (CONFIG_PROVE_LOCKING=y) using an
out-of-tree kernel test module that runs ena_devlink_reload_down()
under devl_lock() concurrently with ena_phc_init() under rtnl_lock(),
triggering a lockdep circular locking dependency warning and blocking
both tasks:

  Possible unsafe locking scenario:

        CPU0                    CPU1
        ----                    ----
   lock(rtnl_mutex);
                                lock(&devlink->lock_key);
                                lock(rtnl_mutex);
   lock(&devlink->lock_key);

Not tested on real Amazon ENA hardware (and hardware kselftests were not
run without an EC2 ENA device); tested with W=1 and sparse (C=1) builds,
checkpatch.pl --strict, and 5-vCPU SMP QEMU (CONFIG_PROVE_LOCKING=y)
regression runs via an emulated admin-queue test module verifying
reload_down concurrency with ena_phc_init(), matching-param reload_up
skip, successful reload_up teardown and restoration (err=0) on an
already-running device state (emulating a completed concurrent reset)
after a staged enable_phc change, driverinit enable_phc writeback to
false on successful restore without PHC support, and staged-true
preservation on early restore failure without deadlock or lockdep
warnings.

Fixes: 8da901ffe497 ("net/ena: fix missing lock when update devlink params")
Fixes: 816b52624cf6 ("net: ena: Control PHC enable through devlink")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/net/ethernet/amazon/ena/ena_devlink.c | 21 +++++++++++++++----
 drivers/net/ethernet/amazon/ena/ena_devlink.h |  2 --
 drivers/net/ethernet/amazon/ena/ena_netdev.c  |  2 --
 drivers/net/ethernet/amazon/ena/ena_phc.c     |  2 --
 4 files changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/amazon/ena/ena_devlink.c b/drivers/net/ethernet/amazon/ena/ena_devlink.c
index 5ea9fef149aa..c7b9f3133c11 100644
--- a/drivers/net/ethernet/amazon/ena/ena_devlink.c
+++ b/drivers/net/ethernet/amazon/ena/ena_devlink.c
@@ -32,12 +32,13 @@ static const struct devlink_param ena_devlink_params[] = {
 			      ena_devlink_enable_phc_validate),
 };
 
-void ena_devlink_params_get(struct devlink *devlink)
+static void ena_devlink_params_get(struct devlink *devlink)
 {
 	struct ena_adapter *adapter = ENA_DEVLINK_PRIV(devlink);
 	union devlink_param_value val;
 	int err;
 
+	devl_assert_locked(devlink);
 	err = devl_param_driverinit_value_get(devlink,
 					      DEVLINK_PARAM_GENERIC_ID_ENABLE_PHC,
 					      &val);
@@ -49,16 +50,15 @@ void ena_devlink_params_get(struct devlink *devlink)
 	ena_phc_enable(adapter, val.vbool);
 }
 
-void ena_devlink_disable_phc_param(struct devlink *devlink)
+static void ena_devlink_disable_phc_param(struct devlink *devlink)
 {
 	union devlink_param_value value;
 
-	devl_lock(devlink);
+	devl_assert_locked(devlink);
 	value.vbool = false;
 	devl_param_driverinit_value_set(devlink,
 					DEVLINK_PARAM_GENERIC_ID_ENABLE_PHC,
 					&value);
-	devl_unlock(devlink);
 }
 
 static void ena_devlink_port_register(struct devlink *devlink)
@@ -108,16 +108,29 @@ static int ena_devlink_reload_up(struct devlink *devlink,
 				 struct netlink_ext_ack *extack)
 {
 	struct ena_adapter *adapter = ENA_DEVLINK_PRIV(devlink);
+	bool old_enabled;
 	int err = 0;
 
 	rtnl_lock();
+	old_enabled = ena_phc_is_enabled(adapter);
+	ena_devlink_params_get(devlink);
+
 	/* Check that no other routine initialized the device (e.g.
 	 * ena_fw_reset_device()). Also we're under devlink_mutex here,
 	 * so devlink isn't freed under our feet.
 	 */
+	if (test_bit(ENA_FLAG_DEVICE_RUNNING, &adapter->flags) &&
+	    ena_phc_is_enabled(adapter) != old_enabled) {
+		clear_bit(ENA_FLAG_TRIGGER_RESET, &adapter->flags);
+		ena_destroy_device(adapter, false);
+	}
+
 	if (!test_bit(ENA_FLAG_DEVICE_RUNNING, &adapter->flags))
 		err = ena_restore_device(adapter);
 
+	if (!err && !ena_phc_is_enabled(adapter))
+		ena_devlink_disable_phc_param(devlink);
+
 	rtnl_unlock();
 
 	ena_devlink_port_register(devlink);
diff --git a/drivers/net/ethernet/amazon/ena/ena_devlink.h b/drivers/net/ethernet/amazon/ena/ena_devlink.h
index 7a19ce4830d9..cb1a5f21a72e 100644
--- a/drivers/net/ethernet/amazon/ena/ena_devlink.h
+++ b/drivers/net/ethernet/amazon/ena/ena_devlink.h
@@ -15,7 +15,5 @@ struct devlink *ena_devlink_alloc(struct ena_adapter *adapter);
 void ena_devlink_free(struct devlink *devlink);
 void ena_devlink_register(struct devlink *devlink, struct device *dev);
 void ena_devlink_unregister(struct devlink *devlink);
-void ena_devlink_params_get(struct devlink *devlink);
-void ena_devlink_disable_phc_param(struct devlink *devlink);
 
 #endif /* DEVLINK_H */
diff --git a/drivers/net/ethernet/amazon/ena/ena_netdev.c b/drivers/net/ethernet/amazon/ena/ena_netdev.c
index 5ef9c0967bb4..e71db7ac2303 100644
--- a/drivers/net/ethernet/amazon/ena/ena_netdev.c
+++ b/drivers/net/ethernet/amazon/ena/ena_netdev.c
@@ -3155,8 +3155,6 @@ static int ena_device_init(struct ena_adapter *adapter, struct pci_dev *pdev,
 		goto err_mmio_read_less;
 	}
 
-	ena_devlink_params_get(adapter->devlink);
-
 	/* ENA admin level init */
 	rc = ena_com_admin_init(ena_dev, &aenq_handlers);
 	if (rc) {
diff --git a/drivers/net/ethernet/amazon/ena/ena_phc.c b/drivers/net/ethernet/amazon/ena/ena_phc.c
index c2a3ff1ef645..c8520048fd44 100644
--- a/drivers/net/ethernet/amazon/ena/ena_phc.c
+++ b/drivers/net/ethernet/amazon/ena/ena_phc.c
@@ -6,7 +6,6 @@
 #include <linux/pci.h>
 #include "ena_netdev.h"
 #include "ena_phc.h"
-#include "ena_devlink.h"
 
 static int ena_phc_adjtime(struct ptp_clock_info *clock_info, s64 delta)
 {
@@ -217,7 +216,6 @@ int ena_phc_init(struct ena_adapter *adapter)
 	ena_com_phc_destroy(ena_dev);
 err_ena_com_phc_init:
 	ena_phc_enable(adapter, false);
-	ena_devlink_disable_phc_param(adapter->devlink);
 	return rc;
 }
 
-- 
2.25.1

