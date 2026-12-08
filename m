Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765423;
	b=tFLuQISxR5/pitC6oSEmZ1qCfu9oakos9lZOLocHcGlVRa5FkIcGkACovH1jITogAoqj
	 J0gcgDPvNf5pCc21QG0sAhekPa8jGsL9C4Zds0JkkBKp/fWqNZZWDASShbEG9ruVWwPeI
	 2jXA6Q3mphjcrqx04wzIQAg5704+pMRieW533ulEjJqrKzU6hNfKtR9T5kzKqjP1XPFjn
	 o7PlqCUmWc+ejlBtYhbY1uU7W3sri2/EoiyMxB3WF7FceiMtrgeCtgCMFqwTHgTvM12E+
	 yo1WmH5O3ttGlKHKhZfL+3LDBjYWPXCFWe+Xe1ZY6ypoQw0zCg0jstLHbYRYeN7vQtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765423;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=p1LhfdUl2h+1pms2P/xtgibZAPg+iy1Tzg7BrTfac5U=;
	b=Xq9dtOup1Aoc1yK7KZBGc4+wFMQZCLGFhyqN2HjdlkCGEGjMBTW/RMyBL7y0ZQQqV2E3
	 lI38q9NBEr9hxinAC+GJZUVCi5biq89dvh04nXbpCHF3hL+bdTOIMT6RXI1urtOReuas+
	 7ZKzyIMWC0uFC8UYG2Tpcf8yeOb7kOH3DHSPCM6o8TQ+iVlM5Q6yk03DYKzS7YxUpQaFz
	 XZ4q+pXlvz2R0b6IokNafv87EXc9bHfNsnP7cxN8+7TvYhSazkXMJVuydyGvU9rw/LvQr
	 EruhC8Wsug5vHoBfiVvhsCPOvTeV69A4cDb+CC69Bn1iARVJBjq5xMqKihmwwCP3/uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LaYakdpb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A624606A339
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A624606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LaYakdpb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796765422;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p1LhfdUl2h+1pms2P/xtgibZAPg+iy1Tzg7BrTfac5U=;
	b=LaYakdpbHgtSAL6cMxcmkGCfgZ66LzExL79R7McJSjlQGUyr3zPuAxB2xeqBYAQzaF6a9Z
	rcgkWvNJlZgGsKyyGCM6e3N1N2/ddA47ZlWR62hXZiOSwpqgd8KHsiqFPLTVIVH3bdtNti
	NvcqHUn4nqTd6jMVEZobB4741Up+xe0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-571-aFaVclpCOSSK_8bdAOeW1g-1; Tue,
 8 Dec 2026 21:30:15 +0000
X-MC-Unique: aFaVclpCOSSK_8bdAOeW1g-1
X-Mimecast-MFC-AGG-ID: aFaVclpCOSSK_8bdAOeW1g_1796765413
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CDE11193A7D4;
	Tue,  8 Dec 2026 21:30:11 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9A29A7C6;
	Tue,  8 Dec 2026 21:30:07 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	mhiramat@kernel.org,
	oleg@redhat.com,
	peterz@infradead.org,
	rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH bpf-next 1/5] simd: Add architecture API for reading user registers
Date: Tue,  8 Dec 2026 13:29:56 -0800
Message-ID: <20261208213000.2441599-2-deparker@redhat.com>
In-Reply-To: <20261208213000.2441599-1-deparker@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

A uprobe gets the general-purpose registers in pt_regs. Give tracing code
a way to read a SIMD register from the current task's user state.

Let the architecture define the register numbers and supported widths.
Copy the requested number of low-order bytes and return the byte count.
Leave the destination untouched on error. Use -EINVAL for a bad register
or width, -EAGAIN if user state is unsafe to read, and -EOPNOTSUPP for
the stub on architectures without an implementation.

Signed-off-by: Derek Parker <deparker@redhat.com>
---
 MAINTAINERS               |  1 +
 arch/Kconfig              |  7 +++++++
 include/linux/simd_regs.h | 36 ++++++++++++++++++++++++++++++++++++
 3 files changed, 44 insertions(+)
 create mode 100644 include/linux/simd_regs.h

diff --git a/MAINTAINERS b/MAINTAINERS
index b430b29..a00a843 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5122,6 +5122,7 @@ F:	include/linux/bpf*
 F:	include/linux/btf*
 F:	include/linux/buildid.h
 F:	include/linux/filter.h
+F:	include/linux/simd_regs.h
 F:	include/trace/events/xdp.h
 F:	include/uapi/linux/bpf*
 F:	include/uapi/linux/btf*
diff --git a/arch/Kconfig b/arch/Kconfig
index 1163736..d5f5878 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -459,6 +459,13 @@ config HAVE_FUNCTION_ARG_ACCESS_API
 	  the API needed to access function arguments from pt_regs,
 	  declared in asm/ptrace.h
 
+config HAVE_USER_SIMD_REG_ACCESS
+	bool
+	help
+	  Select this if the architecture implements arch_read_user_simd_reg().
+	  BPF tracing uses it to read floating-point parameters that the
+	  traced function receives in registers.
+
 config HAVE_HW_BREAKPOINT
 	bool
 	depends on PERF_EVENTS
diff --git a/include/linux/simd_regs.h b/include/linux/simd_regs.h
new file mode 100644
index 0000000..81e856f
--- /dev/null
+++ b/include/linux/simd_regs.h
@@ -0,0 +1,36 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_SIMD_REGS_H
+#define _LINUX_SIMD_REGS_H
+
+#include <linux/errno.h>
+#include <linux/types.h>
+
+/**
+ * arch_read_user_simd_reg - Read one of the current task's user SIMD registers
+ * @regno: architecture-defined SIMD register number
+ * @dst: destination buffer, at least @len bytes
+ * @len: architecture-defined number of bytes to read
+ *
+ * Copy the low-order @len bytes of the register's in-memory representation.
+ * Aliases such as XMM, YMM and ZMM share a register number. Each architecture
+ * defines the register numbers, supported lengths and CPU requirements.
+ * Validate the request before writing. Leave @dst untouched on error.
+ *
+ * The caller must be handling a user breakpoint or return probe for the
+ * current task, with interrupts enabled. A probe on kernel code is not
+ * a valid caller: the task may be in the middle of restoring user state.
+ *
+ * Return: number of bytes written on success, -EINVAL for an invalid
+ * register or length, -EAGAIN if user state cannot be read on this
+ * call, or -EOPNOTSUPP when the architecture has no implementation.
+ */
+#ifdef CONFIG_HAVE_USER_SIMD_REG_ACCESS
+int arch_read_user_simd_reg(u32 regno, void *dst, u32 len);
+#else
+static inline int arch_read_user_simd_reg(u32 regno, void *dst, u32 len)
+{
+	return -EOPNOTSUPP;
+}
+#endif
+
+#endif /* _LINUX_SIMD_REGS_H */
-- 
2.56.1

