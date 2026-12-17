Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550379;
	b=N2wHW3cNjeo9yY4Xf/B+fSA4xGmAzQhTYw1siO174CGolyX2qNI7V5p/Zts2ZWJYVs+i
	 xmA+M6XXQGMyNBQXidJjLhIBu98Jzmm2q1KIj58XJRElA00pA1z7THMUvis5OjVbP1st7
	 lx1tybteQ096WF2EwEWkR0Txd42jBxlJoU5+BuEraxGVNnxs5VaqgloJzViwoSfD7ywm4
	 rZxH0GRMQl4mk4ALyeBXicDHQRgOBWwiL9jRIBpYvJc/KmvtI7vtVhwIsXHOvUwAob6++
	 XqcOzOjU1iVevj4xdNgkswKEhG5ukvPG55pFcFE+pT/sNJWQCq5uvW1WSLRhZruCGaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=DaVBWlnhlUKuiElGu9fbUs9W/SZMUPm3iIZf+Wp0Dk0=;
	b=mMCFfR172IrXqbRuLjI+sQhsqHEWMyucMnmictspvXFqmKFVzJ5+aJ/SFVU9QxvUIG2I
	 v2o2Na7YsPF7Wfi+Jcw5sv1PodC8l7Oy6rPmdVbuu+nTTyBdAISWXgMBGCcdkuT1JbOdR
	 KeBmVOvZgshEi0f44qB/ssxfaDoEndAZVBpIlnXAJ0+jiJkRElIZbLWowsTEThQb9bfoM
	 FxgBsu8LHJW8blcRenhZWLipESOR+v9BzkgU+iD8cjL9XHHfmtBxyf2rXwbV2zPVuLuOC
	 ebmFdtRyziriSYfDc4DVZ8mv0/EkrMLK4lgGbLW2IIjDrQrh3x1MIH7JRWkJ7S9rEYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SlgRz9t9;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A68D606AFB7
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A68D606AFB7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SlgRz9t9
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8520e83f715so1561741a34.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550378; x=1798155178; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DaVBWlnhlUKuiElGu9fbUs9W/SZMUPm3iIZf+Wp0Dk0=;
        b=SlgRz9t9hj+6VEMTAPH0PLqZwQi8ozswf0k18YXiGlW1crJygolZGhkKm07jYgyfBO
         62qWrkRXmbi+eeq5DPMQ7nvCmDE1Q8RLAtee6ChNAIeiZFd2BnzeZxDFsc3c4WaU+Y/g
         bOmU0OtCQV8H80cHL3+m4TKwFSvuVaf1wmLQ1oeFPKb13vPxNWqbQAN2BXcvIATafVZb
         OCTH4R0qepAmGPmtX71cqavzxYlBidjzhtm6PGHTv7kCCOvYcn+6RKvFbFDlgGCp+EIF
         Hs8bMvqp9PNV7MNcz832frw8i6Og/sBDXIUzEQhfLsvBiHhRL4NGk8ZowFglQKVVmlx6
         DP1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550378; x=1798155178;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DaVBWlnhlUKuiElGu9fbUs9W/SZMUPm3iIZf+Wp0Dk0=;
        b=vfkOwPWnJKEapu+kIU14ciotp5S8RhgDa5F3854uNTUyFmIVvMUeFZ92GyJFQ9OyQt
         jFhqByNlbYHq20Hy2idb9xQMohQVcQR2Ff/419YeQV5RDoXyqAuqFZXye650o9MLv4Zo
         aiczuON06fwr1TV614dMI+AFZ220uF/+7wYccNZFnRXIBkmzWeuRrSRFQ0L8qlFZ8lB5
         x8lQ07GhSNgABS5LVYBwYmC9MaOKEUzo02TaIp8A/mUNFODXH26K84dgnjryWI+SZPQU
         jEUkir+yibQxweOUk2V6CYj+U9b7J0mu+ObT0po89D+ozY1zilXjuTKwpMoUq++BnnKu
         vvoA==
X-Forwarded-Encrypted: i=1; AL+hErFhhCTmC1IUpUfRii5G3jZa+WhXLi8SVkafGrPNaWCG8jNghvLRHv1SZ+nzfvH3URuQvjgZgNbR9R8kCNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVgobQYo3Z/WY5DOj+dYbikbuIEDkVnH1QaP8U3Pb+mOrnv9XF
	RLRnHI8/cV0DcVnkRrigzNm4Jfw6+6TKIuh1HhGaKSBNPo8U6yugcXIdFqE9LlEQC/WjwrtSwgc
	GTzjflBF7Ww==
X-Received: from ilbdv7-n2.prod.google.com ([2002:a05:6e02:4007:20b0:53d:20f2:6884])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1985:b0:573:b907:d551
 with SMTP id 5614622812f47-5826e787c83mr2881769b6e.6.1797550377827; Thu, 17
 Dec 2026 15:32:57 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:58 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <77597fabaa0ced35c7e669b6fda443b4279c6e3d.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 29/36] selftests/bpf: Add PSI tracepoint OOM test
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

Add a BPF selftest attaching to the psi_avgs_work_tp tracepoint to
monitor memory pressure in a cgroup throttled by memory.high.

When full memory stall growth exceeds 50 ms within an update interval,
the tracepoint schedules a sleepable bpf_task_work callback that invokes
bpf_out_of_memory() for the pressured cgroup, verifying that the
allocating task is terminated with SIGKILL and memory.events records
oom_kill 1.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series and switched strstr() check
  to ASSERT_HAS_SUBSTR().

v4 -> v5:
- Read group->total via BPF_CORE_READ_INTO() so progs/test_psi.c
  compiles regardless of whether pahole/bpftool emits total as a 1D or
  2D array in vmlinux.h.

v3 -> v4:
- Updated subject/body from stale "PSI struct ops test" to reflect the
  psi_avgs_work_tp tracepoint design.
- Indexed the BTF-flattened group->total array explicitly as
  total[PSI_AVGS * (NR_PSI_STATES - 1) + PSI_MEM_FULL], added missing
  SPDX header, removed redundant extern __ksym declarations, and
  dropped the first-interval skip.
- Replaced cgroup freezing and racy fork/migration with a sync pipe,
  removed dead struct_ops remnants and FD/child leaks, added runtime PSI
  skip check, verified SIGKILL, and renamed to serial_test_psi().

v3: https://lore.kernel.org/all/20260127024421.494929-18-roman.gushchin@linux.dev/
---
 .../selftests/bpf/prog_tests/test_psi.c       | 116 ++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_psi.c  |  89 ++++++++++++++
 2 files changed, 205 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_psi.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_psi.c

diff --git a/tools/testing/selftests/bpf/prog_tests/test_psi.c b/tools/testing/selftests/bpf/prog_tests/test_psi.c
new file mode 100644
index 000000000000..f859a8cd6348
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_psi.c
@@ -0,0 +1,116 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+#include <bpf/btf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+
+#define MB (1024UL * 1024UL)
+#include "test_psi.skel.h"
+
+/*
+ * Serialized because this test attaches to the global psi_avgs_work_tp
+ * tracepoint and drives real memory pressure / OOM under memory.high, which
+ * can interfere with other OOM tests running concurrently under test_progs -j.
+ */
+void serial_test_psi(void)
+{
+	const char *parent_cg = "/psi_test";
+	const char *target_cg = "/psi_test/cg";
+	struct test_psi *skel = NULL;
+	struct memory_holder worker;
+	int parent_fd = -1, target_fd = -1;
+	int status = 0, err;
+	unsigned long long cg_id;
+	char buf[4096] = {};
+
+	memory_holder_init(&worker);
+
+	if (access("/proc/pressure/memory", R_OK) != 0) {
+		printf("%s:SKIP:/proc/pressure/memory is not available\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+
+	err = setup_cgroup_environment();
+	if (!ASSERT_OK(err, "setup_cgroup_environment"))
+		goto cleanup;
+
+	parent_fd = create_and_get_cgroup(parent_cg);
+	if (!ASSERT_GE(parent_fd, 0, "create parent cgroup"))
+		goto cleanup;
+
+	err = write_cgroup_file(parent_cg, "cgroup.subtree_control", "+memory");
+	if (!ASSERT_OK(err, "enable memory controller"))
+		goto cleanup;
+
+	target_fd = create_and_get_cgroup(target_cg);
+	if (!ASSERT_GE(target_fd, 0, "create target cgroup"))
+		goto cleanup;
+
+	if (read_cgroup_file(target_cg, "memory.pressure", buf, sizeof(buf))) {
+		printf("%s:SKIP:cgroup memory.pressure is not available\n",
+		       __func__);
+		test__skip();
+		goto cleanup;
+	}
+
+	cg_id = get_cgroup_id(target_cg);
+	if (!ASSERT_GT(cg_id, 0, "get_cgroup_id"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%lu", 40 * MB);
+	err = write_cgroup_file(target_cg, "memory.high", buf);
+	if (!ASSERT_OK(err, "set memory.high"))
+		goto cleanup;
+	write_cgroup_file(target_cg, "memory.swap.max", "0");
+
+	err = memory_holder_spawn(&worker, 500 * MB, MB, 0, true);
+	if (!ASSERT_OK(err, "spawn worker"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%d", worker.pid);
+	err = write_cgroup_file(target_cg, "cgroup.procs", buf);
+	if (!ASSERT_OK(err, "put child into cgroup"))
+		goto cleanup;
+
+	skel = test_psi__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	skel->bss->high_pressure_cgroup_id = cg_id;
+	skel->bss->my_pid = getpid();
+
+	err = test_psi__attach(skel);
+	if (!ASSERT_OK(err, "attach"))
+		goto cleanup;
+
+	/* Release worker now that it is inside target_cg and PSI BPF is attached */
+	if (!ASSERT_OK(memory_holder_start(&worker), "release worker"))
+		goto cleanup;
+
+	if (!ASSERT_EQ(waitpid(worker.pid, &status, 0), worker.pid,
+		       "waitpid worker"))
+		goto cleanup;
+	worker.pid = -1;
+
+	ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+		    "worker terminated by SIGKILL");
+
+	if (ASSERT_OK(read_cgroup_file(target_cg, "memory.events",
+				       buf, sizeof(buf)),
+		      "read memory.events"))
+		ASSERT_HAS_SUBSTR(buf, "oom_kill 1", "oom_kill count check");
+
+cleanup:
+	memory_holder_cleanup(&worker);
+	if (target_fd >= 0)
+		close(target_fd);
+	if (parent_fd >= 0)
+		close(parent_fd);
+	test_psi__destroy(skel);
+	cleanup_cgroup_environment();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_psi.c b/tools/testing/selftests/bpf/progs/test_psi.c
new file mode 100644
index 000000000000..8c1ede2ca998
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_psi.c
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include "bpf_experimental.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include <bpf/bpf_core_read.h>
+
+char _license[] SEC("license") = "GPL";
+
+/* cgroup which will experience the high memory pressure */
+u64 high_pressure_cgroup_id;
+u32 my_pid = 0;
+
+/* last total full memory pressure value */
+u64 last_mem_full_total = 0;
+
+struct elem {
+	struct bpf_task_work tw;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__type(value, struct elem);
+} tw_map SEC(".maps");
+
+static int psi_oom_work(struct bpf_map *map, void *key, void *value)
+{
+	struct cgroup *cgrp;
+	struct mem_cgroup *memcg;
+
+	cgrp = bpf_cgroup_from_id(high_pressure_cgroup_id);
+	if (!cgrp)
+		return 0;
+
+	memcg = bpf_get_mem_cgroup(&cgrp->self);
+	if (memcg) {
+		bpf_out_of_memory(memcg, 0, BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK);
+		bpf_put_mem_cgroup(memcg);
+	}
+
+	bpf_cgroup_release(cgrp);
+	return 0;
+}
+
+static void schedule_oom_work(void)
+{
+	struct task_struct *task;
+	struct elem *val;
+	int key = 0;
+
+	task = bpf_task_from_pid(my_pid);
+	if (task) {
+		val = bpf_map_lookup_elem(&tw_map, &key);
+		if (val)
+			bpf_task_work_schedule_signal(task, &val->tw,
+						      &tw_map, psi_oom_work);
+		bpf_task_release(task);
+	}
+}
+
+SEC("tp_btf/psi_avgs_work_tp")
+int BPF_PROG(psi_avgs, struct psi_group *group)
+{
+	u64 totals[NR_PSI_AGGREGATORS * (NR_PSI_STATES - 1)];
+	u64 current_total;
+	u64 growth;
+
+	/* Monitor only a single target cgroup */
+	if (group->cgroup_id != high_pressure_cgroup_id)
+		return 0;
+
+	/*
+	 * Check for memory pressure. Read the full total array via
+	 * BPF_CORE_READ_INTO() so this compiles regardless of whether
+	 * pahole/bpftool emits total as a 1D or 2D array in vmlinux.h.
+	 */
+	BPF_CORE_READ_INTO(&totals, group, total);
+	current_total = totals[PSI_AVGS * (NR_PSI_STATES - 1) + PSI_MEM_FULL];
+	growth = current_total - last_mem_full_total;
+	last_mem_full_total = current_total;
+
+	/* Declare an OOM if growth > 50ms within the update period */
+	if (growth > 50000000)
+		schedule_oom_work();
+
+	return 0;
+}
-- 
2.98.0.rc1.299.g237ac43ce3-goog

