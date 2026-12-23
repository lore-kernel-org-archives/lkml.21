Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997281;
	b=jVG11RiWRArY+fm2qAoay4XVd0W8A1XKBu8g/h7U4jhP5eS7CNy36en67JSZsXXrC7vQ
	 GxhFrrrUjTHtHwKEnh7e0e4LNOx0VeVvcrOSRx0i3KZp2wVnZuqndZYj3jnSd9mRhS21X
	 gpe30cMUrduTYYS5569Y8mDWKaZ9Gt11FBA+jSTJNNAwOwAU/2qfyAg5eSv3ZzZXm+7dL
	 ezWGf4AARko9ZSioC8Bwp00bubBndfLt1ULa0AwRDFeSP2Yli8iFArfYOSu8u0zGu5jjv
	 POwXNvvj4z1FU8DOhKLtGMFt2Lz3LWOtVnlsMzq45u23puqFUmgakPDw0Qn54x/eGMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rdssAP76iu8TvA4XaquKn7w8fF7pPTURjxuLEPBAuGc=;
	b=g6ACV5Qw/YRHtK2mmwhWMUb6/ZsoChJPeSpAwigtcGeCpMnfPAcH34/nsg/lHD2xJojC
	 PhIjd8IwbcnpamyayY5Vk5WtIgW7Gr8/FCYbg8Shi3diyXkT5agzqMqbqiBG0yIFzzW9e
	 OtGeSQ+cCA8W1pu58+11hXdtXJgKtDOx4jwGAl89EV1XpCUDL5+27hCLryI7Ct+0y8aJK
	 QAXFGbofzQQMJTPldESJCq9OJtYO387fqBaHwgsEVRPS+vl00/ETwS6iJDfVZI4s/WLrw
	 Up8gT0Li1VRc3ZaK5OTDD4rq00KFoGX3fID0D0RgVdK88VNqESoCh2A5ZbPJBcRubNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZrULx+7o;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F32606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F32606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZrULx+7o
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f24950ad78so746181b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997281; x=1798602081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdssAP76iu8TvA4XaquKn7w8fF7pPTURjxuLEPBAuGc=;
        b=ZrULx+7ojeiuPGyfclm6haWYpnEjN2ai8forf5rjnE8vuVmqy1jUXIaRmOLqswaMNu
         ZkMfIFCQVrLGs0UHvCaxAWAhKm2Pj4NP5mgAxo6HYAf3R5wVKDeDyvLKHVZgYWIE0Dgg
         f4eCUZsbCxSzn8AC66q76oPsHhijT4Bj9e9cxQdCBd0lyhx0Xdtnhvt1msVXD0tuekdE
         MD96WBBebUfQ5b0pkO4NXcrlx+ucEB5hUfMz1KyJdOJTjJlfrwnNIorrfjv+EZlgRUwc
         lnhiIq/+Iu/h/wD7f0cqhqGBbLPkXh0/9c5JcdIqV74AhUSnozWGPGeo3ORiOU+qSTf0
         ot2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997281; x=1798602081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rdssAP76iu8TvA4XaquKn7w8fF7pPTURjxuLEPBAuGc=;
        b=ktUtLr8Qg/pdP5NKSDbAvSBNn2KLxQXegNG0crLaNnM1NBcAnOPNjIGWRq61I5ZY1D
         tpqkQRa5vyBPLGwAPFyrMnAmysplhBidAw98kgHZrQ/vlxnYgbxICY6+4KbmwaqMmaNH
         pit1Kwyfad2hSo1U19vjxielYSLH0qTPXzVHVc6hiJKDk0d2UMMPgfVw6l2/6Am7KkhN
         TGvGBr/05Ptm4T+JUUOBp7yEesAf16qMrwjDWbiReRANbvzYJeP+RqkGCKvYwCZvWAQX
         HsxnXLCijdC8nkwhCHjb7NQKOHLmt0Vq4cTVN9t5uQktXUsNDNC5T1wnsqmoz1BtChzr
         lYgw==
X-Forwarded-Encrypted: i=1; AL+hErEC/1ZXEnwi48jl2T7UL7aqFyhwNRa0noAMtcdS7H13wrn2qNkoN0a9r5CFZRzC9hznTfX/MZIJW8Aw7TM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDpQnDi5zOAZMeLfBe/vaQs9LXkoGHVi3AzQS9wC/AxrbSYqPd
	xIoOT2oCOtX3jctuOhYi9kHoFDeDoO0xfNXZoOYJQEGFJ09HiTpyelsFxnLrTy/9gfk=
X-Gm-Gg: AZFdTZerLf/aKftH1Zl1jF8YJiabifvp11uwSwC8kH2qDMdThrkYAixuA7BYLEiCKIa
	owBQ2Ea7Z4liQtPhZG3LFEMh99HXK21T7snlwQcDvZQ8f77wK+Rer2A4m4Gpj5QEGunf5f7V9j3
	OkKsCqRwmiVqyNzyXpMgzhaxFucUT3ldb8bAw+oo8uHyssNA4yjCbvyOQmCbyo+31tl57ay2218
	UbAKaYlNhckT2P10pkA4UQZsuCuLp0tDLvX6I5Cv06BzSkhEi+FHBpOVKan3D002kc8zPnqaZKF
	B0kL6Yo0JdwWO4KO7YJA1saFrln6YTd0cbDs7fFjYX87xsWg7fmdK0/BoTnDkdm/Wqm0FkIHr6C
	Wx3hD+GY/XYm8WJLGrfmH3kjGCLLQkv8BzQfSiTMg7cGvhZ2LWULs77DPvkE4Uuhn5aNuvU/IzJ
	jf6oxNJv9Awjq7HMnDw99pnhUvNPGwYmivoNnS51NKEPYFg0wkmztWc1W46q/jvdEYPT1Ai8TkN
	L78q0j1k8gOFdEbOy+oHYSpm/IjKIOPDMVMhFTb2AqESLkgNmvf9vb/I9VhXIS4Rc8Xvaov370r
	AJG7+1cDNPiaG2TuPIsxIn5Gy+R/ELMUUBkjmlGOBHHQDb1oyYc+bHuHuLGCKpged95z9c46bsf
	qgwK5ftiFn6ik
X-Received: by 2002:a05:6a00:4219:b0:8df:f722:c19c with SMTP id d2e1a72fcca58-8f274e0dafdmr3449876b3a.57.1797997280666;
        Tue, 22 Dec 2026 19:41:20 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:20 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 11/25] arm_mpam: Set the request PARTID limit for policy groups
Date: Wed, 23 Dec 2026 11:39:06 +0800
Message-Id: <20261223033920.69380-12-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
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

Separating request PARTIDs from allocation entries gives policy groups a
wider request range. That range still has to fit all requestors and
MSCs, including the internal range of any narrowing resource that
requires identity mappings.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 68 ++++++++++++++++++++++++++-------
 drivers/resctrl/mpam_internal.h |  1 +
 2 files changed, 56 insertions(+), 13 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bf62b5cb2..ffa4e542f 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -158,6 +158,7 @@ static DEFINE_MUTEX(mpam_cpuhp_state_lock);
  * Generating traffic outside this range will result in screaming interrupts.
  */
 u16 mpam_partid_max;
+u16 mpam_policy_partid_max;
 u8 mpam_pmg_max;
 static bool partid_max_init, partid_max_published;
 static DEFINE_SPINLOCK(partid_max_lock);
@@ -287,6 +288,14 @@ static void mpam_assert_partid_sizes_fixed(void)
 		WARN_ON_ONCE(!partid_max_published);
 }
 
+static u16 mpam_component_cfg_max(struct mpam_component *comp)
+{
+	if (!comp->partid_scope || comp->partid_scope->scope_nr_intpartids > 1)
+		return mpam_partid_max;
+
+	return mpam_policy_partid_max;
+}
+
 static int __mpam_read_reg(struct mpam_msc *msc, u16 reg, u32 *res)
 {
 
@@ -469,14 +478,16 @@ int mpam_register_requestor(u16 partid_max, u8 pmg_max)
 	guard(spinlock)(&partid_max_lock);
 	if (!partid_max_init) {
 		mpam_partid_max = partid_max;
+		mpam_policy_partid_max = partid_max;
 		mpam_pmg_max = pmg_max;
 		partid_max_init = true;
 	} else if (!partid_max_published) {
 		mpam_partid_max = min(mpam_partid_max, partid_max);
+		mpam_policy_partid_max = min(mpam_policy_partid_max, partid_max);
 		mpam_pmg_max = min(mpam_pmg_max, pmg_max);
 	} else {
 		/* New requestors can't lower the values */
-		if (partid_max < mpam_partid_max || pmg_max < mpam_pmg_max)
+		if (partid_max < mpam_policy_partid_max || pmg_max < mpam_pmg_max)
 			return -EBUSY;
 	}
 
@@ -2121,7 +2132,7 @@ static int mpam_reset_ris(void *arg)
 		return 0;
 
 	spin_lock(&partid_max_lock);
-	partid_max = mpam_partid_max;
+	partid_max = mpam_component_cfg_max(ris->vmsc->comp);
 	spin_unlock(&partid_max_lock);
 	for (u32 partid = 0; partid <= partid_max; partid++) {
 		ret = mpam_reprogram_ris_partid(ris, partid, &reset_cfg);
@@ -2189,6 +2200,8 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 	mutex_lock(&msc->cfg_lock);
 	list_for_each_entry_srcu(ris, &msc->ris, msc_list,
 				 srcu_read_lock_held(&mpam_srcu)) {
+		u16 partid_max = mpam_component_cfg_max(ris->vmsc->comp);
+
 		if (!mpam_is_enabled() && !ris->in_reset_state) {
 			mpam_touch_msc(msc, &mpam_reset_ris, ris);
 			ris->in_reset_state = true;
@@ -2198,7 +2211,7 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 		arg.comp = ris->vmsc->comp;
 		arg.ris = ris;
 		reset = true;
-		for (u32 partid = 0; partid <= mpam_partid_max; partid++) {
+		for (u32 partid = 0; partid <= partid_max; partid++) {
 			cfg = &ris->vmsc->comp->cfg[partid];
 			if (!bitmap_empty(cfg->features, MPAM_FEATURE_LAST))
 				reset = false;
@@ -2949,6 +2962,35 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 				comp->scope_nr_intpartids = 0;
 }
 
+static u16 mpam_limit_policy_partids(struct list_head *mscs, u16 legacy_max)
+{
+	struct mpam_msc_ris *ris;
+	struct mpam_msc *msc;
+	u16 max = U16_MAX;
+	bool capable = false;
+
+	lockdep_assert_held(&mpam_list_lock);
+	list_for_each_entry(msc, mscs, all_msc_list) {
+		max = min(max, msc->partid_max);
+		list_for_each_entry(ris, &msc->ris, msc_list) {
+			struct mpam_component *scope = ris->vmsc->comp->partid_scope;
+
+			if (!FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr))
+				continue;
+
+			/* The firmware-described RIS could not be configured. */
+			if (!ris->nr_intpartids)
+				return legacy_max;
+			if (scope->scope_nr_intpartids > 1)
+				capable = true;
+			else
+				max = min_t(u16, max, ris->nr_intpartids - 1);
+		}
+	}
+
+	return capable ? max : legacy_max;
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
@@ -3190,7 +3232,7 @@ static void mpam_reset_component_cfg(struct mpam_component *comp)
 	if (!comp->cfg)
 		return;
 
-	for (i = 0; i <= mpam_partid_max; i++) {
+	for (i = 0; i <= mpam_component_cfg_max(comp); i++) {
 		comp->cfg[i] = (struct mpam_config) {};
 		if (cprops->cpbm_wd)
 			comp->cfg[i].cpbm = GENMASK(cprops->cpbm_wd - 1, 0);
@@ -3210,7 +3252,7 @@ static int __allocate_component_cfg(struct mpam_component *comp)
 	if (comp->cfg)
 		return 0;
 
-	comp->cfg = kvzalloc_objs(*comp->cfg, mpam_partid_max + 1);
+	comp->cfg = kvzalloc_objs(*comp->cfg, mpam_component_cfg_max(comp) + 1);
 	if (!comp->cfg)
 		return -ENOMEM;
 
@@ -3274,16 +3316,9 @@ static int mpam_allocate_config(void)
 
 static void mpam_enable_once(struct work_struct *work)
 {
+	u16 policy_limit;
 	int err;
 
-	/*
-	 * Once the cpuhp callbacks have been changed, mpam_partid_max can no
-	 * longer change.
-	 */
-	spin_lock(&partid_max_lock);
-	partid_max_published = true;
-	spin_unlock(&partid_max_lock);
-
 	/*
 	 * If all the MSC have been probed, enabling the IRQs happens next.
 	 * That involves cross-calling to a CPU that can reach the MSC, and
@@ -3295,6 +3330,13 @@ static void mpam_enable_once(struct work_struct *work)
 		mpam_enable_merge_features(&mpam_classes);
 		mpam_build_partid_scopes(&mpam_classes, &mpam_all_msc);
 
+		policy_limit = mpam_limit_policy_partids(&mpam_all_msc,
+							 READ_ONCE(mpam_partid_max));
+		spin_lock(&partid_max_lock);
+		mpam_policy_partid_max = min(mpam_policy_partid_max, policy_limit);
+		partid_max_published = true;
+		spin_unlock(&partid_max_lock);
+
 		err = mpam_register_irqs();
 		if (err) {
 			pr_warn("Failed to register irqs: %d\n", err);
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 8bfc67997..e5a06aaeb 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -510,6 +510,7 @@ extern struct list_head mpam_classes;
 
 /* System wide partid/pmg values */
 extern u16 mpam_partid_max;
+extern u16 mpam_policy_partid_max;
 extern u8 mpam_pmg_max;
 
 void mpam_disable(struct work_struct *work);
-- 
2.39.2 (Apple Git-143)

