Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623025;
	b=i3dZRy2UiyvCCUCa0VUlq4Vac9cxu8JnIh+VhQuZjN8ZhJ7mhpkyX5b5CIb512Y0YoI8
	 7yZZc4ynX1x14Pl75vCCQym+dNYIjJElqqBAVzhSd3BvVHleU5hZ7lRf48T9K3dzhxx9h
	 RaVTxIE1E6JELDPSKdc/nR9ExVnRaHGm7WTubyg2CKhoeAxH3nrHt3QvHT3ANqr1YJO6j
	 zy8eRPm+dfI5FtIhcAh8OJSv/mjCep0+V4NyCUkbQDrsrpVhiNlIkKVLF6v7hiMeTgXVg
	 oo3HtG21ufjy5Wkn3p0//Lu/c/4L43XprURUpGAtIVYnWvP8Q7ZNrjtfVx0omQSiSVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZBrT2xkhu0oA1foKInhD/mcvOCrNvP5z11gCqtJqUlU=;
	b=obkje/95mY31eu1E1OMS58bpv4qjgyOcxdlxlwXL36q2XhK+8gxpZNeVi+PpulmkRkN9
	 Y9oObcxruUndO9hPOsHh3kfOYf3S6Gl2skIpJ9cyDRdiF3BOXWoE880KQMt033rmugo1I
	 gdGCrHjIZc3wCLfz9bXW+XXGN/P0601XeDJgQ7u+GwhLemvDuxgng6fsKdyos3dYkUAZ5
	 gyR6JBJv29NgQUbgDqnSmKkYRahnTm4Hb7HuDyQBIzsIQD74jcuoTsH/T4V/GQg6mC/w1
	 jOhkO/CRDKXWF+2WGYzXrezyYSUveQGGPgo2T8xnghnpfmMBy+Z+qQD292yA/hQA1IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=isdXPRIS;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBD1606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=isdXPRIS
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-377157fde7bso1436642eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623024; x=1797227824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZBrT2xkhu0oA1foKInhD/mcvOCrNvP5z11gCqtJqUlU=;
        b=isdXPRISZM9A6DYAnxFf/XFSeDvdwP7XcniLPS38MjoIbipm1orOB7Ffa3jTJQOeCQ
         m65j6cOHAzCzFK8WKmggSo/AsAHHXESfJmD04UAnvi8vX7q4qhSAJTlkCAZzPq8TMn1W
         Kmpswrr3YtMd3j2C3J1AY0u4uj3kQFsVVgSSC8najNySXdC9iCra+AbQj+MMrqYe3Hb6
         1mnFW9zBhb11PKo2gFlKxZSftwkgBjUStmtxSkt+xanSPyLSZFiP1jvTp8l5NVhtrose
         KqzCzfM5b4LnAKbs+dD0wV4fjRs3FDo7npj6j6F0uzsfIP6BFxq5EwnPAD8JBm31G0W2
         MkQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623024; x=1797227824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZBrT2xkhu0oA1foKInhD/mcvOCrNvP5z11gCqtJqUlU=;
        b=p8mYPBXwKElP642dgLW645ushzZ5bFClMTPd+zdCZ2FLSMualx8AMP+asnN6YdaL6W
         iQ5e1l3iuAGobSS0xC84KvrWx3Qm3mF6F2RExc2htbPyRrdLIqi4DAGHWdMZ+ch5gFXA
         cZoW7QTmVuS9+jx6Ne8hUwb3+8rajujSVYGs83+46qmsX3NJiP7BN8Shsldi6h6pbcio
         yJaqGpQ1oYFaxtIFu3K6qm+eo6fvL8EmycfboPkr/90zdCU2DO3Ojk/ktezI3OEwI3h8
         0q7zmrNQYFpW0lmM+u7JZ98ZKRqPbQGOEzd5iK3cfxFj3RxiW1bCTXoyNMdQCvrfVn6H
         xB5Q==
X-Forwarded-Encrypted: i=1; AL+hErErUhbF0+c2l72TyQAfpGd1/Xy4nKBjJcs7d+3ZbQyaAK3UQyiokw8FI/I6gGtPZhbs4YeMaQl1KkmoE4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMSmH9Te9y3jgLrw+PMz0Tvu9VtIkFTLvVFHkVBr/MqP9IszUK
	1/64nc2B+/3RIwDReyiu0xy6KFoisqlGsjPVBCh2OjPBYC1Eaa9L6eRU
X-Gm-Gg: AZFdTZcilmBTxRZ/wIscAcHciH2WRDGjM/zOPQT6//tyzKPX18pVrAgSMDPviRQ4xj5
	ZVxXkZr0F4BaB/dpVrNL2t4KbUFnxbDneAFc/caejHcB+oTspGa1WKCp1xYF89kugf8AljcZSnE
	sq1qt9Zh7saKvyjwXvksX5VSNMU3Mt5Y8K4ZmvnT6xx+8yrMYY4RfKBYKRKhDl+k7Hd/Yevz3vA
	wYvwEJjzwAXlx1KLMnfvBzzSfPA8MnFu0O5F+ZoiTo44jXVI9v0F0MCH5EOraOhZq9UPhMmpD0O
	Gx2bn+g8OZ/OuQ9YlhlBbcNKzhZwjb8SwM5ZSO4GRkgOyrVtjbxDJ9dXF4fLBZOelw9tnnFw731
	b56nKr1Nu65qcETY1f8uiY47X/6+C+3OZoifSMM4shwBfd5wMAa5vkdFGBFxiZsoe9Cyv0uG+C7
	8nsT44mtk9xV/KZN8iX3RxCMy2BKKyazS9x+Y048R8JxCXuN6y/EynDmTbUFeAPFifUJdhZtBZ/
	kJe1GXssTbUZPZ9g6aVcFwNhHB5FAJCpaZ8Y4WvD3zk6ZXqogsAEo1wXG1hNy8CEONXh75ZeMSI
	ppOksv4heiZunffBNOwu5UdqJLBCeCegtt21w2cuEqEqTBSCDcK+GXlK+q7cyOcmwT7FfRbetVT
	HGmCWuF4=
X-Received: by 2002:a05:7300:72ce:b0:36f:202c:48 with SMTP id 5a478bee46e88-38752155739mr13606449eec.14.1796623023731;
        Sun, 06 Dec 2026 21:57:03 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm41814488eec.25.2026.12.06.21.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:57:03 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	=?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] selftests: riscv: Add a test for misaligned cm.push
Date: Mon,  7 Dec 2026 05:56:54 +0000
Message-ID: <20261207055655.3554582-3-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207055655.3554582-1-youzih27@gmail.com>
References: <20261207055655.3554582-1-youzih27@gmail.com>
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

Zcmp reuses the c.fsdsp encoding of Zcd. Run cm.push {ra}, -16 with a
misaligned sp in a child process: the push must either complete or
raise SIGBUS. Without "riscv: misaligned: Do not decode cm.push as
c.fsdsp without Zcd", the kernel emulates the misaligned store as
c.fsdsp: sp is not adjusted, f16 is stored at sp - 8, and the child
continues without a signal.

The test is skipped when hwprobe reports Zcd, and when the hart does
not run 0xb842 as cm.push with an aligned sp.
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 tools/testing/selftests/riscv/Makefile        |   2 +-
 .../selftests/riscv/misaligned/.gitignore     |   1 +
 .../selftests/riscv/misaligned/Makefile       |  10 ++
 .../selftests/riscv/misaligned/cm_push.c      | 107 ++++++++++++++++++
 4 files changed, 119 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/riscv/misaligned/.gitignore
 create mode 100644 tools/testing/selftests/riscv/misaligned/Makefile
 create mode 100644 tools/testing/selftests/riscv/misaligned/cm_push.c

diff --git a/tools/testing/selftests/riscv/Makefile b/tools/testing/selftests/riscv/Makefile
index 5671b4405a12..50e922ad45ff 100644
--- a/tools/testing/selftests/riscv/Makefile
+++ b/tools/testing/selftests/riscv/Makefile
@@ -5,7 +5,7 @@
 ARCH ?= $(shell uname -m 2>/dev/null || echo not)
 
 ifneq (,$(filter $(ARCH),riscv))
-RISCV_SUBTARGETS ?= abi hwprobe mm sigreturn vector cfi
+RISCV_SUBTARGETS ?= abi hwprobe mm sigreturn vector cfi misaligned
 else
 RISCV_SUBTARGETS :=
 endif
diff --git a/tools/testing/selftests/riscv/misaligned/.gitignore b/tools/testing/selftests/riscv/misaligned/.gitignore
new file mode 100644
index 000000000000..4193862b4cac
--- /dev/null
+++ b/tools/testing/selftests/riscv/misaligned/.gitignore
@@ -0,0 +1 @@
+cm_push
diff --git a/tools/testing/selftests/riscv/misaligned/Makefile b/tools/testing/selftests/riscv/misaligned/Makefile
new file mode 100644
index 000000000000..7e5fe6a244dd
--- /dev/null
+++ b/tools/testing/selftests/riscv/misaligned/Makefile
@@ -0,0 +1,10 @@
+# SPDX-License-Identifier: GPL-2.0
+
+CFLAGS += -I$(top_srcdir)/tools/include
+
+TEST_GEN_PROGS := cm_push
+
+include ../../lib.mk
+
+$(OUTPUT)/cm_push: cm_push.c
+	$(CC) -static -o $@ $(CFLAGS) $(LDFLAGS) $^
diff --git a/tools/testing/selftests/riscv/misaligned/cm_push.c b/tools/testing/selftests/riscv/misaligned/cm_push.c
new file mode 100644
index 000000000000..9d692509bd35
--- /dev/null
+++ b/tools/testing/selftests/riscv/misaligned/cm_push.c
@@ -0,0 +1,107 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Zcmp reuses the c.fsdsp encoding of Zcd. Run cm.push with a misaligned
+ * sp: whether the hart or the kernel handles the misaligned store, the push
+ * must either complete or raise SIGBUS. It must not run as c.fsdsp.
+ */
+
+#include <signal.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include <asm/hwprobe.h>
+
+#include "kselftest.h"
+
+#define RA_VALUE	0x5a5a5a5aUL
+
+static uint64_t stack[16];
+
+/*
+ * Run cm.push {ra}, -16 with the given sp and ra: it stores ra at
+ * sp - sizeof(long) and subtracts 16 from sp. Return the new sp.
+ */
+static unsigned long cm_push(unsigned long sp, unsigned long ra)
+{
+	unsigned long new_sp;
+
+	asm volatile("mv	t0, sp\n\t"
+		     "mv	t1, ra\n\t"
+		     "mv	sp, %[sp]\n\t"
+		     "mv	ra, %[ra]\n\t"
+		     ".2byte	0xb842\n\t"	/* cm.push {ra}, -16 */
+		     ".2byte	0x0001\n\t"	/* c.nop, keeps 4-byte alignment */
+		     "mv	%[new_sp], sp\n\t"
+		     "mv	sp, t0\n\t"
+		     "mv	ra, t1\n\t"
+		     : [new_sp] "=&r" (new_sp)
+		     : [sp] "r" (sp), [ra] "r" (ra)
+		     : "t0", "t1", "ra", "memory");
+	return new_sp;
+}
+
+/*
+ * Run cm.push in a child, which exits with 0 if ra was pushed and sp
+ * adjusted. Return the wait status of the child.
+ */
+static int run_cm_push(unsigned long sp)
+{
+	unsigned long new_sp, val;
+	int status;
+	pid_t pid;
+
+	fflush(stdout);
+	pid = fork();
+	if (pid < 0)
+		ksft_exit_fail_perror("fork");
+	if (!pid) {
+		new_sp = cm_push(sp, RA_VALUE);
+		memcpy(&val, (void *)(sp - sizeof(long)), sizeof(long));
+		if (new_sp == sp - 16 && val == RA_VALUE)
+			_exit(0);
+		ksft_print_msg("sp %#lx -> %#lx, %#lx at sp - %zu\n",
+			       sp, new_sp, val, sizeof(long));
+		fflush(stdout);
+		_exit(1);
+	}
+	if (waitpid(pid, &status, 0) != pid)
+		ksft_exit_fail_perror("waitpid");
+	return status;
+}
+
+int main(void)
+{
+	struct riscv_hwprobe pair = { .key = RISCV_HWPROBE_KEY_IMA_EXT_0 };
+	int status;
+
+	ksft_print_header();
+
+	if (syscall(__NR_riscv_hwprobe, &pair, 1, 0, NULL, 0) || pair.key < 0)
+		ksft_exit_skip("hwprobe failed\n");
+	if (pair.value & RISCV_HWPROBE_EXT_ZCD)
+		ksft_exit_skip("Zcd present, 0xb842 is c.fsdsp\n");
+
+	/* With an aligned sp, check that 0xb842 runs as cm.push */
+	status = run_cm_push((unsigned long)&stack[4]);
+	if (WIFSIGNALED(status) && WTERMSIG(status) == SIGILL)
+		ksft_exit_skip("cm.push not supported\n");
+	if (!WIFEXITED(status) || WEXITSTATUS(status))
+		ksft_exit_skip("0xb842 does not run as cm.push\n");
+
+	ksft_set_plan(1);
+
+	status = run_cm_push((unsigned long)&stack[4] + sizeof(long) / 2);
+	if (WIFSIGNALED(status) && WTERMSIG(status) == SIGBUS)
+		ksft_test_result_pass("misaligned cm.push: SIGBUS\n");
+	else if (WIFEXITED(status) && !WEXITSTATUS(status))
+		ksft_test_result_pass("misaligned cm.push: ra pushed\n");
+	else
+		ksft_test_result_fail("misaligned cm.push: wait status %#x\n",
+				      status);
+
+	ksft_finished();
+}
-- 
2.43.0

