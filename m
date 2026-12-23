Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997368;
	b=TiUeVq0PHz3LgWvh7m1cu/lrVDuliBVlslHsjYWEBuYqj96z+fetd518ur2RsJZI5YBP
	 yFpl3K4PNopWlYljWKMSUHtzu8Sjl1TvhwIlHpbIvfRMgQ8FsX82IxowCiUfrl+p6MJCj
	 HMsgy7AXtLsELMqh6cCYnY8URpMK3e266+7L5iPmFXQn1MEbfY9BGznhs57zCAD5hzJrb
	 GaPNvbjbHkcDgsfjz0N9FrJ9lOzkdtlDP/IHrxEs/nkh4tNZKWsdFQ5TyU+e0CG98LPO8
	 g8+YX0Lt4zI1M5EX1bZHfAsxh1FWxMw+GxOLPsZo7HGF9MpVLtJWwLmjvfbBYc0yMOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BVpvCbsUbTW9Hqi09bg5adSHvXdFrQoaQ5uObu6sKF8=;
	b=l6/RItYoHuP6+B1LKjxS7TmE++pjZl42ROgoaRhKjkkDvocGMZYTkAhqTCYrzezjaItz
	 oFAFMjWHAgklmZC7BWnMfj06VNfhfua7sU98qT9M3iZwWf7VcOV4DS173xRwVKyYtxxJu
	 dWVxyqwL6MA+DKYqCYvgUPSizlfIdwf+2FGgt1txRNXLKY3R8FzcFqWudyO1HqBcPrsUx
	 pVxE+dUj97hLo1O3zTmSU0W9xsiq1YLMXe3sdzIz8bAomeDQksOy0UaEKl8q7PrGha9Da
	 d/rnIOfyLZdCS5JYC88aiHFOqHxNgPkpruX/t02hiadHyp+4Omo7jwzJXo6mVb70brw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="lO/K9TAA";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3FE606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3FE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lO/K9TAA
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f156ce1844so798626b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997367; x=1798602167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BVpvCbsUbTW9Hqi09bg5adSHvXdFrQoaQ5uObu6sKF8=;
        b=lO/K9TAAicAqnSVW7guKauG7+dTNZ1JEqbxVeZ89B7xjwm4e/Aitv9lO8wCEWOUNZ0
         KCspluHg1+/AXHkQ7k8OglMx536QjTRkRzrzGKGwT1wLSxA+oOlkgihG1A6K+LV48Upj
         E8tYGoXGbEEyT8EShf/IZjQpdXGcQHdjd0QObsjjSg6BWxOLCSov+QHCRtXzjcz+x2tK
         zKgrQJvCfYoXuOnblbL79J3wDjQlVX0euoWohH/7utbH+/8lZ3Nchw64zfvuCMGhEVCB
         fiWxUDPn2HnDt7ozTcNZWfTgc5woEtJECWWJ0hXiIZomq9Wh6pwsw2GyJGCP+qQNwyi1
         QlKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997367; x=1798602167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BVpvCbsUbTW9Hqi09bg5adSHvXdFrQoaQ5uObu6sKF8=;
        b=H0QIZYhjCLC+nSwoztODmZqiDUvsg33lSFGlIGIKMfsYU7ErH/JyPqcQoOkzS7dQoR
         BKXsZrrpsQ48LCWEmKj9OlgMdhwKpGZioeNDPmG14j/wVZk/f3O5qhbbhS/II9RZgYX/
         H5w4+HxErVX1VMod2QKE1Qom8ORjoMXJC16uSvpDTU3a9le2zr+BTPJ2RAgnRc5KF/uz
         kALpog3G1fOhzxsxH5BYS2hhjX7MUCfm9jY8D6bc4D8/LTLxudXaf2fQbxNwDCur9P39
         JscKKP9vOPg9A7dh9GTKqG8A/BYSylMcZ0/jkdA/GnNiWJlI9JI7qvZuAvQpBI70jxqx
         l9vw==
X-Forwarded-Encrypted: i=1; AL+hErF4PYiHY0n4TkhwbyaS5mjbqYDeIDQhNOZT055U6dwVLFlxN5NTDRcvfwvvqYHrya7nQ10BwPENv3fo1ZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxoC9H5GE9xOOnZGh+uBHrEDkQWQYcnUvaTBPMW1YDsUS8hMRt
	DTCat8mWsliNj1i0iNsXs5rA5YItT4ZXrPFZ9LTcF5yw2GehsLUK/JUkY7140zkEbJk=
X-Gm-Gg: AZFdTZev3a3rMBU54pZ1aiTFykAPDPgBnuQ35tbxTk71GV3Uexjj4A82dLtI3taDJ2x
	xSXjbIpLEx5yltyFZSBoiIhgSmk9j3F2wvj7dnPWykzKrvBChx659Y9WDptL0NlQuILM7ITbAIp
	pWtlOxigUOFllqE2PGyXYrEk262bE4vfV6f/69KMU2DmjG4MfIvdzk8nWCPflL1XgWZiM19PZX+
	1LjT6mbXoUoCVc/2WMRjBijuitiSx2UMvA5rJbUsjAhzmBTaMdMOZJWyqXzH/OfVF3yUSNLodFM
	L6k/3XNYR7Etbu6IVpfFUZb8iPw1bJ6husWTfyFuRwdGZm6S9jx0Rv1nmFE3Cpp0YivMmU523Pt
	USNtT2dIIrowO28jof86OF9dzbkjyekAUle24FX90th7sAAIxt/rGMt5EGC7Q5UMezyIs9rcGjT
	QK2amQ59uSdGIv5QcUh2OCLpHwTO1V+wJ+qE+l6FCYvRQTlbJf6PnoT6z9PUEFaW23o5gyzmEyP
	zqBj89KR5PSYBArEL+xO9/cQz9FPqEdyTdTi4OYLqyunGs3QSMyrKsCL1TsvMkfqa0cDvGW6sYX
	j+6RtlDc6Ft6FFspGou2QyFP2c9XZ4MXuxPezrf6H6WLsGF3Qa3myMzZCL4G5F0S70bL3ZXmDiy
	OkkuF5d4aaYRX
X-Received: by 2002:a05:6a00:181c:b0:8f2:3809:5782 with SMTP id d2e1a72fcca58-8f274e34a36mr3061416b3a.58.1797997366960;
        Tue, 22 Dec 2026 19:42:46 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:46 -0800 (PST)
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
Subject: [RFC PATCH v2 20/25] arm_mpam: Map multiple request PARTIDs in one update
Date: Wed, 23 Dec 2026 11:39:15 +0800
Message-Id: <20261223033920.69380-21-cuiyunhui@bytedance.com>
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

An edit to a shared policy can change the allocations of several groups.
Apply their request mappings as one batch so a failed write can be
rolled back for all affected groups.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 78 +++++++++++++++++++++++++--------
 drivers/resctrl/mpam_internal.h |  9 ++++
 2 files changed, 68 insertions(+), 19 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bf209ddff..b703b81d5 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -4,6 +4,7 @@
 #define pr_fmt(fmt) "%s:%s: " fmt, KBUILD_MODNAME, __func__
 
 #include <linux/acpi.h>
+#include <linux/overflow.h>
 #include <linux/atomic.h>
 #include <linux/arm_mpam.h>
 #include <linux/bitfield.h>
@@ -3251,6 +3252,7 @@ struct mpam_map_update {
 	struct mpam_component	*scope;
 	void			*old;
 	void			*target;
+	u16			reqpartid;
 	bool			prepared;
 };
 
@@ -3269,6 +3271,7 @@ struct mpam_map_change {
 	struct list_head	list;
 	struct mpam_msc		*msc;
 	struct mpam_component	*scope;
+	u16			reqpartid;
 	u16			old_intpartid;
 	u16			target_intpartid;
 	bool			attempted;
@@ -3365,6 +3368,7 @@ static int mpam_snapshot_policy_maps(struct mpam_map_update *update,
 
 		change->msc = msc;
 		change->scope = scope;
+		change->reqpartid = reqpartid;
 		change->target_intpartid = target;
 		list_add_tail(&change->list, changes);
 		ret = mpam_access_policy_map(msc, reqpartid, &change->old_intpartid,
@@ -3380,7 +3384,7 @@ static int mpam_snapshot_policy_maps(struct mpam_map_update *update,
 	return 0;
 }
 
-static int mpam_commit_policy_maps(u16 reqpartid, struct list_head *changes)
+static int mpam_commit_policy_maps(struct list_head *changes)
 {
 	struct mpam_map_change *change;
 	int ret;
@@ -3390,7 +3394,7 @@ static int mpam_commit_policy_maps(u16 reqpartid, struct list_head *changes)
 			continue;
 
 		change->attempted = true;
-		ret = mpam_access_policy_map(change->msc, reqpartid,
+		ret = mpam_access_policy_map(change->msc, change->reqpartid,
 					     &change->target_intpartid, true);
 		if (ret)
 			goto restore;
@@ -3403,7 +3407,7 @@ static int mpam_commit_policy_maps(u16 reqpartid, struct list_head *changes)
 	list_for_each_entry_reverse(change, changes, list) {
 		if (!change->attempted)
 			continue;
-		if (mpam_access_policy_map(change->msc, reqpartid,
+		if (mpam_access_policy_map(change->msc, change->reqpartid,
 					   &change->old_intpartid, true)) {
 			change->scope->policy_mapping_failed = true;
 			ret = -EIO;
@@ -3437,6 +3441,7 @@ static int mpam_prepare_policy_maps(u16 reqpartid,
 			return -EINVAL;
 
 		update->scope = scope;
+		update->reqpartid = reqpartid;
 		update->target = policy;
 		if (!policy && !unbind)
 			update->target = xa_mk_value(0);
@@ -3485,42 +3490,53 @@ static void mpam_publish_policy_binding(struct mpam_map_update *update,
 		new->nr_bindings++;
 }
 
-static int mpam_change_policy_scopes(u16 reqpartid,
-				     const struct mpam_policy_selection *selection,
-				     unsigned int count, bool unbind,
-				     struct list_head *mscs)
+/* Each binding set owns a distinct request PARTID. */
+static int mpam_change_policy_sets(const struct mpam_policy_binding *bindings,
+				   unsigned int count, struct list_head *mscs)
 {
 	struct mpam_map_change *change, *tmp;
 	struct mpam_map_update *updates;
+	unsigned int total = 0, prepared = 0, i;
 	LIST_HEAD(changes);
-	unsigned int i;
 	int ret;
 
-	if (!reqpartid)
-		return -EINVAL;
-	if (!count)
+	for (i = 0; i < count; i++) {
+		if (!bindings[i].reqpartid)
+			return -EINVAL;
+		if (check_add_overflow(total, bindings[i].count, &total))
+			return -EOVERFLOW;
+	}
+	if (!total)
 		return 0;
 
-	updates = kcalloc(count, sizeof(*updates), GFP_KERNEL);
+	updates = kcalloc(total, sizeof(*updates), GFP_KERNEL);
 	if (!updates)
 		return -ENOMEM;
 
 	guard(mutex)(&mpam_policy_lock);
-	ret = mpam_prepare_policy_maps(reqpartid, selection, count, unbind, mscs,
-				       updates, &changes);
+	ret = 0;
+	for (i = 0; i < count; i++) {
+		const struct mpam_policy_binding *binding = &bindings[i];
+
+		ret = mpam_prepare_policy_maps(binding->reqpartid, binding->selection,
+					       binding->count, binding->retire, mscs,
+					       &updates[prepared], &changes);
+		prepared += binding->count;
+		if (ret)
+			break;
+	}
 	if (!ret)
-		ret = mpam_commit_policy_maps(reqpartid, &changes);
+		ret = mpam_commit_policy_maps(&changes);
 
-	for (i = 0; i < count; i++) {
+	for (i = 0; i < prepared; i++) {
 		struct mpam_map_update *update = &updates[i];
 
 		if (!update->prepared)
 			continue;
-
 		if (ret)
-			xa_release(&update->scope->policy_bindings, reqpartid);
+			xa_release(&update->scope->policy_bindings, update->reqpartid);
 		else
-			mpam_publish_policy_binding(update, reqpartid);
+			mpam_publish_policy_binding(update, update->reqpartid);
 	}
 	list_for_each_entry_safe(change, tmp, &changes, list) {
 		list_del(&change->list);
@@ -3530,6 +3546,30 @@ static int mpam_change_policy_scopes(u16 reqpartid,
 	return ret;
 }
 
+static int mpam_change_policy_scopes(u16 reqpartid,
+				     const struct mpam_policy_selection *selection,
+				     unsigned int count, bool retire,
+				     struct list_head *mscs)
+{
+	const struct mpam_policy_binding binding = {
+		.selection = selection, .count = count,
+		.reqpartid = reqpartid, .retire = retire,
+	};
+
+	return mpam_change_policy_sets(&binding, 1, mscs);
+}
+
+int mpam_change_policy_batch(const struct mpam_policy_binding *bindings,
+			     unsigned int count)
+{
+	lockdep_assert_cpus_held();
+	if (!mpam_is_enabled())
+		return -EIO;
+
+	guard(srcu)(&mpam_srcu);
+	return mpam_change_policy_sets(bindings, count, &mpam_all_msc);
+}
+
 int mpam_change_policy_bindings(u16 reqpartid,
 				const struct mpam_policy_selection *selection,
 				unsigned int nr_selections, bool unbind)
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 60bd83393..cbf8af481 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -392,6 +392,13 @@ struct mpam_policy_control {
 	struct mpam_config	cfg;
 };
 
+struct mpam_policy_binding {
+	const struct mpam_policy_selection	*selection;
+	unsigned int				count;
+	u16					reqpartid;
+	bool					retire;
+};
+
 struct mpam_component {
 	u32			comp_id;
 
@@ -559,6 +566,8 @@ int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
 int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid);
 void mpam_policy_disable(void);
+int mpam_change_policy_batch(const struct mpam_policy_binding *bindings,
+			     unsigned int count);
 struct mpam_policy *mpam_get_shared_policy(struct mpam_component *scope,
 					   const struct mpam_policy_control *controls,
 					   unsigned int count);
-- 
2.39.2 (Apple Git-143)

