Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251250;
	b=pbhwQT8h8SIlQbXUQFZu0asEiuTDT/VxQKa171ivkScg0egJK0r4iuyoPFFt4EAjSj8s
	 ShEQpenJv9EP9MtJroCZhvL8uGoaqq8W6sZfyMDktExpE/NzsT+F4h0U4pJtsyjSFvHmv
	 FtTvYQNpP8Iz6xHxV6dJYRq8SctbyQYRQFA1OmjUZaI+BE7gP2MVcGm/4AbvBEaIH3n7r
	 sLg3QfMOU3id3j5bGz+oqP0zrOQNRGTuhfABKjwDE4rO1eR36i3SU+90tASBrANfrkh69
	 enCCOwmDfgFqzHdr52fEFBE6UFLa+hkUvl/AE1LJ9xPUkC6VNaudp+ZamuWn3hswlRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251250;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=134rk8LjDx8Rc7VVPI2mrQQAZEKEV7L7CVr7SST6gdw=;
	b=eTXJ4jfahTvrmr/EqgEM0bJ9KXaJBctTn8GEMIIPclm6BVYT0LERKt7boJPq95oBAU/B
	 UeaTQ0Dm4yS6rh8Du9apNMQMgHRDqMvRfnNsFtel/fLzxdR3dDxoYtrvCnkrssKHy3Bea
	 8NLL3JDT5kIASyrXqdM5qIv74alK4dYNjO//Ffl6yPGxNSEUYcN5QCeKK8bwrlTKUelqb
	 wv/D5/27g/twrzeGOAz2MGaDpo4hJCpuViOd656n2vX3UMMlydHOI/nmPtk8sAWjtrJPj
	 vZpsJF3qitnYQ/gUIgq7nR+v1sdgdkkALxxTngNe8956mKwP0SiC8i8pMhCIWcyqnCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJTZog3c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3252D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJTZog3c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A2BB1F00936;
	Mon, 14 Dec 2026 12:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251249;
	bh=134rk8LjDx8Rc7VVPI2mrQQAZEKEV7L7CVr7SST6gdw=;
	h=From:Date:Subject:To:Cc;
	b=oJTZog3cHpKSeTho5ZSYRwrXomYIqpKHutQpzQIrffyxniDvndb1CxQNADjsz89uA
	 Ga9NOGrRE51NGe0jKvrSHaNoKTIvFp55pZ+RgfZf9wR9Uxhmp86usxYYSnookbLLVF
	 mFbn8Qtl5E+peLQzlkGdPKDMkIiaWNYfKQcCL85MynC6oDSlKNdFqwcF3V2jh8OXCO
	 CfdHEUfNLejxgwjufM7EMFMLyrOoj1kEORDxgQ/VEsgF8gDs9rYhcZaKeweBD5D4mw
	 uahqZqWw0e8IWpJPwCRbG6rpFPc7R9zJ3l9fRgM0COxKOMaPMzvqoF5x6M8uUS8KJu
	 Y6t0C3Q7+UkEw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Mon, 14 Dec 2026 14:27:25 +0200
Subject: [PATCH] MAINTAINERS: add tree for execmem, secretmem and
 userfaultfd
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-weirdos-v1-1-699b26b65b3f@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMBAEf6Xcs0ETRdFfkT5cktWekFRy1Qql/
 26ij7PM7EKKIlC6dAsVvEVlzBXspqMwcL7DSKxMbueO1tmDmSEljmosomM+nYE9U7WfBTf5/J6
 u/Z/15R8IU8ub4VlhfOEchjalNE5pm5LJmGldvxF+0M6KAAAA
X-Change-ID: 20261214-weirdos-1ed2aa79ee3a
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 David Hildenbrand <david@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev

I'm going to start picking patches for these components. They really don't
belong to memblock or anywhere else for that matter, but having a separate
tree per each is too much.

Let's put them all in a special tree in the mm/ namespace.

Suggested-by: David Hildenbrand <david@kernel.org>
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
Andrew,

Here's the MAINTAINERS update for the shared execmem, secretmem and
userfaultfd tree.
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index b40ae4f070d0d..c35dec167c388 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17561,6 +17561,7 @@ M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Mike Rapoport <rppt@kernel.org>
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
 F:	include/linux/execmem.h
 F:	mm/execmem.c
 
@@ -17842,6 +17843,7 @@ M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Mike Rapoport <rppt@kernel.org>
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
 F:	include/linux/secretmem.h
 F:	mm/secretmem.c
 
@@ -17952,6 +17954,7 @@ M:	Mike Rapoport <rppt@kernel.org>
 R:	Peter Xu <peterx@redhat.com>
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
 F:	Documentation/admin-guide/mm/userfaultfd.rst
 F:	include/asm-generic/pgtable_uffd.h
 F:	include/linux/userfaultfd_k.h

---
base-commit: c27a2b8918178edbb28c3ae5ed0317f10ce80295
change-id: 20261214-weirdos-1ed2aa79ee3a

--
Sincerely yours,
Mike.

