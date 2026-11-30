Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069669;
	b=EXOh14XhwsL+Wb9gNo+rAB/RH2zPjcZVbGudPyoq/BXHBvFPhbXFcbuho252laT/ig8m
	 5POWGRSw+BcIbP6taxE1QAMIk4S6EzfuQihmydHFfar80Ka0ftO4/5s6nNirINyf26qjL
	 3DJZdIAbTNsj7N6ZIAdMVUbEycqSidrdJH+MVlP6ASSEEC/pIhvM1eho5t2vd42hWDJCh
	 4eL9SSoE2Ddr5ypgSn5Op7rSgsnfkf6dJdkVFYZVOFoxI9vZyAB3Pa5f9erSAWcpuYx5p
	 4kn0UC0KqE1NqkLk4fnAADMzPdg6nbHfmYOPX6vru5cPwkEOEwb8W70vdyXaGog5cCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=daRFrpcIrlH42tetS90Eak1tlN3MgASpqpr5j9a3ui4=;
	b=XizpyXnrnRvJw/DMU88y9M5xgR8n/SkPSZBZ96LEYttkZsTfYHa5VKkPy3YFftb4a5n7
	 zoGlg/Koxwu8I2NcjTahYxmUeCmTiLeJ+2ff4AM7/96ri5kJw/lRCjKXP5mX0D5lhjJgh
	 YqEpaaTTVu0B/QHvd2hd0UkyytsFG19HY9DliTIMt2Hy+Ku41rR0o1B/Upe8x9A2kTAwX
	 HWhM1bfaqKxhixmmKyFOpnF0yNIGEduE8xB+ZLsHLC4A+bRsztF8NvIMSS5bt1eN1/m+K
	 eRlUuR8yaNVGbECNMxm533aZqC0TJ9BPsKdM+XJuRW+lZlirwUt/Koz7XnQme5P9xpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0i2fnhz;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C49606A684
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C49606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0i2fnhz
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so89727085e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069667; x=1796674467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=daRFrpcIrlH42tetS90Eak1tlN3MgASpqpr5j9a3ui4=;
        b=c0i2fnhzaIb8iT/VYr9y4sB3M4SqtjrPucVYJStAiiHSToBIa+oGJDt0hxiRQSM/uS
         8zMjCnHsLOezSfB+3bhaSCNrRAVFE2UENxbq2O5gemBBWaySWmXiLqe2qZ1qqZsLU81v
         PZ5wGVArTLREJ9ulTqE0JhqzGJ4Tdf2MEkR/Blrlcyev7fOlXLZCECke9YWFesc7i1w3
         tLVAq5hAQ4PdNutni6f86bXpXuiJBzFnO1+LdLKnqikgxMxN3dZA2VZlZA0reP2guggt
         SmKlFzmYMnf04qRu5l7pv7vG3JirK7Z5vFYHqIpB/3J6yBVusuJIOKKvwV4HmQPtDlTh
         0xlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069667; x=1796674467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=daRFrpcIrlH42tetS90Eak1tlN3MgASpqpr5j9a3ui4=;
        b=nzRVhdauku0UQTFcNqJgT3LucI8s6Ye2XpIk+E8O/G8fAfUnEb9cArbZroRW/vhkUE
         3Ua5EELg/VU+XWoEi7u/DvfwBlz2PBucQaG5matWRXNZluVPXF8qwckej3qOc8VEQbMY
         VJ9HT+GlCn/mxwXKnkDiFIBhr7PHpxXTrR+Q3IoTW/6n9KV1+Net7RDq+dGrs+rXEpP6
         0Yj49uPT7Jjxy9ZPFSbsJ63Png4VIysP5+Ir+YDULkFtD3OXZaRgHH9WE2X16BFdVR2m
         l2yS5lqc7RxuFc/BpaS8FRcUwzV11fmGMEDZTz43+30OIHeB5jyUTCJAhNyMqWQaN5jZ
         v5Qg==
X-Forwarded-Encrypted: i=1; AL+hErGCjIo1GbMp/FF+asF9vi3WTSyJxTpGFIH+LR7lMUxE4BN8K+G74PJ8HjzGlQkiTpXbGw44P1hObkcgMp4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CwAUURFh4qTAVM73f0Ac4QQkeAVp+2zf9dlP8AvhS7agF/KcV
	+qdEFdw0zVnJATWazmtTL+RwgNyoRCWUm+Naj0VtAna0SU4To6cnl/OS
X-Gm-Gg: AZFdTZcQtqpSdZpcOqGRNrP6aLaJxVjSjew4AUq9ZkKp8r2H3uCWu6oW1FkfORCFYeW
	FTOWW/Vh7V/YcY8GG1jGnsE7d5OaUez592t7aifORNqCn1IfeVH+yJayzH1QUC/jUNxX7Uag0QD
	pHrCDMkj3Ijd+wLjB4gJcybQIzpQx6Rz3eT8jX9TkqfBQ0UcxvX6yVLTycVOfSyDczd3x+c2wOL
	p4nL2VvT8W3GLQGiNF9mPXc1MdHhgYvVbqKuvELKhN8Rd45rIYnSu7PUoQfYQgSG/06vcGARlH2
	S+57zzE2Hl3Ugr2Tw5eJxx0yL/QfODnQ20H4JAF+qB3UpEcS2HVFEZ2YgJx1kHipmEZfeWRjinq
	H3fSwEQtSanv57j1sHVYxfo6M/TKjkuBZMQFPuMHwOgnvQ1R6t7SoaSiGUWT4jX8nw/2zDIMyjf
	PK/yPElVyjwpIO5i+BHcZCeGUzKXCrMrDA9iU2xM1c3gClulJQTT4zaPUFvC5j1N1QpOY8lqQRc
	7UNtlGyCHIOucDpP3ZzhnWfmvDrzxxnaP0N9yJjeTdlGP4yZelnWVOhu1ZMmvdtHwCv9bRu09FF
	uaGEZy6ybn1tUqvNo72oH13MNUfqlHRaqZh3QccaoKEW2RiWIbXOv1AcBYhJ08qMoyNEyfjtfdg
	e
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr674506945e9.24.1796069667061;
        Mon, 30 Nov 2026 12:14:27 -0800 (PST)
Received: from mtardy-friendly-lvh-runner.europe-west1-c.c.cilium-dev.internal ([2600:1900:4010:1a8::])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm56580425e9.7.2026.11.30.12.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:14:26 -0800 (PST)
From: Mahe Tardy <mahe.tardy@gmail.com>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	linux-kernel@vger.kernel.org,
	John Fastabend <john.fastabend@gmail.com>,
	Mahe Tardy <mahe.tardy@gmail.com>
Subject: [PATCH bpf-next v2 3/3] selftests/bpf: test task storage memory accounting
Date: Mon, 30 Nov 2026 20:14:04 +0000
Message-ID: <20261130201404.80321-4-mahe.tardy@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130201404.80321-1-mahe.tardy@gmail.com>
References: <20261130201404.80321-1-mahe.tardy@gmail.com>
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

This tests that the memory increase as we add elements to a
task_storage. Copy the map_memlock() helper from arena_mem_usage.c.

Signed-off-by: Mahe Tardy <mahe.tardy@gmail.com>
---
 .../bpf/prog_tests/task_local_storage.c       | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/task_local_storage.c b/tools/testing/selftests/bpf/prog_tests/task_local_storage.c
index 5b2b56cc3a4f..1415782ad72f 100644
--- a/tools/testing/selftests/bpf/prog_tests/task_local_storage.c
+++ b/tools/testing/selftests/bpf/prog_tests/task_local_storage.c
@@ -495,6 +495,65 @@ static void test_uptr_map_failure(const char *map_name, int expected_errno)
 	uptr_map_failure__destroy(skel);
 }

+static long map_memlock(int map_fd)
+{
+	char path[64], line[128];
+	long memlock = -1;
+	FILE *f;
+
+	snprintf(path, sizeof(path), "/proc/self/fdinfo/%d", map_fd);
+	f = fopen(path, "r");
+	if (!ASSERT_OK_PTR(f, "open_fdinfo"))
+		return -1;
+	while (fgets(line, sizeof(line), f)) {
+		if (sscanf(line, "memlock:\t%ld", &memlock) == 1)
+			break;
+	}
+	fclose(f);
+	ASSERT_NEQ(memlock, -1, "parse_memlock");
+	return memlock;
+}
+
+static void test_memory_usage(void)
+{
+	struct task_local_storage_exit_creds *skel;
+	struct bpf_program *prog;
+	int map_fd, task_fd = -1;
+	long baseline;
+	u64 value = 12;
+
+	skel = task_local_storage_exit_creds__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	/* Just load the map */
+	bpf_object__for_each_program(prog, skel->obj) {
+		if (!ASSERT_OK(bpf_program__set_autoload(prog, false), "disable_autoload"))
+			goto out;
+	}
+
+	if (!ASSERT_OK(task_local_storage_exit_creds__load(skel), "skel_load"))
+		goto out;
+
+	map_fd = bpf_map__fd(skel->maps.task_storage);
+	baseline = map_memlock(map_fd);
+	if (!ASSERT_GE(baseline, 0, "baseline_greater_zero"))
+		goto out;
+
+	task_fd = sys_pidfd_open(getpid(), 0);
+	if (!ASSERT_OK_FD(task_fd, "task_fd"))
+		goto out;
+
+	if (!ASSERT_OK(bpf_map_update_elem(map_fd, &task_fd, &value, BPF_NOEXIST), "update_map"))
+		goto out;
+
+	ASSERT_GT(map_memlock(map_fd), baseline, "memory_increase");
+out:
+	if (task_fd >= 0)
+		close(task_fd);
+	task_local_storage_exit_creds__destroy(skel);
+}
+
 void test_task_local_storage(void)
 {
 	if (test__start_subtest("sys_enter_exit"))
@@ -521,5 +580,7 @@ void test_task_local_storage(void)
 		test_uptr_map_failure("empty_uptr_map", EINVAL);
 	if (test__start_subtest("uptr_map_failure_kstruct"))
 		test_uptr_map_failure("kstruct_uptr_map", EINVAL);
+	if (test__start_subtest("memory_usage"))
+		test_memory_usage();
 	RUN_TESTS(uptr_failure);
 }
--
2.43.0

