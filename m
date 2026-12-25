Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190129;
	b=I4xvWMFZr2uimtE4z8QZWFR0yl88VQG1va2eW9zgXZJqFtd9nMf0DQ/uF5xKtKwu7tPQ
	 ePjkhjI7i3OTbpnlo2XS/dV7rza9PIgrYY9gaH9XrA9h7yxtJYPa0kEVPJgDEGlgNMa4Q
	 lm2r3kXqDwxqoI8W99lLkhQCYzwlQf+E72V35vtsc9RxgGWirmSF88yUB0e+A/1UOVH6x
	 NDG3set/pYy3vgOGPiRWHpURuTR/Mi8F51eQGUBWPIWNbWnqe1kRiifFGIHZVYNX8wcMA
	 hqSTenyMQZtWPfErYONXrCma3JCFitu7DJJfM0RtLQTFlRcZfvVyQO3v8crlaY5wE5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190129;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=8zpr7Ozrzflt1ILZ+FcA1JHr60cH1JI2FfsRuKtuUBk=;
	b=CAmrt+Jo5bol/OilEkXr7NIhOb+jvG93Tu+ngbYfrtErKLZ5dzKHVIJWz8LPufq+JCIv
	 JaMOzy60VPGqk0cyLFC+xzB7+3QbMMmyvH2YE+8zvFhB37zxgh5VWySgySzC15odPWG+1
	 8x1E+xI/jrgsxz347+wkvdqKe4TMlvQjzIRPsbKpCtCFAae4vaU0MJ88PfMZNZVpyrKLI
	 73mA+a7OG54hwzOoLU2kkBaw0T9wi+nnNHvqtXJmwniMG4wg6xyJl3F8pgIR6zGifWr7V
	 C18q752rZEmYILu9MQEh4kSMT8Yl+7QneYqIVBdBhaNPA4HpW7ELTK7XPW+D5nKJ8Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=vR2SvQoP;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A88606A685;
	Fri, 25 Dec 2026 09:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A88606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=vR2SvQoP
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=8zpr7Ozrzflt1ILZ+FcA1JHr60cH1JI2FfsRuKtuUBk=;
	b=vR2SvQoPga6VCvCAaRzV9BiFrHUMXi4UWQ0RIXoPevE/JI5AscZ8tgpIXaMWnRioN4GMsenbW
	0Hi8qfNOzjWALpVbMBQAbd4w6TbqDFtKtptVsmAJNwPwZnoAx0fapz8CnQuPTA0BnJkNEBKdZJl
	IfIbkbF4DsHIDqModax/OAQ=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jwg5R3WSkz1T4JB;
	Fri, 25 Dec 2026 17:13:47 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 39E964058C;
	Fri, 25 Dec 2026 17:15:20 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 25 Dec
 2026 17:15:19 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <gshan@redhat.com>, <tan.shaopeng@jp.fujitsu.com>,
	<jic23@kernel.org>, <x86@kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH v2 6/6] arm_mpam: resctrl: Expose the MBWU read/write bandwidth filter
Date: Fri, 25 Dec 2026 17:15:34 +0800
Message-ID: <20261225091534.2823633-7-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225091534.2823633-1-ruanjinjie@huawei.com>
References: <20261225091534.2823633-1-ruanjinjie@huawei.com>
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

MBWU monitors can count all traffic, only reads, or only writes when
MPAMF_MBWUMON_IDR.HAS_RWBW is set. The driver probes this feature but
always programs RWBW as 0b00 (count both) and does not expose the filter
to resctrl.

Mark assignable counters configurable when the MSMON supports RWBW so
that event_filter becomes writable for mbm_total_bytes, with reads and
writes as the supported transactions. Program the selected filter when
configuring counters and when reading counters so a filter update applies
immediately.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 Documentation/arch/arm64/mpam.rst     |  4 ++
 Documentation/filesystems/resctrl.rst | 16 ++++-
 drivers/resctrl/mpam_resctrl.c        | 84 ++++++++++++++++++++++-----
 3 files changed, 88 insertions(+), 16 deletions(-)

diff --git a/Documentation/arch/arm64/mpam.rst b/Documentation/arch/arm64/mpam.rst
index e445f4078ee1..a218f7f8278e 100644
--- a/Documentation/arch/arm64/mpam.rst
+++ b/Documentation/arch/arm64/mpam.rst
@@ -82,6 +82,10 @@ The supported features are:
   have a corresponding L3 cache. 'mbm_local_bytes' is not exposed as MPAM
   cannot distinguish local traffic from global traffic.
 
+  If the MBWU monitors support the read/write bandwidth filter (HAS_RWBW),
+  the 'event_filter' file for 'mbm_total_bytes' allows selecting whether
+  read bandwidth, write bandwidth, or both are counted.
+
   All these restrictions based on L3 cache are due to resctrl, currently, only
   supporting monitoring at the L3 scope. It is expected that going forward more
   MBWU monitors can be exposed to the user after support for more monitoring
diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index 2750f2eabf70..01c84f1eaeab 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -445,7 +445,7 @@ with the following files:
 	is configured with. The file is accessible only when "mbm_event" counter
 	assignment mode is enabled.
 
-	List of memory transaction types supported:
+	List of memory transaction types supported on x86:
 
 	==========================  ========================================================
 	Name			    Description
@@ -459,6 +459,20 @@ with the following files:
 	local_reads                 Reads to memory in the local NUMA domain
 	==========================  ========================================================
 
+	On Arm MPAM systems that support the read/write bandwidth filter the
+	supported transaction types are:
+
+	==========================  ========================================================
+	Name			    Description
+	==========================  ========================================================
+	reads                       Reads only
+	writes                      Writes only
+	==========================  ========================================================
+
+	Selecting both "reads" and "writes" counts all bandwidth. On such
+	systems the default is to count both, and an empty configuration is
+	rejected.
+
 	For example::
 
 	  # cat /sys/fs/resctrl/info/L3_MON/event_configs/mbm_total_bytes/event_filter
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 6c00ebd86abb..80013d28d509 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -48,11 +48,33 @@ static struct mpam_resctrl_res mpam_resctrl_controls[RDT_NUM_RESOURCES];
 #define MPAM_MAX_EVENT QOS_L3_MBM_TOTAL_EVENT_ID
 static struct mpam_resctrl_mon mpam_resctrl_counters[MPAM_MAX_EVENT + 1];
 
+/* Bits describing the MPAM MSMON_CFG_MBWU_FLT.RWBW filter in evt_cfg. */
+#define MPAM_MBM_FILTER_READ	BIT(0)
+#define MPAM_MBM_FILTER_WRITE	BIT(1)
+
+static const struct resctrl_mbm_transaction mpam_mbm_transactions[] = {
+	{ "reads", MPAM_MBM_FILTER_READ },
+	{ "writes", MPAM_MBM_FILTER_WRITE },
+};
+
 const struct resctrl_mbm_transaction *
 resctrl_arch_mbm_transactions(unsigned int *num)
 {
-	*num = 0;
-	return NULL;
+	*num = ARRAY_SIZE(mpam_mbm_transactions);
+	return mpam_mbm_transactions;
+}
+
+static enum mon_filter_options mpam_evt_cfg_to_opts(u32 evt_cfg)
+{
+	switch (evt_cfg) {
+	case MPAM_MBM_FILTER_READ:
+		return COUNT_READ;
+	case MPAM_MBM_FILTER_WRITE:
+		return COUNT_WRITE;
+	default:
+		/* RWBW 0b00 counts all traffic. */
+		return COUNT_BOTH;
+	}
 }
 
 #define for_each_mpam_resctrl_mon(mon, eventid)					\
@@ -482,8 +504,9 @@ static int mon_idx_from_cntr_id(struct mpam_resctrl_mon *mon, int cntr_id,
 
 static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
 		      enum mpam_device_features mon_type,
-		      int mon_idx,
-		      enum resctrl_conf_type cdp_type, u32 closid, u32 rmid, u64 *val)
+		      int mon_idx, enum resctrl_conf_type cdp_type,
+		      u32 closid, u32 rmid,
+		      enum resctrl_event_id eventid, u64 *val)
 {
 	struct mon_cfg cfg;
 
@@ -513,12 +536,19 @@ static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_c
 		.pmg = rmid,
 	};
 
+	if (mon_type == mpam_feat_msmon_mbwu) {
+		u32 evt_cfg = resctrl_get_mon_evt_cfg(eventid);
+
+		cfg.opts = mpam_evt_cfg_to_opts(evt_cfg);
+	}
+
 	return mpam_msmon_read(mon_comp, &cfg, mon_type, val);
 }
 
 static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
 			     enum mpam_device_features mon_type, bool is_cntr,
-			     int mon_idx, u32 closid, u32 rmid, u64 *val)
+			     int mon_idx, u32 closid, u32 rmid,
+			     enum resctrl_event_id eventid, u64 *val)
 {
 	if (cdp_enabled) {
 		int code_idx = mon_idx, data_idx = mon_idx;
@@ -531,16 +561,19 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
 		}
 
 		err = __read_mon(mon, mon_comp, mon_type, code_idx,
-				 CDP_CODE, closid, rmid, &code_val);
+				 CDP_CODE, closid, rmid, eventid,
+				 val ? &code_val : NULL);
 		if (err)
 			return err;
 
 		err = __read_mon(mon, mon_comp, mon_type, data_idx,
-				 CDP_DATA, closid, rmid, &data_val);
+				 CDP_DATA, closid, rmid, eventid,
+				 val ? &data_val : NULL);
 		if (err)
 			return err;
 
-		*val = code_val + data_val;
+		if (val)
+			*val = code_val + data_val;
 		return 0;
 	}
 
@@ -548,7 +581,7 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
 		mon_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_NONE);
 
 	return __read_mon(mon, mon_comp, mon_type, mon_idx,
-			  CDP_NONE, closid, rmid, val);
+			  CDP_NONE, closid, rmid, eventid, val);
 }
 
 /* MBWU when not in ABMC mode (not supported), and CSU counters. */
@@ -579,7 +612,7 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
 	mon_type = mpam_feat_msmon_csu;
 
 	return read_mon_cdp_safe(mon, mon_comp, mon_type, false, mon_idx,
-				 closid, rmid, val);
+				 closid, rmid, eventid, val);
 }
 
 /* MBWU counters when in ABMC mode */
@@ -601,7 +634,7 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
 	mon_comp = l3_dom->mon_comp[eventid];
 
 	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu, true,
-				 cntr_id, closid, rmid, val);
+				 cntr_id, closid, rmid, eventid, val);
 }
 
 static void __reset_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
@@ -1226,6 +1259,9 @@ void resctrl_arch_config_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *
 			      u32 cntr_id, bool assign)
 {
 	struct mpam_resctrl_mon *mon = &mpam_resctrl_counters[evtid];
+	struct mpam_resctrl_dom *l3_dom;
+	struct mpam_component *mon_comp;
+	int err;
 
 	if (evtid != QOS_L3_MBM_TOTAL_EVENT_ID) {
 		pr_debug("unexpected event id\n");
@@ -1244,7 +1280,24 @@ void resctrl_arch_config_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *
 		__config_cntr(mon, cntr_id, CDP_NONE, closid, rmid, assign);
 	}
 
-	resctrl_arch_reset_cntr(r, d, closid, rmid, cntr_id, QOS_L3_MBM_TOTAL_EVENT_ID);
+	resctrl_arch_reset_cntr(r, d, closid, rmid, cntr_id, evtid);
+
+	if (!assign)
+		return;
+
+	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
+	mon_comp = l3_dom->mon_comp[evtid];
+	if (!mon_comp)
+		return;
+
+	/*
+	 * Program the monitor with the new configuration now instead of
+	 * waiting for the next read.
+	 */
+	err = read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu, true,
+				cntr_id, closid, rmid, evtid, NULL);
+	if (err)
+		pr_debug("Failed to configure monitor: %d\n", err);
 }
 
 static int mpam_resctrl_control_init(struct mpam_resctrl_res *res)
@@ -1353,7 +1406,8 @@ static int mpam_resctrl_monitor_init_abmc(struct mpam_resctrl_mon *mon)
 
 	l3->mon.mbm_cntr_assignable = true;
 	l3->mon.mbm_assign_on_mkdir = true;
-	l3->mon.mbm_cntr_configurable = false;
+	l3->mon.mbm_cntr_configurable =
+		mpam_has_feature(mpam_feat_msmon_mbwu_rwbw, &class->props);
 	l3->mon.mbm_cntr_assign_fixed = true;
 
 	mpam_resctrl_monitor_sync_abmc_vals(l3);
@@ -1404,8 +1458,8 @@ static int mpam_resctrl_monitor_init(struct mpam_resctrl_mon *mon,
 		if (err)
 			return err;
 
-		static_assert(MAX_EVT_CONFIG_BITS == 0x7f);
-		l3->mon.mbm_cfg_mask = MAX_EVT_CONFIG_BITS;
+		l3->mon.mbm_cfg_mask = MPAM_MBM_FILTER_READ |
+				       MPAM_MBM_FILTER_WRITE;
 	}
 
 	if (!resctrl_enable_mon_event(type, false, 0, NULL))
-- 
2.34.1

