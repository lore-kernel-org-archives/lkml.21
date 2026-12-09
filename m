Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841189;
	b=zo7HiLbvrrPiBaLOEzA2+CBoRSfRDndvp9lxWt/ru6M6s0lMEUv8CPUkT0GwZ9UlqmrX
	 7IL5sgrCblLqSQCz24OuOuJZY8dimLmpG6dWxHYl4GZ2qIpHm8HpLP2xqcZWGUHmEloeF
	 d1iyFg5izGPlOZNvmYFdXKWADe0sVlxC5h6Iq/NyW28NMvpxpcdkO+MTu0+KJz49+ULG2
	 eEhHWRTS1hC1eYvqVYxDhRqigVzV4hnCWekrUu3lWc9Up1XGOebbpClJ5EHbFEAOjt7Nu
	 EOIDRmuHKmJTKAqXJomSx7CH9YP9yRTRBYTMzalqEQIFGHyVsVoEr7InW1v6d50Nr/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rHREN12NdLu7y3M0B/zEedQOwnbaQd91CIexXxL9/Pc=;
	b=jBW4oWH/aGxl/eYUiLfNCQwjM5KNYRUmS3AeNb6ZXoD7CpLj6IGuOFye9TcHUNlOjB/0
	 gqdKydba0bsEI1JMXnlwcP9TdOgADVV1cuofbmrQTKKW9RIfL5Ioun98MtVBHjp5M8uyY
	 /gLOYeBCpU4Zozxpcfd2rBInkSAiAzgoppikjXyjdmemaYYu1wcjfyGXGL323znynHQO5
	 96P5ZN+Tx0NZSv/c4r6LfqZ4q2fVL7koJoYqGndjT5oTXcflQCtuBOwxdJQncEMp7vKYI
	 JBIqqsh3D/gmzJ0mcp7f0+N6bOF8GUqYd39BPbo8HLl21JS4AIQpLmMJkJgTSsdPFrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="XTNtlf/c";
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450AA606A68C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450AA606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XTNtlf/c
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86441c37a0bso873298a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841188; x=1797445988; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHREN12NdLu7y3M0B/zEedQOwnbaQd91CIexXxL9/Pc=;
        b=XTNtlf/cvdChMPV5anWctlUZQpVVi+KyUmxzHAkqf9zBe+pLCpCoisO5yyUlInoVPN
         XdtB4EfjjdLiXtiuCgafnYnq/23LrEsjgihbG38ZVaabps1mZxmqekD+n+eY4MPJANLk
         a/IRut7Z3KWvMpHJ8/py2fvcORsoYR3cvLWADvJAIrOARelphyKR0AT2lOvuvmkCQG/V
         Ms2AAtj0X+FzqZDogDqWb81PJTwkwIEZneXgy764Mzx94zdih7ktnl8ccpkhbxp5AAOf
         lfFKeJGBdmx2jSEWdUJGmI3HFBLJOD3rINZknnaHAZ8H92nwZorx7TKICTl6+sEdBmHm
         ea5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841188; x=1797445988;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHREN12NdLu7y3M0B/zEedQOwnbaQd91CIexXxL9/Pc=;
        b=Z+zVcFEGkGMYTaonathQXNk54ebiJXQ8I6ebGCNkpbRR4UWr1khYOmp+Mz+i90C6nl
         SwxJ21s1OJ8Pq08yIBSm2bYgH/EN0BY6pG6/x+F2jZpV4s0UlOib+uOAKvb6F/oJ2AwV
         OU41r1AZNK2ti/GIX/S42+b6Nr9MHSFclavkPoWHV//7+RsYZurRquFcT9VXdrREviqh
         9RcBVlQwCqsOCihtvRBAuhf8E6JMdH0z+lbLRfsdiS1CMZ0Z772JfgsV/xMvGNVh/UAr
         kZ5RuuEmp48MaUPRiRapd/DL2HHSySvOVbw1alFIUEz+ckqfHVJtus1nKQkPVB1mGqXt
         lpPw==
X-Forwarded-Encrypted: i=1; AL+hErEh4L4y7u5EnG/6L0I9pjUSNJJhqZU3+qYIXdxmCOQzYQBne7nNTZuIWkIf7uvyawZ/9yMrXD34WVRJRw0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KJnrpQ8YIA9fms+7+gJZq0IWi2d7j6aauzePr9qYSPN+rsT0d
	IF4zjcFSK+K4gXV9Q4p71LgltyvH50DQXRqE2FmuWHrJTCBgGPZXYonrgoujit3u0M3xSuYj8KY
	qwGG1RVMEtQ==
X-Received: from iobgz1.prod.google.com ([2002:a05:6602:6701:b0:9ea:224b:fb62])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1984:b0:4c4:d8a0:2773
 with SMTP id 5614622812f47-57f93de89d1mr3320765b6e.32.1796841187954; Wed, 09
 Dec 2026 10:33:07 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:26 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-8-bgardon@google.com>
Subject: [PATCH bpf-next v5 07/13] selftests/bpf: Add verifier negative tests
 for BPF OOM ops
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

Add verifier negative tests verifying BPF OOM safety boundaries:
- bpf_oom_kill_process() is rejected from SEC("syscall"),
- non-allowlisted sleepable kfuncs (bpf_copy_from_user_task_str()) and
  dual-mode sleepable kfuncs (bpf_dynptr_from_file()) are rejected from
  bpf_oom_ops handle_out_of_memory callbacks.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 .../selftests/bpf/prog_tests/test_oom_neg.c   | 12 ++++++++++
 .../bpf/progs/test_oom_fail_ops_dual_mode.c   | 23 ++++++++++++++++++
 .../bpf/progs/test_oom_fail_ops_sleepable.c   | 24 +++++++++++++++++++
 .../bpf/progs/test_oom_fail_syscall.c         | 15 ++++++++++++
 4 files changed, 74 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
new file mode 100644
index 000000000000..779c4dd0aa4d
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include "test_oom_fail_syscall.skel.h"
+#include "test_oom_fail_ops_sleepable.skel.h"
+#include "test_oom_fail_ops_dual_mode.skel.h"
+
+void test_oom_neg(void)
+{
+	RUN_TESTS(test_oom_fail_syscall);
+	RUN_TESTS(test_oom_fail_ops_sleepable);
+	RUN_TESTS(test_oom_fail_ops_dual_mode);
+}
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
2.56.1.987.g2ec0ab4260-goog

