Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371932;
	b=t3PM7f/hdNKEOkBD/tLoHWfuWv09esQbMxHw4f9QrUWOESJeU0Gfx4HpCxQ77VrZ7jMj
	 m/sCLK7k0YdXqNhLTPsBwF0vg9J17YFYIDV4iLbDcarxfJLa6GsvXirRJbTJkvYQ3HI78
	 2k4ppJanE6XQ1jpuoch/e2E/ftFoPX5yj3CuHCVXnkZ2VZA4qERe2iskIB7AXj16s24cm
	 Hj8aPjyovi9lTD9FZIr/0bMpyogP4Egfe6bDl+h+DtYxl8eyDVsVScz24IuekQmLY0//H
	 9I6UAQbE6ECJ4cSh6o2Af5uBWKkbKLO0OEP+h3l70DVLc/d8PWIKFmfMp50de6NPqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3lYdg+7ps4o9D67zxKMLE8AnXylqnTHN0FXnPM2R+gQ=;
	b=WNyv76k1fp5qURXUra1dhVqQYoA/N9h8FJK8Vdhupi8wBwRfhJxS7xbS/abryLk4ZjKF
	 r5A6CzGcFFUM/IMphSjgpTCThUVg0Gn+F06Tv+P8a4cuYmUow8tMT3mEEiQ0QbhT2awJe
	 hiu3w+6bgqCMPaWFDzzar3E0CvD5kukDNfOfyxUC36byx2wB9YSS4lKi+ye7jqKx1CTvu
	 47lx6x0AuWkrh6BU2Yv3HBVx/9TxGVBvO8EsaZA+ehhd5N/P6/pAdT1DxRaMNkO4X0M1b
	 hm433Ga7fYprM0nPt2MNAdPtl37bN+jR1ZLAjPzJKtKKBrVfOoH20xMVv7vD1UtM3tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wKdKg1kV;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C549606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C549606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wKdKg1kV
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b471f641e1so15102491fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797371929; x=1797976729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lYdg+7ps4o9D67zxKMLE8AnXylqnTHN0FXnPM2R+gQ=;
        b=wKdKg1kVuCSsd4/aP/2lhug9KjQKWSBk0pFepPJ4DOfQZIJLvulYiMeEBUX6fLBMTo
         m3TiJuAQWIS9x8d6XsrhP8zHDt75XpdDwaBSnGnF+MFbAc3Ze0P7m6nTmEGpu5eCuift
         2/WD5G96Nv+R2cu3/xCwfbY62ZJtu4kVfYfPrlsLzzLSytklteg797Df93PYiuAHJv80
         +HsscJVJpiGc7Zkk+uzsp0mxDWBtVpfUs1m7io9duRvJpDPM9MZ2LcCzzJbfbrQVgVrt
         3Tprgu+rb8MjgO+XKbzDIZyma+lCN5IEtd2jZg4b5dtvzTOtnN7rKlxpl4LxZZc/Ntji
         iJjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371929; x=1797976729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3lYdg+7ps4o9D67zxKMLE8AnXylqnTHN0FXnPM2R+gQ=;
        b=NW0z0OuV+n9RJkaoZ/iB1qbzMyiOSFxFj7+AktMsrZMIXwsPfZ9hfGffN0ZSq6Bp0v
         GQKghKLwL6rsoPiDsMAc9aae/XbflRz+X4Spo2IkTNDqu3B5s2kFqu7CPuRBEuI3IqQe
         BYrY5GbJfqjcL2Zj/2JdEvuR+6FKZS4aRuGwv/MAscNGmW6jCi2IUW3rChEjqxcBn48I
         etVOPUoVVwuj235y0wp2isIZgR9ipqZBo5Jr0Mhp1GlVlJvGGQR7bPPUa5LREoRmej0k
         SJbXK/5ubVQggr4+q3jK96sfJpUIn/xo6+Qa3sCwuxIlWCFTdP4l1B/Opq8+6CeY7UG7
         Xvzg==
X-Forwarded-Encrypted: i=1; AL+hErHZcQvGih+rqhQpc3d96/NSdi/w9yYTMAzmN4kBsISMGbI/7NnC8qIIuag44CFBTpSsJAOsh4zJL18+9jI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM8jXfg407I3ub62zxZo1++7Cah75Z5csrXzJORxyCLPV0vwXM
	xi2yK+ZtysUdMggRThDYdctHaqMDORcb7+xgc85EfCp+95JssosAG1Xw
X-Gm-Gg: AZFdTZcVIQ0EthPNW7KmMCj8rJSAh2dVQRO/UhYSEa0feZlyRYEd8YM9QYKsFF/kKaX
	oJNxWQBYTxFu1mL1eXlLumBQXYn0lRzogFKTJ6MlxWEZ9T7Is9js3+8ISewLW2BEn1MpTp1pLrs
	fd3h3p1VMIfi/8nQnkT2Rci6Mgc/bME/LI6y6WyATCYoffZUC3wH5RMTjnjV6UJLC9KZXM8fe+Y
	Sr8TvpHUonnNifvmHAa1XJUD9SWxZ3LQfMWcsSlML6X/eDeEUqM4q2hiS9MVwU64sT5PLiUzgB7
	uMvUv8zFuuDyJe/W1DM4EjPCzt41y4+Oy7i/pl5b8tkLAU0MJFXJSLJrVQs3lljiVsskprmo/co
	uUNO3AMtMOVMOZpZwjS2KPmL4f3JgICc+rCxQm+bMnSuNISl/KqozfAkZnF5IMw3dO/6eC3p+VZ
	NdbcG29eTRCrD1o+NQz9zCm07KEnK+hJ8GaBxKlSx3ESNFMTa+m7vVSTgWiYzBIjA8YyEK7NxcF
	mUoDmVycqddCL7yvhYdp+X5dsbAxtuX1ZI9rOmujfYclMFXCCZIHG3idZKjSUeTlD3r/x4iyVg/
	Y7pfneSXu75EpQWW5y5DKGCSd1gyOuaBqbX1Cb1fsalIS4huggcP4bemxa0kj7LUknTfMYw5iSs
	mQ1tG+T7+DwGmqtfS0gYyPw==
X-Received: by 2002:a05:651c:1143:b0:3ab:f9b:974 with SMTP id 38308e7fff4ca-3ba0b0d779cmr205381fa.29.1797371929374;
        Tue, 15 Dec 2026 13:58:49 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e4c7sm1245611fa.36.2026.12.15.13.58.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 13:58:49 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>
Subject: [PATCH bpf-next 3/3] selftests/bpf: Add uprobe_multi pid filter tests for fork and leader exit
Date: Tue, 15 Dec 2026 22:58:35 +0100
Message-ID: <20261215215837.43356-4-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215215837.43356-1-od.bjerke@gmail.com>
References: <20261215215837.43356-1-od.bjerke@gmail.com>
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

Add two subtests. Each forks a target and attaches a uprobe_multi link
filtered on its pid:

  - filter_fork_remove: the target forks after the attach. Its child
    must remove the breakpoint at its first hit, and the target must
    keep it. Both compare the probed function's first bytes with a
    copy taken before the attach.

  - filter_leader_exit: the target's thread group leader exits before
    the attach, and another thread hits the probe. The program must
    run.

Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
 .../bpf/prog_tests/uprobe_multi_test.c        | 145 ++++++++++++++++++
 1 file changed, 145 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
index 7fbcfddc3cc3..2a93cd8b7fc0 100644
--- a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
@@ -1212,6 +1212,147 @@ static void test_pid_filter_process(bool clone_vm)
 	uprobe_multi_pid_filter__destroy(skel);
 }
 
+static bool func_1_armed(const char *insn, size_t len)
+{
+	return memcmp((void *)uprobe_multi_func_1, insn, len);
+}
+
+/*
+ * The target forks after the attach: the child inherits the breakpoint, and
+ * has it removed at its first hit. The target keeps it.
+ */
+static int pid_filter_fork(int go, int ready)
+{
+	char insn[4];
+	char c = 1;
+	int status;
+	pid_t pid;
+
+	memcpy(insn, (void *)uprobe_multi_func_1, sizeof(insn));
+	if (write(ready, &c, 1) != 1 || read(go, &c, 1) != 1)
+		return 1;
+	uprobe_multi_func_1();
+
+	pid = fork();
+	if (pid < 0)
+		return 2;
+	if (pid == 0) {
+		uprobe_multi_func_1();
+		_exit(func_1_armed(insn, sizeof(insn)) ? 3 : 0);
+	}
+	if (waitpid(pid, &status, 0) != pid)
+		return 4;
+	if (status)
+		return WIFEXITED(status) ? WEXITSTATUS(status) : 5;
+	return func_1_armed(insn, sizeof(insn)) ? 0 : 6;
+}
+
+static int leader_exit_fds[2];
+
+static void *pid_filter_leader_exit_thread(void *arg)
+{
+	int go = leader_exit_fds[0], ready = leader_exit_fds[1];
+	char path[64], buf[512];
+	char *state = NULL;
+	char c = 1;
+	FILE *f;
+	int i;
+
+	snprintf(path, sizeof(path), "/proc/self/task/%d/stat", getpid());
+	for (i = 0; i < 5000; i++) {
+		f = fopen(path, "r");
+		if (!f)
+			_exit(1);
+		state = fgets(buf, sizeof(buf), f) ? strrchr(buf, ')') : NULL;
+		fclose(f);
+		if (state && state[1] == ' ' && state[2] == 'Z')
+			break;
+		usleep(1000);
+	}
+	if (i == 5000)
+		_exit(2);
+	if (write(ready, &c, 1) != 1 || read(go, &c, 1) != 1)
+		_exit(3);
+	uprobe_multi_func_1();
+	_exit(0);
+}
+
+/*
+ * The target's thread group leader exits before the attach, while another
+ * thread carries on.
+ */
+static int pid_filter_leader_exit(int go, int ready)
+{
+	pthread_t thread;
+
+	leader_exit_fds[0] = go;
+	leader_exit_fds[1] = ready;
+	if (pthread_create(&thread, NULL, pid_filter_leader_exit_thread, NULL))
+		return 1;
+	pthread_exit(NULL);
+}
+
+/*
+ * Runs fn in a child, and attaches to it, filtered on its pid, once it
+ * writes to ready. fn reads from go once attached, then hits
+ * uprobe_multi_func_1 once in the child, and returns 0.
+ */
+static void run_pid_filter_child(int (*fn)(int go, int ready))
+{
+	int go[2] = { -1, -1 }, ready[2] = { -1, -1 };
+	struct uprobe_multi_pid_filter *skel;
+	struct bpf_link *link = NULL;
+	int status;
+	char c = 1;
+	pid_t pid;
+
+	skel = uprobe_multi_pid_filter__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "uprobe_multi_pid_filter__open_and_load"))
+		return;
+	if (!ASSERT_OK(pipe(go), "pipe") || !ASSERT_OK(pipe(ready), "pipe"))
+		goto cleanup;
+
+	pid = fork();
+	if (!ASSERT_GE(pid, 0, "fork"))
+		goto cleanup;
+	if (pid == 0) {
+		close(go[1]);
+		close(ready[0]);
+		_exit(fn(go[0], ready[1]));
+	}
+	close(ready[1]);
+	ready[1] = -1;
+
+	if (ASSERT_EQ(read(ready[0], &c, 1), 1, "ready")) {
+		skel->bss->pids[0] = pid;
+		link = bpf_program__attach_uprobe_multi(skel->progs.uprobe_multi_0, pid,
+							"/proc/self/exe", "uprobe_multi_func_1",
+							NULL);
+		if (ASSERT_OK_PTR(link, "bpf_program__attach_uprobe_multi"))
+			ASSERT_EQ(write(go[1], &c, 1), 1, "go");
+	}
+	close(go[1]);
+	go[1] = -1;
+
+	if (ASSERT_EQ(waitpid(pid, &status, 0), pid, "waitpid") && link) {
+		ASSERT_EQ(status, 0, "child_status");
+		ASSERT_EQ(skel->bss->test[0][0], 1, "pid");
+		ASSERT_EQ(skel->bss->test[0][1], 0, "unknown");
+	}
+
+cleanup:
+	bpf_link__destroy(link);
+	if (go[0] >= 0)
+		close(go[0]);
+	if (go[1] >= 0)
+		close(go[1]);
+	if (ready[0] >= 0)
+		close(ready[0]);
+	if (ready[1] >= 0)
+		close(ready[1]);
+	uprobe_multi_pid_filter__destroy(skel);
+}
+
 static void test_session_skel_api(void)
 {
 	struct uprobe_multi_session *skel = NULL;
@@ -1460,6 +1601,10 @@ void test_uprobe_multi_test(void)
 		test_pid_filter_process(false);
 	if (test__start_subtest("filter_clone_vm"))
 		test_pid_filter_process(true);
+	if (test__start_subtest("filter_fork_remove"))
+		run_pid_filter_child(pid_filter_fork);
+	if (test__start_subtest("filter_leader_exit"))
+		run_pid_filter_child(pid_filter_leader_exit);
 	if (test__start_subtest("session"))
 		test_session_skel_api();
 	if (test__start_subtest("session_single"))
-- 
2.50.1 (Apple Git-155)

