Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831119;
	b=qjjzi9myoigr4idMzIxD7FFKP1yq0yo8kd/hLYhFzuVt9t7to83w0shqWYUSk6xXb5f4
	 bNJOKa8icFDcbCuyrF7MnBlLU2UEVYDhXQL7mLq5hTZMOCEL5AWi0DfQQNarBClmJhTGg
	 BfNspG4aj1HjHkTfDZtMZyl9vKCRwI/0B4quKSksmDyTksy2Bigh99vLAdmO/q7mvMDJK
	 HpIbNXON8N71YWET61g4OwRgkSqGDR9r0B/mT3AnR2RzttAeQjneNgjtDobfg5CR00vVe
	 WwZpCCdagfmphyLyDQlY+jlNg1dbLSYnXCDWYwp6qHJQBGgs/aOJ8ar0CHttzCwe3yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831119;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fZUtrqZdccexC7qu7KjGiFKKHKxd+l9cljxLWKLIQkg=;
	b=O/gd5c8ORnALtlLw2LmVKeoCTlLD2TFrb/HsbQDWxEUNFbD7abesqW2GNaMsQ5eZXfw1
	 WV6KcnKsURqUdyQ4yTgnpuBvRDJ0Z0Ymiq0OfTlaL1+1+xtdP030WjA4vEtUgh1k9J57v
	 1cV/0+CDmgc43rwj5Oeb88PWPfkUn6Kj4khZk274Yp9LqgtkhD+7+rbzBm/3FF3BUt6Ih
	 0eAEDzGf/K6g5rKHMsJbkYF2q3ogd03Hf0ZPE6RXrm7TBPLZrr7u9XXm4J1kkDswLEMef
	 rJ4mkLtZQHV53wwT5jHW9xjv6+sRwUeZqyPkZsHz57qNE6T0nomglcFjwfZCPSRRYng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b="KSaCoQ/Y";
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E74606A684
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E74606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=KSaCoQ/Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=fZUtrqZdccexC7qu7KjGiFKKHKxd+l9cljxLWKLIQkg=;
	t=1796831118; x=2112191118; b=KSaCoQ/YDapk2+egAQVdP8hM/DFHE5eGYNrdKOq8f4Nud7g
	g5UYOk3eqfsDNnv6B4tN7WVhKMWNKFkpZjhkRFs3TABbFqGUATAj31ymZNr1b7DGY0wbxNt61zHgB
	qKX2Tz3SV82WtkaKl0ynL/9ZZTqpyIEd+MAvZrnVEQgn79P4uJwC5mEPV+Bt4Uyl3BNH4unt5w4JB
	QppMJWehZ1Q4Q369w3HTV35nrFkwxIUU5ngUCgjS3RK7gw5lSq3JqRNPkEHzipAaaY5QRU8uwQmZP
	2ukhKqo6VkDBGni08gt9KfqMw2lP7mqWg6xZ54NMxHcfOnjbzzjYB0BWEqTQSH+g==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJr0-00000003zOp-3648;
	Wed, 09 Dec 2026 16:45:15 +0100
From: Changwoo Min <changwoo@igalia.com>
To: tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com
Cc: david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>,
	kernel-dev@igalia.com,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/7] selftests/sched_ext: Test scx_bpf_sched_id() and scx_task_sched_id()
Date: Thu, 10 Dec 2026 00:44:46 +0900
Message-ID: <20261209154450.1281432-4-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209154450.1281432-1-changwoo@igalia.com>
References: <20261209154450.1281432-1-changwoo@igalia.com>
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

Load a partial-switch scheduler. The test task's owner id must equal the
scheduler's id and be nonzero, before and after the task switches to
SCHED_EXT, since a task that isn't SCHED_EXT is on the scheduler too.
Both must read 0 once the scheduler is unloaded. A second instance must
get a larger id.

Reviewed-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/sched_id.bpf.c        |  43 +++++++
 tools/testing/selftests/sched_ext/sched_id.c  | 119 ++++++++++++++++++
 3 files changed, 163 insertions(+)
 create mode 100644 tools/testing/selftests/sched_ext/sched_id.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sched_id.c

diff --git a/tools/testing/selftests/sched_ext/Makefile b/tools/testing/selftests/sched_ext/Makefile
index fe63dbd53f56..ef59c463cd33 100644
--- a/tools/testing/selftests/sched_ext/Makefile
+++ b/tools/testing/selftests/sched_ext/Makefile
@@ -198,6 +198,7 @@ auto-test-targets :=			\
 	select_cpu_dispatch_dbl_dsp	\
 	select_cpu_vtime		\
 	rt_stall			\
+	sched_id			\
 	sub_caps_kfunc			\
 	sub_core_caps			\
 	test_example			\
diff --git a/tools/testing/selftests/sched_ext/sched_id.bpf.c b/tools/testing/selftests/sched_ext/sched_id.bpf.c
new file mode 100644
index 000000000000..661a61f28343
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/sched_id.bpf.c
@@ -0,0 +1,43 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * A BPF program for testing scx_bpf_sched_id() and scx_task_sched_id().
+ *
+ * Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+ * Author: Changwoo Min <changwoo@igalia.com>
+ */
+#include <scx/common.bpf.h>
+
+char _license[] SEC("license") = "GPL";
+
+UEI_DEFINE(uei); /* Error handling */
+
+/* Results of the last probe() run, overwritten by every run */
+u64 probe_sched_id;
+u64 probe_task_sched_id;
+
+void BPF_STRUCT_OPS(sched_id_exit, struct scx_exit_info *ei)
+{
+	UEI_RECORD(uei, ei);
+}
+
+/*
+ * Read this scheduler's id and the id of the calling task's scheduler. Only
+ * BPF_PROG_TEST_RUN from the test runs this program, synchronously in the
+ * test task, so the current task is the task under test.
+ */
+SEC("syscall")
+int probe(void *ctx)
+{
+	struct task_struct *p = bpf_get_current_task_btf();
+
+	probe_sched_id = scx_bpf_sched_id();
+	probe_task_sched_id = scx_task_sched_id(p);
+	return 0;
+}
+
+SEC(".struct_ops.link")
+struct sched_ext_ops sched_id_ops = {
+	.exit			= (void *)sched_id_exit,
+	.flags			= SCX_OPS_SWITCH_PARTIAL,
+	.name			= "sched_id",
+};
diff --git a/tools/testing/selftests/sched_ext/sched_id.c b/tools/testing/selftests/sched_ext/sched_id.c
new file mode 100644
index 000000000000..6a1ff2d42318
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/sched_id.c
@@ -0,0 +1,119 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test for scx_bpf_sched_id() and scx_task_sched_id().
+ *
+ * Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+ * Author: Changwoo Min <changwoo@igalia.com>
+ */
+#include <bpf/bpf.h>
+#include <sched.h>
+#include <scx/common.h>
+#include <unistd.h>
+#include "sched_id.bpf.skel.h"
+#include "scx_test.h"
+#include "util.h"
+
+#define SCHED_EXT	7
+
+/*
+ * Load a scheduler, move this task onto it and return the scheduler's id, after
+ * checking that the task reports the same owner and that both read 0 once the
+ * scheduler is unloaded.
+ */
+static enum scx_test_status load_and_check(u64 *id)
+{
+	enum scx_test_status status = SCX_TEST_FAIL;
+	struct sched_id *skel;
+	struct bpf_link *link = NULL;
+
+	skel = sched_id__open();
+	SCX_FAIL_IF(!skel, "Failed to open skel");
+	SCX_ENUM_INIT(skel);
+	if (sched_id__load(skel)) {
+		SCX_ERR("Failed to load skel");
+		goto out;
+	}
+	if (bpf_program__assoc_struct_ops(skel->progs.probe,
+					  skel->maps.sched_id_ops, NULL)) {
+		SCX_ERR("Failed to associate probe with sched_id_ops");
+		goto out;
+	}
+
+	link = bpf_map__attach_struct_ops(skel->maps.sched_id_ops);
+	if (!link) {
+		SCX_ERR("Failed to attach struct_ops");
+		goto out;
+	}
+
+	/*
+	 * Step 1: Under %SCX_OPS_SWITCH_PARTIAL, a task that isn't SCHED_EXT
+	 * is on the scheduler too. The task must report the scheduler's id
+	 * before and after switching to SCHED_EXT.
+	 */
+	if (scx_test_run_prog(skel->progs.probe)) {
+		SCX_ERR("Failed to probe");
+		goto out;
+	}
+	*id = skel->bss->probe_sched_id;
+	if (!*id || skel->bss->probe_task_sched_id != *id) {
+		SCX_ERR("sched_id=%llu task_sched_id=%llu",
+			(unsigned long long)*id,
+			(unsigned long long)skel->bss->probe_task_sched_id);
+		goto out;
+	}
+	if (scx_test_set_policy(SCHED_EXT) ||
+	    scx_test_run_prog(skel->progs.probe)) {
+		SCX_ERR("Failed to switch to SCHED_EXT and probe");
+		goto out;
+	}
+	if (skel->bss->probe_task_sched_id != *id) {
+		SCX_ERR("On SCHED_EXT: task_sched_id=%llu",
+			(unsigned long long)skel->bss->probe_task_sched_id);
+		goto out;
+	}
+
+	/* Step 2: Both read 0 after the scheduler is unloaded */
+	bpf_link__destroy(link);
+	link = NULL;
+	if (scx_test_run_prog(skel->progs.probe) ||
+	    skel->bss->probe_sched_id || skel->bss->probe_task_sched_id) {
+		SCX_ERR("After unload: sched_id=%llu task_sched_id=%llu",
+			(unsigned long long)skel->bss->probe_sched_id,
+			(unsigned long long)skel->bss->probe_task_sched_id);
+		goto out;
+	}
+
+	status = SCX_TEST_PASS;
+out:
+	if (status != SCX_TEST_PASS && UEI_EXITED(skel, uei))
+		SCX_ERR("Scheduler exited (kind=%llu): %s",
+			(unsigned long long)skel->data->uei.kind,
+			skel->data->uei.msg);
+	scx_test_set_policy(SCHED_OTHER);
+	bpf_link__destroy(link);
+	sched_id__destroy(skel);
+	return status;
+}
+
+static enum scx_test_status run(void *ctx)
+{
+	enum scx_test_status status;
+	u64 id1 = 0, id2 = 0;
+
+	status = load_and_check(&id1);
+	SCX_EQ(status, SCX_TEST_PASS);
+
+	/* Step 3: A new instance gets a larger id */
+	status = load_and_check(&id2);
+	SCX_EQ(status, SCX_TEST_PASS);
+	SCX_GT(id2, id1);
+
+	return SCX_TEST_PASS;
+}
+
+struct scx_test sched_id = {
+	.name = "sched_id",
+	.description = "Verify scx_bpf_sched_id() and scx_task_sched_id()",
+	.run = run,
+};
+REGISTER_SCX_TEST(&sched_id)
-- 
2.56.1

