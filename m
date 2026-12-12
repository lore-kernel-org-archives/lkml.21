Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109525;
	b=KXcpFte145SGvjJdXcLSiTrYjguuhY6VaKjh/1xh1VIk2FW3CiGWOJquZMp7+0zjB1Lu
	 nqEOIp0ErUpcwdNU47cKfF4YbP34ofCVsrMq7WohQ83RxBDq4rRrQ/2vOi5/VtrrxR7ap
	 FkB/SrChe1h/qcq6GXacaXwUinvgxrAr1R4Li8zAP+yZ1ZhWJYM32URMIZVf6j12prdYU
	 AcjB17OdIX68+uG8xi2nGNSQP/8K22f2TmXXm2d8AVZfdvBGAP07h4zvdzGA3fLovDURZ
	 8syXr80eQhzDbKTp2j2kMQLCKMwhbosYRomOxCa0pu9k9X/jgFUPZO2/0dy//nmCoFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109525;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IwGmQYGUwfxPYY5tU3IgI5vUG6uBNCPshavirFBO+yM=;
	b=MIJWzvFT5E6vNf9ghJlw/e20VEqAkW4ReHDdKid7LpLFfQfiaGYjiXI4Vt41gqibsqlH
	 xyYNXRBKLsJWPfKUkM/51EM4fjk3eG772dWUsAW9oXvVc2z+rnkfpUutrEOgsX5dTSZMw
	 fuygLSLqHGXet4OrrYQBc5oM2ekZygvSHHaGQ9TnOV+Q5olSc0FbEBHyVk5XsJMd69/4Z
	 FqXdbF26gxl6iB2WA9i3VlngFV9dgD4WWkdDUv6wwEmKPaTX7QxbMumPLkuJBvcENvSYI
	 pM0ByTMcyDVHqn0Clo+krQT4/3j020xAoivPGn1wuq+ldq0UGwrWuLizZeW/NynTE2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=LRte+hq4;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F15D606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F15D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=LRte+hq4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797109521; x=1797368721;
	bh=IwGmQYGUwfxPYY5tU3IgI5vUG6uBNCPshavirFBO+yM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=LRte+hq4aSVOHf2EGHQ2iBCM1eJS5iI38xBYfdH0dTQYH+HOISJRsi18KUW4rYGdQ
	 6CzGCUA6lX1gKCcaMKja34uMgfKGOHFzzCiuti3Xu6wRff6WCC8PW4rTLJO1Hjx4eT
	 n++/YrsN9Z6ApmJPar4GV3c9Z2qdvjEsu58a61fC3SKgwdyWEUxclHBbr3cZqEsemY
	 +2fzzXMsnqF1Rv2rO5HDxzkWpjYHbRg3WRHx3UTpk/0uV/GDQsUMwzWIdal1VS6CVR
	 MRWywrl4BPcrxt7X1KcI2vIMpWVs3S+0c07r6dPiM1PbUoWrHT4mC9Iaxmg4QhRT7h
	 47BiLJHmy553g==
Date: Sat, 12 Dec 2026 21:05:15 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Jan Beulich <jbeulich@suse.com>, security@xenproject.org, xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH] xen/privcmd: forbid relocating privcmd VMAs with mremap()
Message-ID: <179710951130.3730541.16511326580612760178@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: ce05b95ba73a994e89d906b5f099197d7c221116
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
Content-Transfer-Encoding: quoted-printable

Commit 24daca4fc07f ("xen/privcmd: fix double free via VMA splitting")
added .may_split to privcmd_vm_ops so partial munmap() cannot duplicate
vma->vm_private_data across two VMAs. However, moving an entire privcmd
VMA without changing its size via mremap(MREMAP_MAYMOVE | MREMAP_FIXED)
neither splits nor expands the VMA: check_prep_vma() returns 0 when
new_len =3D=3D old_len before checking VM_DONTEXPAND | VM_PFNMAP, and
prep_move_vma() skips .may_split when the range covers the whole VMA.

copy_vma() then duplicates vma->vm_private_data into new_vma and
unmap_source_vma() calls privcmd_close() on the old VMA. On non-PV
guests that frees the pages array while new_vma keeps the dangling
pointer, causing a use-after-free and double free when new_vma is later
unmapped. This is the double free that XSA-487 fixed for VMA splits,
reached through mremap() instead.

Add .open to clear vm_private_data as soon as a privcmd VMA is
duplicated (also covering copy_vma() vma_link() failures and short
move_page_tables() rollbacks that close new_vma without calling
.mremap), and add .mremap returning -EINVAL so mremap() rolls back the
moved page-table entries and leaves the original VMA intact.

Fixes: d71f513985c2 ("xen: privcmd: support autotranslated physmap guests."=
)
Fixes: 24daca4fc07f ("xen/privcmd: fix double free via VMA splitting")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a
known identity. If the change looks right, could a maintainer take it
over and sign it off under their own name? The patch was written with
AI assistance.

security@xenproject.org is in Cc because this gets around the XSA-487
fix: with 24daca4fc07f applied, root in a Linux PVH or HVM guest can
still free the pages array of a live privcmd VMA and keep using it.
XSA-487 treats that as a kernel lockdown (secure boot) bypass. Under
lockdown privcmd stays usable with its fds limited to DOMID_IDLE (the
"unrestricted" parameter is ignored), and that is enough to populate
the array. I did not test with lockdown enabled and did not try to
exploit the use-after-free beyond the crash below. PV domains are not
affected, since privcmd_close() returns early there. That includes
Qubes OS dom0 and its device-model stubdomains, which are PV.

Tested on bare-metal Qubes OS 4.3.2 (Xen 4.19.6, KSM off) in a Fedora
44 PVH domU running torvalds/linux c7e6e95444f8 with and without this
patch, booted with slub_debug=3DFZPU, as root. The reproducer restricts
its fd to DOMID_IDLE with IOCTL_PRIVCMD_RESTRICT, the state a domU fd
starts in when "unrestricted" is off (the test kernel itself was booted
with xen_privcmd.unrestricted).

Unpatched (7.4.0-rc6-gxprivstock):
  2-page privcmd VMA populated via IOCTL_PRIVCMD_MMAPBATCH_V2 (rc=3D0,
  errs=3D[-3,-3]), moved with mremap(src, 8192, 8192, MREMAP_MAYMOVE |
  MREMAP_FIXED, dst), which succeeds (moved=3D0x79cfa8dc2000). Then
  munmap(moved, 8192) uses the freed pages array (verbatim dmesg):
    [    9.937618] Oops: general protection fault, probably for non-canonic=
al address 0x6b6b6b6b6b6b6b7b: 0000 [#1] SMP NOPTI
    [    9.937662] RIP: 0010:xen_free_unpopulated_pages+0x47/0x80
    [    9.937734] RDX: 6b6b6b6b6b6b6b6b RSI: ffff8880129ab998 RDI: 0000000=
0000077bb
    [    9.937835]  privcmd_close+0x6d/0x80 [xen_privcmd]

Patched (7.4.0-rc6-gxprivpatched):
  The same mremap() fails with EINVAL, and munmap(src, 8192) returns 0
  with no kernel warnings or Oopses.

Normal use on the patched PVH guest was unchanged: clean boot, qrexec
calls as user and root work, and an application window shows up in
dom0's GUI. drivers/xen/privcmd.o builds cleanly with W=3D1
KCFLAGS=3D-Werror. The copy_vma() vma_link() failure and short
move_page_tables() rollback paths that privcmd_vma_open() covers were
checked by reading the code, not by fault injection. The patch applies
cleanly to xen/tip linux-next and next-20261211.

Reproducer and full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/2d333738d40a08=
48d1321829b8b495afc2b47cb9/proofs/linux__xen-privcmd__e2e-2026-12-12/README=
.md

 drivers/xen/privcmd.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/xen/privcmd.c b/drivers/xen/privcmd.c
index 221b31611343..7e0c4e82d980 100644
--- a/drivers/xen/privcmd.c
+++ b/drivers/xen/privcmd.c
@@ -1630,6 +1630,22 @@ static int privcmd_may_split(struct vm_area_struct *=
area, unsigned long addr)
 =09return -EINVAL;
 }
=20
+static void privcmd_vma_open(struct vm_area_struct *vma)
+{
+=09/*
+=09 * Do not let a duplicated VMA inherit the source VMA's pages array:
+=09 * copy_vma() error paths and short move_page_tables() rollbacks close
+=09 * the copy via privcmd_close() without calling .mremap.
+=09 */
+=09vma->vm_private_data =3D NULL;
+}
+
+static int privcmd_mremap(struct vm_area_struct *new_vma)
+{
+=09new_vma->vm_private_data =3D NULL;
+=09return -EINVAL;
+}
+
 static vm_fault_t privcmd_fault(struct vm_fault *vmf)
 {
 =09printk(KERN_DEBUG "privcmd_fault: vma=3D%p %lx-%lx, pgoff=3D%lx, uv=3D%=
p\n",
@@ -1640,8 +1656,10 @@ static vm_fault_t privcmd_fault(struct vm_fault *vmf=
)
 }
=20
 static const struct vm_operations_struct privcmd_vm_ops =3D {
+=09.open =3D privcmd_vma_open,
 =09.close =3D privcmd_close,
 =09.may_split =3D privcmd_may_split,
+=09.mremap =3D privcmd_mremap,
 =09.fault =3D privcmd_fault
 };
=20

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
--=20
2.43.0


