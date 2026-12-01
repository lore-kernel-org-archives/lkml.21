Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169599;
	b=Qa+USUbqzE9YeK9T7/EvBhYGlFBgUTjsglMtYtdIV20RKU9Z71xliNPA/E0eIQe4OcmJ
	 tjeXc+kQPn4ITbhXs7UeAftyx2XZM54K13HVy/qXO9F1z8idzkhibIpBgiz9+yPel6G9E
	 X4HlxcJtDyEaoObFIdL7NDHVFeU+ncWX130ohkFWuri9XjiI5sob+hwaVSsSp8OF7S7q+
	 kBjao5UFPRu1ED3IFHbspFZ6lZwAVyPwePlfIXkonLtg+Nm4e1t+3d+TIZL3HS0gSAlmg
	 aQ84J0OgmvUi0ZmCd7jupPxCJtynBuek5UGJMVzbZwF4ToNVVJSSyFIftU5nPqwXLHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4eJnqq98KK1YPhQtBbt6Smja362upxaeQfC3lsv+doY=;
	b=gvZCb9OFedFavKR81LwbvRBsSwRRWfjK6q4JFgDXSdKyBvQ71gYEe8CgQiU/+aMRJKKz
	 XsvxAjsyTaUjIRMAZRwrJcMOHHI9Dph0L/hbOpuK77cv5cbOI5nCag/X6RYSp4+r3dkeM
	 eGx77If4AgXeor+qKFg2msxtqzDT9flP5cORzdh/gkKLBZ8vYxbdrh5PQ3NF7SmYnc0pV
	 8a19m7LanpniXwTm7H2dM9R9qSnxNXiRrQcOCMTvm3nTiuCDCb2ZHjqjwmER0gk34minB
	 fx50Rct+GUR8iaRbfNkHzltawT5sFtcKIKIifc+GUax4/oIlZIHVH+Cku8TYEy2RKTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gOHVLd52;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF672606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF672606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gOHVLd52
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b53bfc9534so5601651c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796169598; x=1796774398; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4eJnqq98KK1YPhQtBbt6Smja362upxaeQfC3lsv+doY=;
        b=gOHVLd52tHmolF6snQTsPCEMIuipyk44wo1/eedNyfjODh6KFxhwx8/w0VD2Gw8sho
         8fRqGDfgUj6sgzyx0lVAFxGujxtNv3ghChrp5VnACdLxYv8i7foVj8635fAKdD1yMq1k
         pIpMtqNdmHAeu0mwfrDJcrd0yuEsKRzFfJ9Yyf2IUIS+bVCrTXME6B1g+oUxu4MRbADm
         RNORIE4CvULzHx5cvRMJNwzxVNJIt71mq/J+peXE04VkA+8J1HtOMCCX5edQylsRYDFM
         DdQNV/Yc4bQYoqk4NSftb4vsQ3hnaYVkhO+8I1Gn1djG4BPChPEfON0k6TBVN4Xm/Y2y
         /O0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169598; x=1796774398;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4eJnqq98KK1YPhQtBbt6Smja362upxaeQfC3lsv+doY=;
        b=xqOHBi1zmCg9BXJwRYrmeAe+dIGSYC3iyhcQQnvnxMtGmFc9Kt9vqQCOlcYlRPPZfT
         QhNUyZWsSu8lOW3BxVKAs7w9yfKheyM2NXPW1GCVEiQLRMCCbl5fnJ9Em0hN3JNQacxY
         BDCdj9UYWwJ/Eq10Akx5hYccPPkTZrRax+mmo8jblDKlxtmqWmnLDP+9P4fASggehZ0S
         RYhi+CrGgDuxK3N7qOdaUL5b4jmq9yDoT5nzCp9JwhdFmW9eU087vM8KvMzVRLCebcf/
         YFvb7uF0WnMR8LhGWoSG5oL8HsIPn4iQAZvcMimuAAchR2c+ykNS1IobFm+xtXIOIFbr
         rQ+w==
X-Forwarded-Encrypted: i=1; AL+hErEiUaCnO+wPoBuUe/tRdbVzPg6lfSVyleJGxlcxGa5OYQmVrxmId9FjgAPKHZm2HeS+1o17nix5T5PM/pE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8W5xBW2I0meJqoz9lpB4gUbbdU1DKksXyQ1MlTrBdWgGtN2/tE
	WndY4jBJYpR6coW6iB5zocia8Fj1ErQICtG+/THxamGk67dev9rt6epqPBDODgKA4Qb/FB6SHEg
	lQmmjPg==
X-Received: from dlar19-n2.prod.google.com ([2002:a05:701b:21d3:20b0:1b5:4a31:d69a])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:3a89:b0:1b2:558a:d777
 with SMTP id a92af1059eb24-1b5567b459emr37932786c88.2.1796169597244; Tue, 01
 Dec 2026 15:59:57 -0800 (PST)
Date: Tue,  1 Dec 2026 23:59:54 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201235954.1732864-1-weihsu@google.com>
Subject: [PATCH] ARM: mm: handle VM_FAULT_HWPOISON and VM_FAULT_HWPOISON_LARGE
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Wei-chung Hsu <weihsu@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 32-bit ARM, do_page_fault() only handles VM_FAULT_OOM and
VM_FAULT_SIGBUS, falling through to SIGSEGV (SEGV_MAPERR) for any other
VM_FAULT_ERROR bit.

Although ARM does not select ARCH_SUPPORTS_MEMORY_FAILURE, core mm returns
VM_FAULT_HWPOISON (and VM_FAULT_HWPOISON_LARGE for hugetlb with ARM_LPAE)
when userspace accesses a page poisoned via userfaultfd UFFDIO_POISON. As
a result, faulting on a UFFDIO_POISON page delivers SIGSEGV instead of
SIGBUS, breaking both the mm kselftest uffd-unit-tests ("poison" /
uffd_poison_test) and LTP userfaultfd06.

Factor out the common setup in __do_user_fault() and add a
__do_user_fault_mceerr() helper mirroring arm64's handling to deliver
SIGBUS (BUS_MCEERR_AR) via force_sig_mceerr() with the appropriate page
shift (PAGE_SHIFT or hstate_index_to_shift(VM_FAULT_GET_HINDEX(fault))).

Fixes: fc71884a5f59 ("mm: userfaultfd: add new UFFDIO_POISON ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
 arch/arm/mm/fault.c | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 0a09d4ff7..a31c40eec 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -16,6 +16,7 @@
 #include <linux/sched/signal.h>
 #include <linux/sched/debug.h>
 #include <linux/highmem.h>
+#include <linux/hugetlb.h>
 #include <linux/perf_event.h>
 #include <linux/kfence.h>
 
@@ -168,8 +169,8 @@ __do_kernel_fault(struct mm_struct *mm, unsigned long addr, unsigned int fsr,
  * for preempt RT.
  */
 static void
-__do_user_fault(unsigned long addr, unsigned int fsr, unsigned int sig,
-		int code, struct pt_regs *regs)
+__do_user_fault_prepare(unsigned long addr, unsigned int fsr, unsigned int sig,
+			struct pt_regs *regs)
 {
 	struct task_struct *tsk = current;
 
@@ -199,9 +200,24 @@ __do_user_fault(unsigned long addr, unsigned int fsr, unsigned int sig,
 	tsk->thread.address = addr;
 	tsk->thread.error_code = fsr;
 	tsk->thread.trap_no = 14;
+}
+
+static void
+__do_user_fault(unsigned long addr, unsigned int fsr, unsigned int sig,
+		int code, struct pt_regs *regs)
+{
+	__do_user_fault_prepare(addr, fsr, sig, regs);
 	force_sig_fault(sig, code, (void __user *)addr);
 }
 
+static void
+__do_user_fault_mceerr(unsigned long addr, unsigned int fsr, int code,
+		       short lsb, struct pt_regs *regs)
+{
+	__do_user_fault_prepare(addr, fsr, SIGBUS, regs);
+	force_sig_mceerr(code, (void __user *)addr, lsb);
+}
+
 void do_bad_area(unsigned long addr, unsigned int fsr, struct pt_regs *regs)
 {
 	struct task_struct *tsk = current;
@@ -501,6 +517,14 @@ do_page_fault(unsigned long addr, unsigned int fsr, struct pt_regs *regs)
 		 */
 		sig = SIGBUS;
 		code = BUS_ADRERR;
+	} else if (fault & (VM_FAULT_HWPOISON_LARGE | VM_FAULT_HWPOISON)) {
+		unsigned int lsb = PAGE_SHIFT;
+
+		if (fault & VM_FAULT_HWPOISON_LARGE)
+			lsb = hstate_index_to_shift(VM_FAULT_GET_HINDEX(fault));
+
+		__do_user_fault_mceerr(addr, fsr, BUS_MCEERR_AR, lsb, regs);
+		return 0;
 	} else {
 		/*
 		 * Something tried to access memory that
-- 
2.56.1.911.g883d8bcb20-goog

