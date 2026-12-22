Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935094;
	b=uZmoF8+tNmKRJGJT+9xmogsq+hhDjwlLNSJ3Q8uJaI2tCk/InslfA8LnQfgfefBwJR2u
	 JtbocMUHqtiqdKIGd4nEW4UJwp6h3IhPGnxtgHutaCpxoxjacxJhtqSxvoSt4UQGfRe7O
	 cZJQDBm4k6JXl40c01AwufNU7AT2RmnUJiXaE2IXZBVqYwPrC/Ewcjgpr2WiFvd93wBE0
	 ORYIVNBFsfrCa/3/YWD/m3G9Sv5c01Gk6M3tUkQAzDk4/1iNeZc7E9fw63sY6Nw3kqF66
	 HrPqqr52muc45XHrKvT76u1wcWQp83T0Qpgjp1xceLBsy1q7fnrqRtpjP/gYNZTHCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6KNiYihZDIsRL/JrUakkP+gnSbKNRPBNU9fDn8CHuC8=;
	b=ZPYXGQRhF8rwV4KtEgKzoj0ApUmKi/YN4WCEjESZMf+4QHJjM0VQveFGlqyoZs3ktllN
	 3VDlX5KpEAanv1uQO4OaEjscyNXsc51CSjK6v7gN3MQY5t6BB6nJHeGTVwdn14UCrHVKm
	 Ua2Oa6jJ8fXo70Obdne0O3x4uCgE7OVHBe+LgGsrfvOs6nuadYyYmh003MUR7zoiC8xEj
	 3vVQdrrstMu0gWuI73gsnFYZSClDUM79pnFzkUST022PknenPieutVyDlkmMDhZ8XrSnm
	 lt2+vusiugFmugEmKqyGmsAPeyozRaIv1KyMVnl0txijbtVEumoOinloCOnalhsbY4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPcQ54aQ;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CC5606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPcQ54aQ
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso314091a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935094; x=1798539894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6KNiYihZDIsRL/JrUakkP+gnSbKNRPBNU9fDn8CHuC8=;
        b=kPcQ54aQz/UNUvaEI7bkuZbHofj0wswfzdL4eDljHIVv8xH8ae6o8CwrEUQDTrZPxu
         mWvQ5Db+7xDI+Vt6xnE2ipbN6vN+3jz2IJz83nvJPC8UL4qiWmcv2FIlhK6Y8PN2K0H1
         5J5szScUmAnLBr34mVPlkBUZVC7YiMna3hB+bdr1f0pXd710WMjCLGEwyLhyfSpd7vnv
         kVTL2JWmrdKyH5cAxSezpvYQj2UxKL2KHjD+b1xfkWneiKSLAeHDYLwlxZd+3caROpl4
         JqiA1ApCrND/Dijo90SZSP01Z6micysgFYZktAzx39QGWmqTet5y5rflKmlcjdFRrFYY
         mv1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935094; x=1798539894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6KNiYihZDIsRL/JrUakkP+gnSbKNRPBNU9fDn8CHuC8=;
        b=iPOW6/hRajJNzzQR7xmJZ/+z652zhr3kL/Xx1lPWRqcJ92Fn5yrpTmHQBdEDO2Yv6J
         kkoG0X4Mn2tm87GfJP7FgGqV79yFsA3xTcBUnWK7p4mPX4pbLkPyiTCuEW+uysUBPjVv
         YsRxJlA8PsaPi0dy+E/lfe0xe81k9k7MlRS3SsH/9fCIMEICW/3kEwh/CsffgsCzEnNN
         PBLP3OtgGMqt/J+is4+QhtwGmwuj9/kevLMeOQPvpGjPDokiux6MHGmWOU+OqEuKD2AZ
         2MH8nojSOiQY68KkdnIlaKt3qfsTDsHATes9n/iAnMwkfLLveYgsj64aInZJ+jNJXr41
         jFkQ==
X-Forwarded-Encrypted: i=1; AL+hErFvr4sTR4vA8O7MynKAQL5nRPLm/hykCGKWgwA4TxAFJWGWzqkG9vfA+nfyib0KsnlQJwp3q29TaI7OiM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfKRV6xSxvxxbJr65RFRQgGI9RmMt6K4Lctga5rCT0PF5QmzOF
	L2XFQindcC/kELAUcbcdDtBK1CqTF1u6S1yz6hv4/DR327Fw4L2mZyg9
X-Gm-Gg: AZFdTZfF9gG7wQoByZmskT7cVV3RP4DR6u/C46ISEPcP5OIOJaUArVqDK8RU26NPVIS
	HTt4pc+ZMbg5/BE8wlt1m0u6krnEJpHur4NRInydeej5O88vFk0vj+mpnpqKBnFT6HeiG8NRgG/
	A4QmFYBCE8fii4zsMPSxsesezWh1dvgmrZK64YNun3RpjRzNb2Spl5vJiPVyZlcf9BNTle6hJrG
	bQEzzfUcTWAaRHJKjymm9SxMq98fmcRUlkzn37R3G1lwhvFv4uuiuVfkLmC0dgiDIeeYmK2ZrqS
	ZMEi9LtYSCt+TA22TaPbJoqnRql/lkFJr+rFLw6132Z+p11uDGSpxzXML11yZiQULRBAOH6bieR
	4C2Gbo4uuhs8PBgDQmvhZqbAyaYikRTrtk+okLaV9JaTUHliYbxpcS+CWDVcQ3+1z7pn/ppSzR2
	NbGVMcsITHGP68Q968qA7JH1oOhmlha/qXRS6qwiDjQKpBTKkYNAUa5qcZZYvsORy8hGlK3UpWx
	suNuWtv75mdKG/XaH3Y2HD0PZD7mzamueQuDNVmyPUKmYJsqzbRDsUsivBNACYjoenFuROmS5xv
	ArZsJOrGVac3iL+2LNl5L/0n3XHhTKWng/kKaxHH7JZwVGVir1lMLSM=
X-Received: by 2002:a17:90b:384c:b0:3bb:c4b9:3ae9 with SMTP id 98e67ed59e1d1-3bbc4b94901mr970964a91.26.1797935093634;
        Tue, 22 Dec 2026 02:24:53 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:24:53 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 03/15] powernv/memtrace: Don't free the trace memory while it is in use
Date: Tue, 22 Dec 2026 15:53:50 +0530
Message-Id: <5d8d857453604007d3f3c7e47ecaf4260be5ecb5.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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

The trace memory should stay around for as long as a "trace" file is
open or mapped. A write to the "enable" file which frees or resizes
that memory should therefore not go ahead while the file is in use.

Nothing ensures that today. The write to "enable" can free everything
while a reader is still using it:

	read() of trace				write to enable
	---------------				---------------
	memtrace_read()				memtrace_enable_set()
	  ent = filp->private_data		  memtrace_free_regions()
						    iounmap(ent->mem)
						    free_contig_range()
						    kfree(memtrace_array)
	  simple_read_from_buffer(ent->mem)

The same problem exists for a process which has mmap()ed the trace
file. Its mapping keeps pointing to the pages after they have gone
back to the page allocator, so the process can read and write
whatever those pages are used for next.

Fix this by counting the users of the trace files and failing the
write to "enable" with -EBUSY while there are any.

Fixes: 08a022ad3dfa ("powerpc/powernv/memtrace: Allow mmaping trace buffers")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 Documentation/ABI/testing/ppc-memtrace    | 10 +++++++
 arch/powerpc/platforms/powernv/memtrace.c | 35 ++++++++++++++++++++---
 2 files changed, 41 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/ppc-memtrace b/Documentation/ABI/testing/ppc-memtrace
index 2de9fd18715e..8fca8ab0ed53 100644
--- a/Documentation/ABI/testing/ppc-memtrace
+++ b/Documentation/ABI/testing/ppc-memtrace
@@ -19,6 +19,13 @@ Description:	Write an integer containing the size in bytes of the memory
 		re-add memory to the kernel, echo 0 into this file (it will be
 		automatically onlined).
 
+		Writing to this file fails with EBUSY while any of the trace
+		files below is open or mmapped.
+
+		The kernel does not know whether the hardware trace macro is
+		running. Stop it before giving the memory back to the kernel,
+		otherwise it keeps writing into memory that is in use again.
+
 What:		/sys/kernel/debug/powerpc/memtrace/<node-id>
 Date:		Aug 2017
 KernelVersion:	4.14
@@ -44,3 +51,6 @@ KernelVersion:	4.14
 Contact:	linuxppc-dev@lists.ozlabs.org
 Description:	This is where the hardware trace macro will output the trace
 		it generates.
+
+		Opening this file fails with EBUSY while a write to the
+		enable file is setting up or tearing down the trace memory.
diff --git a/arch/powerpc/platforms/powernv/memtrace.c b/arch/powerpc/platforms/powernv/memtrace.c
index 49413d1d7801..c77ff3c6369c 100644
--- a/arch/powerpc/platforms/powernv/memtrace.c
+++ b/arch/powerpc/platforms/powernv/memtrace.c
@@ -6,6 +6,7 @@
 
 #define pr_fmt(fmt) "memtrace: " fmt
 
+#include <linux/atomic.h>
 #include <linux/bitops.h>
 #include <linux/string.h>
 #include <linux/memblock.h>
@@ -36,6 +37,22 @@ static u64 memtrace_size;
 static struct memtrace_entry *memtrace_array;
 static unsigned int memtrace_array_nr;
 
+/* Open trace files (> 0), or -1 while "enable" is reconfiguring */
+static atomic_t memtrace_users;
+
+static int memtrace_open(struct inode *inode, struct file *filp)
+{
+	if (!atomic_inc_unless_negative(&memtrace_users))
+		return -EBUSY;
+
+	return simple_open(inode, filp);
+}
+
+static int memtrace_release(struct inode *inode, struct file *filp)
+{
+	atomic_dec(&memtrace_users);
+	return 0;
+}
 
 static ssize_t memtrace_read(struct file *filp, char __user *ubuf,
 			     size_t count, loff_t *ppos)
@@ -67,7 +84,8 @@ static int memtrace_mmap(struct file *filp, struct vm_area_struct *vma)
 static const struct file_operations memtrace_fops = {
 	.llseek = default_llseek,
 	.read	= memtrace_read,
-	.open	= simple_open,
+	.open	= memtrace_open,
+	.release = memtrace_release,
 	.mmap   = memtrace_mmap,
 };
 
@@ -270,6 +288,7 @@ static int memtrace_free_regions(void)
 static int memtrace_enable_set(void *data, u64 val)
 {
 	int rc = -EAGAIN;
+	int no_users = 0;
 	u64 bytes;
 
 	/*
@@ -284,23 +303,31 @@ static int memtrace_enable_set(void *data, u64 val)
 
 	mutex_lock(&memtrace_mutex);
 
+	/* The trace memory can't go away while a trace file is in use. */
+	if (!atomic_try_cmpxchg(&memtrace_users, &no_users, -1)) {
+		rc = -EBUSY;
+		goto out_unlock;
+	}
+
 	/* Free all previously allocated memory. */
 	if (memtrace_array && memtrace_free_regions())
-		goto out_unlock;
+		goto out_users;
 
 	if (!val) {
 		rc = 0;
-		goto out_unlock;
+		goto out_users;
 	}
 
 	/* Allocate memory and give it back if that fails midway. */
 	if (memtrace_init_regions_runtime(val) || memtrace_init_debugfs()) {
 		memtrace_free_regions();
-		goto out_unlock;
+		goto out_users;
 	}
 
 	memtrace_size = val;
 	rc = 0;
+out_users:
+	atomic_set(&memtrace_users, 0);
 out_unlock:
 	mutex_unlock(&memtrace_mutex);
 	return rc;
-- 
2.39.5

