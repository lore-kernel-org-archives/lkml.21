Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252945;
	b=u1P1JnRvX0yBFkA8eQ97H4BtIJpfyGz6OJybdQ0n3QnniDO2A8CWnQFr35s/VCGBX+Ey
	 H/9QlMtrVn+uFIxhxngxuAcAn+dnGx9wktJtJilvo9Souosg+9GK/CwLjXx4QlbzS3FPH
	 Q5SMC5ab5UwCuD+6YDh90GOtyyNvf+nFP2IAiIlEIdnWuj3b7lyKPzTmWy8qmFC+t46Sm
	 WNk6jTvtVhys6BiNQsigNwHj+WC/v/IIRuFxy2/g4EvZ0BuzSwPx7PnDgjmUW1rUouhVl
	 xXwF/93BPHirwQZmZZEeKpLuJgATSJGIdMVezzQ1kUzgruEcTxuJHKgYoaLSoLXR4tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252945;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=S2K69556jpZ+w2qHcFfzcsXJ1rwKgp/n9Li/wFNQmNY=;
	b=fKtoq0plCyCvpGXv7oeSzXMWuS2er5HeOBmy6kbCXovlwqAb/UpfZyFUH3BG0wyPA/hw
	 2Z8bgdDtXJofeNjp3j/im/RiWT9Q7nXur6sfxpFRlp2jwCr4OT0/nFuAaEsB3IY8TUNZV
	 sxfKmLYcAohOSKDnUX+YDn4NHo5m/KAIeCLIJEMrIyb9iUjnfuQJhBMYnokfCW9RymDfv
	 phUTrz1yO8tSoO0xOSvyP7FCWZ6R2gD4SzReiqmwRWV5Z24gERNtl3rdFOW5l7Zpf9s6k
	 0m3toFqUXNzlPdu2drUDSANXHiFOcvgBVQNXEdBfmPqMsnJj84Bx6Kue5gLPog10vZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5OWyb6x+;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726AF606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5OWyb6x+
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=S2K69556jpZ+w2qHcFfzcsXJ1rwKgp/n9Li/wFNQmNY=;
	b=5OWyb6x+tkQ+qxv8lEnrjnFor5r4IcKcDHlIxl/n+H0K7Funf4SIWtuuimUKFLGkYxUrhmztJ
	Rn1opJIttpIJIHoH25o56oR4O/jxdYOl35pORkHBZ6c2jwy4Vx4P16PieU3gWXn257Ds3K+T3wI
	newG0NoWAnIY5N19CqtMPq4=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jp0Vg1kLhzmV70;
	Mon, 14 Dec 2026 20:54:03 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 5A25340572;
	Mon, 14 Dec 2026 20:55:41 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:55:40 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v11 4/9] arm_mpam: Divide the PARTIDs between the control groups
Date: Mon, 14 Dec 2026 20:55:42 +0800
Message-ID: <20261214125548.532139-5-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214125548.532139-1-ruanjinjie@huawei.com>
References: <20261214125548.532139-1-ruanjinjie@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)

To program a narrowing class once per control group, the driver needs
to know which request PARTIDs belong to which group. Add a map from
request PARTID to control group.

A group's configuration is written to every PARTID that maps onto it.
Interleaving keeps the request PARTIDs below the control group count
1:1, so the reserved PARTIDs are unaffected. The map is empty until
resctrl sets one up, so the behaviour is unchanged.

Cc: James Morse <james.morse@arm.com>
Cc: Ben Horgan <ben.horgan@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>
Cc: Fenghua Yu <fenghuay@nvidia.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10 -> v11:
- Step through the request PARTIDs that map to a control group instead
  of scanning the whole range for every group.
---
 drivers/resctrl/mpam_devices.c  | 66 ++++++++++++++++++++++++++++++---
 drivers/resctrl/mpam_internal.h |  2 +
 2 files changed, 63 insertions(+), 5 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 85472da0766b..59729974a2f2 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -154,6 +154,27 @@ u8 mpam_pmg_max;
 static bool partid_max_init, partid_max_published;
 static DEFINE_SPINLOCK(partid_max_lock);
 
+/*
+ * How resctrl groups the request PARTIDs into control groups. Zero means
+ * resctrl support is not active, and every PARTID maps onto itself.
+ */
+static u32 mpam_num_closid;
+static u32 mpam_num_partid;
+
+/*
+ * Map a request PARTID onto its owning control group using modulo
+ * interleaving, which keeps the request PARTIDs below the control group
+ * count 1:1, so the reserved PARTIDs are unaffected. A PARTID outside
+ * the grouped range maps onto itself.
+ */
+u16 mpam_partid_to_intpartid(u16 partid)
+{
+	if (!mpam_num_closid || partid >= mpam_num_partid)
+		return partid;
+
+	return partid % mpam_num_closid;
+}
+
 /*
  * mpam is enabled once all devices have been probed from CPU online callbacks,
  * scheduled via this work_struct. If access to an MSC depends on a CPU that
@@ -1858,16 +1879,26 @@ static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
 
 	if (mpam_has_feature(mpam_feat_partid_nrw, rprops)) {
 		/* Update the intpartid mapping */
+		u16 intpartid = mpam_partid_to_intpartid(partid);
+
 		ret = mpam_write_partsel_reg(msc, INTPARTID,
-					     MPAMCFG_INTPARTID_INTERNAL | partid);
+					     MPAMCFG_INTPARTID_INTERNAL | intpartid);
 		if (ret)
 			return ret;
 
+		/*
+		 * The internal PARTID holds the configuration. Only the
+		 * request PARTID that maps onto itself writes the controls,
+		 * the others share the same internal PARTID.
+		 */
+		if (partid != intpartid)
+			goto post_config_change;
+
 		/*
 		 * Then switch to the 'internal' partid to update the
 		 * configuration.
 		 */
-		ret = __mpam_intpart_sel(ris->ris_idx, partid, msc);
+		ret = __mpam_intpart_sel(ris->ris_idx, intpartid, msc);
 		if (ret)
 			return ret;
 	}
@@ -1977,6 +2008,7 @@ static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
 			return ret;
 	}
 
+post_config_change:
 	mpam_quirk_post_config_change(ris, partid, cfg);
 
 	return 0;
@@ -2158,9 +2190,33 @@ struct mpam_write_config_arg {
 static int __write_config(void *arg)
 {
 	struct mpam_write_config_arg *c = arg;
+	int ret;
+
+	if (!mpam_num_closid)
+		return mpam_reprogram_ris_partid(c->ris, c->partid,
+						 &c->comp->cfg[c->partid]);
 
-	return mpam_reprogram_ris_partid(c->ris, c->partid,
-					 &c->comp->cfg[c->partid]);
+	/* c->partid is the control group, and must be a valid one. */
+	WARN_ON_ONCE(c->partid >= mpam_num_closid);
+
+	/*
+	 * A control group owns every request PARTID that maps onto it. Write
+	 * the group's configuration into each of them. Resources that
+	 * implement narrowing collapse them back onto a single internal
+	 * PARTID, so only the first write changes the hardware.
+	 */
+	for (u32 p = c->partid; p < mpam_num_partid; p += mpam_num_closid) {
+		ret = mpam_reprogram_ris_partid(c->ris, p, &c->comp->cfg[c->partid]);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static u32 mpam_num_cfg(void)
+{
+	return mpam_num_closid ? : mpam_partid_max + 1;
 }
 
 static void mpam_reprogram_msc(struct mpam_msc *msc)
@@ -2188,7 +2244,7 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 		arg.comp = ris->vmsc->comp;
 		arg.ris = ris;
 		reset = true;
-		for (u32 partid = 0; partid <= mpam_partid_max; partid++) {
+		for (u32 partid = 0; partid < mpam_num_cfg(); partid++) {
 			cfg = &ris->vmsc->comp->cfg[partid];
 			if (!bitmap_empty(cfg->features, MPAM_FEATURE_LAST))
 				reset = false;
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 1db70fee1aed..4873baf581de 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -514,6 +514,8 @@ extern struct list_head mpam_classes;
 extern u16 mpam_partid_max;
 extern u8 mpam_pmg_max;
 
+u16 mpam_partid_to_intpartid(u16 partid);
+
 /* Scheduled work callback to enable mpam once all MSC have been probed */
 void mpam_enable(struct work_struct *work);
 void mpam_disable(struct work_struct *work);
-- 
2.34.1

