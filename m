Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577712;
	b=VoMCDiLRZUPO+0FJcyE7gVvoKX8XkvmA0Q9g5MCoGV3D4hY617OSWqB1l5XvSdIihgJF
	 H/+qZVYWkHgx6CVvafUQ6TI77mQMy279TEaW46AHeSzXnvFi+L7j3IpizyoVydDYG9mrr
	 pF38GIuFu5GyOLzUYxbGwrEjM0LWjPSjLdYjV8E0e2Eml0abjN0NSA6WhskmBp6DR2mrJ
	 w+PhqF45f5RMjUzj1BbNMp9spTAHhp0O/CNGpplUzNvW7ko2kGqfoQyEyVeSa54/pYObR
	 wkhIzyIDY8iDDkPD8jD5Ac4z69HZynvOdC73oT4nc9gdOyX+bfIj7g7oHnYQwD+tckA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=zl/VVf9AUSYLt0OMKcgzCVPyGut4FWw2lUiaqK0dbV8=;
	b=hol0TxjLmTBh1Ym23c2FbaoEpuZyOo04amTy2MTrZy18W/l6i8u4bGgVbvMXB9qvsDft
	 +1DB8Akp9sLye0ys0AkRFotrG62wfBQFxV+Y6KSBBMROYhl5B3mSSljRnb8sMGPyYQbFI
	 cevufy2dNWcGyW38h8xtbD1nyl/zbTo0BnPLCr9QJPKGW4nxV31cIZkCouYP4mvGIONQC
	 vn8DS907mGo4MXddeduholA/Th9/NfPp/udRPbjF4BuFu6WHs1EXCg2vooKVVLs3gGu9m
	 PCItQsJxcfLDIpkL7HPCo4J7yWXc8c99fPRVvpw0h5sDu5tLDk0Bc/Z+EjwvGovzdMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lipqUC9a;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38CD606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F38CD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lipqUC9a
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c78aa0dbso3286121eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577711; x=1797182511; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zl/VVf9AUSYLt0OMKcgzCVPyGut4FWw2lUiaqK0dbV8=;
        b=lipqUC9aU3C6UJ1v6hwiKIJHMdH24mm0IlMsL4xdHDzjm3fUPZifEc99cIAWlpi5Fa
         niGHyzyoWljmCfbRu8ggFBEERU53v+NZlOpxeXeKVa9eLPmCP7hteD5zQkDANdnAK6iE
         r8BJCOEc8aZXg5EOsOWnToTtyNLfo/suTlPBkAFFaGjAyU20QjNhc0K23A7Oo73EjBO1
         2dD+syQb++GPOMCSdYiWx3I1hGm71lmvTRep/UMQWYRwrL0jIb151hY+3LsaBRC9mrq8
         +BZIgwREEKnL9Zet3papcNcnR/VmuUHxzURYHan/QITHVGEb9Z5CxujGBbHDxxh9Gqsp
         1KiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577711; x=1797182511;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zl/VVf9AUSYLt0OMKcgzCVPyGut4FWw2lUiaqK0dbV8=;
        b=xCfIfBOCP9ymVuzNjXIwfXZDxNfe5cIwRxW250w1Bmb/bNtjPBIZZNnjt7qvCQDQHc
         GsuaPSDX0279jT394EK0IC0a3nr4EVKTodbCNJA8uuS758FJT7QqTcTEspGNtn36ENJH
         dAdIyJt426oqaBmUiNbJ81PrjPQ+uqp8oyOid4lzbQX3uQUTPTeLahmWfA2n3EL6X8A9
         S5siQw6tWklT5kYH3ix2b+4acQSZML2oqLRkFgsulNUBNXqS+flpkuGOaBjYhv2jRcCE
         95mc/N47xBKgltHRuyMdj5s57R/hhdJErW1ApSsli20NY35mFI4fr4AUvU3ClGpEd0zB
         w2tg==
X-Forwarded-Encrypted: i=1; AL+hErH/NgyrDvGMVJvIIBfJuM3Uq6NHoftmfpiEoKG8KqpKzjW2D4H4DTX0a6rkXSJOV5dmVpdmtn1Cnpfn5g8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHx414uEaOvua5J/Uc6r+1nJIyiOYWxwPBh6y5+mekEcnXjLkQE
	pqZh7ARkJaUobU41oycxvrZ5QJwOssWIt9vMshi+W0/oN4UwdDhCQuebk1kfDNNL9kcT6isKScb
	6AjGeCgImUQ==
X-Received: from dybqf19.prod.google.com ([2002:a05:7301:6493:b0:386:b61f:b88e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:705:b0:386:c6e4:5732
 with SMTP id 5a478bee46e88-38751fbfe04mr8593531eec.3.1796577710791; Sun, 06
 Dec 2026 09:21:50 -0800 (PST)
Date: Sun,  6 Dec 2026 09:21:40 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172140.3909597-1-irogers@google.com>
Subject: [PATCH] f2fs: sysfs: Dynamically allocate f2fs_kset, f2fs_feat, and f2fs_tune
From: Ian Rogers <irogers@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

f2fs_kset, f2fs_feat, and f2fs_tune are static kset/kobject instances
in tristate module f2fs whose kobj_types lacked .release callbacks.
When unloading f2fs (or unwinding a failed f2fs_init_sysfs()) with
CONFIG_DEBUG_KOBJECT_RELEASE=y, kobject_delayed_cleanup() can run after
the module has been unmapped. In addition, the error paths in
f2fs_init_sysfs() skipped kobject_put() on the kobject whose
kobject_init_and_add() failed.

Even with module-resident release callbacks waiting on completions,
free_module() only calls synchronize_rcu() and does not wait for a
preempted kworker to finish returning from module text. Allocate
f2fs_kset via kset_create_and_add() and f2fs_feat/f2fs_tune via
kobject_create_and_add() with kobj_attribute-based sysfs groups so all
three use the built-in release callbacks in lib/kobject.c, and remove
f2fs_feat and f2fs_tune synchronously via kobject_del() before putting
them so no module show/store callbacks can execute after exit.

Fixes: bf9e697ecd42 ("f2fs: expose features to sysfs entry")
Fixes: a907f3a68ee2 ("f2fs: add a sysfs entry to reclaim POSIX_FADV_NOREUSE pages")
Fixes: b635f2ecdb5a ("f2fs: fix uninitialized kobject put in f2fs_init_sysfs()")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) was queued
  in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
  Require explicit initialization of struct kobj_type::release") annotated
  struct kobj_type::release and marked remaining sites with broken kobject
  lifetime using FIXME comments. This patch resolves one of those FIXME
  sites.

  [1] https://lpc.events/event/20/contributions/2392/

Notes:
  Based on driver-core-next (commit 45eeed1f8094, queued for v7.5-rc1).
  If this looks good, please let us know whether you prefer to Ack it for
  driver-core-next ahead of v7.5-rc1 or pick it up via the subsystem tree
  after v7.5-rc1.

  An AI coding assistant helped audit teardown/error paths and locking,
  verify Fixes commits, and draft the changelog. Build-tested with
  LLVM=1 (x86_64 allmodconfig) and checked with scripts/checkpatch.pl --strict;
  not runtime-tested on hardware.

 fs/f2fs/sysfs.c | 163 +++++++++++++++---------------------------------
 1 file changed, 50 insertions(+), 113 deletions(-)

diff --git a/fs/f2fs/sysfs.c b/fs/f2fs/sysfs.c
index 770ceb12e178..7215585d69fb 100644
--- a/fs/f2fs/sysfs.c
+++ b/fs/f2fs/sysfs.c
@@ -64,12 +64,6 @@ struct f2fs_attr {
 	int id;
 };
 
-struct f2fs_base_attr {
-	struct attribute attr;
-	ssize_t (*show)(struct f2fs_base_attr *a, char *buf);
-	ssize_t (*store)(struct f2fs_base_attr *a, const char *buf, size_t len);
-};
-
 static ssize_t f2fs_sbi_show(struct f2fs_attr *a,
 			     struct f2fs_sb_info *sbi, char *buf);
 
@@ -1061,25 +1055,6 @@ static void f2fs_sb_release(struct kobject *kobj)
 	complete(&sbi->s_kobj_unregister);
 }
 
-static ssize_t f2fs_base_attr_show(struct kobject *kobj,
-				struct attribute *attr, char *buf)
-{
-	struct f2fs_base_attr *a = container_of(attr,
-				struct f2fs_base_attr, attr);
-
-	return a->show ? a->show(a, buf) : 0;
-}
-
-static ssize_t f2fs_base_attr_store(struct kobject *kobj,
-				struct attribute *attr,
-				const char *buf, size_t len)
-{
-	struct f2fs_base_attr *a = container_of(attr,
-				struct f2fs_base_attr, attr);
-
-	return a->store ? a->store(a, buf, len) : 0;
-}
-
 /*
  * Note that there are three feature list entries:
  * 1) /sys/fs/f2fs/features
@@ -1098,18 +1073,18 @@ static ssize_t f2fs_base_attr_store(struct kobject *kobj,
  *     please add new on-disk feature in this list only.
  *     - ref. F2FS_SB_FEATURE_RO_ATTR()
  */
-static ssize_t f2fs_feature_show(struct f2fs_base_attr *a, char *buf)
+static ssize_t f2fs_feature_show(struct kobject *kobj,
+				 struct kobj_attribute *a, char *buf)
 {
 	return sysfs_emit(buf, "supported\n");
 }
 
 #define F2FS_FEATURE_RO_ATTR(_name)				\
-static struct f2fs_base_attr f2fs_base_attr_##_name = {		\
-	.attr = {.name = __stringify(_name), .mode = 0444 },	\
-	.show	= f2fs_feature_show,				\
-}
+static struct kobj_attribute f2fs_base_attr_##_name =		\
+	__ATTR(_name, 0444, f2fs_feature_show, NULL)
 
-static ssize_t f2fs_tune_show(struct f2fs_base_attr *a, char *buf)
+static ssize_t f2fs_tune_show(struct kobject *kobj,
+			      struct kobj_attribute *a, char *buf)
 {
 	unsigned int res = 0;
 
@@ -1119,8 +1094,8 @@ static ssize_t f2fs_tune_show(struct f2fs_base_attr *a, char *buf)
 	return sysfs_emit(buf, "%u\n", res);
 }
 
-static ssize_t f2fs_tune_store(struct f2fs_base_attr *a,
-			const char *buf, size_t count)
+static ssize_t f2fs_tune_store(struct kobject *kobj, struct kobj_attribute *a,
+			       const char *buf, size_t count)
 {
 	unsigned long t;
 	int ret;
@@ -1136,11 +1111,8 @@ static ssize_t f2fs_tune_store(struct f2fs_base_attr *a,
 }
 
 #define F2FS_TUNE_RW_ATTR(_name)				\
-static struct f2fs_base_attr f2fs_base_attr_##_name = {		\
-	.attr = {.name = __stringify(_name), .mode = 0644 },	\
-	.show	= f2fs_tune_show,				\
-	.store	= f2fs_tune_store,				\
-}
+static struct kobj_attribute f2fs_base_attr_##_name =		\
+	__ATTR(_name, 0644, f2fs_tune_show, f2fs_tune_store)
 
 static ssize_t f2fs_sb_feature_show(struct f2fs_attr *a,
 		struct f2fs_sb_info *sbi, char *buf)
@@ -1681,62 +1653,9 @@ static const struct kobj_type f2fs_sb_ktype = {
 	.release	= f2fs_sb_release,
 };
 
-static const struct kobj_type f2fs_ktype = {
-	.sysfs_ops	= &f2fs_attr_ops,
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): f2fs_kset is
-	 * a static struct kset in tristate module f2fs, and f2fs_exit_sysfs()
-	 * calls kset_unregister(); unloading the module unmaps the static
-	 * storage without waiting for final kobject cleanup.
-	 */
-	.release	= NULL,
-};
-
-static struct kset f2fs_kset = {
-	.kobj	= {.ktype = &f2fs_ktype},
-};
-
-static const struct sysfs_ops f2fs_feat_attr_ops = {
-	.show	= f2fs_base_attr_show,
-	.store	= f2fs_base_attr_store,
-};
-
-static const struct kobj_type f2fs_feat_ktype = {
-	.default_groups = f2fs_feat_groups,
-	.sysfs_ops	= &f2fs_feat_attr_ops,
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): f2fs_feat is
-	 * a static struct kobject in tristate module f2fs, and
-	 * f2fs_exit_sysfs() calls kobject_put(); unloading the module unmaps
-	 * the static storage without waiting for final kobject cleanup.
-	 */
-	.release	= NULL,
-};
-
-static struct kobject f2fs_feat = {
-	.kset	= &f2fs_kset,
-};
-
-static const struct sysfs_ops f2fs_tune_attr_ops = {
-	.show	= f2fs_base_attr_show,
-	.store	= f2fs_base_attr_store,
-};
-
-static const struct kobj_type f2fs_tune_ktype = {
-	.default_groups = f2fs_tune_groups,
-	.sysfs_ops	= &f2fs_tune_attr_ops,
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): f2fs_tune is
-	 * a static struct kobject in tristate module f2fs, and
-	 * f2fs_exit_sysfs() calls kobject_put(); unloading the module unmaps
-	 * the static storage without waiting for final kobject cleanup.
-	 */
-	.release	= NULL,
-};
-
-static struct kobject f2fs_tune = {
-	.kset	= &f2fs_kset,
-};
+static struct kset *f2fs_kset;
+static struct kobject *f2fs_feat;
+static struct kobject *f2fs_tune;
 
 static ssize_t f2fs_stat_attr_show(struct kobject *kobj,
 				struct attribute *attr, char *buf)
@@ -2047,22 +1966,30 @@ int __init f2fs_init_sysfs(void)
 {
 	int ret;
 
-	kobject_set_name(&f2fs_kset.kobj, "f2fs");
-	f2fs_kset.kobj.parent = fs_kobj;
-	ret = kset_register(&f2fs_kset);
-	if (ret)
-		return ret;
+	f2fs_kset = kset_create_and_add("f2fs", NULL, fs_kobj);
+	if (!f2fs_kset)
+		return -ENOMEM;
 
-	ret = kobject_init_and_add(&f2fs_feat, &f2fs_feat_ktype,
-				   NULL, "features");
-	if (ret)
+	f2fs_feat = kobject_create_and_add("features", &f2fs_kset->kobj);
+	if (!f2fs_feat) {
+		ret = -ENOMEM;
 		goto unregister_kset;
+	}
 
-	ret = kobject_init_and_add(&f2fs_tune, &f2fs_tune_ktype,
-				   NULL, "tuning");
+	ret = sysfs_create_groups(f2fs_feat, f2fs_feat_groups);
 	if (ret)
 		goto put_feat;
 
+	f2fs_tune = kobject_create_and_add("tuning", &f2fs_kset->kobj);
+	if (!f2fs_tune) {
+		ret = -ENOMEM;
+		goto put_feat;
+	}
+
+	ret = sysfs_create_groups(f2fs_tune, f2fs_tune_groups);
+	if (ret)
+		goto put_tune;
+
 	f2fs_proc_root = proc_mkdir("fs/f2fs", NULL);
 	if (!f2fs_proc_root) {
 		ret = -ENOMEM;
@@ -2072,19 +1999,29 @@ int __init f2fs_init_sysfs(void)
 	return 0;
 
 put_tune:
-	kobject_put(&f2fs_tune);
+	kobject_del(f2fs_tune);
+	kobject_put(f2fs_tune);
+	f2fs_tune = NULL;
 put_feat:
-	kobject_put(&f2fs_feat);
+	kobject_del(f2fs_feat);
+	kobject_put(f2fs_feat);
+	f2fs_feat = NULL;
 unregister_kset:
-	kset_unregister(&f2fs_kset);
+	kset_unregister(f2fs_kset);
+	f2fs_kset = NULL;
 	return ret;
 }
 
 void f2fs_exit_sysfs(void)
 {
-	kobject_put(&f2fs_tune);
-	kobject_put(&f2fs_feat);
-	kset_unregister(&f2fs_kset);
+	kobject_del(f2fs_tune);
+	kobject_put(f2fs_tune);
+	f2fs_tune = NULL;
+	kobject_del(f2fs_feat);
+	kobject_put(f2fs_feat);
+	f2fs_feat = NULL;
+	kset_unregister(f2fs_kset);
+	f2fs_kset = NULL;
 	remove_proc_entry("fs/f2fs", NULL);
 	f2fs_proc_root = NULL;
 }
@@ -2094,21 +2031,21 @@ int f2fs_register_sysfs(struct f2fs_sb_info *sbi)
 	struct super_block *sb = sbi->sb;
 	int err;
 
-	sbi->s_kobj.kset = &f2fs_kset;
+	sbi->s_kobj.kset = f2fs_kset;
 	init_completion(&sbi->s_kobj_unregister);
 	err = kobject_init_and_add(&sbi->s_kobj, &f2fs_sb_ktype, NULL,
 				"%s", sb->s_id);
 	if (err)
 		goto put_sb_kobj;
 
-	sbi->s_stat_kobj.kset = &f2fs_kset;
+	sbi->s_stat_kobj.kset = f2fs_kset;
 	init_completion(&sbi->s_stat_kobj_unregister);
 	err = kobject_init_and_add(&sbi->s_stat_kobj, &f2fs_stat_ktype,
 						&sbi->s_kobj, "stat");
 	if (err)
 		goto put_stat_kobj;
 
-	sbi->s_feature_list_kobj.kset = &f2fs_kset;
+	sbi->s_feature_list_kobj.kset = f2fs_kset;
 	init_completion(&sbi->s_feature_list_kobj_unregister);
 	err = kobject_init_and_add(&sbi->s_feature_list_kobj,
 					&f2fs_feature_list_ktype,

base-commit: f62fba71a846ebe59423bfd057af023b418935a0
prerequisite-patch-id: 0c92fd08a2376cb98bfbdcef5ba7bcb32075d477
-- 
2.56.1.915.g69d5ec7298-goog

