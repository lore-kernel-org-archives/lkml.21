Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098161;
	b=NmEly+KBgFGgqaK5PEiwfXK0uDKKnn3SQY7o7ZksxAiXYqbfEkbK1aaXNaE6EPAOjBSi
	 ZFEY7Si7oPwqnVZbSVzYTD2lMnESqbxvo5pzkuvNpBfRjIZASYDBrbGWFVfauYUsZAh7R
	 8qxoWyJu4CcyEkaqtNtBh1AE3poKWN+g/18YcZAcVJ5eygoSN283n72Uo7+95pfxFnJG1
	 FnhwKkTTWKRGHvamYiVG1y0q8twJJrV1T8qEOloWXYE1y5JVhWi+4BVyORwdOJkWqdcKx
	 z8l8jkz307JDbijMznI1Vr1vpeeBwbimJ1WreZ60Y10WlBBQbbaRVhNSxu5ZECiPoag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098161;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VMXfPmb8ntKIYSolREQDKcWexf2jXlpHuT0GJZNx5kY=;
	b=RKHx1jgQCzX5E++NMxRAGT2qGNdrsyYT7DnjlzKPX//8vxG36ZCKW4YkUgypeDq/b/Mh
	 hjxEdc96gnGPK2cdG9TcBub/n1SrbN6JN8k3coUG116n+H9MxfMlasdyuchYmZHqO1Edu
	 EOgjn2Va61GC2oZkXQLSo/tMZYsEe/QjBfnWkkdF3qw0YHXIAEz6G3JgorqbKHS7hrZ8J
	 BGS1ty0x2JkdpqY7Cll4nhxSByxz9ArWEAtN04r/fHh/X4cepDBkzsqgGLPXJjQ/fBimZ
	 pUo00BrG02DAZ2jigBe0YIRhJLxj9oXGv71akcwR5T5WOEEN/S+AWIZO7UEPRk3BZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=izRuYng9;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039E0606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=izRuYng9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798098157; x=1798357357;
	bh=VMXfPmb8ntKIYSolREQDKcWexf2jXlpHuT0GJZNx5kY=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=izRuYng98YVHmxYDuAYkcKnlF5liskkWWM0vqTduHn3QvKVYvUnHu4+6tWheuPgx2
	 cr7N24nwIQExe4dQQjl+Y+EAoAsDCnSRm6aRkUxQiHjT0Anz/rPzCm4Sxfw7P3NPBJ
	 OjXvcHLpnthxMi9B/6nmQbz+OBefXOmBtGosGt3f/mYgbOlJ1ZPzWFcYPV1wa9mFWJ
	 zegnW898Tk6EVceAuG0DsXHaLgfa8ruh2BgUINiCkhTR+IG9AQiEfqHzHdB6E/fZtN
	 JlpyUXaTdONBpYQxK/+DFzs6WQ8zJj2yYrXpynAppffB7J3Iogt/jhFrpicW1zv9+Z
	 x4OIRoRMrWJ/A==
Date: Thu, 24 Dec 2026 07:42:32 +0000
To: David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, Christian Brauner <brauner@kernel.org>, linux-afs@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] afs: fix OOB kernel memory disclosure from a misaligned directory size
Message-ID: <20261224074216.2937889-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 088a9f672750afaf25ff84e65f766f2b8e85056e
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

afs_dir_dump_step() subtracts AFS_DIR_BLOCK_SIZE in a do/while
loop and so assumes the length is a multiple of the block size.
afs_do_read_single() only rejects sizes below one block or above
2 MiB, and the size comes from the server's status for the
directory, so a malicious server can publish a misaligned one.

afs_dir_check() then warns in afs_dir_check_step() and calls
afs_dir_dump(): on a partial block, len wraps around and the loop
walks past the directory buffer, dumping 32 bytes of adjacent
kernel memory per 2 KiB step to the kernel log indefinitely.

Bound the loop with `while (len >=3D AFS_DIR_BLOCK_SIZE)`.  Full
blocks are dumped as before; the partial tail is skipped (dumping
it could itself read past the buffer when fewer than 32 bytes
remain).

Fixes: 6dd80936618c ("afs: Use netfslib for directories")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
Verified on a KASAN kernel (QEMU) with a test module that calls
afs_dir_check() (static; driven via a temporary export wrapper in
the test kernel) on a directory vnode with a misaligned size of
2148: unpatched, the dump walks at least 0x97800 bytes (over
600 KiB read from a 4 KiB buffer, still running when the VM was
killed at timeout); patched, a single in-bounds block is dumped
and afs_dir_check() returns -EIO.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the issue, the fix, and the
test results myself and take responsibility for this contribution,
per Documentation/process/coding-assistants.rst.

diff --git a/fs/afs/dir.c b/fs/afs/dir.c
index 2010e176a83d..70943a1f336f 100644
--- a/fs/afs/dir.c
+++ b/fs/afs/dir.c
@@ -117,14 +117,14 @@ static void afs_dir_unuse_cookie(struct afs_vnode *dv=
node, int ret)
 static size_t afs_dir_dump_step(void *iter_base, size_t progress, size_t l=
en,
 =09=09=09=09void *priv, void *priv2)
 {
-=09do {
+=09while (len >=3D AFS_DIR_BLOCK_SIZE) {
 =09=09union afs_xdr_dir_block *block =3D iter_base;
=20
 =09=09pr_warn("[%05zx] %32phN\n", progress, block);
 =09=09iter_base +=3D AFS_DIR_BLOCK_SIZE;
 =09=09progress +=3D AFS_DIR_BLOCK_SIZE;
 =09=09len -=3D AFS_DIR_BLOCK_SIZE;
-=09} while (len > 0);
+=09}
=20
 =09return len;
 }
--=20
2.51.2

