Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252947;
	b=rmMAEU/aZutqhz9isI0nkhNqmCGhWHMMg731vfzOVq91eGCoi/Cf+JgzTfvQicJVDENb
	 CHx1VoauaDSGiBUpylgjvfn0bJftsEs3ioVGCjapedhpGKBs92uzKqlmveBY+NAPZPiy/
	 ZsCv+P/YkypMi+wHhLg7tLDNgGl8FpDg1Wan4eNTT3SGiH0UwTOtbwvfLoT2hhgxOnFt7
	 CDb7GLQv84tRw29JfF3zY6JBdFhDR0HIC3ARDP855YrLy3/z/Xgc9U0q4LU8Xx/OA7mGn
	 NCBtufNPce+bzSMdqJyhDbVaHPJheyicBcdwlMOD5vSCCWuwpbIn/uQJh2KeZ5cR+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252947;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=3y8YZoxYxVKzJtKwDQByqxmBSfaJNN1Xu9OYH3MRczc=;
	b=QJjsV6GSRDPZBONHqwrpccG8J0nFrcv7nsoRbYe7VjmKCIEZWmShp2nebOfvwM+/jKNM
	 PQDDBnwkIrRSsP0zChyFz2jPuOSXNyV3eK4YEzgDcnlVn/ZdRmo2QkN7Z2KFAkyyGkCGN
	 BKvMXtPjy+MV6IYejPsTZ46fpRyTkTeDpP+UMipWdI0dcu+lMlNcd0Q3Guv2xnF/swGDa
	 an9GWGL9L7bjed5pZnWmkADAlCEpzw0fAxz5WLbUzZF5IIxbZD8hNQDBwmiotm6kujWKH
	 YfRofHdP1vsjBkreToRwBb9uKs5IEXbEBDsETXonPDnW7pKKOzmkIinnUHDVZ5oUFgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=F+DIclSd;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6FB606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C6FB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=F+DIclSd
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=3y8YZoxYxVKzJtKwDQByqxmBSfaJNN1Xu9OYH3MRczc=;
	b=F+DIclSdW2gAVhz0e9d8rlSKqN6NMxXopvDR5tiDPfzjCTQ8g5C1dqvKqJG51QwXzsRAoTrrY
	o0li9T/urLgwyMFoUGyzh5ekeC1YQigNrPyNuF79AQq9W+zkXmX4hDHfRfUZV1Phkt+oQe7KYnY
	htxMJqXo6SsAAwliMo6HPhc=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jp0Vq6sxdz1K9C2;
	Mon, 14 Dec 2026 20:54:11 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 21EEA40586;
	Mon, 14 Dec 2026 20:55:43 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:55:42 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v11 6/9] arm_mpam: Identify the non-aliasing controls
Date: Mon, 14 Dec 2026 20:55:45 +0800
Message-ID: <20261214125548.532139-8-ruanjinjie@huawei.com>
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

A non-aliasing control can't be presented by writing the same value to
several PARTIDs, because its value is additive. This will be used to
decide whether the extra request PARTIDs can be used for monitoring.

A control that aliases shares the resource, so the same value in each
PARTID keeps its meaning. PARTIDs that narrow onto one internal PARTID
are configured as one.

Cc: James Morse <james.morse@arm.com>
Cc: Ben Horgan <ben.horgan@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>
Cc: Fenghua Yu <fenghuay@nvidia.com>
Suggested-by: James Morse <james.morse@arm.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10 -> v11:
- Record why priority is an aliasing control with the spec references
  (IHI 0099 9.6.15 and 5.2.10), and why proportional stride is not
  (v8 review).
---
 drivers/resctrl/mpam_internal.h | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 4873baf581de..40742634ac42 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -277,6 +277,35 @@ struct mpam_props {
 #define mpam_set_feature(_feat, x)	__set_bit(_feat, (x)->features)
 #define mpam_clear_feature(_feat, x)	__clear_bit(_feat, (x)->features)
 
+/*
+ * A non-aliasing control (e.g. a cache capacity) can't be presented by
+ * writing the same value to several PARTIDs: its value is additive, two 50%
+ * values add up to 100%. An aliasing control (e.g. a cache portion bitmap)
+ * shares the resource, so the same value written to each PARTID keeps its
+ * meaning.
+ *
+ * Priority is aliasing: MPAMCFG_PRI holds a priority value applied to the
+ * requests attributed to the selected PARTID (IHI 0099 9.6.15). Priority
+ * resolves conflicting requests but "does not directly affect the allocation
+ * of memory system resources" (5.2.10), so two request PARTIDs with the same
+ * priority are peers. Writing the same priority to every request PARTID of a
+ * control group doesn't make the group's requests any more important than
+ * one PARTID with that priority.
+ * Proportional stride is not aliasing: it divides bandwidth between the
+ * PARTIDs, so duplicating a stride changes each PARTID's share.
+ */
+static inline bool
+mpam_props_has_non_aliasing_controls(const struct mpam_props *props)
+{
+	return mpam_has_feature(mpam_feat_mbw_max, props) ||
+	       mpam_has_feature(mpam_feat_mbw_min, props) ||
+	       mpam_has_feature(mpam_feat_mbw_prop, props) ||
+	       mpam_has_feature(mpam_feat_cmax_cmax, props) ||
+	       mpam_has_feature(mpam_feat_cmax_cmin, props) ||
+	       mpam_has_feature(mpam_feat_cmax_cassoc, props) ||
+	       mpam_has_feature(mpam_feat_cmax_softlim, props);
+}
+
 /* Workaround bits for msc->quirks */
 enum mpam_device_quirks {
 	T241_SCRUB_SHADOW_REGS,
-- 
2.34.1

