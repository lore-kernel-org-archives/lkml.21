Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091262;
	b=r9kGpCGdmMNWtUKDkVsGb0CirF018LEgLrF7R+zuYYMkLcpflMxRsLmThmbd0tbT54Gi
	 5Og4Ja0j9HGQkQKzk9q1gBo7yqWkiypAdELwXDNYoC9/Pw2Ypm+uUBgJRhkNJiBLDycAI
	 SG76S54QCm49afqK1EZcdul4hI2rdzVe3WHnLFRK3SEKc3Uykmcuy5U73aigKIVZ3kax+
	 NBFiNTlPyXCWyCfLPCDMwYHViRk8Db5u8h4e2EVrF1R8o44e4u9KLkoP+1lE/hiLkSxzf
	 UpeN93bRoFYITSfBbj5gWITu8j5fWl17ER5M58UR/pUetZPPF+R8HxNobP03J94PNeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091262;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RSeSkAtj4pExWXOJAt7j0rAuxF9FM3t80tHu4sxgoh0=;
	b=0f5u9BUtEqcOUvMUftuHv96DONEQDW3yTerO4MV3Cl476rZ1a+ioGnRToZ4K2p+uaDkY
	 IA4EEo+dKfrEsCxvafFPjk8C7I5sJiQ88m5xwnsLJgKY8aiENuT3+sLkoO82d7CEcO81B
	 vtmh/CI3sHLNIYSqBRr4HGdKDZbChcuft/ZXC1mHlo7OwwJ87NEojtkAchSfOU4VwfY3j
	 QXRamrzAaBWCAuhHcsRrBpmDDfOsKCzFvfMdIVHHhbrz9vzC1hbWRVWqXkW2LK+CUceEk
	 GIfTm9jbtmEYDUfQSb7cCharVpLyCPO+8USAggqQqBD9I2MZrdgBp9LTNHqGQlFbFIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=emksDZL1;
	arc=none smtp.remote-ip=79.135.106.103
Received: from mail-106103.protonmail.ch (mail-106103.protonmail.ch [79.135.106.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F07E606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F07E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=emksDZL1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797091250; x=1797350450;
	bh=RSeSkAtj4pExWXOJAt7j0rAuxF9FM3t80tHu4sxgoh0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=emksDZL1hm5BnRMsdx3B8cZTKeC11Aug7d2h5o5sDdwaXESAQs2fV86OBEktudUaj
	 qx0247mq/C53zJs27dEDZ1iSK0wjoVnoMaXdpIA+WUIjwYxzWwIKqWWsN9YDDctCTi
	 FIAMxZ17J0tp0qHWgy8lXV7qPdwTB75ERtwE7k+BvqXwn2ut/rh6xaU5yGdcSupPtp
	 NyqCCBkxE14U2BPi9S4+i3YFHPpw1haBM7ZVOpv/KOchlSAcXMYVRpKdm80lCvyUBv
	 rpnpzaViCi7cTHaayXpqiHjbx/pjE/D22tmYrRbDZw5BeOQHZeTRuodJJQdlPtG5Lz
	 NsibtMbJq5Msg==
Date: Sat, 12 Dec 2026 16:00:42 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH] xen/gntalloc: fix page leak and gref_size underflow in add_grefs()
Message-ID: <179709123459.3605882.12490489379420868693@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 674742106dd96700648d78e774347e60ef6af14d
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

add_grefs() puts each new gref on the queue lists before it allocates
the page and grants access to it. If alloc_page() or
gnttab_grant_foreign_access() fails for gref i, the undo path subtracts
op->count - i from gref_size and then calls __del_gref(), which
decrements gref_size once more for each of the i + 1 queued grefs. That
is one more than gntalloc_ioctl_alloc() added, so every such failure
leaves gref_size one lower than the number of grefs that exist. Once
the failures outnumber the grefs in use, gref_size wraps around and
from then on every IOCTL_GNTALLOC_ALLOC_GREF in the domain fails with
-ENOSPC. If the grant failed, gref->gref_id is still 0, so __del_gref()
does not free the page and it leaks.

Queue a gref only after its page is granted, and free the page and the
gref directly when one of the two steps fails.

Fixes: dd3140588d95 ("xen-gntalloc: Userspace grant allocation driver")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The patch was written with AI
assistance. No security impact is claimed: it needs a full grant table
(or a failed alloc_page()) in a domain and only affects gntalloc users
in that domain.

Tested on Qubes OS 4.3.2 (Xen 4.19.6, bare metal) in a PVH domU running
c7e6e95444f8 with and without this patch, booted with page_owner=3Don and
a 16-frame grant table (8192 refs, <controller type=3D'xenbus'
maxGrantFrames=3D'16'/> in its libvirt config). Six gntalloc grefs were
already in use before the test (page_owner shows their pages allocated
by qrexec-agent). The module's limit parameter was set to 20000. Each
round a small program asks /dev/xen/gntalloc for 10000 refs in one
IOCTL_GNTALLOC_ALLOC_GREF, which fails part way when the grant table is
full ("max_grant_frames reached", -ENOSPC), then opens the device again
and asks for one ref. "pages" counts pages allocated by add_grefs() that
are still allocated (page_owner, slab and grant-list pages not counted):

  kernel     rounds  big request  single request afterwards   pages
  unpatched       7  ENOSPC       served, REFUSED in round 7  6 -> 13
  patched        40  ENOSPC       served in all 40 rounds     6 -> 6

Unpatched, verbatim:

  round 6: big alloc count=3D10000: rc=3D-1 errno=3D28 (No space left on de=
vice) | single alloc on a new fd: SERVED | add_grefs pages now: 12
  round 7: big alloc count=3D10000: rc=3D-1 errno=3D28 (No space left on de=
vice) | single alloc on a new fd: REFUSED | add_grefs pages now: 13
  add_grefs pages allocated after (all test fds closed): 13 (delta 7)
  alloc count=3D16: FAILED errno=3D28 (No space left on device)

Patched:

  round 40: big alloc count=3D10000: rc=3D-1 errno=3D28 (No space left on d=
evice) | single alloc on a new fd: SERVED | add_grefs pages now: 6
  add_grefs pages allocated after (all test fds closed): 6 (delta 0)
  alloc count=3D16: OK (first gref 713, mmap/write/read ok)

So the count went down by one per failed request until it wrapped after
the seventh (six grefs in use), and one page leaked per failed request.
kmemleak reported nothing on either kernel; it does not track pages
from alloc_page(). Normal use was the same on both kernels: boot,
qrexec calls before and after the test, and allocate/mmap/write/read/
unmap-notify/dealloc cycles of 16 refs (x20) and 512 refs (x4) with the
default limit. The alloc_page() failure path was not exercised live.
Commands, test program and full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/9819d1d20ec353=
b69f10bbe24ce3631bcb0b5dbf/proofs/linux__xen-gntalloc-x86__e2e-2026-12-12/x=
en-2/README.md

 drivers/xen/gntalloc.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/xen/gntalloc.c b/drivers/xen/gntalloc.c
index c0dffabbf1b3..c7c3bf8de0d2 100644
--- a/drivers/xen/gntalloc.c
+++ b/drivers/xen/gntalloc.c
@@ -133,12 +133,11 @@ static int add_grefs(struct ioctl_gntalloc_alloc_gref=
 *op,
 =09=09=09rc =3D -ENOMEM;
 =09=09=09goto undo;
 =09=09}
-=09=09list_add_tail(&gref->next_gref, &queue_gref);
-=09=09list_add_tail(&gref->next_file, &queue_file);
 =09=09gref->users =3D 1;
 =09=09gref->file_index =3D op->index + i * PAGE_SIZE;
 =09=09gref->page =3D alloc_page(GFP_KERNEL|__GFP_ZERO);
 =09=09if (!gref->page) {
+=09=09=09kfree(gref);
 =09=09=09rc =3D -ENOMEM;
 =09=09=09goto undo;
 =09=09}
@@ -147,9 +146,14 @@ static int add_grefs(struct ioctl_gntalloc_alloc_gref =
*op,
 =09=09rc =3D gnttab_grant_foreign_access(op->domid,
 =09=09=09=09=09=09 xen_page_to_gfn(gref->page),
 =09=09=09=09=09=09 readonly);
-=09=09if (rc < 0)
+=09=09if (rc < 0) {
+=09=09=09__free_page(gref->page);
+=09=09=09kfree(gref);
 =09=09=09goto undo;
+=09=09}
 =09=09gref_ids[i] =3D gref->gref_id =3D rc;
+=09=09list_add_tail(&gref->next_gref, &queue_gref);
+=09=09list_add_tail(&gref->next_file, &queue_file);
 =09}
=20
 =09/* Add to gref lists. */

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
--=20
2.43.0


