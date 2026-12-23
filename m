Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060053;
	b=z7qwfk7nS1ljnhQgEIkIwGYxM2HTac2TGz/cJ+h7nY5gXwc4lwQ80gfEjGawtKbnlB9H
	 WhL1syzpIGZdlKJ9E9pCNsb3/K9ewZ2KPNp1HfNliYLIQsGzmvCi3q89G+v9sw97D/B+V
	 0mvvMxqN7dKuMcNzBdVBGMv0KFyKDyHUAUJNDHrNkswsbRz3Lkhe0Fyl78amOClxdtxZS
	 QhuXS2n/T57K4Bzb5UVWCgNFWF4rzMNyW2khSgh4GRQjtZAr12kWxH3VqP+Fx0xSidEtw
	 VjjPfyXivZ+2aM0KCZOp7smrYnoJVvOzx0KcJc1DkzCXPJRWSUlGSlbt1u2WDX6CExg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GOyLj/rlCj7e6yoFAHoBt94ZV/wAmNgswMuu/fsyiLI=;
	b=rg4sJswT5iTIYDbzK2St31TdXzgEr1qHJWlCWseqKwIlz4pYpltfDWM6WXGZi4uoIQgw
	 yBRUDzoBK0o8wfa4kiA0+RPVBsoOaNuuUMm6Zu5xz0TUQTwmEZK1yKV+Wp9UK3nqeilcH
	 SykCGNJwm89cM1bfNy2/SIIJbXP7pR75NalDZfB2ksryHYi/L+SFd37r1T9iqV5rChgX1
	 k9FgstGhiTYp9U9UOYlIZDg7hVakaFCDRaU4wMob+mvuv/zEsKvG/ns5edxG0uBbE0lt3
	 Qn/beo7MrNgzzHu79Y5SVwBUQWIYtt6twmW3YhLvNgU7sFs5LNt8FqGjz0nV7qkzvUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mO4psmX/";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4C6606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mO4psmX/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so14380725e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060050; x=1798664850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GOyLj/rlCj7e6yoFAHoBt94ZV/wAmNgswMuu/fsyiLI=;
        b=mO4psmX/g/gEUShDXTp/fvJbzncN7kM4JflRejtVzr/i8sam4eVaOzfYvUZg+gfUj1
         GNexv40IO+TeJhW+PxXCzMXBbeILb5Uc6MGX1NdMC44ledaVng00/F8zbf1APnKPoPrB
         gRX3qEh+cRT2xJyERqifJkyq9jGwa3L8aVgkAiVINgjGpOKqEL5FVkeqkVSzgb0rUsCx
         gdDGM6Vg3+0K3xT//eAT8k3TPCdyjVNr5h5cxHF/eM3WMoT410YVChkk2BWCBFjrjnXO
         lNpbZ6Xe4/zFjxjK1La+5pb5aigh0A7kjl+tKQfim8LW5wGDYyTOsUwbEP+n10HzTDIY
         Auow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060050; x=1798664850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GOyLj/rlCj7e6yoFAHoBt94ZV/wAmNgswMuu/fsyiLI=;
        b=VSSaRWOevqa6KBH1dvCnNZBiNQkxPpi5rxA/wOdLGsF9GH7+OgvkSnHl0VS+tThxMz
         Qu1tqmpTjK4dNFT0D+99dPOHPXtqsT37elTj6NPvM12uU9nfFdLXntmXt4rX64l0ct0p
         FQrEy729QDO0JsD3qRn2gbt//r/TZ1FEt3vWgYXb0SxypJIk+k9viHHvaAPX6+N3QPNl
         MCQg0T0SuFoZd2SwZe/4RZXtNCuF4Wziugao4N1X/JivWPWodpbKxBZO5oU61cG2+poj
         4iqIuin01ilOuhDAFvJ8AtIyjz2WkBwVzGMvkActAhL7r32+Bj60WQtpIPEbRkOOv29l
         meOg==
X-Forwarded-Encrypted: i=1; AL+hErHqlBwlRGduL9C2wXPaP/fHG1WKoeDtHX6HyZ/kB9qKMSKuW42LgQYdlLU5sWrWOtVn6v2wSVZcPztEWj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZyFw7wwnDCsm265cMhykFFzd3iz1UFi74zFl//yl9u1TbbsJq
	59edqTeWEmrMJzreR+HhJtUt0DZDNfGSXiUwLS1jFcxGRmwj0Wcd67gk
X-Gm-Gg: AZFdTZdF6MjJs+clM6wOOQulVJGDyW1fBt5FKHVPqySW7PsAUH6nRgDWrcjQBtB+MWl
	p1uFGYYndkW0lYUXIub4A54iF8qj7CvLBUgZUlUZ+/Y3XpNLnskq8qFfTYtFJs9wfh6Gn0F7f17
	rnQMJQlQMUQSVSPpGmE9UL5sMIfXxmvHhVeSyHE1h9WLhHE7Gej6jsfJatH+q4uvns/8ij4g28K
	OGXvjtZak5TtS2geo6Ekyfn60Wob3vqKwqiYoB6po2XGop55YVMaYfNoaEJTQpp5qvzYjEGPofX
	ZvnliZuPe4auHfgR1X+yhwnUtFLBmkeq839kjwG9KcnpL9jt9PpeHRMbN1BL+io29ueanPueYUg
	QicaOpZIfY2vbcqDSPQdhvnuUx5bYUuzbH11FD3fRi12TgUmfsATjb/ONUxDha4zKQsd/tRPTxe
	cFIEe/gxz1EYUOn1Zl262IIJc4AAtzvnHJz0sirN1IAAAYbs13UD50vXNMDyC2IN3yVsEThQ7lh
	2MD5QlKoTfGM3Nq74HnX+xpiqeu6zv2hfZnvFxczcQc3NyYbm+/0KJN8+CtWdgrxF2canTeOvbc
	YYvRq3lTlGJiDPfEjIzf7FpurNLez7Kcn+vnBWbrap9nXWcAiqFwshOeqbrcuYDvnOHc/+IUGIG
	5QbB0jYh06DJo/yh0zMymfLqfkorZ8OXXrNUIo+s7cx8fEmjsDsp8Ky11
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr132011595e9.6.1798060050504;
        Wed, 23 Dec 2026 13:07:30 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1579529f8f.5.2026.12.23.13.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:07:30 -0800 (PST)
From: Yehoshua P Wallach <yehoshuapw@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	jpoimboe@kernel.org,
	xukuohai@huaweicloud.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	naveen@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf v2 2/2] selftests/bpf: Test fexit together with fail_function
Date: Wed, 23 Dec 2026 23:06:52 +0200
Message-ID: <20261223210652.17483-3-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223210652.17483-1-yehoshuapw@gmail.com>
References: <20261223210652.17483-1-yehoshuapw@gmail.com>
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

fail_function is a kprobe with a post_handler, so it is an IPMODIFY
ftrace_ops even when it injects nothing. With a fexit program on the same
function the trampoline has to reach regs->ip itself
(BPF_TRAMP_F_ORIG_STACK). Test the two addresses it can find there,
neither of which has an ENDBR:

 - resume: nothing is injected, so the function continues right after its
   __fentry__ call;
 - redirect: an error is injected, so the call goes to just_return_func.

Without the previous patch, on an IBT kernel (IBT-capable CPU,
CONFIG_X86_KERNEL_IBT=y) each subtest takes a #CP: by default the kernel
BUGs, with ibt=warn the test passes but the kernel warns. Elsewhere it
still exercises the ORIG_STACK return sequence.

The injected value is not checked: it does not survive the trampoline,
before or after the previous patch, which is a separate issue. What the
caller gets instead is arbitrary, so use a system call, whose return
value only goes back to user space. The error is injected through
fail-nth, which affects only the calling task. Any fault type can consume
it, so it is written right before the system call, through a descriptor
opened in advance, and reset right after. The injection logs a
FAULT_INJECTION stack dump, which is expected.

Arming fail_function fails with EAGAIN while something else holds the
trampoline lock, so retry that a limited number of times.

The test is serial because fail_function is global and other tests attach
to nanosleep. It is limited to x86, the only architecture it was run on.
Going by the code, the redirect subtest would not pass on arm64,
loongarch, riscv or s390.

Signed-off-by: Yehoshua P Wallach <yehoshuapw@gmail.com>
---
 .../bpf/prog_tests/fexit_fail_function.c      | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c

diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
new file mode 100644
index 000000000000..7db8c298a9c0
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
@@ -0,0 +1,86 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <sys/syscall.h>
+#include <test_progs.h>
+#include "fexit_sleep.lskel.h"
+
+#define FAIL_FUNC_INJECT "/sys/kernel/debug/fail_function/inject"
+
+static int arm_fail_function(void)
+{
+	int fd, i, ret;
+
+	fd = open(FAIL_FUNC_INJECT, O_WRONLY);
+	if (!ASSERT_OK_FD(fd, "open inject"))
+		return -1;
+	/* EAGAIN: the trampoline lock is busy */
+	for (i = 0; i < 100; i++) {
+		ret = write(fd, SYS_NANOSLEEP_KPROBE_NAME,
+			    strlen(SYS_NANOSLEEP_KPROBE_NAME));
+		if (ret >= 0 || errno != EAGAIN)
+			break;
+	}
+	ASSERT_GT(ret, 0, "arm fail_function");
+	close(fd);
+	return ret > 0 ? 0 : -1;
+}
+
+/*
+ * fail_function is IPMODIFY even when it injects nothing. With fexit on the
+ * same function the trampoline has to reach regs->ip itself, which has no
+ * ENDBR. An injection makes the return value garbage, so use a syscall.
+ */
+static void test_fail_function(bool inject)
+{
+	struct fexit_sleep_lskel *skel;
+	int fd, err;
+
+	fd = open("/proc/thread-self/fail-nth", O_WRONLY);
+	if (!ASSERT_OK_FD(fd, "open fail-nth"))
+		return;
+	skel = fexit_sleep_lskel__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto out;
+	skel->bss->pid = getpid();
+
+	if (!ASSERT_OK(fexit_sleep_lskel__attach(skel), "attach"))
+		goto out;
+	if (arm_fail_function())
+		goto out;
+
+	/* Any fault type can consume fail-nth: no other syscalls while armed */
+	errno = 0;
+	if (!inject || write(fd, "1", 1) == 1)
+		syscall(__NR_nanosleep, NULL, NULL);
+	err = errno;
+	ASSERT_EQ(write(fd, "0", 1), 1, "reset fail-nth");
+
+	/* EFAULT, unless the call is redirected */
+	if (inject)
+		ASSERT_NEQ(err, EFAULT, "redirected");
+	else
+		ASSERT_EQ(err, EFAULT, "resumed");
+	ASSERT_EQ(skel->bss->fexit_cnt, 1, "fexit_cnt");
+
+	write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
+out:
+	fexit_sleep_lskel__destroy(skel);
+	close(fd);
+}
+
+void serial_test_fexit_fail_function(void)
+{
+#ifndef __x86_64__
+	test__skip();
+	return;
+#endif
+	if (access(FAIL_FUNC_INJECT, W_OK)) {
+		printf("%s:SKIP:cannot write %s\n", __func__, FAIL_FUNC_INJECT);
+		test__skip();
+		return;
+	}
+
+	if (test__start_subtest("resume"))
+		test_fail_function(false);
+	if (test__start_subtest("redirect"))
+		test_fail_function(true);
+}
-- 
2.53.0

