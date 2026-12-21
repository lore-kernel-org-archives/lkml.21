Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882753;
	b=x5vQ6r1IGmw2gWXZudQvhtD5bkSUkDOjuEUFWrnvlZurIecNmgQfQEP1d9jxZroQH7DS
	 k/nTYfTfqWyIFfnLijpRm9n7jTrNpdTCzrN23/8Z6NLDR2r5eHeWMJY/FuGLq6M1rxw4Y
	 7Ab3FUOw4Nog+EApTPD+4ti4YcauHSnqN+Z0Ei9gh9rwx/s7tSn8+LQ58RvVu1Qn5Ii4F
	 HYyC30P85JgZpKzcK215FfrPx+luyVaQ59/WblkRdvrKhnWjY6p6lPSp6AwNpHhsfnCNq
	 WCsiRSuXU5xG7bLRFZpDDZJ56e4jETJgHmhLgvGa8hu8At6gmNp1EBCHqmI3VdK1phQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6KNiYihZDIsRL/JrUakkP+gnSbKNRPBNU9fDn8CHuC8=;
	b=z7kZ7WRWgqb+u3qiAh7jeJkzsEBVBlLz11A4sHXCEpqT8QHSPSuYU8+TrzhMBU7fTEMJ
	 bLxTT0KtefUXtIpuDkOlNqF2Jupqp+ogaWojLsYOmzckKYAYhKgrtYcogSNs3xfHp3rOR
	 FvZhI6kV4F5v0BpV/tKwdB+fgt2nsDhqKStg1i4fbTphopv/CLsGDjigu7eykoteOr0WL
	 NiwWf6vFjyG3Uu6tt5cfcj4VNvK+1XH5bLdbdMfhuzBD8MP2LaNBC37cxy6WGSzHcc6+O
	 DS+nsEvV9kzGAo7brhl909b+KLoLBNMOV2AZ2BF67fVQq3Qu8Dj5u4EcmHkZbh4aG7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzNpvzp1;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C197606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C197606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzNpvzp1
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso36298a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882752; x=1798487552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6KNiYihZDIsRL/JrUakkP+gnSbKNRPBNU9fDn8CHuC8=;
        b=AzNpvzp1cqbRH/4rlpVi0rfWoOYp5Eb9F3atO/5LbPe5UjCvFn4kh0VOiRdzwiLLUW
         MZqonjx9lTiSYVA9m7z4qGcqZdgXTpq30i+6mwC/qlhQxQcV5OfAbE58ZQOVHz0EiXpQ
         A0CXCf8v/sSSLepGzsp51RGXH3S8rEaZf4tCW5eJqej4W90s8Rrv+1Evzf64RSyCVm+X
         e4PvdgfMBliDcZ6tz/yPTL15Mu5vnOE5suZA4qbNxMByWIway/YhWtweQoB+vRr3CQ2b
         0ZCDZ8UzkQCRpQGBO+Ss05RV8CIRgxoLBuemizeufM063PBVUkmvWx+6NTXKB4psBUQY
         eiQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882752; x=1798487552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6KNiYihZDIsRL/JrUakkP+gnSbKNRPBNU9fDn8CHuC8=;
        b=o37aS1CSPFAXuuL40ukDtVxb8Qph/ljZFbSKZgML9wZiXdMwC3Q0PyUUUzC6CnbFwg
         eTSJ+Ap4f3LgerF6iMsNgEayIVwB8cUE2t66nE+Odkt9Z5PwqnoHxFNStY9hOp1SXdmT
         xlJ2P6aW7yEXh06+upMDNf9dLFb2PfyCVQg5u6ZIcpuWwA5XvVN7W6oNhnkzLB9spg6N
         nTYrw+/+IE/48Z/E8hBKJdQITMkuaEj1SDU2AueQdREECg7kpaZHm/aKDs99v7cv65vg
         +tmocK0dHXhYcnZkav5w1HXnvjJ/ipqDj1UWQ7tKZWaemQShJFHQ4UAdavKg/hV8CMET
         P+1Q==
X-Forwarded-Encrypted: i=1; AL+hErGtGXS+3U4qd4+NOlq1NxninwOBaI7+diUcUTjGyYmg67/Mhmgp0F9DZWR1mMxAkrQDJFT2qHLbyzKaWlw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEN7ghYTPYVUQGJr2lyebNeWRs5TyeRrLKI+QGEGeXWJ/2HPwN
	TMMCXqu2mGTF9fK07uvvya997gbTure4CgEc4HIBlIBUzQv2Ka+xpAFb
X-Gm-Gg: AZFdTZejt8P3GVrg+lY2Lrjm7oOBMcDI0BSB1+lvNxDzcovGjrl4L+NvBwvHUJYmPUn
	RNKYXf+WAiEb8HyOhWk+4yR6Lne0USC2c4yPEihe2RYxxOIGk5kTsaeUR4kcPwoRB0E+VR131Gv
	Jz5atT9SFzAJ+VpdiLmeoJKW1tmEsmPgjTU9NZ0LAQimAiieO9gzvhwifW0YjwnlxOfU8hBItI0
	XqztOXYu6U1zkJHMABdKwfA27p1ZcAb3J9yNq9dxZ8hEwyXyt+6ooaw2JvT9mE1mtnqrWFe2/TR
	u18wgWtJ+k8+CKs3a0G66noKvz/0QR6m3sf2fXpQ5zAaAf3MWy72kvFIX3HgC6C9bGNbA4IvwZm
	rszs4ufFei+Plxjd6L2fn1gWEf50Q74B4XUdAc2iPYQADrn+xePAx0Z/K98p9N+I19Q5QIRDT5m
	KTpIr0se0ChQDtu2Ys2ohGMYi4827EhuBe2PZB6wnPlTIPbINL8aRSCcfFTb9q3RjUIFU87Md86
	WaUdVsUivVkKpMxDHvJPs6QBCU7vQ7PdHtJevT4vSXvSPmtm1Ul7kqy2yhO6uXhp+uaDNsI3HjF
	BZA6KvyzGsJS5BGb7m10cFEiSI59wETaFzF3nkyxzFH5wg3AhkKrMBY=
X-Received: by 2002:a17:90b:2d4b:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b9b6a727e6mr5841047a91.58.1797882751620;
        Mon, 21 Dec 2026 11:52:31 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:31 -0800 (PST)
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
Subject: [RFC 03/10] powernv/memtrace: Don't free the trace memory while it is in use
Date: Tue, 22 Dec 2026 01:21:13 +0530
Message-Id: <6c27b850b80418ae48c5f8fef3a82de3d8418787.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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

