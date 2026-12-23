Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997358;
	b=Fi/3AtWvw8D5KNkI8GzvbN7WTevU1SbwUW/fDZcKQoz9zx1ss0+yhYBHiTmPigCMKkVA
	 QCl+wDZhoOcGqYgxMOEVKbJJ7yXbs9Jgf7nUwFT9X9Hg9+FEyCEy1IVi7dEwnapS9vV5l
	 2I1Gm//AtqZLK5WylLuFVnME48/yp0kjPDxnN7sD2iD/UK+S1TmwUDI5KsMItj2hu7CRY
	 5axKNCPcMIn1UgB0o6NsH/CpT+Mut9cCOJOo9kxg1iynQLGbyEk+WIFg3bTYZU2/B8yM4
	 GG4q2G8wpec9KHpznN6Kq/wl9/EsfHRnkGsADHU7P40P4E3Cc9sHitiejJw/pSqvpCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=irzzhUn3dg+8oqnIbd9ByvN9sF8QHDFN7rkvQ6wFGZI=;
	b=BNtGaDmxh/N8QEnuU6SvTSs7VwVfZcx9CfY1qXgL+Qz8NZc1kHKYFfj4JZOFcH+7BAE1
	 dprpkDwcAlCogu3A/hSHfK/js1dHwg+jp9ThJGYeUryvGOXxDWqIMlyNaCV9PIXqJg5J3
	 SdArJ2NAzp8CWnvETJeHqp1uxJYLaiRNoyp8cHsyMkkqWEVQmFUcWvWk2Qy/J1U2cqOW6
	 T6FCHxrbmDOI2VFH39y7UXqQgtABKBxVs2avliPs4EpOyvsQWYI+ocxrvWa36/V37dpTd
	 ELQZChxSGRQ0hpBb7kl+/zYqiQ6O+PqXO3F1aCFPoR6SnUc8eMVK9Sis7VqON+QjZCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XF6W90jI;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFD4606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDFD4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XF6W90jI
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f23e273f34so687780b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997357; x=1798602157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=irzzhUn3dg+8oqnIbd9ByvN9sF8QHDFN7rkvQ6wFGZI=;
        b=XF6W90jIea/oCA25zDtY6qdCxSUIn4spHViJhwI57Omuy4KMapu0jbBAC2tJDIlPkw
         AhpxPPrNsP5uBjZIMPHd9qizC5cF5e74rucNInJt1kl3C8qZYiZ442q4NUS9pQz9wZ6e
         1FC6fFTYNwR3E9p7C261pp4p9hjhshiQECkzhPVa+k7poc8lgrUxLx92c8tQcctj7c+l
         Ovf+bpPVyn10CTgb4Bu+roNyWjjr5PAA62AttG2CPtDGpmN7wEXNBOQ8/oREAtCp7OIx
         //OJ+hlb38Dvcjr99aSl2oOFDrbR45qtyCgunli3pUew5cmrK+/dfLnB2Bb1/O2q+rfo
         I/GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997357; x=1798602157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=irzzhUn3dg+8oqnIbd9ByvN9sF8QHDFN7rkvQ6wFGZI=;
        b=S2OqcvxhnwTrrtj60lcbyV7h15wWHK/Y/VLmN1/AXn5LlDKn2YeZhSoKSXqWgRhtM4
         JhUTP8E/cAc+9yTzZPk7cPARFCX6ln3V9ohWSGcbMEUZl9BsS7O0opBo9UiRcxNQ/qvm
         xuo0rAgRN96WnkAaYePYHbI75ak1tWooYExyy8bWOicMjZR6RtWA1UfihtfE6EPhbsDR
         SBxF6MGrWWXQM0hJ8ztrtABFDkkeIOeknk//nbcT5He0SibdCK2t1mq+eFo/EWX77RKc
         P5kAqwgdJMiwkNUMu3P6lnmDoGkuDHXhM14D/0/UanMJxDKOU1d/jcpwRAaSqkFgpqWI
         DwJw==
X-Forwarded-Encrypted: i=1; AL+hErHrlaO36PGaO3GFWA289y1jLTh/K+XGLRe3OQGTPCFWrJowRMW5tYV+jebsO/TEOMYScrPcA4Oi85f1EP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoWWCnri5NE8dg2myQ1gLdQjlHsHsB7eMGvwoLd8aYt7aentlW
	6eSCFEgVdYUhiz76kDL40HPlmDAu9lnNVZ1ZulwYUr8zwVeZjqDsX6QCG7jDtcohCg8=
X-Gm-Gg: AZFdTZcPcRIaURWoj7tMbM0BXkeQNLLgRZC3MBstPTwSwMqkN0MjM+s2/GYMPVMWFXU
	guWIW5GC33PVAgssii3ToLr3kk69fpSOrrYCfaMiTZpa+Bgbdiiabs3qCBOKJzgCD5Pkl9L7YQ3
	Opyqw/XvG/Jnup2gf5MihIGSYnkiuV/l+VezuLk+zoTTZBPiuQ7PN8QcmYm6lac30hqDBEAOmvj
	5jP75IBDf7C/ofhqIZKObeXEjuKJcTGtitXpuxgPDUDWyvbwq3vwwNlawlaqwsuHDfD6iJagYvc
	uKIezMwqPTV/pKD57V3f5pG6jIxDGappBpOS9RyW7ZmS+wWy8wnW/v0J/niEbsXiPGzVTnyjsmY
	WbwmzJhP+qqcrgvWPCUYVDE41Tplgp0cI+Tj1lJrgoIP4VB1BvZ+8y0OttYFOEys+t4PnXUJ1pQ
	ZogvrbZ39SOh5UXWk0sHw1PqC9ViwVd3cncQsqT0WuOSvdHaC/R9Y+cSNsQfeVfuXhxzkbSD359
	cf2nInNzP9D/KQGYpXqsHKSJJGhrI530VFW0oxO+WrBGdoqQTvu2AbXcXZTvsZTtSo/b4Zwl/1e
	et2ZnpAaXENwIvKPS2rehmxkFFiVcDm2OuXmpwJPE/O5GPqphiPnrPWc9VySXYI9dS54fTgaI0g
	xmiLDnHlBMMlC
X-Received: by 2002:a05:6a00:1816:b0:8e0:632:bfe with SMTP id d2e1a72fcca58-8f274b9f829mr3708643b3a.8.1797997357210;
        Tue, 22 Dec 2026 19:42:37 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:36 -0800 (PST)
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
Subject: [RFC PATCH v2 19/25] arm_mpam: Reuse entries with matching policy settings
Date: Wed, 23 Dec 2026 11:39:14 +0800
Message-Id: <20261223033920.69380-20-cuiyunhui@bytedance.com>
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

Groups can reach identical allocation settings through different policy
selections. Reuse entries with matching effective settings to conserve
the limited internal PARTIDs in each scope.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 165 +++++++++++++++++++++++++++-----
 drivers/resctrl/mpam_internal.h |  10 ++
 2 files changed, 151 insertions(+), 24 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index dac19c62c..bf209ddff 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -3133,9 +3133,8 @@ static u16 mpam_limit_policy_partids(struct list_head *mscs, u16 legacy_max)
  * Allocate at the same internal index on all MSCs in a scope. Index zero
  * belongs to its default policy. A request PARTID is allocated separately.
  */
-struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
+static struct mpam_policy *mpam_alloc_policy_locked(struct mpam_component *scope)
 {
-	struct mpam_component *scope = comp->partid_scope;
 	struct mpam_policy *policy;
 	u32 intpartid;
 	int ret;
@@ -3145,7 +3144,7 @@ struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
 	if (scope->scope_nr_intpartids == 1)
 		return ERR_PTR(-ENOSPC);
 
-	guard(mutex)(&mpam_policy_lock);
+	lockdep_assert_held(&mpam_policy_lock);
 	if (scope->policy_mapping_failed)
 		return ERR_PTR(-EIO);
 
@@ -3167,6 +3166,12 @@ struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
 	return policy;
 }
 
+struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
+{
+	guard(mutex)(&mpam_policy_lock);
+	return mpam_alloc_policy_locked(comp->partid_scope);
+}
+
 int mpam_free_policy(struct mpam_policy *policy)
 {
 	struct mpam_component *scope = policy->scope;
@@ -4255,56 +4260,168 @@ static bool mpam_replay_msc_policies(struct mpam_msc *msc)
 	return true;
 }
 
-static int mpam_init_policy_configs(struct mpam_policy *policy,
-				    struct mpam_component *target,
-				    const struct mpam_config *cfg,
-				    struct list_head *classes)
+static int mpam_build_policy_configs(struct mpam_component *scope,
+				     const struct mpam_policy_control *controls,
+				     unsigned int count, struct list_head *classes,
+				     struct list_head *configs)
 {
 	struct mpam_policy_config *config;
 	struct mpam_component *comp;
 	struct mpam_class *class;
-	LIST_HEAD(configs);
-	int ret = -ENOMEM;
+	unsigned int i;
 
 	list_for_each_entry_srcu(class, classes, classes_list,
 				 classes != &mpam_classes || srcu_read_lock_held(&mpam_srcu)) {
 		list_for_each_entry_srcu(comp, &class->components, class_list,
 					 classes != &mpam_classes ||
 					 srcu_read_lock_held(&mpam_srcu)) {
-			if (comp->partid_scope != policy->scope)
+			if (comp->partid_scope != scope)
 				continue;
 
 			config = kzalloc_obj(*config);
 			if (!config)
-				goto out;
+				return -ENOMEM;
 			config->comp = comp;
 			config->cfg = comp->cfg[0];
-			if (comp == target)
-				mpam_update_config(&config->cfg, cfg);
-			list_add_tail(&config->list, &configs);
+			for (i = 0; i < count; i++)
+				if (controls[i].comp == comp)
+					mpam_update_config(&config->cfg, &controls[i].cfg);
+			list_add_tail(&config->list, configs);
 		}
 	}
 
-	/*
-	 * The entry cannot be bound yet. Initialize all its controls before
-	 * publishing the configuration, including controls sharing the same
-	 * mapping but omitted from this write.
-	 */
-	list_for_each_entry(config, &configs, list) {
+	return list_empty(configs) ? -ENODEV : 0;
+}
+
+static int mpam_program_policy_configs(struct mpam_policy *policy,
+				       struct list_head *configs)
+{
+	struct mpam_policy_config *config;
+	int ret;
+
+	/* Program every shared control before publishing the entry. */
+	list_for_each_entry(config, configs, list) {
 		ret = mpam_write_policy_config(config->comp, policy->intpartid,
 					       &config->cfg);
 		if (ret)
-			goto out;
+			return ret;
 	}
-
-	list_splice_init(&configs, &policy->configs);
+	list_splice_init(configs, &policy->configs);
 	return 0;
+}
 
-out:
+static int mpam_init_policy_configs(struct mpam_policy *policy,
+				    struct mpam_component *target,
+				    const struct mpam_config *cfg,
+				    struct list_head *classes)
+{
+	struct mpam_policy_control control = { .comp = target, .cfg = *cfg };
+	LIST_HEAD(configs);
+	int ret;
+
+	ret = mpam_build_policy_configs(policy->scope, &control, 1, classes, &configs);
+	if (!ret)
+		ret = mpam_program_policy_configs(policy, &configs);
 	mpam_free_policy_configs(&configs);
 	return ret;
 }
 
+static bool mpam_policy_configs_match(struct list_head *left,
+				      struct list_head *right)
+{
+	struct mpam_policy_config *a, *b;
+
+	b = list_first_entry(right, struct mpam_policy_config, list);
+	list_for_each_entry(a, left, list) {
+		struct mpam_config cfg = a->cfg;
+
+		if (list_entry_is_head(b, right, list) || a->comp != b->comp ||
+		    !bitmap_equal(a->cfg.features, b->cfg.features, MPAM_FEATURE_LAST) ||
+		    mpam_update_config(&cfg, &b->cfg))
+			return false;
+		b = list_next_entry(b, list);
+	}
+	return list_entry_is_head(b, right, list);
+}
+
+static struct mpam_policy *
+mpam_get_shared_policy_locked(struct mpam_component *scope,
+			      const struct mpam_policy_control *controls,
+			      unsigned int count, struct list_head *classes)
+{
+	struct mpam_policy *policy;
+	unsigned long index;
+	unsigned int i;
+	LIST_HEAD(configs);
+	int ret;
+
+	lockdep_assert_held(&mpam_policy_lock);
+	if (scope->policy_mapping_failed)
+		return ERR_PTR(-EIO);
+
+	for (i = 0; i < count; i++)
+		if (controls[i].comp->partid_scope == scope)
+			break;
+	if (i == count)
+		return NULL;
+
+	ret = mpam_build_policy_configs(scope, controls, count, classes, &configs);
+	if (ret) {
+		policy = ERR_PTR(ret);
+		goto out;
+	}
+
+	xa_for_each(&scope->policies, index, policy)
+		if (policy->shared && mpam_policy_configs_match(&policy->configs, &configs))
+			goto out;
+
+	policy = mpam_alloc_policy_locked(scope);
+	if (IS_ERR(policy))
+		goto out;
+
+	ret = mpam_program_policy_configs(policy, &configs);
+	if (ret) {
+		xa_erase(&scope->policies, policy->intpartid);
+		mpam_destroy_policy(policy);
+		policy = ERR_PTR(ret);
+	} else {
+		policy->shared = true;
+	}
+
+out:
+	mpam_free_policy_configs(&configs);
+	return policy;
+}
+
+struct mpam_policy *mpam_get_shared_policy(struct mpam_component *scope,
+					   const struct mpam_policy_control *controls,
+					   unsigned int count)
+{
+	lockdep_assert_cpus_held();
+	if (!mpam_is_enabled())
+		return ERR_PTR(-EIO);
+	guard(srcu)(&mpam_srcu);
+	guard(mutex)(&mpam_policy_lock);
+	return mpam_get_shared_policy_locked(scope, controls, count, &mpam_classes);
+}
+
+void mpam_free_unused_policies(struct mpam_component *scope)
+{
+	struct mpam_policy *policy;
+	unsigned long index;
+
+	guard(mutex)(&mpam_policy_lock);
+	if (scope->policy_mapping_failed)
+		return;
+
+	xa_for_each(&scope->policies, index, policy) {
+		if (!policy->shared || policy->nr_bindings)
+			continue;
+		xa_erase(&scope->policies, index);
+		mpam_destroy_policy(policy);
+	}
+}
+
 static int mpam_configure_policy_scope(struct mpam_policy *policy,
 				       struct mpam_component *comp,
 				       const struct mpam_config *cfg,
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 610a140c1..60bd83393 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -379,6 +379,7 @@ struct mpam_policy {
 	struct list_head	configs;
 	u16			intpartid;
 	unsigned int		nr_bindings;
+	bool			shared;
 };
 
 struct mpam_policy_selection {
@@ -386,6 +387,11 @@ struct mpam_policy_selection {
 	struct mpam_policy	*policy;
 };
 
+struct mpam_policy_control {
+	struct mpam_component	*comp;
+	struct mpam_config	cfg;
+};
+
 struct mpam_component {
 	u32			comp_id;
 
@@ -553,6 +559,10 @@ int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
 int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid);
 void mpam_policy_disable(void);
+struct mpam_policy *mpam_get_shared_policy(struct mpam_component *scope,
+					   const struct mpam_policy_control *controls,
+					   unsigned int count);
+void mpam_free_unused_policies(struct mpam_component *scope);
 int mpam_change_policy_bindings(u16 reqpartid,
 				const struct mpam_policy_selection *selection,
 				unsigned int nr_selections, bool unbind);
-- 
2.39.2 (Apple Git-143)

