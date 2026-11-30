Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054002;
	b=sag4EsYOXcbKq83cOl3k/14PJZqt0p9F7tQqBltPlzcuXOwdYAHpjedExQoyVKzXzaYr
	 GiCd5xxqnDaZ+18xpDs9TgjMzwxVjIIkyRCg5FsEuf3VDUgWfVlhUyY64ReW4vAw4R4u4
	 Zsk1Kwyr4WS4lM+EAaDKI0ySaUEGLJYppbrxmLhKMmisgH4BM010a8BsF9s807RUFZVlG
	 T0KhXJwDuWnQWDPt/ItPG/zB4+1/IGR0jHL5Zj8jHu5B+bjrowTvy89vTEESR2b5FYyma
	 pYIhw9oZY4pkvSM91B/JY1uCFYb3vEJ0VWMHNdiSD4LFax0Yjpdsfn7TK5M+RCeHbuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XMDvjemEHzp2M+VJI1NwV6WM1QyUs/Mgvn3yVJxT9z4=;
	b=pZ9J503qrXNu7tb0e0al0B1JFAoQjSswWU0Mce5bS+wqsdVSYEgrHXq2O1FvnUrODfRs
	 XKVgAW0G5uLtF6Wr+YziW7d0L1oDMktiFxEW2YmqHooa0rQk146s0tQqo1oxfFoiR+axU
	 yraJbcXqKSSr+FqZ5aib4rw40qvGnhiS76j9QoFcXglY9H/NutyytenGcf2SriTgCNnlx
	 qJ3gq3KAX2Ei1pKCw6vXFlIq0H1gVe3B+pf3M7NkTTf2rW/65TUELOnsnPjaIKr7crkBI
	 FjFgCYspKrEUh4w2uowUcEI4cnugKTSqUkJ0Oza/Iz6Y6tqiL1nBn/F5+hLKa87ZXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VNpMJYZt;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111FD606A684
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 111FD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VNpMJYZt
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a35db2d6b3so76434975e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054000; x=1796658800; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XMDvjemEHzp2M+VJI1NwV6WM1QyUs/Mgvn3yVJxT9z4=;
        b=VNpMJYZt/VDZSF75vOopE7CiMfqBd2vIvzv8QN8D5APMRouQsMucYZMUYNqtA691We
         cwrxMrBoHrBNCmXIiMXY9dSuQ4MtUMzU38gwc81Zcm9fUKauuPikdOdPFhzB5q7/CsXB
         AL37tSym9j94XaqJVijNGVMyJjFan7sSma8QNdzpzRTXj1G/Bxt5r5ztXWDBKrW+7phl
         QpNYquqL7Dhp3fMOsD5rYyYEMCFqdn0KgLekQgbScq48DaNQ7cKmyRaaIq/PjlPJEXNA
         atbXxBwYih9A3uHcwYGrca/baMtizOeidflajmw9rVBVueoPFRw/MKDf0i7kR1Ak65SG
         ji3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054000; x=1796658800;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XMDvjemEHzp2M+VJI1NwV6WM1QyUs/Mgvn3yVJxT9z4=;
        b=T5k2yWB1YmGuqNmtHEgSK4iTjB0q/Its4A1z0Xb+EAzQUp1AGcWcLMgxwFwfEp2bwE
         hLQn7/YJQiYLp87hI1L+mFZ3JbMsm/3CmNH2k21JtmCJbq1tTPPkdwUu8nIPYrGuXClp
         nu6djN2oAnLNTHsKr/f6/zRdLtqVbHhO4PFiDGWqxWWPcNc3HJNCJxxHrTKiCi0iBFTQ
         7r3HKmGEJ1RnyTnHsNLN15ulR67Krckmwt6WRndBsLnASLDqls3h72lvDgxlCcBJBdiv
         eB7TdyK0xzkMalufrbggnlH7hyZ93U7WpOdCEin/1HMNRRXEcsf3LDnN99rbfbHPTaKH
         30QQ==
X-Forwarded-Encrypted: i=1; AL+hErGys/HcwuktiHWuwXfAUUE2WD9S1PgTyfvt4ffCqCI7IfYFh82TC40LUnW6Ahgs4Suu4q5wv9d7J6qKPPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aESn5FDHjNNxKsaEDne4Vysx4nwHiuDEZ27ofATOP4V7pQM7s
	jZWOKYPFqcQEGYNrCzdMYkkBkK6bOku9RowM2xI4inOIFCZo9Skl5lwWmWSTxzyOpE2HsqgEYN9
	ZSuFLYCvpi0Ud9w==
X-Received: from wmcn11.prod.google.com ([2002:a05:600c:c0cb:b0:4a1:d8be:ba51])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr692569545e9.16.1796054000314;
 Mon, 30 Nov 2026 07:53:20 -0800 (PST)
Date: Mon, 30 Nov 2026 15:53:16 +0000
In-Reply-To: <20261130155148.2948874-1-jpiecuch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130155148.2948874-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155148.2948874-3-jpiecuch@google.com>
Subject: [PATCH 2/2] selftests/sched_ext: Add sub_caps_kfunc test
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add the sub_caps_kfunc selftest to verify BPF verifier restrictions on
ops.sub_caps_updated().

A positive cid-form scheduler verifies that ops.sub_caps_updated() can
still call sub-scheduler cap and context-free kfuncs (scx_bpf_sub_caps(),
scx_bpf_sub_grant(), scx_bpf_sub_revoke(), scx_bpf_sub_kill(),
scx_bpf_nr_cids(), scx_bpf_kick_cid(), scx_bpf_dsq_peek(),
scx_bpf_task_set_slice(), and scx_bpf_destroy_dsq()) and that
ops.sub_ecaps_updated() can still call scx_bpf_cidperf_set().

Seven negative test cases verify that the verifier rejects
scx_bpf_cidperf_set(), scx_bpf_locked_rq(), scx_bpf_dsq_nr_queued(),
scx_bpf_dsq_reenq(), scx_bpf_reenqueue_local___v2(),
bpf_for_each(scx_dsq, ...), and scx_bpf_dump() from ops.sub_caps_updated()
with -EACCES.

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/sub_caps_kfunc.bpf.c  |  66 +++++++++++
 .../selftests/sched_ext/sub_caps_kfunc.c      | 107 +++++++++++++++++
 .../sched_ext/sub_caps_kfunc_fail.bpf.c       | 109 ++++++++++++++++++
 4 files changed, 283 insertions(+)
 create mode 100644 tools/testing/selftests/sched_ext/sub_caps_kfunc.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_caps_kfunc.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c

diff --git a/tools/testing/selftests/sched_ext/Makefile b/tools/testing/selftests/sched_ext/Makefile
index fac8b26c4d70..47dafa4c08c4 100644
--- a/tools/testing/selftests/sched_ext/Makefile
+++ b/tools/testing/selftests/sched_ext/Makefile
@@ -197,6 +197,7 @@ auto-test-targets :=			\
 	select_cpu_dispatch_dbl_dsp	\
 	select_cpu_vtime		\
 	rt_stall			\
+	sub_caps_kfunc			\
 	sub_core_caps			\
 	test_example			\
 	total_bw			\
diff --git a/tools/testing/selftests/sched_ext/sub_caps_kfunc.bpf.c b/tools/testing/selftests/sched_ext/sub_caps_kfunc.bpf.c
new file mode 100644
index 000000000000..05c590c63738
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/sub_caps_kfunc.bpf.c
@@ -0,0 +1,66 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * A cid-form scheduler that calls allowed kfuncs from ops.sub_caps_updated()
+ * and calls scx_bpf_cidperf_set() from ops.sub_ecaps_updated().
+ *
+ * Copyright (c) 2026 Google LLC.
+ */
+
+#include <scx/common.bpf.h>
+
+#define SHARED_DSQ	0
+#define MAX_CIDS	1024
+
+char _license[] SEC("license") = "GPL";
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 1 << 4);
+} arena SEC(".maps");
+
+struct sub_caps_kfunc_cmask {
+	union {
+		struct scx_cmask mask;
+		u64 words[CMASK_NR_WORDS(MAX_CIDS) + 2];
+	};
+};
+
+struct sub_caps_kfunc_cmask __arena_global caps_mask;
+
+void BPF_STRUCT_OPS(sub_caps_kfunc_sub_caps_updated, const struct scx_cmask *cmask, u64 caps)
+{
+	struct task_struct *p;
+
+	/* @cmask is an arena pointer, associate the arena */
+	asm volatile("" :: "r"(&arena));
+
+	if (scx_bpf_nr_cids() > MAX_CIDS) {
+		scx_bpf_error("too many cids");
+		return;
+	}
+
+	scx_bpf_sub_caps(0, SCX_CAP_ENQ, &caps_mask.mask);
+	scx_bpf_sub_grant(0, SCX_CAP_ENQ, &caps_mask.mask, NULL);
+	scx_bpf_sub_revoke(0, SCX_CAP_ENQ, &caps_mask.mask);
+	scx_bpf_sub_kill(0, "sub_caps_kfunc");
+	scx_bpf_kick_cid(0, 0);
+
+	bpf_rcu_read_lock();
+	p = scx_bpf_dsq_peek(SHARED_DSQ);
+	if (p)
+		scx_bpf_task_set_slice(p, SCX_SLICE_DFL);
+	bpf_rcu_read_unlock();
+
+	scx_bpf_destroy_dsq(SHARED_DSQ);
+}
+
+void BPF_STRUCT_OPS(sub_caps_kfunc_sub_ecaps_updated, s32 cid, u64 before, u64 after)
+{
+	scx_bpf_cidperf_set(cid, SCX_CPUPERF_ONE);
+}
+
+SCX_OPS_CID_DEFINE(sub_caps_kfunc_ops,
+		   .sub_caps_updated	= (void *)sub_caps_kfunc_sub_caps_updated,
+		   .sub_ecaps_updated	= (void *)sub_caps_kfunc_sub_ecaps_updated,
+		   .name		= "sub_caps_kfunc");
diff --git a/tools/testing/selftests/sched_ext/sub_caps_kfunc.c b/tools/testing/selftests/sched_ext/sub_caps_kfunc.c
new file mode 100644
index 000000000000..c689538d8594
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/sub_caps_kfunc.c
@@ -0,0 +1,107 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Verify that the BPF verifier rejects rq-lock-sensitive and dump kfuncs from
+ * ops.sub_caps_updated(), while still allowing sub-scheduler cap propagation
+ * and context-free kfuncs there (and scx_bpf_cidperf_set() from
+ * ops.sub_ecaps_updated()).
+ *
+ * Copyright (c) 2026 Google LLC.
+ */
+#include <bpf/bpf.h>
+#include <errno.h>
+#include <scx/common.h>
+#include "scx_test.h"
+
+/* opaque to userspace, must match the size in sub_caps_kfunc.bpf.c */
+#define MAX_CIDS	1024
+struct sub_caps_kfunc_cmask {
+	__u64 words[(MAX_CIDS + 63) / 64 + 1 + 2];
+};
+
+#include "sub_caps_kfunc.bpf.skel.h"
+#include "sub_caps_kfunc_fail.bpf.skel.h"
+
+struct fail_case {
+	const char *name;
+	size_t map_off;
+	size_t prog_off;
+};
+
+#define FAIL_CASE(id) {							\
+	.name = #id,							\
+	.map_off = offsetof(struct sub_caps_kfunc_fail, maps.id##_ops),	\
+	.prog_off = offsetof(struct sub_caps_kfunc_fail, progs.id##_cb), \
+}
+
+static const struct fail_case fail_cases[] = {
+	FAIL_CASE(fail_cidperf),
+	FAIL_CASE(fail_locked_rq),
+	FAIL_CASE(fail_dsq_nr_queued),
+	FAIL_CASE(fail_dsq_reenq),
+	FAIL_CASE(fail_reenq_local),
+	FAIL_CASE(fail_dsq_iter),
+	FAIL_CASE(fail_dump),
+	{},
+};
+
+static struct bpf_map *case_map(struct sub_caps_kfunc_fail *skel, size_t off)
+{
+	return *(struct bpf_map **)((char *)skel + off);
+}
+
+static struct bpf_program *case_prog(struct sub_caps_kfunc_fail *skel, size_t off)
+{
+	return *(struct bpf_program **)((char *)skel + off);
+}
+
+static enum scx_test_status run(void *ctx)
+{
+	struct sub_caps_kfunc *skel;
+	int err, i, j;
+
+	if (!__COMPAT_struct_has_field("sched_ext_ops_cid", "sub_caps_updated") ||
+	    !__COMPAT_has_ksym("scx_bpf_sub_grant"))
+		return SCX_TEST_SKIP;
+
+	skel = sub_caps_kfunc__open();
+	SCX_FAIL_IF(!skel, "Failed to open sub_caps_kfunc");
+	SCX_ENUM_INIT(skel);
+	err = sub_caps_kfunc__load(skel);
+	sub_caps_kfunc__destroy(skel);
+	SCX_FAIL_IF(err, "Failed to load sub_caps_kfunc (%d)", err);
+
+	for (i = 0; fail_cases[i].name; i++) {
+		struct sub_caps_kfunc_fail *fail_skel;
+
+		fail_skel = sub_caps_kfunc_fail__open();
+		SCX_FAIL_IF(!fail_skel, "Failed to open %s", fail_cases[i].name);
+		SCX_ENUM_INIT(fail_skel);
+
+		for (j = 0; fail_cases[j].name; j++) {
+			if (j == i)
+				continue;
+			bpf_map__set_autocreate(case_map(fail_skel, fail_cases[j].map_off),
+						false);
+			bpf_program__set_autoload(case_prog(fail_skel, fail_cases[j].prog_off),
+						  false);
+		}
+
+		err = sub_caps_kfunc_fail__load(fail_skel);
+		sub_caps_kfunc_fail__destroy(fail_skel);
+		SCX_FAIL_IF(!err, "%s loaded when it should have been rejected",
+			    fail_cases[i].name);
+		SCX_FAIL_IF(err != -EACCES,
+			    "Expected -EACCES loading %s, got %d",
+			    fail_cases[i].name, err);
+	}
+
+	return SCX_TEST_PASS;
+}
+
+struct scx_test sub_caps_kfunc = {
+	.name = "sub_caps_kfunc",
+	.description = "Verify verifier kfunc restrictions on ops.sub_caps_updated()",
+	.run = run,
+};
+
+REGISTER_SCX_TEST(&sub_caps_kfunc)
diff --git a/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c b/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
new file mode 100644
index 000000000000..c33e030c62df
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
@@ -0,0 +1,109 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Verify that the BPF verifier rejects rq-lock-sensitive and dump kfuncs from
+ * ops.sub_caps_updated().
+ *
+ * Copyright (c) 2026 Google LLC.
+ */
+
+#include <scx/common.bpf.h>
+#include <scx/compat.bpf.h>
+
+char _license[] SEC("license") = "GPL";
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 1 << 4);
+} arena SEC(".maps");
+
+static __always_inline void assoc_arena(void)
+{
+	/*
+	 * ops.sub_caps_updated() takes an arena pointer (@cmask), so
+	 * check_attach_btf_id() rejects the program with -EINVAL before
+	 * scx_kfunc_context_filter() runs unless an arena map is associated.
+	 * Reference the arena so verification reaches the kfunc context check
+	 * and fails with -EACCES.
+	 */
+	asm volatile("" :: "r"(&arena));
+}
+
+void BPF_STRUCT_OPS(fail_cidperf_cb, const struct scx_cmask *cmask, u64 caps)
+{
+	assoc_arena();
+	scx_bpf_cidperf_set(0, SCX_CPUPERF_ONE);
+}
+
+SCX_OPS_CID_DEFINE(fail_cidperf_ops,
+		   .sub_caps_updated	= (void *)fail_cidperf_cb,
+		   .name		= "sub_caps_fail_cidperf");
+
+void BPF_STRUCT_OPS(fail_locked_rq_cb, const struct scx_cmask *cmask, u64 caps)
+{
+	assoc_arena();
+	if (scx_bpf_locked_rq())
+		bpf_printk("locked rq\n");
+}
+
+SCX_OPS_CID_DEFINE(fail_locked_rq_ops,
+		   .sub_caps_updated	= (void *)fail_locked_rq_cb,
+		   .name		= "sub_caps_fail_locked_rq");
+
+void BPF_STRUCT_OPS(fail_dsq_nr_queued_cb, const struct scx_cmask *cmask, u64 caps)
+{
+	assoc_arena();
+	if (scx_bpf_dsq_nr_queued(SCX_DSQ_LOCAL) > 0)
+		bpf_printk("queued\n");
+}
+
+SCX_OPS_CID_DEFINE(fail_dsq_nr_queued_ops,
+		   .sub_caps_updated	= (void *)fail_dsq_nr_queued_cb,
+		   .name		= "sub_caps_fail_dsq_nr_queued");
+
+void BPF_STRUCT_OPS(fail_dsq_reenq_cb, const struct scx_cmask *cmask, u64 caps)
+{
+	assoc_arena();
+	scx_bpf_dsq_reenq(SCX_DSQ_LOCAL, 0);
+}
+
+SCX_OPS_CID_DEFINE(fail_dsq_reenq_ops,
+		   .sub_caps_updated	= (void *)fail_dsq_reenq_cb,
+		   .name		= "sub_caps_fail_dsq_reenq");
+
+void BPF_STRUCT_OPS(fail_reenq_local_cb, const struct scx_cmask *cmask, u64 caps)
+{
+	assoc_arena();
+	scx_bpf_reenqueue_local___v2___compat();
+}
+
+SCX_OPS_CID_DEFINE(fail_reenq_local_ops,
+		   .sub_caps_updated	= (void *)fail_reenq_local_cb,
+		   .name		= "sub_caps_fail_reenq_local");
+
+void BPF_STRUCT_OPS(fail_dsq_iter_cb, const struct scx_cmask *cmask, u64 caps)
+{
+	struct task_struct *p;
+
+	assoc_arena();
+	bpf_rcu_read_lock();
+	bpf_for_each(scx_dsq, p, 0, 0) {
+		if (p)
+			break;
+	}
+	bpf_rcu_read_unlock();
+}
+
+SCX_OPS_CID_DEFINE(fail_dsq_iter_ops,
+		   .sub_caps_updated	= (void *)fail_dsq_iter_cb,
+		   .name		= "sub_caps_fail_dsq_iter");
+
+void BPF_STRUCT_OPS(fail_dump_cb, const struct scx_cmask *cmask, u64 caps)
+{
+	assoc_arena();
+	scx_bpf_dump("caps=0x%llx\n", caps);
+}
+
+SCX_OPS_CID_DEFINE(fail_dump_ops,
+		   .sub_caps_updated	= (void *)fail_dump_cb,
+		   .name		= "sub_caps_fail_dump");
-- 
2.56.1.839.g22a8290db9-goog

