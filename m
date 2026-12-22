Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960680;
	b=4fFqIViu7+x00tRr20+qEmp7yYp15BBu1oBUvlXAJyo3+8Ek0GxZ2ub8GoKFskdG5Dhv
	 ZgHh5r6g1BxI2JE9Cwi9mkhLCFllAdfnu88A93rArVNIUqSkklDxpekauyXwzsSLWkjsM
	 F36P/bd1fY4SMF0RiimxfKAWTpK+iezCREMNA1nJiTS+k5UtHeUPKdhoKm+XQOuCakwTF
	 WSANK1Waj2PsQ6SgqfOkkdoky5mUwoZj5yCYFWsypsB3jzGxmoJk6hAZ1y3H92v8ZZIjw
	 ykWgv3zhk9X4d8U7q9xjWLtaYWV609CjkGnsN4p/Oxm8r/tRVWEFunZ5POjj/OR0Imw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
	b=HSKh0CoLz/qqzv4MYtALZK/OXM10EZsXTCk61sQPUDwbrZvPdONXkj1+fEvxkHhHhnKS
	 jPpxhCfYsH7+kkOmrrB728mfUlsoCAfStXnm2aJHW74uuCKOpg6VIoAs6fSuTqDYWmJ98
	 VhZmZCB2qKTvFVOGE2tvniO8I4OsRHedxYb4Ls2GvnbHtKliCJEuRaowlBN9bacIJcPP1
	 RzuOK4Z2oslMgAxjJelLKHentD0bWkOcFCSx2c/3SO1rYQ25qhQXxDFOEK6leXyKfDEAk
	 d7NI+yHYdDQ3AT7f8tTXBXW8hpktEf+4QSaDNexe+5MRvQ8T5mHRIVcqqzG7rVvDecA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAYJ8Cpd;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD66606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD66606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAYJ8Cpd
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso717737f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960679; x=1798565479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
        b=UAYJ8CpdRU1Vs5lyOvzO+R/gniD39STf6T9uP2+xKi3pArRVeLhTRCNONu2XQ+59Gr
         BW2T0yCvKE5Cw/6TCgILKDWe0sEX31KQ61Q1GtVL16i+ATv3BvxDMat3sSTWZnh2BiBY
         gehn4PXzlzWc4A0ODbP2YQX7Li9w+t7ia3m+s6yIxL64oaC0wC0u5BaXkmTQXaAXZzOm
         iFgsLwZjVR3dZ0eQ/FCexIu/RWGZz3q7AQET5ZKdoJo6a86FgwmFUCnJiq3WRLCvfLOP
         ZNu74jpfsHJGhHLvbOPm/bRdk39rs286bCmsmxC4uihKiOh6YVMKI4jtQcj4fBInrh6K
         DXbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960679; x=1798565479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
        b=xMtaFv96NCosQ/adTy12C0MUIvFZOIpwn13hiWPhMvjUgo6mibbMD0KP+Om+EwFm+f
         Ad8J7gJIEY9KosFcqQcDraaWE94T+KuKpxYBXGnAtbxs8ohRPQcMAAKsG9yY4wLjRbnQ
         BdhKo3ov3kVM+glZbXwMACW4zERz7Si6r53XqM8wc2FMtwtAmG5NtIKsvj8OzPDiJcty
         AL4JNqWpNlYtN0A4VUhYrqETk8wLMMi0L7yCaSxOH5CGkcQsii3lb0mECIV/id39U4ck
         DGWDpPYuf7u8lRPEfUt2iLDtYLwaJRhyZhildFE4vOnZ8zP6HDs5iqGg2MRDQ9XFaYyo
         WU2A==
X-Forwarded-Encrypted: i=1; AL+hErGHLZu5pjip1HzR+U33woMDsV/1GcYEXHc8x13Uc47Aq7N4vm3x0ix/GnCwmbRSz/4x9Ov6aQ4d0QJX09c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB+m613RqlHs8/Jr7EdPk/upx2PdQH8AKnhOZKYYCEKSiDkM8J
	fENBScEIICu/NJFl9qZcVVu7usqnTGY285mefk2BpjPiuHirFC4QAk6t
X-Gm-Gg: AZFdTZf5oYzGeANjF874SRiJS6fMoBPoOOpQrOLvVrylCZ9aD93+tpb4EDW4HyY6ojY
	uRQJsDxqw0OLmpysTYgzkNAK2XDNQlyDef1avWNhjQ0e4shmAveAohbRHTVRHL5Mpk3wg0++j/9
	LiVX+rQ3BIo2dE5ysD9Xq8k7kbnVHFjX8abwt4vjeLZggMcHe65iJOk8oIQi7uhs1PQHm3QDc2f
	ZS2hpwipquiD9E5jv667etsAi1JmyD1VIR7C+Z/LZWNjXJhtTLIhL0JF4S/6ubNkf57FqE80szE
	pAFWCD2VS1ZXSNbe0Ho0M7e4wi2hoyK3UY+dK1bBMkDbWnEuJv1dE4K0ICW/VODjRL4SEu3Aex4
	FGAbXwornBBMKT5caX7w0XNaCsu+M5Bo57uXpeOq9DNWizodwOAOkFRfBi1KfVHtSfdrireFsOF
	tigytot39Ei/+HHEAcId8QYq5K+g413ct8GypaTNkmvoEgspf9x3ixsfOXYKhQ/CqrnxTO5fCEs
	gWjEd72+gFvRrdnv/Bv/kMER00ubFE/Tv/MnKRyWN+9KL8dlStiUDOFqkwDQfAceVFXY7Wd1fzY
	cRzedtlujU4N9QKs/YMK2hPCnG+xe+DizRRyQHRe7VMlwCJ0TQSuu2qL/dckvLBl/ff+sVlS4yR
	nZsUHjAnCeprSC071ke67Hz/YI+rhRzmiTnCrorV8S2pIpiB2tYP3Vk56nw==
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr52940205e9.16.1797960678720;
        Tue, 22 Dec 2026 09:31:18 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18050585f8f.27.2026.12.22.09.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:31:18 -0800 (PST)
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
Subject: [PATCH bpf 2/2] selftests/bpf: Test fexit together with fail_function
Date: Tue, 22 Dec 2026 19:30:18 +0200
Message-ID: <20261222173018.679096-3-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222173018.679096-1-yehoshuapw@gmail.com>
References: <20261222173018.679096-1-yehoshuapw@gmail.com>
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
fail-nth, which affects only the calling task. The test is serial because
fail_function is global and other tests attach to nanosleep. It is
limited to x86, the only architecture it was run on.

Signed-off-by: Yehoshua P Wallach <yehoshuapw@gmail.com>
---
 .../bpf/prog_tests/fexit_fail_function.c      | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c

diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
new file mode 100644
index 000000000000..84601cf4b51a
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
@@ -0,0 +1,59 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <sys/syscall.h>
+#include <test_progs.h>
+#include "fexit_sleep.lskel.h"
+
+#define FAIL_FUNC_INJECT "/sys/kernel/debug/fail_function/inject"
+
+/*
+ * fail_function is IPMODIFY even when it injects nothing. With fexit on the
+ * same function the trampoline has to reach regs->ip itself, which has no
+ * ENDBR. An injection makes the return value garbage, so use a syscall.
+ */
+static void test_fail_function(bool inject)
+{
+	struct fexit_sleep_lskel *skel;
+
+	skel = fexit_sleep_lskel__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	skel->bss->pid = getpid();
+
+	if (!ASSERT_OK(fexit_sleep_lskel__attach(skel), "attach"))
+		goto out;
+	if (write_sysctl(FAIL_FUNC_INJECT, SYS_NANOSLEEP_KPROBE_NAME))
+		goto out;
+	if (inject && write_sysctl("/proc/thread-self/fail-nth", "1"))
+		goto disarm;
+
+	/* EFAULT, unless the call is redirected */
+	errno = 0;
+	syscall(__NR_nanosleep, NULL, NULL);
+	if (inject)
+		ASSERT_NEQ(errno, EFAULT, "redirected");
+	else
+		ASSERT_EQ(errno, EFAULT, "resumed");
+	ASSERT_EQ(skel->bss->fexit_cnt, 1, "fexit_cnt");
+
+disarm:
+	write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
+out:
+	fexit_sleep_lskel__destroy(skel);
+}
+
+void serial_test_fexit_fail_function(void)
+{
+#ifndef __x86_64__
+	test__skip();
+	return;
+#endif
+	if (access(FAIL_FUNC_INJECT, W_OK)) {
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

