Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580029;
	b=e1sZKsuMsTL3Lcc3nSXpxiWkn2TAFsMgDwKDLIN9urPhFXT3wPT8k3u2MfaRFB44CAYd
	 Smzv3iYK78ppc1o4ngn5Iveugrx1io/UdhGscShPeOn7bDGQdpXBhuuCUbBg8Jrax53xK
	 MZCfEklTnezIgicZNZzu2jDHTREKkEeWngpUSKUHnRMw6S7/6zz/7HLP2F8GsogCicZQZ
	 WfvmfIdLzDTpl5tjkj029rxfKiXd5pFdcHJ6ioIRLV05/JwVvJ1b109HzT3HA1wPZd5KE
	 2JJ0CaeKQfgjtT8OuNnomLV+/FZeRTwhEWr8pGDXFmCdZLRHob4u4ISCe9Ynr2q9L/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580029;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cmh3KnlG5oF5PodubxDBcW82e49hrs2ydTNb0ev3Wqk=;
	b=EVaLuQ+86scveGwGUoRYDIWJ14jGghGNfTB6gkAcIzFNKVmKUR9ESThwvdjoD6GF84VO
	 DjPs5JHokbBOwKLQ6KSBobMoCLURLSNKbLxa8uUp/M9cdx/bI0wON8ieuTAWoZtesw4y8
	 Vkhx5Lblw1CyVJ+aX7Y9NXYw4q+PgtJtvIzwctJCX04lfAT5DZ6tgosHL2SRo6+LG9yiR
	 SETEXqggEOhC0lA70A37XbI5of3ecYHT9DBUN7jAZvoClU+jUBtmwz4w8Iyc+UddN3rgC
	 kxZdtoqt70g/A6208GRsbDSDxHYgNZHepQHkUpsXRCBTLVHAU1r/cmotprhwysiOg3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bdmb9OHa;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54260606A31F;
	Tue, 29 Dec 2026 21:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54260606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bdmb9OHa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=cmh3K
	nlG5oF5PodubxDBcW82e49hrs2ydTNb0ev3Wqk=; b=bdmb9OHa9U+peKeq018SC
	9y4CoKwaOjS7R9Q80uwvOaY/aPQzjWMuJDMvcj0cYCfQoK23DDAMCTqfiBq3QgnK
	bm3nGuXOgYFdRLrAl3gBITa/Twp8gDsFkmTXaS71W3qswTBUbfHmlcPyBTRY90FS
	oGRllLVTi8hbfnRVF6I6J4=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQBXJTk1JzRru@1IAA--.40431S2;
	Wed, 30 Dec 2026 05:33:42 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Ido Schimmel <idosch@nvidia.com>,
	Petr Machata <petrm@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Jiri Pirko <jiri@resnulli.us>,
	Moshe Shemesh <moshe@nvidia.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] mlxsw: avoid devl_lock deadlock with port mapping and health works
Date: Wed, 30 Dec 2026 05:33:39 +0800
Message-ID: <20261229213339.9986-1-wang-p23@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQBXJTk1JzRru@1IAA--.40431S2
X-Coremail-Antispam: 1UD129KBjvAXoWfWry3Ww4xZryUKr1Dtw18Krg_yoW8Zw1UAo
	WfXrsxXw4Fyr48J34kAFySgFW3Zw4DCr93JFy5u345Z3ZrJr1UG3WxAFW5Ja4xXr18Jw1x
	Ca1kXayrtF1ftF17n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYR7k0a2IF6w4kM7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj4
	1l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0
	I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjc
	xK6I8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY
	6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF
	0_Jw1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0E
	wIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14
	v_CwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v2
	6r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2
	Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_
	Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8Jw
	CI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUyZmRDUUU
	U
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgAQCWszunZNNQAAs3

mlxsw_core_bus_device_unregister() and the error rollback path of
__mlxsw_core_bus_device_register() hold devl_lock(devlink) while
synchronously waiting on work items executing on the ordered workqueue
mlxsw_owq:

- mlxsw_sp_ports_remove() and mlxsw_sp_ports_create()'s error rollback
  call __mlxsw_sp_port_mapping_events_cancel(), which synchronously
  cancels the port mapping work while mlxsw_sp_port_mapping_events_work()
  blocks unconditionally on devl_lock(devlink).
- mlxsw_sp_router_fini(), mlxsw_env_fini(), mlxsw_core_health_fini(), and
  mlxsw_linecards_fini() call mlxsw_core_flush_owq(), while
  mlxsw_core_health_event_work() runs on mlxsw_owq and calls
  devlink_health_report(), which acquires devl_lock(devlink) for
  auto_dump.

Fix both lock inversion paths within mlxsw:

1. Convert mlxsw_sp_port_mapping_events to a delayed_work running on
   mlxsw_owq via mlxsw_core_schedule_owq_dw(), preserving non-reentrant
   FIFO ordering within the port-mapping queue (including port_mapping[]
   updates outside devl_lock). Use devl_trylock(devlink) and reschedule
   unprocessed events after a 10 ms backoff when devl_lock(devlink) is
   contended while !stopping, avoiding mlxsw_owq starvation and
   flush_workqueue() livelocks, and mark stopping before
   cancel_delayed_work_sync() on teardown.
2. Move firmware fatal health reporting onto a single per-device
   work_struct on mlxsw_wq draining a FIFO event list, so
   mlxsw_core_flush_owq() under devl_lock(devlink) never waits on
   devlink_health_report() while FIFO order is preserved among health
   events. Start dispatching health.work once initial registration
   succeeds before devl_unlock(devlink), purge undispatched events when
   the MFDE trap is unregistered on init rollback, reload_down, or final
   removal, preserve the fw_fatal reporter (including its cumulative
   state and any cached dump, matching devlink reload conventions)
   across devlink reload while rejecting .test() with -EBUSY when
   stopped, and drain health.work via mlxsw_core_health_stop() before
   acquiring devl_lock(devlink) on final device unregister.

A static concurrency/deadlock analysis tool flagged both the MFDE health
flush and PMLP port-mapping cancellation deadlocks with devl_lock, and
we manually reviewed drivers/net/ethernet/mellanox/mlxsw/core.c and
drivers/net/ethernet/mellanox/mlxsw/spectrum.c. Neither issue has been
observed organically on physical Mellanox Spectrum switch hardware or
production workloads; the MFDE health-work and mlxsw_core_flush_owq()
deadlock under devl_lock() was reproduced in a 5-vCPU SMP QEMU VM
(CONFIG_PROVE_LOCKING=y) via an out-of-tree kernel test module,
triggering a lockdep circular locking dependency warning and hanging
both tasks:

  -> #2 (&devlink->lock_key){+.+.}-{4:4}:
         devl_lock+0x12/0x20
         devlink_health_report+0x138/0x2f0
         mlxsw_core_health_event_work+0x27/0x40

  -> #1 ((work_completion)(&event->work)){+.+.}-{0:0}:
         process_scheduled_works+0x355/0x730

  -> #0 ((wq_completion)mlxsw_core_ordered){+.+.}-{0:0}:
         __flush_workqueue+0xd1/0x480
         mlxsw_core_flush_owq+0x10/0x20

Not tested on real Mellanox Spectrum switch hardware (and mlxsw
kselftests or full ASIC Spectrum reload were not run without physical
Spectrum hardware); tested with W=1 and sparse (C=1) builds,
checkpatch.pl --strict, and 5-vCPU SMP QEMU (CONFIG_PROVE_LOCKING=y)
concurrency regression runs separately verifying ordered FIFO
consumption of queued MFDE health events and PMLP port-mapping event
dispatch after transient devl_lock() contention clears, health
fini/init(..., true) reporter and cached-dump retention across reinit,
simulated port-event cancellation and post-stop rejection (.test()
returning -EBUSY), and real mlxsw_core_bus_device_unregister() teardown
(including mlxsw_core_health_stop() and reload_fail_deinit reporter
destruction) after an injected devlink_reload() failure without deadlock
or lockdep warnings.

Fixes: 72a4c8c94efa ("mlxsw: convert driver to use unlocked devlink API during init/fini")
Fixes: b0ec003e9a90 ("mlxsw: spectrum: Introduce port mapping change event processing")
Fixes: c90005b5f75c ("devlink: Hold the instance lock in health callbacks")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/net/ethernet/mellanox/mlxsw/core.c    | 154 +++++++++++++++---
 drivers/net/ethernet/mellanox/mlxsw/core.h    |   2 +
 .../net/ethernet/mellanox/mlxsw/spectrum.c    |  50 +++++-
 .../net/ethernet/mellanox/mlxsw/spectrum.h    |   5 +-
 4 files changed, 175 insertions(+), 36 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/core.c b/drivers/net/ethernet/mellanox/mlxsw/core.c
index 42e9689d7f35..5c3f91c09790 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/core.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/core.c
@@ -94,6 +94,11 @@ struct mlxsw_core {
 	bool fw_flash_in_progress;
 	struct {
 		struct devlink_health_reporter *fw_fatal;
+		struct list_head queue;
+		spinlock_t lock; /* protects queue, started, and stopping */
+		struct work_struct work;
+		bool started;
+		bool stopping;
 	} health;
 	struct mlxsw_env *env;
 	unsigned long driver_priv[];
@@ -1770,9 +1775,8 @@ static void mlxsw_core_params_unregister(struct mlxsw_core *mlxsw_core)
 }
 
 struct mlxsw_core_health_event {
-	struct mlxsw_core *mlxsw_core;
+	struct list_head list;
 	char mfde_pl[MLXSW_REG_MFDE_LEN];
-	struct work_struct work;
 };
 
 static void mlxsw_core_health_event_work(struct work_struct *work)
@@ -1780,11 +1784,26 @@ static void mlxsw_core_health_event_work(struct work_struct *work)
 	struct mlxsw_core_health_event *event;
 	struct mlxsw_core *mlxsw_core;
 
-	event = container_of(work, struct mlxsw_core_health_event, work);
-	mlxsw_core = event->mlxsw_core;
-	devlink_health_report(mlxsw_core->health.fw_fatal, "FW fatal event occurred",
-			      event->mfde_pl);
-	kfree(event);
+	mlxsw_core = container_of(work, struct mlxsw_core, health.work);
+
+	for (;;) {
+		spin_lock_bh(&mlxsw_core->health.lock);
+		if (mlxsw_core->health.stopping ||
+		    !mlxsw_core->health.started ||
+		    list_empty(&mlxsw_core->health.queue)) {
+			spin_unlock_bh(&mlxsw_core->health.lock);
+			return;
+		}
+		event = list_first_entry(&mlxsw_core->health.queue,
+					 struct mlxsw_core_health_event, list);
+		list_del(&event->list);
+		spin_unlock_bh(&mlxsw_core->health.lock);
+
+		devlink_health_report(mlxsw_core->health.fw_fatal,
+				      "FW fatal event occurred",
+				      event->mfde_pl);
+		kfree(event);
+	}
 }
 
 static void mlxsw_core_health_listener_func(const struct mlxsw_reg_info *reg,
@@ -1796,10 +1815,17 @@ static void mlxsw_core_health_listener_func(const struct mlxsw_reg_info *reg,
 	event = kmalloc_obj(*event, GFP_ATOMIC);
 	if (!event)
 		return;
-	event->mlxsw_core = mlxsw_core;
 	memcpy(event->mfde_pl, mfde_pl, sizeof(event->mfde_pl));
-	INIT_WORK(&event->work, mlxsw_core_health_event_work);
-	mlxsw_core_schedule_work(&event->work);
+	spin_lock_bh(&mlxsw_core->health.lock);
+	if (mlxsw_core->health.stopping) {
+		spin_unlock_bh(&mlxsw_core->health.lock);
+		kfree(event);
+		return;
+	}
+	list_add_tail(&event->list, &mlxsw_core->health.queue);
+	if (mlxsw_core->health.started)
+		queue_work(mlxsw_wq, &mlxsw_core->health.work);
+	spin_unlock_bh(&mlxsw_core->health.lock);
 }
 
 static const struct mlxsw_listener mlxsw_core_health_listener =
@@ -2004,6 +2030,9 @@ mlxsw_core_health_fw_fatal_test(struct devlink_health_reporter *reporter,
 	char mfgd_pl[MLXSW_REG_MFGD_LEN] = {0};
 	int err;
 
+	if (READ_ONCE(mlxsw_core->health.stopping))
+		return -EBUSY;
+
 	/* Read the register first to make sure no other bits are changed. */
 	err = mlxsw_reg_query(mlxsw_core, MLXSW_REG(mfgd), mfgd_pl);
 	if (err)
@@ -2033,7 +2062,43 @@ static int mlxsw_core_health_fw_fatal_config(struct mlxsw_core *mlxsw_core,
 	return mlxsw_reg_write(mlxsw_core, MLXSW_REG(mfgd), mfgd_pl);
 }
 
-static int mlxsw_core_health_init(struct mlxsw_core *mlxsw_core)
+static void mlxsw_core_health_queue_purge(struct mlxsw_core *mlxsw_core)
+{
+	struct mlxsw_core_health_event *event, *next_event;
+
+	spin_lock_bh(&mlxsw_core->health.lock);
+	WRITE_ONCE(mlxsw_core->health.stopping, true);
+	list_for_each_entry_safe(event, next_event, &mlxsw_core->health.queue,
+				 list) {
+		list_del(&event->list);
+		kfree(event);
+	}
+	spin_unlock_bh(&mlxsw_core->health.lock);
+}
+
+static void mlxsw_core_health_start(struct mlxsw_core *mlxsw_core)
+{
+	if (!mlxsw_core->health.fw_fatal)
+		return;
+
+	spin_lock_bh(&mlxsw_core->health.lock);
+	mlxsw_core->health.started = true;
+	if (!mlxsw_core->health.stopping &&
+	    !list_empty(&mlxsw_core->health.queue))
+		queue_work(mlxsw_wq, &mlxsw_core->health.work);
+	spin_unlock_bh(&mlxsw_core->health.lock);
+}
+
+static void mlxsw_core_health_stop(struct mlxsw_core *mlxsw_core)
+{
+	if (!mlxsw_core->health.fw_fatal)
+		return;
+
+	mlxsw_core_health_queue_purge(mlxsw_core);
+	cancel_work_sync(&mlxsw_core->health.work);
+}
+
+static int mlxsw_core_health_init(struct mlxsw_core *mlxsw_core, bool reload)
 {
 	struct devlink *devlink = priv_to_devlink(mlxsw_core);
 	struct devlink_health_reporter *fw_fatal;
@@ -2042,13 +2107,25 @@ static int mlxsw_core_health_init(struct mlxsw_core *mlxsw_core)
 	if (!(mlxsw_core->bus->features & MLXSW_BUS_F_TXRX))
 		return 0;
 
-	fw_fatal = devl_health_reporter_create(devlink, &mlxsw_core_health_fw_fatal_ops,
-					       mlxsw_core);
-	if (IS_ERR(fw_fatal)) {
-		dev_err(mlxsw_core->bus_info->dev, "Failed to create fw fatal reporter");
-		return PTR_ERR(fw_fatal);
+	if (!reload) {
+		fw_fatal = devl_health_reporter_create(devlink,
+						       &mlxsw_core_health_fw_fatal_ops,
+						       mlxsw_core);
+		if (IS_ERR(fw_fatal)) {
+			dev_err(mlxsw_core->bus_info->dev, "Failed to create fw fatal reporter");
+			return PTR_ERR(fw_fatal);
+		}
+		mlxsw_core->health.fw_fatal = fw_fatal;
+		INIT_LIST_HEAD(&mlxsw_core->health.queue);
+		spin_lock_init(&mlxsw_core->health.lock);
+		INIT_WORK(&mlxsw_core->health.work,
+			  mlxsw_core_health_event_work);
 	}
-	mlxsw_core->health.fw_fatal = fw_fatal;
+
+	spin_lock_bh(&mlxsw_core->health.lock);
+	mlxsw_core->health.started = reload;
+	WRITE_ONCE(mlxsw_core->health.stopping, false);
+	spin_unlock_bh(&mlxsw_core->health.lock);
 
 	err = mlxsw_core_trap_register(mlxsw_core, &mlxsw_core_health_listener, mlxsw_core);
 	if (err)
@@ -2063,20 +2140,26 @@ static int mlxsw_core_health_init(struct mlxsw_core *mlxsw_core)
 err_fw_fatal_config:
 	mlxsw_core_trap_unregister(mlxsw_core, &mlxsw_core_health_listener, mlxsw_core);
 err_trap_register:
-	devl_health_reporter_destroy(mlxsw_core->health.fw_fatal);
+	mlxsw_core_health_queue_purge(mlxsw_core);
+	if (!reload) {
+		devl_health_reporter_destroy(mlxsw_core->health.fw_fatal);
+		mlxsw_core->health.fw_fatal = NULL;
+	}
 	return err;
 }
 
-static void mlxsw_core_health_fini(struct mlxsw_core *mlxsw_core)
+static void mlxsw_core_health_fini(struct mlxsw_core *mlxsw_core, bool reload)
 {
 	if (!(mlxsw_core->bus->features & MLXSW_BUS_F_TXRX))
 		return;
 
 	mlxsw_core_health_fw_fatal_config(mlxsw_core, false);
 	mlxsw_core_trap_unregister(mlxsw_core, &mlxsw_core_health_listener, mlxsw_core);
-	/* Make sure there is no more event work scheduled */
-	mlxsw_core_flush_owq();
-	devl_health_reporter_destroy(mlxsw_core->health.fw_fatal);
+	mlxsw_core_health_queue_purge(mlxsw_core);
+	if (!reload) {
+		devl_health_reporter_destroy(mlxsw_core->health.fw_fatal);
+		mlxsw_core->health.fw_fatal = NULL;
+	}
 }
 
 static void mlxsw_core_irq_event_handler_init(struct mlxsw_core *mlxsw_core)
@@ -2179,7 +2262,7 @@ __mlxsw_core_bus_device_register(const struct mlxsw_bus_info *mlxsw_bus_info,
 	if (err)
 		goto err_linecards_init;
 
-	err = mlxsw_core_health_init(mlxsw_core);
+	err = mlxsw_core_health_init(mlxsw_core, reload);
 	if (err)
 		goto err_health_init;
 
@@ -2202,8 +2285,10 @@ __mlxsw_core_bus_device_register(const struct mlxsw_bus_info *mlxsw_bus_info,
 			goto err_driver_init;
 	}
 
-	if (!reload)
+	if (!reload) {
+		mlxsw_core_health_start(mlxsw_core);
 		devl_unlock(devlink);
+	}
 	return 0;
 
 err_driver_init:
@@ -2213,7 +2298,7 @@ __mlxsw_core_bus_device_register(const struct mlxsw_bus_info *mlxsw_bus_info,
 err_thermal_init:
 	mlxsw_hwmon_fini(mlxsw_core->hwmon);
 err_hwmon_init:
-	mlxsw_core_health_fini(mlxsw_core);
+	mlxsw_core_health_fini(mlxsw_core, reload);
 err_health_init:
 	mlxsw_linecards_fini(mlxsw_core);
 err_linecards_init:
@@ -2274,8 +2359,10 @@ void mlxsw_core_bus_device_unregister(struct mlxsw_core *mlxsw_core,
 {
 	struct devlink *devlink = priv_to_devlink(mlxsw_core);
 
-	if (!reload)
+	if (!reload) {
+		mlxsw_core_health_stop(mlxsw_core);
 		devl_lock(devlink);
+	}
 
 	if (devlink_is_reload_failed(devlink)) {
 		if (!reload)
@@ -2292,7 +2379,7 @@ void mlxsw_core_bus_device_unregister(struct mlxsw_core *mlxsw_core,
 	mlxsw_env_fini(mlxsw_core->env);
 	mlxsw_thermal_fini(mlxsw_core->thermal);
 	mlxsw_hwmon_fini(mlxsw_core->hwmon);
-	mlxsw_core_health_fini(mlxsw_core);
+	mlxsw_core_health_fini(mlxsw_core, reload);
 	mlxsw_linecards_fini(mlxsw_core);
 	if (!reload)
 		mlxsw_core_params_unregister(mlxsw_core);
@@ -2312,6 +2399,10 @@ void mlxsw_core_bus_device_unregister(struct mlxsw_core *mlxsw_core,
 	return;
 
 reload_fail_deinit:
+	if (mlxsw_core->health.fw_fatal) {
+		devl_health_reporter_destroy(mlxsw_core->health.fw_fatal);
+		mlxsw_core->health.fw_fatal = NULL;
+	}
 	mlxsw_core_params_unregister(mlxsw_core);
 	devl_resources_unregister(devlink);
 	devl_unregister(devlink);
@@ -3281,6 +3372,15 @@ int mlxsw_core_schedule_dw(struct delayed_work *dwork, unsigned long delay)
 }
 EXPORT_SYMBOL(mlxsw_core_schedule_dw);
 
+bool mlxsw_core_schedule_owq_dw(struct delayed_work *dwork,
+				unsigned long delay)
+{
+	if (delay)
+		return mod_delayed_work(mlxsw_owq, dwork, delay);
+	return queue_delayed_work(mlxsw_owq, dwork, 0);
+}
+EXPORT_SYMBOL(mlxsw_core_schedule_owq_dw);
+
 bool mlxsw_core_schedule_work(struct work_struct *work)
 {
 	return queue_work(mlxsw_owq, work);
diff --git a/drivers/net/ethernet/mellanox/mlxsw/core.h b/drivers/net/ethernet/mellanox/mlxsw/core.h
index 1a871397a6df..d3e34ef4b54f 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/core.h
+++ b/drivers/net/ethernet/mellanox/mlxsw/core.h
@@ -291,6 +291,8 @@ void mlxsw_core_ports_remove_selected(struct mlxsw_core *mlxsw_core,
 struct mlxsw_env *mlxsw_core_env(const struct mlxsw_core *mlxsw_core);
 
 int mlxsw_core_schedule_dw(struct delayed_work *dwork, unsigned long delay);
+bool mlxsw_core_schedule_owq_dw(struct delayed_work *dwork,
+				unsigned long delay);
 bool mlxsw_core_schedule_work(struct work_struct *work);
 void mlxsw_core_flush_owq(void);
 int mlxsw_core_resources_query(struct mlxsw_core *mlxsw_core, char *mbox,
diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
index 5c151caaac15..0795606fd62b 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum.c
@@ -1842,9 +1842,13 @@ struct mlxsw_sp_port_mapping_event {
 	char pmlp_pl[MLXSW_REG_PMLP_LEN];
 };
 
+#define MLXSW_SP_PORT_MAPPING_WORK_DELAY msecs_to_jiffies(10)
+
 static void mlxsw_sp_port_mapping_events_work(struct work_struct *work)
 {
+	unsigned long delay = MLXSW_SP_PORT_MAPPING_WORK_DELAY;
 	struct mlxsw_sp_port_mapping_event *event, *next_event;
+	struct delayed_work *dwork = to_delayed_work(work);
 	struct mlxsw_sp_port_mapping_events *events;
 	struct mlxsw_sp_port_mapping port_mapping;
 	struct mlxsw_sp *mlxsw_sp;
@@ -1853,7 +1857,8 @@ static void mlxsw_sp_port_mapping_events_work(struct work_struct *work)
 	u16 local_port;
 	int err;
 
-	events = container_of(work, struct mlxsw_sp_port_mapping_events, work);
+	events = container_of(dwork, struct mlxsw_sp_port_mapping_events,
+			      dwork);
 	mlxsw_sp = container_of(events, struct mlxsw_sp, port_mapping_events);
 	devlink = priv_to_devlink(mlxsw_sp->core);
 
@@ -1871,7 +1876,22 @@ static void mlxsw_sp_port_mapping_events_work(struct work_struct *work)
 		if (WARN_ON_ONCE(!port_mapping.width))
 			goto out;
 
-		devl_lock(devlink);
+		if (!devl_trylock(devlink)) {
+			spin_lock_bh(&events->queue_lock);
+			if (!events->stopping) {
+				list_splice(&event_queue, &events->queue);
+				mlxsw_core_schedule_owq_dw(dwork, delay);
+				spin_unlock_bh(&events->queue_lock);
+				return;
+			}
+			spin_unlock_bh(&events->queue_lock);
+			break;
+		}
+
+		if (READ_ONCE(events->stopping)) {
+			devl_unlock(devlink);
+			break;
+		}
 
 		if (!mlxsw_sp_port_created(mlxsw_sp, local_port))
 			mlxsw_sp_port_create(mlxsw_sp, local_port,
@@ -1884,6 +1904,12 @@ static void mlxsw_sp_port_mapping_events_work(struct work_struct *work)
 		mlxsw_sp->port_mapping[local_port] = port_mapping;
 
 out:
+		list_del(&event->list);
+		kfree(event);
+	}
+
+	list_for_each_entry_safe(event, next_event, &event_queue, list) {
+		list_del(&event->list);
 		kfree(event);
 	}
 }
@@ -1906,10 +1932,15 @@ mlxsw_sp_port_mapping_listener_func(const struct mlxsw_reg_info *reg,
 	if (!event)
 		return;
 	memcpy(event->pmlp_pl, pmlp_pl, sizeof(event->pmlp_pl));
-	spin_lock(&events->queue_lock);
+	spin_lock_bh(&events->queue_lock);
+	if (events->stopping) {
+		spin_unlock_bh(&events->queue_lock);
+		kfree(event);
+		return;
+	}
 	list_add_tail(&event->list, &events->queue);
-	spin_unlock(&events->queue_lock);
-	mlxsw_core_schedule_work(&events->work);
+	mlxsw_core_schedule_owq_dw(&events->dwork, 0);
+	spin_unlock_bh(&events->queue_lock);
 }
 
 static void
@@ -1920,8 +1951,12 @@ __mlxsw_sp_port_mapping_events_cancel(struct mlxsw_sp *mlxsw_sp)
 
 	events = &mlxsw_sp->port_mapping_events;
 
+	spin_lock_bh(&events->queue_lock);
+	WRITE_ONCE(events->stopping, true);
+	spin_unlock_bh(&events->queue_lock);
+
 	/* Caller needs to make sure that no new event is going to appear. */
-	cancel_work_sync(&events->work);
+	cancel_delayed_work_sync(&events->dwork);
 	list_for_each_entry_safe(event, next_event, &events->queue, list) {
 		list_del(&event->list);
 		kfree(event);
@@ -1977,7 +2012,8 @@ static int mlxsw_sp_ports_create(struct mlxsw_sp *mlxsw_sp)
 	events = &mlxsw_sp->port_mapping_events;
 	INIT_LIST_HEAD(&events->queue);
 	spin_lock_init(&events->queue_lock);
-	INIT_WORK(&events->work, mlxsw_sp_port_mapping_events_work);
+	WRITE_ONCE(events->stopping, false);
+	INIT_DELAYED_WORK(&events->dwork, mlxsw_sp_port_mapping_events_work);
 
 	for (i = 1; i < max_ports; i++) {
 		err = mlxsw_sp_port_mapping_event_set(mlxsw_sp, i, true);
diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum.h b/drivers/net/ethernet/mellanox/mlxsw/spectrum.h
index abe52d814309..e473cd9a096c 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum.h
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum.h
@@ -143,8 +143,9 @@ struct mlxsw_sp_port_mapping {
 
 struct mlxsw_sp_port_mapping_events {
 	struct list_head queue;
-	spinlock_t queue_lock; /* protects queue */
-	struct work_struct work;
+	spinlock_t queue_lock; /* protects queue and stopping */
+	struct delayed_work dwork;
+	bool stopping;
 };
 
 struct mlxsw_sp_parsing {
-- 
2.25.1

