Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252945;
	b=FQt+JL9VZTMGCI9XMmrZAIWukjgiUiSDIrBZuqP4gcSVBOZI5D1bFIH3GJvaQlMieQac
	 oPF8MSls2/1uJRzD7MVTeHL8UKL1j5Zfgi2/HlNMtf4/L5dpfZvgB68dzsp/LaBylNEVp
	 n2axWG2CyksS4pTgPkrX8fZI+JtchNypA9MujB4bt8W9TmVuVvYjJKa+qT4Jg8ZiESlWk
	 fNgpaBRsRs4MjiDXkwgob0OvoGK5wzN3Wy6V4Je15TO1HbA2J/uJYF6YS4s3+VsQpvYnG
	 SqudvMCWT4qP/nUlWlVsGeq/x0nv21CtE5HKG3h0CMHu+/KxcVjnTJZA5YzlyuYovoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252945;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=8ECy+QGz41PUen06fIorvnJ8FgFRS1mxwsMEocOvXWs=;
	b=wWO6OeAODcJJ0wOzMsyjq911l0yDM79XCrUPWAesGozE6EEN79xAtbuZi9+v3D72RI78
	 jE5uLXnfv27h/umfjg//cpZHmi9n87pfzJvTipi+Jq8w57AFiegPlrdVCbEiZt3iXb34h
	 WwQGHtDPyB0NQUykw72GW2YGD+xOQvEL/YJy1GWllE/YP/GAg5tFodCr1loQflOHmNStG
	 gpesxaIcedGOcLJhwDH9XffhzAPN3llcvucMyRjvvKLjFaO12xkoxAFk8uekekw3Ze8XO
	 raNryDK3qMvEW6zmZAsSBbOvwo/kcbmFf6TG8Ffus6eZ7bkgY8pCujPoKEOT1/IQ75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="s5dqR/RR";
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDFC606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EDFC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=s5dqR/RR
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=8ECy+QGz41PUen06fIorvnJ8FgFRS1mxwsMEocOvXWs=;
	b=s5dqR/RR3HzbqqE1TAM0V/5arN2yVGLYlo7BfKu47P0YiK2UvqFxGKcD69eEwbgPFo2y3SULt
	ly86hU8w4DSYiIJEsOPMlKFqQZH7AJLMC0Ij4iLhmWNbU/QMnikuCQxELejkZ+MV7gtS8rrliu2
	h9Rqkj3bWxx2oFvEE6mUUfA=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jp0Vf50K7zmV70;
	Mon, 14 Dec 2026 20:54:02 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id CB1BB40563;
	Mon, 14 Dec 2026 20:55:40 +0800 (CST)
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
Subject: [PATCH v11 3/9] arm_mpam: Track the PARTID and internal PARTID limits per class
Date: Mon, 14 Dec 2026 20:55:41 +0800
Message-ID: <20261214125548.532139-4-ruanjinjie@huawei.com>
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

The number of PARTIDs and PMGs a resource supports is recorded in the
system-wide mpam_partid_max and mpam_pmg_max. A RIS that implements
PARTID narrowing holds one control configuration per internal PARTID,
so the system-wide request PARTID limit is shrunk to the internal
PARTID count. The per-class limits the resctrl glue needs are not
recorded: the glue can't tell how many request PARTIDs a class has, or
how many of them map onto one control group.

Record the request PARTID limit and the internal PARTID limit in struct
mpam_props, and take the smaller of the values a class's RIS advertise.
The limits are recorded for every RIS, including those in classes
resctrl does not use today: a class can gain a resctrl schema later,
and its limits then constrain the control groups. The narrowing feature
is discovered for those classes too, so the driver programs such an MSC
with the internal-PARTID select the architecture requires. On a system
with a narrowing MSC in an unused class this shrinks the number of
CLOSIDs resctrl advertises, where previously the internal PARTID limit
of such a class was ignored.

Both limits are 0-based, so zero is a valid value and can't detect an
uninitialized parent. Start the vMSC limits at U16_MAX, the min()
identity, and always take the minimum.

Cc: James Morse <james.morse@arm.com>
Cc: Ben Horgan <ben.horgan@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>
Cc: Fenghua Yu <fenghuay@nvidia.com>
Suggested-by: James Morse <james.morse@arm.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10 -> v11:
- Don't use a zero partid_max to detect the first aliasing merge: zero
  is a valid 0-based limit.
- Start the vMSC limits at U16_MAX, the min() identity, and always
  take min().
- Update test__props_mismatch().
- Add the Terminology section describing the request PARTID and
  internal PARTID terms (v8 review).
---
 drivers/resctrl/mpam_devices.c      | 33 ++++++++++++++++++++---------
 drivers/resctrl/mpam_internal.h     | 12 +++++++++++
 drivers/resctrl/test_mpam_devices.c |  3 +++
 3 files changed, 38 insertions(+), 10 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 27abf60f4d67..85472da0766b 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -959,7 +959,6 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 	struct mpam_msc *msc = ris->vmsc->msc;
 	struct device *dev = &msc->pdev->dev;
 	struct mpam_props *props = &ris->props;
-	struct mpam_class *class = ris->vmsc->comp->class;
 
 	lockdep_assert_held(&msc->probe_lock);
 	lockdep_assert_held(&msc->part_sel_lock);
@@ -1132,24 +1131,28 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 	}
 
 	/*
-	 * RIS with PARTID narrowing don't have enough storage for one
-	 * configuration per PARTID. If these are in a class we could use,
-	 * reduce the supported partid_max to match the number of intpartid.
-	 * If the class is unknown, just ignore it.
+	 * msc->partid_max is the smallest value seen so far, not this
+	 * RIS's own limit; the vMSC and class merges take the smallest.
+	 *
+	 * A RIS that implements PARTID narrowing has one configuration per
+	 * internal PARTID, and several request PARTIDs share it.
 	 */
-	if (FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr) &&
-	    class->type != MPAM_CLASS_UNKNOWN) {
-		u16 partid_max;
+	props->partid_max = FIELD_GET(MPAMF_IDR_PARTID_MAX, ris->idr);
+	props->intpartid_max = props->partid_max;
+
+	if (FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr)) {
+		u16 intpartid_max;
 		u32 nrwidr;
 
 		err = mpam_read_partsel_reg(msc, PARTID_NRW_IDR, &nrwidr);
 		if (err)
 			return err;
 
-		partid_max = FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr);
+		intpartid_max = FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr);
 
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min(msc->partid_max, partid_max);
+		props->intpartid_max = min(props->intpartid_max, intpartid_max);
+		msc->partid_max = min(msc->partid_max, intpartid_max);
 	}
 
 	return 0;
@@ -2697,6 +2700,13 @@ static void __props_mismatch(struct mpam_props *parent,
 					   child->num_mbwu_mon);
 	}
 
+	/*
+	 * Every child must fit, so take the smallest. Zero is a valid
+	 * limit, so callers start a fresh parent at U16_MAX.
+	 */
+	parent->partid_max = min(parent->partid_max, child->partid_max);
+	parent->intpartid_max = min(parent->intpartid_max, child->intpartid_max);
+
 	if (CAN_MERGE_FEAT(parent, child, mpam_feat_intpri_part, alias)) {
 		parent->intpri_wd = child->intpri_wd;
 	} else if (MISMATCHED_FEAT(parent, child, mpam_feat_intpri_part,
@@ -2814,6 +2824,9 @@ static void mpam_enable_merge_vmsc_features(struct mpam_component *comp)
 	struct mpam_class *class = comp->class;
 
 	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		vmsc->props.partid_max = U16_MAX;
+		vmsc->props.intpartid_max = U16_MAX;
+
 		list_for_each_entry(ris, &vmsc->ris, vmsc_list) {
 			__vmsc_props_mismatch(vmsc, ris);
 			class->nrdy_usec = max(class->nrdy_usec,
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 1f86cc158100..1db70fee1aed 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -237,6 +237,16 @@ enum mpam_device_features {
 	MPAM_FEATURE_LAST
 };
 
+/*
+ * Terminology
+ * -----------
+ * The MPAM architecture calls the PARTID in MPAM0_EL1/MPAM1_EL1 the request
+ * PARTID, and the PARTID that holds a control group's configuration the
+ * internal PARTID (intPARTID). Those names only have meaning when the
+ * optional PARTID-narrowing feature is present: without it every PARTID is
+ * both. They are therefore only used by the narrowing mapping; the rest of
+ * the driver uses PARTID, CLOSID and RMID.
+ */
 struct mpam_props {
 	DECLARE_BITMAP(features, MPAM_FEATURE_LAST);
 
@@ -249,6 +259,8 @@ struct mpam_props {
 	u16			dspri_wd;
 	u16			num_csu_mon;
 	u16			num_mbwu_mon;
+	u16			partid_max;
+	u16			intpartid_max;
 
 /*
  * Kunit tests use memset() to set up feature combinations that should be
diff --git a/drivers/resctrl/test_mpam_devices.c b/drivers/resctrl/test_mpam_devices.c
index 31871f519729..258e7cbce08f 100644
--- a/drivers/resctrl/test_mpam_devices.c
+++ b/drivers/resctrl/test_mpam_devices.c
@@ -19,6 +19,9 @@ static void test__props_mismatch(struct kunit *test)
 	memset(&child, 0, sizeof(child));
 	KUNIT_EXPECT_EQ(test, memcmp(&parent, &child, sizeof(child)), 0);
 
+	/* Zero is a valid limit, so the parent starts at U16_MAX. */
+	parent.partid_max = U16_MAX;
+	parent.intpartid_max = U16_MAX;
 	memset(&child, 0xff, sizeof(child));
 	__props_mismatch(&parent, &child, true);
 
-- 
2.34.1

