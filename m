Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997233;
	b=coTejq5xy1lfM+57eqIGRa4DMEFmHACXMEr+v5PXqCBwRD8MS6hKkGIDxb0LJnSUMb31
	 afAtHZHslRPJNH1qLrhYWJJAi4u4LRZKh0VP0pGjq17kxr2dHYcVUaU2KZTTbluhm+Sdp
	 ZEU1R8XwqMrbCgeSeeR042fnFIO5q3lWj5oN5VXYZr+taFXl22IMX/qvpj/FC7y43/PIa
	 fez2iAav9ld9nF3MIr4I7lrOwH6oWcdqAxnZEvE4dxB+NRrHF9skCQt1QLWzul1qBQScn
	 3Pkfx734+u2x/9k6MtBl5ljVqBl/Zh5iqAsTI+yxgKKbCmYMLrYR0nS7PmEVJB6WOjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XTgVQCOxEedQAoLEN6OMjnKYoxMae5EuOTNkn+82Fzs=;
	b=mooo3TK1tBE9eyKwHsYYdc+C3dOieWHFlaTDz+ScKxZPMHj4/pQZ+P1CNI+4cMMjLW23
	 SrJ4mK6G0j+53qUyucdqGQhXbex8ET0UOCHN/yFUtn40c9ngm94BovnsLv7LMjLusF0H/
	 2m757q0oUTn5nb9o+Uv2U4Qef5vlLK64v0NU3VFn2r2BA/1yQqpewv6NSzDoPjcwtjJh6
	 Lqb1A4MWi5VnFAlF0+qGr35eoSKLoHbNS4sLIqtJLjMIFQci7dYpL5sw+Kkcs5W1jWmdl
	 CVtMgyBTR/LPrl4/pDEepu/P8rUnvhnwiso3Eui6LeK8PQ7zgPplcd9nMWcgbZ7HWiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="kVhT/bT8";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2EE606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C2EE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kVhT/bT8
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce3f051738eso939926a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997233; x=1798602033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTgVQCOxEedQAoLEN6OMjnKYoxMae5EuOTNkn+82Fzs=;
        b=kVhT/bT8+HRh+HfTMXujFETDo7y8meRnhH9hiHD+4gQoOBWgLlkJ4mxNhQbaMXw5Ld
         PQQdzqCv/BH17bNXJSGyItFYgRJwRVUAA/Ow4JbC0sFcuQxhVzeecYf5Ogw8oGofIjhq
         mMmMymk068zPlI12ZZK/K261ZNb7XU3LojnR6rpmZDymJ+3dsa0MpQpBeyMSEJYZsyK6
         tYeXRAglTGjuT8cJQ5CLhi6xrJedm6LfiglDXDCGlJzzU+OSQ3hL3/eFyJO9ciU5OoUs
         FPQ1bqQkscRxVCYeY8htmTpMUJvKo1uR/MX5sFqOysfS5gZnkXhwRa7nBakUVAeCfrUB
         xZTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997233; x=1798602033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTgVQCOxEedQAoLEN6OMjnKYoxMae5EuOTNkn+82Fzs=;
        b=YjOymLAEorogTP8/U0ahmKgLcfm6pV83tUhyBrc6ECyRPgbdg8UqeOmGyJQDWEgJC0
         qzb7aWYUikW5/ExqM1mRqCE3/T50N2CkKDaALGmZEc2gv8UyGEbIe7WUQTEyT/kbizdg
         e76/R+M4HyeZqSlzyEmoZY7yv9YMOo/tjxzIufgpwAgC+uIER2AqMnAe8BfVLmlVGPpe
         UWc2uVQqDEgm76hfLpZJ0Q6lhxUgYRAqU6WO1K+WW2imQzFrLTP8P2wRQsJinqcIA18s
         LnHgzq+0RMR3+MbWTWIJEAYrShqSUEt7WkmAs954s1n5/4f5NWRq6K7V99V34CFwy7TN
         dd9g==
X-Forwarded-Encrypted: i=1; AL+hErFIjweRy/TO4OeuC+LDDoOsQgqSNjj07JlyiejT9g5B4g0ydhr2Mxbqd/qtFJxxIH18twmgfsS+ueyNec4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGezQWWdom5/2QPwXwlbOAb0aNEyEvA0otUcT65/JxuGyOfPelq
	LUMhqBkIeKOXZX1P3uPz9ix0YAAncBE4CHD5GpYe5DyWQ59NzzW09jYmU0JbPQeRdec=
X-Gm-Gg: AZFdTZd1Ttb01PvymOStBY3nHUrpMZkITecft7U+IRPvfhjUACNKdKVhZyATOo1Ry/3
	67aGDidwcKNXtL30XE+YI79OdceJ2T1CkjNKlgM+0GnyQfAUELBx5u8sz9pdzhW9fOQKkj1LawR
	lv4vdlPd5jaJJZYmZcpxl4i4Gwb19LEuoGDf2S5S9+gFsxa4/fHeDZq08VartujAYvmEToJZoyy
	IQ3d55PSBdbhCDp2jtD9rHyPRwQFEz6mD8LsJa7PF8F/oi1rj1uDxh9zf02hGgHmeBlnC3w5/6G
	Zmp39LIeK21C2zwESMOdi4cA1T8REs2vWj+Oe9ga6/M93/ltEesAw17ffdRPIaJ1mEOc/Nfc9qM
	UA/LPnNQnkhrcTg2oK9yO4Soz0eWWVSjWrLIzw8/Mf1+WboMN0vwuCurfdLYidVOfz2aZ2nWxZc
	aknjriZSW7+H+ZmQ1OKbHksqsuDzQ9uHH1vI/MPzAi3LtUN9D5p+hHtuwEhymisT9tikiwu/GP6
	1L/h6YpF5pxKwsaWjqZ9ooRRfU9OldE99rh+Chz46UlFrrX7GcCt64f1GIyW7XXVrNm9N5uqKec
	MBrrdF70Pm77IZEi5onS/KkrZCxO23uWERH7jGny0upjNJZNFySxrHhjrzfoqXFt/sX9rBgDgCM
	2FyfkatkUzyw4i7e15/wQ/cssz9ym7HVf9w==
X-Received: by 2002:a17:90b:3d92:b0:3b9:58d1:660 with SMTP id 98e67ed59e1d1-3bbbb7c3b3dmr3160833a91.37.1797997232195;
        Tue, 22 Dec 2026 19:40:32 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:31 -0800 (PST)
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
Subject: [RFC PATCH v2 06/25] resctrl: Enable named policies with -o policy
Date: Wed, 23 Dec 2026 11:39:01 +0800
Message-Id: <20261223033920.69380-7-cuiyunhui@bytedance.com>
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

Make named policies opt-in so existing resctrl mounts retain their
allocation behavior. Policy mounts show the effective settings in
managed groups' schemata and support only shareable mode. Reject CDP and
mba_MBps until named policies can honor their allocation rules.

Pair architecture setup and cleanup with the mount lifetime, and record
cleanup failures so later mounts cannot reuse stale allocations.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/ctrlmondata.c |  9 ++++++++-
 fs/resctrl/internal.h    |  1 +
 fs/resctrl/policy.c      | 12 ++++++++++++
 fs/resctrl/rdtgroup.c    | 28 +++++++++++++++++++++++++++-
 include/linux/resctrl.h  |  3 +++
 5 files changed, 51 insertions(+), 2 deletions(-)

diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index 5ca67ef8b..718cda02a 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -323,6 +323,12 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 		return -ENOENT;
 	}
 
+	if (resctrl_policy_managed(rdtgrp)) {
+		rdt_last_cmd_puts("Change the selected policies through policy\n");
+		ret = -EOPNOTSUPP;
+		goto out_unlock;
+	}
+
 	/* Valid input requires a trailing newline */
 	if (nbytes == 0 || buf[nbytes - 1] != '\n') {
 		rdt_last_cmd_puts("schemata: Invalid input\n");
@@ -449,7 +455,8 @@ int rdtgroup_schemata_show(struct kernfs_open_file *of,
 		} else {
 			closid = rdtgrp->closid;
 			list_for_each_entry(schema, &resctrl_schema_all, list) {
-				if (closid < schema->num_closid)
+				if (closid < schema->num_closid ||
+				    resctrl_policy_managed(rdtgrp))
 					show_doms(s, schema, schema->name, closid);
 			}
 		}
diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index 69963fee4..cf5f5594f 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -42,6 +42,7 @@ struct rdt_fs_context {
 	bool				enable_cdpl3;
 	bool				enable_mba_mbps;
 	bool				enable_debug;
+	bool				enable_policy;
 };
 
 static inline struct rdt_fs_context *rdt_fc2context(struct fs_context *fc)
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
index 42240bf80..073444dfe 100644
--- a/fs/resctrl/policy.c
+++ b/fs/resctrl/policy.c
@@ -242,6 +242,7 @@ int resctrl_policy_setup(struct kernfs_node *root)
 {
 	const struct resctrl_policy_ops *ops = resctrl_find_policy_ops();
 	struct kernfs_node *groups, *policies;
+	int ret;
 
 	lockdep_assert_held(&rdtgroup_mutex);
 	if (!ops)
@@ -256,6 +257,15 @@ int resctrl_policy_setup(struct kernfs_node *root)
 		return PTR_ERR(groups);
 	}
 
+	if (ops->enter) {
+		ret = ops->enter();
+		if (ret) {
+			kernfs_remove(groups);
+			kernfs_remove(policies);
+			return ret;
+		}
+	}
+
 	WRITE_ONCE(policy_ops, ops);
 	WRITE_ONCE(policies_dir, policies);
 	WRITE_ONCE(policy_groups_dir, groups);
@@ -938,6 +948,8 @@ void resctrl_policy_teardown(void)
 
 	list_for_each_entry_safe(policy, tmp, &resctrl_policies, list)
 		resctrl_policy_remove(policy);
+	if (policy_ops->leave && policy_ops->leave())
+		policy_cleanup_failed = true;
 	if (policy_cleanup_failed && policy_ops->disable)
 		policy_ops->disable();
 	kernfs_remove(policy_groups_dir);
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index ef61c7e8e..915785186 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -1553,6 +1553,12 @@ static ssize_t rdtgroup_mode_write(struct kernfs_open_file *of,
 
 	buf[nbytes - 1] = '\0';
 
+	if (resctrl_policy_active() && strcmp(buf, "shareable")) {
+		rdt_last_cmd_puts("Policy mounts support only shareable mode\n");
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+
 	mode = rdtgrp->mode;
 
 	if ((!strcmp(buf, "shareable") && mode == RDT_MODE_SHAREABLE) ||
@@ -3218,6 +3224,11 @@ static int rdt_get_tree(struct fs_context *fc)
 		ret = -EIO;
 		goto out;
 	}
+	if (ctx->enable_policy &&
+	    (ctx->enable_cdpl2 || ctx->enable_cdpl3 || ctx->enable_mba_mbps)) {
+		ret = invalfc(fc, "policy cannot be combined with CDP or mba_MBps");
+		goto out;
+	}
 
 	/* Avoid races from pending operations from a previous mount */
 	if (atomic_read(&rdtgroup_default.waitcount) != 0) {
@@ -3241,7 +3252,13 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret)
 		goto out_schemata_free;
 
-	ret = closid_init(0);
+	if (ctx->enable_policy) {
+		ret = resctrl_policy_setup(rdtgroup_default.kn);
+		if (ret)
+			goto out_schemata_free;
+	}
+
+	ret = closid_init(resctrl_policy_request_count());
 	if (ret)
 		goto out_schemata_free;
 
@@ -3258,6 +3275,10 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret < 0)
 		goto out_closid_exit;
 
+	ret = resctrl_policy_add_info(kn_info);
+	if (ret)
+		goto out_info;
+
 	if (resctrl_arch_mon_capable()) {
 		ret = mongroup_create_dir(rdtgroup_default.kn,
 					  &rdtgroup_default, "mon_groups",
@@ -3355,6 +3376,7 @@ enum rdt_param {
 	Opt_cdpl2,
 	Opt_mba_mbps,
 	Opt_debug,
+	Opt_policy,
 	nr__rdt_params
 };
 
@@ -3363,6 +3385,7 @@ static const struct fs_parameter_spec rdt_fs_parameters[] = {
 	fsparam_flag("cdpl2",		Opt_cdpl2),
 	fsparam_flag("mba_MBps",	Opt_mba_mbps),
 	fsparam_flag("debug",		Opt_debug),
+	fsparam_flag("policy",		Opt_policy),
 	{}
 };
 
@@ -3393,6 +3416,9 @@ static int rdt_parse_param(struct fs_context *fc, struct fs_parameter *param)
 	case Opt_debug:
 		ctx->enable_debug = true;
 		return 0;
+	case Opt_policy:
+		ctx->enable_policy = true;
+		return 0;
 	}
 
 	return -EINVAL;
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 084d45f80..6b2a69a08 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -356,6 +356,9 @@ struct resctrl_policy_update {
  * retire() runs once the group has no assigned tasks or CPUs. An optional
  * retire() releases backend-only state. An optional disable() handles
  * an unrecoverable retirement failure at teardown.
+ * Optional enter() and leave() are called when the policy interface is
+ * activated and torn down. A failed enter() must undo any state it
+ * installed.
  */
 struct resctrl_policy_ops {
 	bool (*supports_domain)(struct rdt_resource *r, struct rdt_ctrl_domain *d);
-- 
2.39.2 (Apple Git-143)

