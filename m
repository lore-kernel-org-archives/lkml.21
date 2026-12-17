Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550353;
	b=oD+uiAxRSIqvt+stiu6zf7KIdhfa7RuSUvkrXu5c4pFubJQy+Fwa0Pu129MOLNATIKu0
	 EPgIXb9iHOnxet9gBjx+HCR8pF+VzSB9R4N0I0axe1n2Ln0YCYSSjPKKWpaZ4ZKNFCc/A
	 GzoMU11XXW/xiRu5QkBwPhfSrNplEmd/Cjy8iiqJnme/lh6CbdPD0ry6IBhxEa0BAjCth
	 ESbHvw4yV2YlYVy3loGrJogN3Oz3qwDqgzZJJ4++xyOFDvkNx8yQ8LtMqL0rV5Wtg66jf
	 2hQ4O9m+1NSse1avxQazwuAKLcgvLlCoCcM53hKYE6V89Dx9GVgRBwXrwmgriIoNyHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XxzsmjdaABrz8+h4K9AhNmLF5FW9iGgIo7BUnJiPGQY=;
	b=S2YmRN32Z5kXdxwoZyGVi9L4w+NMZK0HcXlWFgjCgc0GMsw5VVUvifKbPPiD6LvRkKhe
	 xnlkCQxxSDhWD9DDmo1v0fwAwb83X6SBoVDI8vYqRc4Yz3jHyINQ6TJxV2tqNN86SSvTu
	 4rzzXIDn+Et7oVE2lr/11m37coINs2chw1m6AHu93keuHjxnbaQnDT8iOSNJJRhwpYQ4v
	 5gbKTajvuONqIcGW4Hl7cUBibZUoVNceKbAFq3+OlxMYUEvECPsxVsJJBD/LAcB63Xvkr
	 bZvPLjixCjLh4AWyPHmdIDh7XkQg85GCsyIHrGRFDr1xO0ZmIaZGqkhrUsexgUAEP6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LqaE8WRO;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDD460A2621
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBDD460A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LqaE8WRO
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71d1eef25easo1447882eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550352; x=1798155152; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XxzsmjdaABrz8+h4K9AhNmLF5FW9iGgIo7BUnJiPGQY=;
        b=LqaE8WROyFOjCkcKwD5nR4meXO5yE0Vl5LoFv7oE1K1aCLzYq1sKLl+YhArlvmyyqQ
         VMRX+Qu1IsNc2i6W5nWB2gs4XQbSMsls6+dU9njjGNopWrtzFOMW4FILXte4VIUgfvM4
         z56OhGpwREgUlTXvGxwpn/T17LPpvOC5RpNiw6hr+1XSpanwanGkmKwmd10R0ck3WnK6
         Zdvzgs8lSWH6UdinD+vwXlRK7y65kJLeH5bZ171DgVB2Of9i2anALziHM+e0pp4d5oUz
         6iia62/v3ztHzPZxvmkNeAFf3FDzxL8ALR9fLTkmgxhUEc4rSVCnqBEo9D2DBlUsTWGp
         MpTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550352; x=1798155152;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XxzsmjdaABrz8+h4K9AhNmLF5FW9iGgIo7BUnJiPGQY=;
        b=ZAOycF5gzJoBzR3bvVDZocL/fCX2j02F6m4EjaQynxOTw+pD4WOpYPsZdGViWVdfuz
         R0OwNHWoUnArEnfzKNw7SuScUgvyfY9LHxktJD4+KRqcpJvL7mGTpJeVHUfSs4/IqCef
         2CGlxMxIq4dXp4P+UBqHRhnIYhWlfxoYPG7Xy6ouYXAXUS1BRpwKznR9n9Ra346hEo/7
         RPmK6UM2lZkkRobFvED2OvPUH/mBQ4YS3G9dky5Usq3viFacm4n+36dr4se8trg21JxS
         Vn0IjusaOiTaDrY5W/I3FJhZT9OEWYlKLtz2yNHS3k+hNK7YdidOh6mkEnwTC1XaaOjH
         JxJg==
X-Forwarded-Encrypted: i=1; AL+hErFRpEUTSbr8t2btEr53TOLV00sYOJhtV53jZDFiCSiKf2EHnTf66pe0GPdg64Agx2oPwe8cBdbdf0Tnq0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaNEX0jDHjwW/vVAmS8dgrRW81ZbdL2lZ9QxuDizPlrgUaaTC9
	loJgpdH/V7aKIhyAv0NnvzZY4UyOEaaif+C6QYYp3zbjolqJs8a6J/Kn4EuH8XgoGKijSs8Fcwt
	6Hk9Wwj2a1w==
X-Received: from iocrd2-n2.prod.google.com ([2002:a05:6602:a682:20b0:9c3:eac2:1bcf])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:5147:b0:55c:6ea:3e3f
 with SMTP id 5614622812f47-58272ba5555mr2953556b6e.28.1797550351468; Thu, 17
 Dec 2026 15:32:31 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:37 -0800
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
Message-ID: <79a103dd95cdd12a44f1eb0ff16e9f4eab2c5606.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 08/36] selftests/bpf: Add verifier negative tests
 for BPF OOM ops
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

Add verifier negative tests verifying BPF OOM safety boundaries:
- bpf_oom_kill_process() is rejected from SEC("syscall"),
- non-allowlisted sleepable kfuncs (bpf_copy_from_user_task_str()) and
  dual-mode sleepable kfuncs (bpf_dynptr_from_file()) are rejected from
  bpf_oom_ops handle_out_of_memory callbacks.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- New patch adding verifier negative tests for bpf_oom_kill_process(),
  non-allowlisted sleepable kfuncs, and dual-mode sleepable kfuncs.
---
 .../selftests/bpf/prog_tests/test_oom_neg.c   | 14 +++++++++++
 .../bpf/progs/test_oom_fail_dummy_ops.c       | 19 +++++++++++++++
 .../bpf/progs/test_oom_fail_ops_dual_mode.c   | 23 ++++++++++++++++++
 .../bpf/progs/test_oom_fail_ops_sleepable.c   | 24 +++++++++++++++++++
 .../bpf/progs/test_oom_fail_syscall.c         | 15 ++++++++++++
 5 files changed, 95 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_dummy_ops.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
new file mode 100644
index 000000000000..51390d08d17d
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include "test_oom_fail_syscall.skel.h"
+#include "test_oom_fail_dummy_ops.skel.h"
+#include "test_oom_fail_ops_sleepable.skel.h"
+#include "test_oom_fail_ops_dual_mode.skel.h"
+
+void test_oom_neg(void)
+{
+	RUN_TESTS(test_oom_fail_syscall);
+	RUN_TESTS(test_oom_fail_dummy_ops);
+	RUN_TESTS(test_oom_fail_ops_sleepable);
+	RUN_TESTS(test_oom_fail_ops_dual_mode);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_dummy_ops.c b/tools/testing/selftests/bpf/progs/test_oom_fail_dummy_ops.c
new file mode 100644
index 000000000000..31db1afee905
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_dummy_ops.c
@@ -0,0 +1,19 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/test_sleepable")
+__failure __msg("calling kernel function bpf_oom_kill_process is not allowed")
+int BPF_PROG(dummy_ops_call_oom_kill_process, struct bpf_dummy_ops_state *cb)
+{
+	return bpf_oom_kill_process(NULL, NULL, "disallowed");
+}
+
+SEC(".struct_ops")
+struct bpf_dummy_ops fail_dummy_ops = {
+	.test_sleepable = (void *)dummy_ops_call_oom_kill_process,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
new file mode 100644
index 000000000000..8b927595f428
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
@@ -0,0 +1,23 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/handle_out_of_memory")
+__failure __msg("calling kernel function bpf_dynptr_from_file is not allowed")
+int BPF_PROG(ops_call_dynptr_from_file, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	struct bpf_dynptr ptr;
+
+	return bpf_dynptr_from_file(NULL, 0, &ptr);
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops fail_oom_ops_dual_mode = {
+	.name = "fail_ops_dual_mode",
+	.handle_out_of_memory = (void *)ops_call_dynptr_from_file,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
new file mode 100644
index 000000000000..e7bde123e01b
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/handle_out_of_memory")
+__failure __msg("calling kernel function bpf_copy_from_user_task_str is not allowed")
+int BPF_PROG(ops_call_copy_from_user_task_str, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	struct task_struct *task = bpf_get_current_task_btf();
+	char buf[16];
+
+	return bpf_copy_from_user_task_str(buf, sizeof(buf), NULL, task, 0);
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops fail_oom_ops = {
+	.name = "fail_ops_sleepable",
+	.handle_out_of_memory = (void *)ops_call_copy_from_user_task_str,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c b/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c
new file mode 100644
index 000000000000..e6aa7017f500
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("syscall")
+__failure __msg("calling kernel function bpf_oom_kill_process is not allowed")
+int syscall_call_oom_kill_process(void *ctx)
+{
+	struct task_struct *task = bpf_get_current_task_btf();
+
+	return bpf_oom_kill_process(NULL, task, "disallowed");
+}
-- 
2.98.0.rc1.299.g237ac43ce3-goog

