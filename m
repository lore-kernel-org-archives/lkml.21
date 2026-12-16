Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428775;
	b=gFDqAKOhd6wmP/6bKV3/Z+ClgU7sgBbErGqkdKdIrUoqtaMJZyc2tCJ8UstbFTsAC0Nm
	 8y24lCjhrnJaT/fn8PD5HoeJx/cUKqVfBt5g8penp153ECRyZ9NqP+qnKG+g4S9cY/3E7
	 IeSOZwiy1t+ql1w2rHpaTMATDDuf7LXn2zhz10DhbPy6u+pJPc6oNsEAflxlPR3uysxPa
	 oB3Y3gqNUXeN9oft8IBmOecdEwc9u54knwNAb2MhmSo/ag0R1uDaqwOd9+e9MhEufCiU7
	 ioInI0HJ17w/Z+LF2qOjGAXCrXzM/M+2O15DGZ1plL4MIco3v6+Klr0khWuIeD7lNLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428775;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=60vSLArdretPenhLTkGsqzU6dpEpgKh/9H1bOq7W1Ic=;
	b=WoeK7sKSZTxUhdi0Y9KUM75ChViEhKtRk4/metymOG/pJlyYR4dPTtPEpOiGZQoYLDxK
	 0Z49kotl1iSu3WEsgbU9RfdsgDQkgPfmEWKgvV10yikXWl+N9T2f+cY/SxHXJ5CsBv/OX
	 d53qyMq7nA3xsqhwCGhOeF2/ihquE+0LDnZtq3U6nhhdRA0atkOFuIaIQNPonM3Flc84o
	 SpTtBxCuYUFDIm+abjionVy6FOwrKdOimr9DqBQM2wSgFqrT+uX6gjoHm8mj4x00kVtX3
	 9Zz6w5vNPzyRWpDxqj2gcY5bqeCAi7EkyPl8zo52dzs7LMz1Pb84V+9ojWWKKMaktzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQXd6JMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A30606A32D;
	Wed, 16 Dec 2026 13:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQXd6JMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB7B71F00936;
	Wed, 16 Dec 2026 13:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797428774;
	bh=60vSLArdretPenhLTkGsqzU6dpEpgKh/9H1bOq7W1Ic=;
	h=Date:From:To:Cc:Subject;
	b=GQXd6JMQAiBleSnaENOPaabEP+qi0swG49bjM5Agt5OBKtPBSRmGQ/dNc7TvFU9fi
	 q+WV04aAPvHt0Bf+wl8JK0qVjySO7sS0gL1zZp0ObnHJiEEYRDRTh62/ZmT6WrYtK3
	 N69KyoreRHQRkZaSxasN77fIYHY8DUm1Ln1LNtXYd2ubnXi6h9EiPIuVKaSEu0SZyi
	 WfefZ3lnh/+lOhF8EeckrcjXSVgB9SfheE7kPk+LRgAG76dWdY6V0akBAr//jL4WDu
	 Y5/CouGkQGGc4OlBu7SPS+x+Ig+ru+p+rUYudUgtO627vCy8q4NtADUpzGDPy++WBK
	 g4UEyyx03O3vg==
Date: Wed, 16 Dec 2026 13:46:10 +0000
From: Mark Brown <broonie@kernel.org>
To: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: linux-next: manual merge of the liveupdate tree with the mm tree
Message-ID: <ayKWIoSwHzjlJlrn@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="3jdiNXHqv1GJMP5A"
Content-Disposition: inline


--3jdiNXHqv1GJMP5A
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the liveupdate tree got a conflict in:

  MAINTAINERS

between commit:

  af35ee2075c18 ("MAINTAINERS: remove inactive KHO reviewer")

=66rom the mm tree and commit:

  a7177cc5af244 ("MAINTAINERS: update mailing list for live update")

=66rom the liveupdate tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc MAINTAINERS
index 637b99be9848d,bbd8d7748bd75..0000000000000
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@@ -14608,10 -14430,8 +14608,11 @@@ M:	Pasha Tatashin <tatashin@kernel.org
  M:	Pratyush Yadav <pratyush@kernel.org>
  L:	kexec@lists.infradead.org
  S:	Maintained
+ C:	irc://irc.oftc.net/liveupdate
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 +F:	Documentation/ABI/obsolete/sysfs-kernel-kexec-kdump
 +F:	Documentation/ABI/testing/sysfs-kernel-kexec-kdump
 +F:	Documentation/ABI/testing/sysfs-kernel-vmcoreinfo
  F:	Documentation/admin-guide/kdump/
  F:	fs/proc/vmcore.c
  F:	include/linux/crash_core.h
@@@ -14971,11 -14792,13 +14977,12 @@@ F:	tools/testing/selftests/kexec
 =20
  KEXEC HANDOVER (KHO)
  M:	Mike Rapoport <rppt@kernel.org>
- M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+ M:	Pasha Tatashin <tatashin@kernel.org>
  M:	Pratyush Yadav <pratyush@kernel.org>
- L:	kexec@lists.infradead.org
 -R:	Alexander Graf <graf@amazon.com>
+ L:	liveupdate@lists.linux.dev
  L:	linux-mm@kvack.org
  S:	Maintained
+ C:	irc://irc.oftc.net/liveupdate
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
  F:	Documentation/admin-guide/mm/kho.rst
  F:	Documentation/core-api/kho/*

--3jdiNXHqv1GJMP5A
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsiliEACgkQJNaLcl1U
h9CDYggAgCZaUF+eplUiKh7/G1tRnsdOeBrBak/al9aWr4qSWQR7yB+W8e9UB2tG
v7kigf7colmyHjCVbjPU42+QazoGJIY2lJEe9j3sdK8+MhXzleMHh/eSn2qIrxJk
nklN9t6amsTwvZsv+jHpCMpr0fzYH7YIjwZyXFR43JlIqvKNRKbfmiv6OviO0D8O
o0X4/s7Bm5HuCbASSggT7aQ7hQmvMAP9E4QaGWVNI34F/zKYiDE0VRUJqY//QgOY
+jWLO6p6g4I2LiG7IZLlqGP+/USO3EKkiMfzY1XAZMVTKM8jmpISBypc85nJzUQi
LNtF/W9w1KyMY+XIg7rO7JC0+l/MKw==
=CSw/
-----END PGP SIGNATURE-----

--3jdiNXHqv1GJMP5A--
