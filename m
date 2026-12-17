Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507218;
	b=v13g74mxHv4F8aUz7GEsHHXvkcNoa8cFvC9Fh1xTnaoD25Oss6EDUHKpyVCIyku2gi0v
	 8ix3h4wog7fg/XO377RWkLiPj3Kekb8YSysLoBd4w+Ojevp/LTs4U/oTw/Ay3mbW1Ns6O
	 2hUphFXTcZ4fHvV3rF/1vYUBxhh7bWOr/PZOPGzHLH/q0/TsAoSOmgs2Gqb1PUGgNchrX
	 C1oowUxoBPiBS2LDaOe5tJ8RTBl2C4GvaR7PGBFcvZAjFXDWySHPTMc/FvGPR6QkzOCg+
	 vtWkmm6mNZWSFKSEpR0CGaT3fpnyk2oeEvOVdfgCa+rHXbNyHH6YYz/PScAkA0XX51g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=w008gYpqqOKc2jL9WzufdlovmZeW8lbmv0+5q09XODg=;
	b=BlLht0NmyZkazG/O8oko1Brvi+c6FragQNfxyoc6BO9FkvPVGTGSAI6MWHW4okRNzqF6
	 pA8ZX1UCcosO+kAAyDobPDXREnh7iE7+YIKO0STWlBn4bsL695zrUbFtbpco2EYA01nYV
	 JELHajrKtjCCeYGXaYVGGXKtkZQVxJnvFHCeek/3tOIhSlOmedJQpy1EMdi3sa2KPztHw
	 TfgRgXDUa1MQsJFQe/lqO6f5TOUrq3c0dKzW8QSlaaZ3vRzMgJ570iaZSkV7nYoA0n9Qs
	 6wQCrxsXl+beuSpTUQSBYNwupAle/KZxV9AJJs78HWj63JwoclRxWuupgPClNvU9i4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8pnIC22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217D3606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8pnIC22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416E31F00936;
	Thu, 17 Dec 2026 11:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507217;
	bh=w008gYpqqOKc2jL9WzufdlovmZeW8lbmv0+5q09XODg=;
	h=From:To:Cc:Subject:Date;
	b=D8pnIC22sWS7fLRtvsfhS9J6LMolodljFp5qDjVszujSei9tNYgWu4sN5S24SAlx6
	 1L/O48t4sSZOsYDpasGzoRI0DuS3k/6EanXDKowPew37dXL8+bRHC0fo1qtToYsFA9
	 CHfvB1gXywXle8E4M7RR9kvTnC5tWVwYtEyKVHz3CyR07wBtCotHUPoIsv8fvvhhYk
	 0n2snqCPCj/LWz5YIx92KFW7oLqxvs71SBILgodU7lwazhxDUaIQFxhg23wuMtuobA
	 6Rp+liAcWmXmWj4NHI/XDgmLayCnqjKvkusa4kUt3lhnunUwSPwp7g/dJ3+xnb6vRr
	 lVim3SA65ZCEg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Nikolai Dokutovich <ndokutovich@gmail.com>, Tianyi Chen <hi@tychen.cc>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] probes: Fixes for v7.4-rc8
Date: Thu, 17 Dec 2026 20:33:34 +0900
Message-ID: <undine-1797507214349532801-10bc851352001c7d@undined.local>
X-Mailer: UndineD 0.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Linus,

Probes fixes for v7.4-rc8:

- uprobes: Fix 32-bit offset truncation and aliasing
  * Use vaddr_to_offset() in find_active_uprobe_speculative() so page
    offsets >= 4 GiB on 32-bit kernels are not truncated before casting
    to loff_t, avoiding matching and emulating the wrong uprobe.
  * Compare u64 page offsets against the VMA range in valid_ref_ctr_vma()
    instead of forming a byte address, fixing both 32-bit aliasing via
    offset_to_vaddr() and 64-bit vm_pgoff shift overflow.

- docs: tracing: Explain how uprobes handle file replacement
  Document in uprobetracer.rst that uprobes resolve PATH at definition
  time and match by inode and offset, so tracing a replaced file requires
  disabling and removing the old event before creating and enabling a new
  one.

Please pull the latest probes-fixes-v7.4-rc8 tree, which can be found at:

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
probes-fixes-v7.4-rc8

Tag SHA1: 57e3b62d8c15903f23c362ae285927901a20cc80
Head SHA1: 75b9be0105222db3fdaa80f16d1dd37c221e1979


Nikolai Dokutovich (2):
      uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()
      uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()

Tianyi Chen (1):
      docs: tracing: Explain how uprobes handle file replacement

----
 Documentation/trace/uprobetracer.rst | 11 +++++++++++
 kernel/events/uprobes.c              | 24 +++++++++++++++---------
 2 files changed, 26 insertions(+), 9 deletions(-)
---------------------------
diff --git a/Documentation/trace/uprobetracer.rst b/Documentation/trace/uprobetracer.rst
index 01f6a780fb04..83752c97dc67 100644
--- a/Documentation/trace/uprobetracer.rst
+++ b/Documentation/trace/uprobetracer.rst
@@ -18,6 +18,17 @@ current_tracer. Instead of that, add probe points via
 However unlike kprobe-event tracer, the uprobe event interface expects the
 user to calculate the offset of the probepoint in the object.
 
+The kernel looks up ``PATH`` when you define a probe. Uprobes match mappings
+by inode and file offset, so running the same executable through a hard
+link can also trigger the probe.
+
+If you rename a different file over ``PATH``, ``uprobe_events`` still shows
+the same pathname, but the probe applies to mappings of the old file.
+The kernel does not look up ``PATH`` again when you re-enable the event.
+To trace only the replacement, disable and remove the old event,
+then create and enable a new one at the appropriate offset in the
+new file.
+
 You can also use /sys/kernel/tracing/dynamic_events instead of
 uprobe_events. That interface will provide unified access to other
 dynamic events too.
diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..650058d0f744 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -281,14 +281,21 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
 static bool valid_ref_ctr_vma(struct uprobe *uprobe,
 			      struct vm_area_struct *vma)
 {
-	unsigned long vaddr = offset_to_vaddr(vma, uprobe->ref_ctr_offset);
+	u64 ref_pgoff, pgoff;
 
-	return uprobe->ref_ctr_offset &&
-		vma->vm_file &&
-		file_inode(vma->vm_file) == uprobe->inode &&
-		(vma->vm_flags & (VM_WRITE|VM_SHARED)) == VM_WRITE &&
-		vma->vm_start <= vaddr &&
-		vma->vm_end > vaddr;
+	if (uprobe->ref_ctr_offset <= 0 || !vma->vm_file ||
+	    file_inode(vma->vm_file) != uprobe->inode ||
+	    (vma->vm_flags & (VM_WRITE | VM_SHARED)) != VM_WRITE)
+		return false;
+
+	/*
+	 * Compare page offsets instead of shifting vm_pgoff into a loff_t:
+	 * on 64-bit vm_pgoff can be large enough to overflow the shift.
+	 */
+	ref_pgoff = (u64)uprobe->ref_ctr_offset >> PAGE_SHIFT;
+	pgoff = vma_start_pgoff(vma);
+	return ref_pgoff >= pgoff &&
+	       ref_pgoff - pgoff < vma_pages(vma);
 }
 
 static struct vm_area_struct *
@@ -2484,8 +2491,7 @@ static struct uprobe *find_active_uprobe_speculative(unsigned long bp_vaddr)
 	if (!vm_file)
 		return NULL;
 
-	offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
-		(bp_vaddr - vma->vm_start);
+	offset = vaddr_to_offset(vma, bp_vaddr);
 	uprobe = find_uprobe_rcu(vm_file->f_inode, offset);
 	if (!uprobe)
 		return NULL;

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


