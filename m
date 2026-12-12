Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109598;
	b=gt0o4PYECGgpuOi7SGld5JFFgJ8g1jSfDHLqpGtIp1GFOp3px7XZgKyIZPZKR3L2b2kt
	 WyNp30fuYymmxYjpE9n2/wKqqMLtRcyzwGMMYnn9IXbsWeAywgebhcWdVJlOtdCFmQYw0
	 W/i31bgn286DTJDYOo9TUIMnq14Ua/l/4QSr3Y7dxc1yIWBgjbYzPuIPRrlf7Ba1f2sIY
	 sVXDBCwCt42u+g8PURmsiiF+JtTkLfIpYn2jtlmswzz7rgnndfsfCMF3Tq7ctszSyrnNB
	 wF1TDnawHBH8b/htsOBjOH6PAjNM6pA4yoeVkSZDASZt0UvgN4nXfHBd3zC5Dy2YE0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109598;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zZGVQ5DCBek0ufTZhj8gJ9wmYj3wWg8IrQShFZQgi4I=;
	b=y6GyVFXQE14PsXZIZkjTxH1xyRHOjyDOp/BJKM2LS3m9DBOptorKAVkkMz0roe/I5J7p
	 byHL7HVLwtXavwdmGV/+WkZ4duR9CTdQUIrmY/DZm+OqjyXvbnf1vNj6km6LqeXFTOqrV
	 /99rG7JhKpNVC6rbIa11oaF7E1JVaUWXMu0wpTXosFBPkr6JJLCeUHi2/wU6QtpTRp60q
	 BumO5Xi6f/bKKniarWpHjhEMzFG9n6iqVhIP0QK2cuP2aHbmSHA8asl1BNOhsYYah9t8T
	 H6hqFXHYSc4y++Ui37M+74RnvCvlojq8MxrQZVoSG/2u1eq6wX1s6PA4UOpnJT1yLEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=O6NztgYL;
	arc=none smtp.remote-ip=79.135.106.101
Received: from mail-106101.protonmail.ch (mail-106101.protonmail.ch [79.135.106.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BBA606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12BBA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=O6NztgYL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797109595; x=1797368795;
	bh=zZGVQ5DCBek0ufTZhj8gJ9wmYj3wWg8IrQShFZQgi4I=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=O6NztgYLjepnvWYcYasn5yMSA5Mcs4dN/npEG9KPzztV3RCSrux2qCMFnPF27/6M+
	 8xi49N1Bwqa3iGMwo6ysD2swU07e5GCRUxf9JjQ0klMT1mF9lo1I87LXld5mbwPLWa
	 4HB5t52e55HVOhVm1Evl2404ScrmDFInK+yCm/gdkKCdIS/o9/CK3w6knkkQ00MmR5
	 NBNV4HZv5gvGziGtb+lh9q5zIarJdwNlUFwJfMHpaCV6U0wKspFWCz3MSsIgySWz8W
	 dF9bPrui2m2PH0NhvArnRSIlHjya1HyO6nYTTo4NFmCv8Gk/zmIqX0zh1STHaJZhn9
	 Gc4MS8AI/tV/g==
Date: Sat, 12 Dec 2026 21:06:27 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Jan Beulich <jbeulich@suse.com>, security@xenproject.org, xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH] xen/privcmd: validate the VMA in privcmd_ioctl_mmap_resource()
Message-ID: <179710958040.3731173.1329525945302665159@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 9a38b79eabbf6f0076982751fde44a1aac077caa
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

privcmd_ioctl_mmap_resource() looks up the target VMA with find_vma()
and only checks that vma->vm_ops is &privcmd_vm_ops. Unlike
privcmd_ioctl_mmap_batch(), it doesn't check that the VMA is still
unpopulated, that kdata.addr is vma->vm_start, or that kdata.num
covers the whole VMA. On non-PV guests this breaks in two ways.

If kdata.num is smaller than vma_pages(vma), alloc_empty_pages()
allocates a pages array for kdata.num frames only. When the VMA is
unmapped, privcmd_close() walks vma_pages(vma) entries of that array
and reads past its end.

If XENMEM_acquire_resource fails, the pages array stays attached to
vma->vm_private_data, and a second IOCTL_PRIVCMD_MMAP_RESOURCE on the
same VMA hits BUG_ON(vma->vm_private_data !=3D NULL) in
alloc_empty_pages().

Return -EINVAL unless the VMA is still unpopulated, starts at
kdata.addr and has exactly the number of pages kdata.num needs. Also
bound kdata.num to INT_MAX, since alloc_empty_pages() and
privcmd_close() count pages in an int. A pages array left behind by a
failed hypercall is still released by privcmd_close() at munmap()
time, as before, and with the size check it now matches the VMA.

This is the same class of bug as XSA-487 (24daca4fc07f "xen/privcmd:
fix double free via VMA splitting"): root in a PVH or HVM guest
corrupting kernel memory through privcmd.

Fixes: 3ad0876554ca ("xen/privcmd: add IOCTL_PRIVCMD_MMAP_RESOURCE")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a
known identity. If the change looks right, could a maintainer take it
over and sign it off under their own name? The patch was written with
AI assistance.

security@xenproject.org is in Cc because this is the same class as
XSA-487: root in a Linux PVH or HVM guest corrupting kernel memory
through privcmd, which XSA-487 treats as a kernel lockdown (secure
boot) bypass. Under lockdown privcmd stays usable with its fds limited
to DOMID_IDLE (the "unrestricted" parameter is ignored), and that is
enough here: Xen fails the hypercall with -ESRCH, and the bad state is
left behind anyway. I did not test with lockdown enabled and did not
try to exploit the out-of-bounds read beyond the crash below. PV
domains are not affected, since privcmd_close() returns early there.
That includes Qubes OS dom0 and its device-model stubdomains, which
are PV.

Tested on bare-metal Qubes OS 4.3.2 (Xen 4.19.6, KSM off) in a Fedora
44 PVH domU running torvalds/linux c7e6e95444f8, as root, booted with
slub_debug=3DFZPU. The guest loaded xen-privcmd.ko built from
drivers/xen/privcmd.c at c7e6e95444f8 with and without this patch,
nothing else changed. The reproducer restricts its fd to DOMID_IDLE
with IOCTL_PRIVCMD_RESTRICT, the state a domU fd starts in when
"unrestricted" is off (the guest itself was booted with
xen_privcmd.unrestricted and the module loaded with unrestricted=3D1).

Unpatched:
1) 16-page privcmd VMA, IOCTL_PRIVCMD_MMAP_RESOURCE with num =3D 1 (and
   with addr =3D vma + 4K) reaches Xen and returns -1 (ESRCH). munmap()
   then walks 16 entries of the 1-entry pages array (verbatim dmesg):
     [    7.162938] Oops: general protection fault, probably for non-canoni=
cal address 0xccccccccccccccdc: 0000 [#1] SMP NOPTI
     [    7.162985] RIP: 0010:xen_free_unpopulated_pages+0x47/0x80
     [    7.163045] RDX: cccccccccccccccc RSI: ffff88800a16d948 RDI: 000000=
00000077db
     [    7.163145]  privcmd_close+0x6d/0x80 [xen_privcmd]
2) 16-page privcmd VMA, IOCTL_PRIVCMD_MMAP_RESOURCE with num =3D 16
   fails with -1 (ESRCH), and a second call on the same VMA hits the
   BUG_ON (verbatim dmesg):
     [    7.403696] kernel BUG at privcmd.c:462!
     [    7.403737] RIP: 0010:alloc_empty_pages+0xbe/0xf0 [xen_privcmd]
     [    7.403894]  privcmd_ioctl_mmap_resource.isra.0+0x351/0x420 [xen_pr=
ivcmd]

Patched:
1) num =3D 1 and addr =3D vma + 4K both return -1 (EINVAL), and munmap()
   returns 0.
2) The first num =3D 16 call returns -1 (ESRCH), the second returns -1
   (EINVAL), and munmap() returns 0. No kernel warnings, Oopses or
   SLUB reports.

Well-formed requests (addr at the VMA start, num equal to the VMA
size) still reach Xen and behave as before, as does the size query.
All privcmd users in the guest (qubesdb, qrexec, the GUI agent and xl
devd) ran on the patched module, and qrexec calls as user and root
worked. drivers/xen/privcmd.o builds cleanly with W=3D1 KCFLAGS=3D-Werror.
A successful XENMEM_acquire_resource mapping from a PVH or HVM tools
domain was not run. libxenforeignmemory mmap()s exactly nr_frames
pages and passes that address, so it should pass the new check. The
patch applies cleanly to xen/tip for-linus-7.5 and linux-next.

The xen_remap_vma_range() call further down still passes kdata.num <<
PAGE_SHIFT, which looks too long for 64K-page arm64 guests. I left it
alone because I can't test that here.

Reproducer and full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/95f0da3146abfc=
15c4bb5204d9c3c858b338644e/proofs/linux__xen-privcmd__mmap-resource-v2/READ=
ME.md

 drivers/xen/privcmd.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/xen/privcmd.c b/drivers/xen/privcmd.c
index 221b31611..b79430d2e 100644
--- a/drivers/xen/privcmd.c
+++ b/drivers/xen/privcmd.c
@@ -783,7 +783,9 @@ static long privcmd_ioctl_mmap_resource(struct file *fi=
le,
 =09mmap_write_lock(mm);
=20
 =09vma =3D find_vma(mm, kdata.addr);
-=09if (!vma || vma->vm_ops !=3D &privcmd_vm_ops) {
+=09if (!vma || vma->vm_ops !=3D &privcmd_vm_ops || vma->vm_private_data ||
+=09    kdata.addr !=3D vma->vm_start || kdata.num > INT_MAX ||
+=09    DIV_ROUND_UP_ULL(kdata.num, XEN_PFN_PER_PAGE) !=3D vma_pages(vma)) =
{
 =09=09rc =3D -EINVAL;
 =09=09goto out;
 =09}

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
--=20
2.43.0


