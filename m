Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818507;
	b=wOh/wQycluimUgEoQd2L4TF9Td6aRvkAyG+7CsG6P2mDQy4EKMh7abXaAELEIqBLQ0mQ
	 snE9OqlAFr4ENY5cvOBNvzNZyonEcoF3lKYNMOmkKjIHbYu/d0nt85jPsfkAHB+wKN98b
	 sJWdh6wVOlzEz3SdBF6D7PUbUIuWJNygpui3brGMlDoLzZz6F/lXVI0ujNXU2hAJlnS3P
	 rdsF5SgayMKHjIDFPndLSFBuzbSfpJVzEiNpBldOZOyAUSay4XdfTPM5R/fFpxH0SKixf
	 fwUTjJvcvoiZW7SdEZdonzLe1HBmmSlFKdKP3HNb9nb29jEMUXiQm4NKhAFtoBRhkdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818507;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=TTtMblmfWwjCgMO8zD8GghCiUJaH7eMKZewKF2Aw3/o=;
	b=nIrm6+BYfH6t0KDXUuGG6VRoBqkjsPUmra3RBZBzT6IhfBDBbqsOgl9GBFAsUMXq/a5f
	 EoAzMVA89PfFiehtoVUv4j67ZaD2u97KhdkMddSkHUBqoIlih28c8RakR3ycarMbwR3Kc
	 hE9mrLBb1NJf87qq9V2MTK57P6HcW0Xtrj34Medw+ODh/zQkLPSUt8RdvGUnSU9Fw+o8Q
	 fv9EVi1s/AUdHbavTV6Dpt6JiLbDXCiIqi7eszrXRxmkhrkdnUvwOKwkB4eYjXTNX6+/C
	 8xUoMrGgJWAGUwFZtB73OnrTfv9feFKyoNWEITUb8I4S5rYmKgaeNdR20tknMdjdZ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b="WdEbq7/N";
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD229606A68A;
	Fri,  1 Jan 2027 15:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD229606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WdEbq7/N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=TTtMb
	lmfWwjCgMO8zD8GghCiUJaH7eMKZewKF2Aw3/o=; b=WdEbq7/NcG/pEY2aD4VsX
	+08IBtNNOl7K4oe+2dwWoMdB1e34bTmCNsZEzH6jc02BNeq/qQBthj4R7mlt+UGS
	uZJhZSlSP6PpwsYN/7PbzWd8Nm5B227O+9/oqpqmmtMdyynb5SSIu2SNMEsotcqK
	1fh8kRZXV06cIco71IenG8=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQBHzrnByjdrd21kAA--.63142S2;
	Fri, 01 Jan 2027 23:48:18 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Avraham Stern <avraham.stern@intel.com>,
	Daniel Gabay <daniel.gabay@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>,
	Yedidya Benshimol <yedidya.ben.shimol@intel.com>,
	Benjamin Berg <benjamin.berg@intel.com>,
	Shaul Triebitz <shaul.triebitz@intel.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: iwlwifi: mld: fix wiphy_lock deadlock on thermal trip notification
Date: Fri,  1 Jan 2027 23:48:16 +0800
Message-ID: <20270101154816.6047-1-wang-p23@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yAQGZQBHzrnByjdrd21kAA--.63142S2
X-Coremail-Antispam: 1UD129KBjvJXoW3Gr4rKFWrZw45Ar4DXr48tFb_yoW3JF18pF
	y5Wa4Yyw4vgF4DWayrAa1rZFZ8Xw18t3ykurs7Ka43Kr45t34Sqa40gFy3Ga4rGFyfJFy5
	CrWUtFs5CF4rt3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBlb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6ryrMx
	AIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
	Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwI
	xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWx
	JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcV
	C2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5X4S7UUUUU==
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgITCWs21LB0lwAEsE

DTS_MEASUREMENT_NOTIF_WIDE is registered in iwl_mld_rx_handlers[] as
RX_HANDLER_ASYNC, so iwl_mld_handle_temp_notif() executes from
iwl_mld_async_handlers_wk() with wiphy_lock(mld->wiphy) held.

When firmware reports a valid crossed temperature trip
(ths_crossed < IWL_MAX_DTS_TRIPS) while mld->tzone is registered and
enabled, iwl_mld_handle_temp_notif() calls
thermal_zone_device_update(mld->tzone, THERMAL_TRIP_VIOLATED) under
wiphy_lock(mld->wiphy):

  cfg80211_wiphy_work()             [locks wiphy->mtx]
    iwl_mld_async_handlers_wk()
      iwl_mld_handle_temp_notif()
        thermal_zone_device_update() [locks tz->lock]
          __thermal_zone_get_temp()
            iwl_mld_tzone_get_temp() [locks wiphy->mtx -> self-deadlock]

Besides deterministically self-deadlocking on wiphy->mtx, calling
thermal_zone_device_update() under wiphy_lock() inverts the
tz->lock -> wiphy->mtx order used by iwl_mld_tzone_get_temp() and
iwl_mld_tzone_set_trip_temp(), creating an AB-BA deadlock with
concurrent thermal sysfs accesses.

Defer thermal_zone_device_update() to an unlocked work item
(mld->tzone_update_wk) scheduled from iwl_mld_handle_temp_notif().
Notifications arriving while tzone_update_wk is pending coalesce into a
single update that re-reads the current firmware temperature and
evaluates all crossed trips (without replaying transient intermediate
temperatures), while notifications arriving during an active update
re-queue the work. Publish and detach mld->tzone under wiphy_lock(), and
call cancel_work_sync(&mld->tzone_update_wk) after unlocking
wiphy_lock() and before thermal_zone_device_unregister() so no pending
notification can access a freed thermal zone.

A static concurrency/deadlock analysis tool flagged this issue. I
confirmed the locking dependency by inspecting the code. Not tested on
real hardware.

Fixes: d1e879ec600f ("wifi: iwlwifi: add iwlmld sub-driver")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
An out-of-tree module using a simulated transport and firmware
temperature responses reproduced the deadlock in a 5-vCPU SMP QEMU VM
(CONFIG_PROVE_LOCKING=y) by queuing iwl_mld_async_handlers_wk() with a
DTS_MEASUREMENT_NOTIF_WIDE packet, triggering a lockdep circular locking
warning between wiphy->mtx and tz->lock and a worker hang. With the fix
applied and zero periodic polling (polling_delay = 0, passive_delay = 0),
notification handling, coalesced multi-trip upward crossings, mid-update
re-queue on cooldown, and concurrent zone unregistration completed
cleanly without warnings.

 drivers/net/wireless/intel/iwlwifi/mld/mld.h  |  2 +
 .../net/wireless/intel/iwlwifi/mld/thermal.c  | 65 ++++++++++++-------
 2 files changed, 45 insertions(+), 22 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.h b/drivers/net/wireless/intel/iwlwifi/mld/mld.h
index c1cdb451574c..b1678c691d1a 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.h
@@ -214,6 +214,7 @@ struct iwl_mld_monitor {
  * @set_rx_ant: stores the last RX antenna bitmask set by user space (if any)
  * @low_latency: low-latency manager.
  * @tzone: thermal zone device's data
+ * @tzone_update_wk: worker to update the thermal zone without wiphy_lock
  * @cooling_dev: cooling device's related data
  * @ibss_manager: in IBSS mode (only one vif can be active), indicates what
  *	firmware indicated about having transmitted the last beacon, i.e.
@@ -312,6 +313,7 @@ struct iwl_mld {
 	bool ibss_manager;
 #ifdef CONFIG_THERMAL
 	struct thermal_zone_device *tzone;
+	struct work_struct tzone_update_wk;
 	struct iwl_mld_cooling_device cooling_dev;
 #endif
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/thermal.c b/drivers/net/wireless/intel/iwlwifi/mld/thermal.c
index e445b1d7d4b0..228ee4ffde5b 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/thermal.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/thermal.c
@@ -74,7 +74,7 @@ void iwl_mld_handle_temp_notif(struct iwl_mld *mld, struct iwl_rx_packet *pkt)
 
 #ifdef CONFIG_THERMAL
 	if (mld->tzone)
-		thermal_zone_device_update(mld->tzone, THERMAL_TRIP_VIOLATED);
+		schedule_work(&mld->tzone_update_wk);
 #endif /* CONFIG_THERMAL */
 }
 
@@ -239,11 +239,35 @@ static  struct thermal_zone_device_ops tzone_ops = {
 	.set_trip_temp = iwl_mld_tzone_set_trip_temp,
 };
 
+static void iwl_mld_tzone_update_wk(struct work_struct *wk)
+{
+	struct iwl_mld *mld = container_of(wk, struct iwl_mld, tzone_update_wk);
+	struct thermal_zone_device *tzone;
+
+	tzone = READ_ONCE(mld->tzone);
+	if (tzone)
+		thermal_zone_device_update(tzone, THERMAL_TRIP_VIOLATED);
+}
+
+static void iwl_mld_thermal_zone_unregister(struct iwl_mld *mld)
+{
+	struct thermal_zone_device *tzone;
+
+	wiphy_lock(mld->wiphy);
+	tzone = mld->tzone;
+	WRITE_ONCE(mld->tzone, NULL);
+	wiphy_unlock(mld->wiphy);
+
+	if (!tzone)
+		return;
+
+	cancel_work_sync(&mld->tzone_update_wk);
+	IWL_DEBUG_TEMP(mld, "Thermal zone device unregister\n");
+	thermal_zone_device_unregister(tzone);
+}
+
 static void iwl_mld_thermal_zone_register(struct iwl_mld *mld)
 {
-	int ret;
-	char name[16];
-	static atomic_t counter = ATOMIC_INIT(0);
 	struct thermal_trip trips[IWL_MAX_DTS_TRIPS] = {
 		[0 ... IWL_MAX_DTS_TRIPS - 1] = {
 			.temperature = THERMAL_TEMP_INVALID,
@@ -251,28 +275,35 @@ static void iwl_mld_thermal_zone_register(struct iwl_mld *mld)
 			.flags = THERMAL_TRIP_FLAG_RW_TEMP,
 		},
 	};
+	static atomic_t counter = ATOMIC_INIT(0);
+	struct thermal_zone_device *tzone;
+	char name[16];
+	int ret;
 
 	BUILD_BUG_ON(ARRAY_SIZE(name) >= THERMAL_NAME_LENGTH);
 
+	INIT_WORK(&mld->tzone_update_wk, iwl_mld_tzone_update_wk);
+
 	sprintf(name, "iwlwifi_%u", atomic_inc_return(&counter) & 0xFF);
-	mld->tzone =
-		thermal_zone_device_register_with_trips(name, trips,
+	tzone = thermal_zone_device_register_with_trips(name, trips,
 							IWL_MAX_DTS_TRIPS,
 							mld, &tzone_ops,
 							NULL, 0, 0);
-	if (IS_ERR(mld->tzone)) {
+	if (IS_ERR(tzone)) {
 		IWL_DEBUG_TEMP(mld,
 			       "Failed to register to thermal zone (err = %ld)\n",
-			       PTR_ERR(mld->tzone));
-		mld->tzone = NULL;
+			       PTR_ERR(tzone));
 		return;
 	}
 
-	ret = thermal_zone_device_enable(mld->tzone);
+	wiphy_lock(mld->wiphy);
+	WRITE_ONCE(mld->tzone, tzone);
+	wiphy_unlock(mld->wiphy);
+
+	ret = thermal_zone_device_enable(tzone);
 	if (ret) {
 		IWL_DEBUG_TEMP(mld, "Failed to enable thermal zone\n");
-		thermal_zone_device_unregister(mld->tzone);
-		mld->tzone = NULL;
+		iwl_mld_thermal_zone_unregister(mld);
 	}
 }
 
@@ -380,16 +411,6 @@ static void iwl_mld_cooling_device_register(struct iwl_mld *mld)
 	}
 }
 
-static void iwl_mld_thermal_zone_unregister(struct iwl_mld *mld)
-{
-	if (!mld->tzone)
-		return;
-
-	IWL_DEBUG_TEMP(mld, "Thermal zone device unregister\n");
-	thermal_zone_device_unregister(mld->tzone);
-	mld->tzone = NULL;
-}
-
 static void iwl_mld_cooling_device_unregister(struct iwl_mld *mld)
 {
 	if (!mld->cooling_dev.cdev)
-- 
2.25.1

