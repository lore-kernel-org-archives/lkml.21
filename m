Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005878;
	b=Bz36MeWLzUbPrNW38VZrFSTxXMB3jwRqBCNrDH0j9P4T+XCrftYhu6Sr3M5xKkvyxPDg
	 69PK3iYD9aWJLHi2GeNmqCMg4rAsxFODsmxayrLfMP79vPBenspmKb3QX8F6l+oBGwldT
	 BWF3zYlcJjZvRrAXhZnSs8cHSmIr6haopEbObfmJQJwPCkkbHoHfWhYBLsMYOnSKgFc+l
	 UlEZbZgK1Fx37eUSkfXwMjyvZEgwwyPNhofG5aOKQkqQ3awf/UoM2CbT/5EvXTsCstP1e
	 p98MAXPd2veBl/LvDwt02LNzl+RRHm1dueTcPa4kWGiosYvl92glkfz3/pn3wXV094g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=98mX8tQthje6lmBMBHIuMjxTEpASIrao6Vhzf4YXTPg=;
	b=UQBQSvVK8uv+cDkm4eGNiNMvr59rYHLcDqUBQx80cGXMrjHW1S0cjYbFB1S8AakfF+ve
	 MaCstfVC2qayhynu0HMFRNJl0zL83dgARQdXBPvw4EJlzk68R0MkGwv+r7igKKAtRLuvT
	 /hbjzSdD9u+ohZLk2p9ZQk3cKXVOqTuLrvPzMLm0gQ0hwJXUrk7gt+Eukp+fXipw4+R1A
	 y9LseukKUknnhKZUhRBDoi9gKQ/oQR/Gf4+AW53w7+E4DY0E38fUfJuEp4ArQYtRmvczR
	 TNG79yq1tp0keiOjwODeh2LivskdA9ylWx0Hx56FF+8byPzzHD/auLbEdZDvFGri6mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DdzW8ujz;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D5C606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D5C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DdzW8ujz
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso4234247a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005877; x=1796610677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=98mX8tQthje6lmBMBHIuMjxTEpASIrao6Vhzf4YXTPg=;
        b=DdzW8ujzH/prWxmmXM24PLONGIEe6y53g1dUfmYPA7dblpk3exQ9uUH+wb91GzX1c4
         BPe2CPvEyREe2l96yHBq3iIyqqL2ehD+yTW4wKFyOqozlHF8rntDvxI4RyvtD+vOMeEr
         154gl3b2hsE9O9HHGfwMv0mHvKepwR/LK23UTBai0dlS6+Z+v1hiFrPwyJE4NxBXA5P3
         bPT309zH4vNOYdhslM7lOZyhNyhd+zBGH4wXAzg1C+1EzInGwc9OL8GvBDihF2YMvMEL
         Euv+fuV9SHVH5cv641Rub+Dn+v8RfV3igRJP9QzkOpkc6zsGui8RtFPECa91kqiHqDOQ
         SjBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005877; x=1796610677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=98mX8tQthje6lmBMBHIuMjxTEpASIrao6Vhzf4YXTPg=;
        b=W2U/vjbYrpgMzDoFQfi5LIM3xV1L7pSto4zBhMThBrN5xhPHp4GPeqLRPUNeiMOMvl
         +pJPefDAZRn4lrUHDQmqsF0L+VrL8tv6/MuzzIISiFQkPwAYKlSsFaIzMRDj17PTbC2J
         zFWHYXlJoXH9IE4aR48063rRCRiOrHzD8FFuJcOLXykSbDPt/PpPlsM+ykTvWZP19QWk
         6asc+61/i8aPUhDoMlDf07zVp80dxmsPvfq6BCagTCxvjj/YSrEO8ktXj5C5D6Ge5GyV
         PGZPPSRSNYf1BoM0F+V0cECdAG0F7T31uofolZOXmfMwG2biGAtgl7hhFBGed96q5mgq
         VsFQ==
X-Forwarded-Encrypted: i=1; AL+hErELVH5Det+uGyK0hpXykOnNe1vebIQQIDHPEZRI194VUWr5I3DUjd+KgUe9Gq1hxkskCTAyU11hcjQKR/g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UtDEObiooe5ztqEzh7LZ1+pGV3qler82tP66VJIaXFVYn+qqR
	li594IbuuMfO0ctcyfGJlg6xkLiOPSGkAh0nb07ZaHjpHUtKZb6yoMMwgDcUvpjiuiE=
X-Gm-Gg: AZFdTZflO9MDZ7MJ9/w1X1n7R4fe21MFMQpwrO1zABdDcQoubCFuBKdVCUj+Iq+k7b/
	pmT+dv2TuLisvdTU/jBBBDjxAooTX47e6f3l4VwP30wP/alek1La4gis7Q7uAel0JmpE7yf69ti
	jjEJu1Kc3+Uvg7BIg/xfwlt1kmYQG+g0Xcz1vvcUdodh+6XbPfkMSpi7rLlzqlJUkU7Cdi2Jtkt
	A4M9OKvOkD5UHny9wW1ZExgDwVZvSVLHHr3T+jKY0qONDKMYeI5f93cHuD/myF/KZOuiySpe8Ar
	cexxZaEJqcFowVTKQiIfX6XWVxWI4nIU38mkecQCdUxwnHKsA24JBckUE2AruUxEUExJuJkax3R
	A+Gr5KD9DCeQRl3azNBk+Dhz2EKOYfD6ywoPs5zG1WijywXqnMQ7LC/RVl2BFgdBvKnjvSvITTh
	L5eg9NGn5bWmyEVOn0lCNDjhu11qxv8gyFmfCPnEDIlqFg8jjdM5e+BTAm/XMVkQywzppNFWgNb
	eFk8erqB5kOwmIQOigRFYqvJuNBBg9f9cv7t+qc3xixsSS0+wVMa6DJBC/JJhPy3ZBkVC9DrUb5
	mHM+Lz/6nYUfUkYl2vYTtOIfEc06H6zS+cC1bXScisQYp4LiUIaOxafYPdswHyJ7joMXAQ==
X-Received: by 2002:a17:90b:224e:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b41c7d6061mr30857034a91.5.1796005876719;
        Sun, 29 Nov 2026 18:31:16 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:16 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 08/13] arm_mpam: Apply PARTID narrowing to resctrl control groups
Date: Mon, 30 Nov 2026 10:29:24 +0800
Message-Id: <20261130022929.71748-9-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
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

For a component using PARTID narrowing, creating a group does not
require a private entry. Its logical PARTID initially selects the root
entry. A schemata write allocates entries on the affected MSCs, programs
the group policy and maps the logical PARTID to those entries, including
for same-value writes.

Initialize the root entry before installing the default mappings.
Direct-index components still initialize group entries at creation, so
ID reuse cannot expose an old policy when other components use
narrowing. Abort reservations on every affected component even if
cleanup fails on one of them, and restore entry configuration before
restoring mappings during recovery.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 180 ++++++++++++++++++++----
 drivers/resctrl/mpam_internal.h |   2 +
 drivers/resctrl/mpam_resctrl.c  | 241 ++++++++++++++++++++++++++++++--
 3 files changed, 384 insertions(+), 39 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index f2abb69914959..d0b8f4c3f0c2c 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -154,6 +154,9 @@ u8 mpam_pmg_max;
 static bool partid_max_init, partid_max_published;
 static DEFINE_SPINLOCK(partid_max_lock);
 static DEFINE_MUTEX(partid_map_lock);
+static bool partid_narrowing_enabled;
+static bool partid_mapping_failed;
+static void mpam_fail_partid_mapping(void);
 
 /*
  * mpam is enabled once all devices have been probed from CPU online callbacks,
@@ -2116,6 +2119,31 @@ static int mpam_save_mbwu_state(void *arg)
 	return 0;
 }
 
+struct mpam_partid_map_arg {
+	struct mpam_msc		*msc;
+	u16			partid;
+	u16			intpartid;
+};
+
+static int __mpam_set_partid_map(void *_arg)
+{
+	struct mpam_partid_map_arg *arg = _arg;
+	struct mpam_msc *msc = arg->msc;
+	u32 partsel;
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+
+	/* MPAMCFG_INTPARTID is selected by PARTID, but not by RIS. */
+	partsel = FIELD_PREP(MPAMCFG_PART_SEL_PARTID_SEL, arg->partid);
+	ret = __mpam_part_sel_raw(partsel, msc);
+	if (ret)
+		return ret;
+
+	return mpam_write_partsel_reg(msc, INTPARTID,
+				MPAMCFG_INTPARTID_INTERNAL | arg->intpartid);
+}
+
 /*
  * Called via smp_call_on_cpu() to prevent migration, while still being
  * pre-emptible. Caller must hold mpam_srcu.
@@ -2125,6 +2153,7 @@ static int mpam_reset_ris(void *arg)
 	u16 partid_max;
 	struct mpam_config reset_cfg = {};
 	struct mpam_msc_ris *ris = arg;
+	struct mpam_msc *msc = ris->vmsc->msc;
 	int ret;
 
 	if (ris->in_reset_state)
@@ -2134,7 +2163,16 @@ static int mpam_reset_ris(void *arg)
 	partid_max = mpam_partid_max;
 	spin_unlock(&partid_max_lock);
 	for (u32 partid = 0; partid <= partid_max; partid++) {
-		ret = mpam_reprogram_ris_partid(ris, partid, &reset_cfg);
+		if (!msc->partid_to_intpartid) {
+			ret = mpam_reprogram_ris_partid(ris, partid, &reset_cfg);
+			if (ret)
+				return ret;
+			continue;
+		}
+
+		if (!test_bit(partid, msc->partid_has_entry))
+			continue;
+		ret = mpam_reprogram_ris_mapped_partid(ris, partid, &reset_cfg);
 		if (ret)
 			return ret;
 	}
@@ -2194,6 +2232,7 @@ static int __write_internal_config(void *arg)
 static void mpam_reprogram_msc(struct mpam_msc *msc)
 {
 	bool reset;
+	int ret = 0;
 	struct mpam_config *cfg;
 	struct mpam_msc_ris *ris;
 	struct mpam_write_config_arg arg;
@@ -2208,7 +2247,9 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 	list_for_each_entry_srcu(ris, &msc->ris, msc_list,
 				 srcu_read_lock_held(&mpam_srcu)) {
 		if (!mpam_is_enabled() && !ris->in_reset_state) {
-			mpam_touch_msc(msc, &mpam_reset_ris, ris);
+			ret = mpam_touch_msc(msc, &mpam_reset_ris, ris);
+			if (ret)
+				goto out_unlock;
 			ris->in_reset_state = true;
 			continue;
 		}
@@ -2217,19 +2258,48 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 		arg.ris = ris;
 		reset = true;
 		for (u32 partid = 0; partid <= mpam_partid_max; partid++) {
+			if (msc->partid_to_intpartid &&
+			    !test_bit(partid, msc->partid_has_entry))
+				continue;
+
 			cfg = &ris->vmsc->comp->cfg[partid];
 			if (!bitmap_empty(cfg->features, MPAM_FEATURE_LAST))
 				reset = false;
 
 			arg.partid = partid;
-			mpam_touch_msc(msc, __write_config, &arg);
+			if (msc->partid_to_intpartid)
+				ret = mpam_touch_msc(msc, __write_internal_config, &arg);
+			else
+				ret = mpam_touch_msc(msc, __write_config, &arg);
+			if (ret)
+				goto out_unlock;
 		}
 		ris->in_reset_state = reset;
 
 		if (mpam_has_feature(mpam_feat_msmon_mbwu, &ris->props))
 			mpam_touch_msc(msc, &mpam_restore_mbwu_state, ris);
 	}
+
+	if (msc->partid_to_intpartid) {
+		for (u32 partid = 0; partid <= mpam_partid_max; partid++) {
+			struct mpam_partid_map_arg map_arg = {
+				.msc = msc,
+				.partid = partid,
+				.intpartid = msc->partid_to_intpartid[0],
+			};
+
+			if (test_bit(partid, msc->partid_has_entry))
+				map_arg.intpartid =
+					msc->partid_to_intpartid[partid];
+			ret = mpam_touch_msc(msc, __mpam_set_partid_map, &map_arg);
+			if (ret)
+				goto out_unlock;
+		}
+	}
+out_unlock:
 	mutex_unlock(&msc->cfg_lock);
+	if (ret)
+		mpam_fail_partid_mapping();
 }
 
 static int mpam_enable_msc_ecr(void *_msc)
@@ -2887,6 +2957,23 @@ bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
 	return comp->uses_partid_narrowing;
 }
 
+bool mpam_has_partid_narrowing(void)
+{
+	return partid_narrowing_enabled;
+}
+
+bool mpam_partid_mapping_failed(void)
+{
+	return READ_ONCE(partid_mapping_failed);
+}
+
+static void mpam_fail_partid_mapping(void)
+{
+	WRITE_ONCE(partid_mapping_failed, true);
+	mpam_disable_reason = "Failed to restore MPAM controller state.";
+	schedule_work(&mpam_broken_work);
+}
+
 static bool __mpam_component_has_partid_entries(struct mpam_component *comp,
 						u16 logical_partid)
 {
@@ -3014,31 +3101,6 @@ int mpam_prepare_partid_entries(struct mpam_component *comp,
 	return 0;
 }
 
-struct mpam_partid_map_arg {
-	struct mpam_msc		*msc;
-	u16			partid;
-	u16			intpartid;
-};
-
-static int __mpam_set_partid_map(void *_arg)
-{
-	struct mpam_partid_map_arg *arg = _arg;
-	struct mpam_msc *msc = arg->msc;
-	u32 partsel;
-	int ret;
-
-	guard(mutex)(&msc->part_sel_lock);
-
-	/* MPAMCFG_INTPARTID is selected by PARTID, but not by RIS. */
-	partsel = FIELD_PREP(MPAMCFG_PART_SEL_PARTID_SEL, arg->partid);
-	ret = __mpam_part_sel_raw(partsel, msc);
-	if (ret)
-		return ret;
-
-	return mpam_write_partsel_reg(msc, INTPARTID,
-				MPAMCFG_INTPARTID_INTERNAL | arg->intpartid);
-}
-
 static int mpam_set_msc_partid_map(struct mpam_msc *msc, u16 logical_partid,
 				   u16 intpartid)
 {
@@ -3078,7 +3140,9 @@ static int mpam_configure_msc_partid(struct mpam_msc *msc, u16 logical_partid,
 			.partid = logical_partid,
 		};
 
-		mpam_copy_partid_config(&comp->cfg[logical_partid], &comp->cfg[root_partid]);
+		if (logical_partid != root_partid)
+			mpam_copy_partid_config(&comp->cfg[logical_partid],
+						&comp->cfg[root_partid]);
 
 		ret = mpam_touch_msc(msc, __write_internal_config, &arg);
 		if (ret)
@@ -3239,11 +3303,15 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 	bool changed;
 
 	lockdep_assert_held(&mpam_list_lock);
+	partid_narrowing_enabled = false;
 
 	list_for_each_entry(class, classes, classes_list) {
-		list_for_each_entry(comp, &class->components, class_list)
+		if (class->type == MPAM_CLASS_UNKNOWN)
+			continue;
+		list_for_each_entry(comp, &class->components, class_list) {
 			comp->uses_partid_narrowing =
 				mpam_component_all_mscs_narrow(comp);
+		}
 	}
 
 	/* An MSC has one mapping table, including when components share it. */
@@ -3261,6 +3329,50 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 			}
 		}
 	} while (changed);
+
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list)
+			partid_narrowing_enabled |= comp->uses_partid_narrowing;
+	}
+}
+
+static int mpam_init_msc_partid_mappings(struct mpam_msc *msc)
+{
+	u32 partid;
+	int ret;
+
+	if (!msc->partid_to_intpartid)
+		return 0;
+
+	ret = mpam_configure_msc_partid(msc, 0, 0);
+	if (ret)
+		return ret;
+
+	for (partid = 0; partid <= mpam_partid_max; partid++) {
+		u16 intpartid = msc->partid_to_intpartid[0];
+
+		ret = mpam_set_msc_partid_map(msc, partid, intpartid);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int mpam_init_partid_mappings(void)
+{
+	struct mpam_msc *msc;
+
+	guard(srcu)(&mpam_srcu);
+	list_for_each_entry_srcu(msc, &mpam_all_msc, all_msc_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		int ret = mpam_init_msc_partid_mappings(msc);
+
+		if (ret)
+			return ret;
+	}
+
+	return 0;
 }
 
 /*
@@ -3703,6 +3815,8 @@ static void mpam_enable_once(void)
 		}
 	} while (0);
 	mutex_unlock(&mpam_list_lock);
+	if (!err)
+		err = mpam_init_partid_mappings();
 	cpus_read_unlock();
 
 	if (!err) {
@@ -3918,7 +4032,11 @@ int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		list_for_each_entry_srcu(ris, &vmsc->ris, vmsc_list,
 					 srcu_read_lock_held(&mpam_srcu)) {
 			arg.ris = ris;
-			ret = mpam_touch_msc(msc, __write_config, &arg);
+			if (comp->uses_partid_narrowing)
+				ret = mpam_touch_msc(msc,
+						     __write_internal_config, &arg);
+			else
+				ret = mpam_touch_msc(msc, __write_config, &arg);
 			if (ret)
 				return ret;
 			ris->in_reset_state = false;
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 6055cf52972a5..d0c501ab94aae 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -522,6 +522,8 @@ int mpam_reset_class_locked(struct mpam_class *class);
 int mpam_apply_config(struct mpam_component *comp, u16 logical_partid,
 		      struct mpam_config *cfg);
 bool mpam_component_uses_partid_narrowing(struct mpam_component *comp);
+bool mpam_has_partid_narrowing(void);
+bool mpam_partid_mapping_failed(void);
 bool mpam_component_has_partid_entries(struct mpam_component *comp,
 				       u16 logical_partid);
 int mpam_prepare_partid_entries(struct mpam_component *comp,
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 72b4f2b2e4b6e..528159a48da4b 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -206,6 +206,8 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 		pr_warn("CDP not supported\n");
 		return -EOPNOTSUPP;
 	}
+	if (enable && mpam_has_partid_narrowing())
+		return -EOPNOTSUPP;
 
 	if (enable)
 		pr_warn("CDP is an expert feature and may cause MPAM to malfunction.\n");
@@ -1401,6 +1403,10 @@ u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 		type = CDP_DATA;
 
 	partid = resctrl_get_config_index(closid, type);
+	if (mpam_component_uses_partid_narrowing(dom->ctrl_comp) &&
+	    !mpam_component_has_partid_entries(dom->ctrl_comp, partid))
+		partid = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID,
+						  type);
 	cfg = &dom->ctrl_comp->cfg[partid];
 
 	switch (r->rid) {
@@ -1436,7 +1442,7 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type t, u32 cfg_val)
 {
 	int err;
-	u32 partid;
+	u32 partid, root_partid;
 	struct mpam_config cfg;
 	struct mpam_props *cprops;
 	struct mpam_resctrl_res *res;
@@ -1460,6 +1466,7 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 		t = CDP_DATA;
 
 	partid = resctrl_get_config_index(closid, t);
+	root_partid = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID, t);
 	if (!r->alloc_capable || partid >= resctrl_arch_get_num_closid(r)) {
 		pr_debug("Not alloc capable or computed PARTID out of range\n");
 		return -EINVAL;
@@ -1469,7 +1476,11 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 	 * Copy the current config to avoid clearing other resources when the
 	 * same component is exposed multiple times through resctrl.
 	 */
-	cfg = dom->ctrl_comp->cfg[partid];
+	if (mpam_component_uses_partid_narrowing(dom->ctrl_comp) &&
+	    !mpam_component_has_partid_entries(dom->ctrl_comp, partid))
+		cfg = dom->ctrl_comp->cfg[root_partid];
+	else
+		cfg = dom->ctrl_comp->cfg[partid];
 
 	switch (r->rid) {
 	case RDT_RESOURCE_L2:
@@ -1505,7 +1516,8 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 	return mpam_apply_config(dom->ctrl_comp, partid, &cfg);
 }
 
-static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id)
+static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id,
+					  bool group_init)
 {
 	int err;
 	struct rdt_ctrl_domain *d;
@@ -1515,8 +1527,17 @@ static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id)
 
 	if (!mpam_is_enabled())
 		return -EINVAL;
+	if (mpam_partid_mapping_failed())
+		return -EIO;
 
 	list_for_each_entry_rcu(d, &r->ctrl_domains, hdr.list) {
+		struct mpam_resctrl_dom *dom;
+
+		dom = container_of(d, struct mpam_resctrl_dom,
+				   resctrl_ctrl_dom);
+		if (group_init && id &&
+		    mpam_component_uses_partid_narrowing(dom->ctrl_comp))
+			continue;
 		for (enum resctrl_conf_type t = 0; t < CDP_NUM_TYPES; t++) {
 			struct resctrl_staged_config *cfg = &d->staged_config[t];
 
@@ -1535,36 +1556,240 @@ static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id)
 
 int resctrl_arch_init_ctrl_domains(struct rdt_resource *r, u32 logical_ctrl_id)
 {
-	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id, true);
 }
 
 int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id)
 {
-	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id, false);
 }
 
 int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
 {
-	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
+	if (mpam_has_partid_narrowing())
+		return -EOPNOTSUPP;
+
+	return resctrl_arch_update_domains_id(r, physical_ctrl_id, false);
+}
+
+static bool mpam_domain_has_staged_config(struct rdt_ctrl_domain *d)
+{
+	enum resctrl_conf_type type;
+
+	for (type = 0; type < CDP_NUM_TYPES; type++) {
+		if (d->staged_config[type].have_new_ctrl)
+			return true;
+	}
+
+	return false;
+}
+
+static int mpam_prepare_ctrl_partids(struct rdt_resource *r,
+				     u32 logical_ctrl_id)
+{
+	struct rdt_ctrl_domain *d;
+
+	list_for_each_entry_rcu(d, &r->ctrl_domains, hdr.list) {
+		struct mpam_resctrl_dom *dom;
+		u16 partids[CDP_NUM_TYPES];
+		u16 root_partids[CDP_NUM_TYPES];
+		size_t i, nr_partids = 0;
+		enum resctrl_conf_type type;
+		int ret;
+
+		if (!mpam_domain_has_staged_config(d))
+			continue;
+		dom = container_of(d, struct mpam_resctrl_dom,
+				   resctrl_ctrl_dom);
+		if (!mpam_component_uses_partid_narrowing(dom->ctrl_comp))
+			continue;
+
+		if (mpam_resctrl_hide_cdp(r->rid)) {
+			partids[nr_partids] =
+				resctrl_get_config_index(logical_ctrl_id, CDP_CODE);
+			root_partids[nr_partids++] =
+				resctrl_get_config_index(RESCTRL_RESERVED_CLOSID,
+							 CDP_CODE);
+			partids[nr_partids] =
+				resctrl_get_config_index(logical_ctrl_id, CDP_DATA);
+			root_partids[nr_partids++] =
+				resctrl_get_config_index(RESCTRL_RESERVED_CLOSID,
+							 CDP_DATA);
+		} else {
+			for (type = 0; type < CDP_NUM_TYPES; type++) {
+				if (!d->staged_config[type].have_new_ctrl)
+					continue;
+				partids[nr_partids] =
+					resctrl_get_config_index(logical_ctrl_id, type);
+				root_partids[nr_partids++] =
+					resctrl_get_config_index(RESCTRL_RESERVED_CLOSID,
+								 type);
+			}
+		}
+
+		ret = mpam_prepare_partid_entries(dom->ctrl_comp, partids, nr_partids);
+		if (ret)
+			return ret;
+		for (i = 0; i < nr_partids; i++) {
+			ret = mpam_configure_pending_partid(dom->ctrl_comp,
+							    partids[i],
+							    root_partids[i]);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
+enum mpam_partid_op {
+	MPAM_PARTID_COMMIT,
+	MPAM_PARTID_FINISH,
+	MPAM_PARTID_ABORT,
+	MPAM_PARTID_RELEASE,
+};
+
+static int mpam_component_partid_op(struct mpam_component *comp, u32 logical_ctrl_id,
+				    enum mpam_partid_op op)
+{
+	u16 partids[CDP_NUM_TYPES];
+	u16 root_partids[CDP_NUM_TYPES];
+	size_t i, nr_partids = 0;
+	int error = 0;
+
+	if (!mpam_component_uses_partid_narrowing(comp))
+		return 0;
+
+	if (cdp_enabled) {
+		partids[nr_partids++] =
+			resctrl_get_config_index(logical_ctrl_id, CDP_CODE);
+		root_partids[0] =
+			resctrl_get_config_index(RESCTRL_RESERVED_CLOSID,
+						 CDP_CODE);
+		partids[nr_partids++] =
+			resctrl_get_config_index(logical_ctrl_id, CDP_DATA);
+		root_partids[1] =
+			resctrl_get_config_index(RESCTRL_RESERVED_CLOSID,
+						 CDP_DATA);
+	} else {
+		partids[nr_partids++] = logical_ctrl_id;
+		root_partids[0] = RESCTRL_RESERVED_CLOSID;
+	}
+
+	for (i = 0; i < nr_partids; i++) {
+		int ret;
+
+		switch (op) {
+		case MPAM_PARTID_COMMIT:
+			ret = mpam_commit_partid(comp, partids[i]);
+			break;
+		case MPAM_PARTID_FINISH:
+			mpam_finish_partid(comp, partids[i]);
+			ret = 0;
+			break;
+		case MPAM_PARTID_ABORT:
+			ret = mpam_abort_partid(comp, partids[i],
+						root_partids[i]);
+			break;
+		case MPAM_PARTID_RELEASE:
+			ret = mpam_release_partid(comp, partids[i],
+						  root_partids[i]);
+			break;
+		default:
+			return -EINVAL;
+		}
+		if (ret) {
+			if (op != MPAM_PARTID_ABORT)
+				return ret;
+			if (!error)
+				error = ret;
+		}
+	}
+
+	return error;
+}
+
+static int mpam_all_components_partid_op(u32 logical_ctrl_id,
+					 enum mpam_partid_op op)
+{
+	struct mpam_resctrl_res *res;
+	enum resctrl_res_level rid;
+	int error = 0;
+
+	for_each_mpam_resctrl_control(res, rid) {
+		struct mpam_component *comp;
+		int ret;
+
+		if (!res->class || !res->resctrl_res.alloc_capable)
+			continue;
+		list_for_each_entry(comp, &res->class->components, class_list) {
+			ret = mpam_component_partid_op(comp, logical_ctrl_id, op);
+			if (ret) {
+				if (op != MPAM_PARTID_ABORT)
+					return ret;
+				if (!error)
+					error = ret;
+			}
+		}
+	}
+
+	return error;
 }
 
 int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id)
 {
+	struct mpam_resctrl_res *res;
+	enum resctrl_res_level rid;
+	int ret;
+
+	if (mpam_partid_mapping_failed())
+		return -EIO;
+	if (!logical_ctrl_id)
+		return 0;
+
+	for_each_mpam_resctrl_control(res, rid) {
+		struct rdt_resource *r = &res->resctrl_res;
+
+		if (!r->alloc_capable)
+			continue;
+		ret = mpam_prepare_ctrl_partids(r, logical_ctrl_id);
+		if (ret)
+			goto abort;
+	}
+
 	return 0;
+
+abort:
+	if (mpam_all_components_partid_op(logical_ctrl_id, MPAM_PARTID_ABORT))
+		pr_warn("Failed to abort partially prepared CLOSID %u\n",
+			logical_ctrl_id);
+	return ret;
 }
 
 int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id)
 {
-	return 0;
+	int ret;
+
+	ret = mpam_all_components_partid_op(logical_ctrl_id, MPAM_PARTID_COMMIT);
+	if (ret)
+		return ret;
+
+	return mpam_all_components_partid_op(logical_ctrl_id, MPAM_PARTID_FINISH);
 }
 
 void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
 {
+	int ret;
+
+	ret = mpam_all_components_partid_op(logical_ctrl_id, MPAM_PARTID_ABORT);
+	if (ret)
+		pr_warn("Failed to abort CLOSID %u mapping: %d\n", logical_ctrl_id,
+			ret);
 }
 
 int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id)
 {
-	return 0;
+	return mpam_all_components_partid_op(logical_ctrl_id, MPAM_PARTID_RELEASE);
 }
 
 void resctrl_arch_reset_all_ctrls(struct rdt_resource *r)
-- 
2.39.2 (Apple Git-143)

