Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211947;
	b=hhVhro9sHNa5sH+7GydcSOBI7Mt6Wnck38sWi7CTxbPSVqMvvFUKer0dkQPtA3XRLnic
	 l5ncCu6zS12B6QPd8Iy7Ywk2sleJSVk/vkjwKafLDn0tBrCsvEaZOTGRT1HV4xJiW3wPO
	 LauJ2jCMtDaIP0zO7joO/gyPtj02VEUwJTGA18nLkWNinVoKbizEEWlix6TXwSEz2tHbc
	 aZSl5c1CCRlt13I4y7aAN6LGW7178EwfpCqeqFeXUoEpZFdU1fhN4nvZCjR8XOz5F+JPs
	 9NbzEHOtvs4oSUTULSiV+rU7h2i7TOzDsrex+djEP6gSrXucW5a+mx9I4QeghbIWsvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211947;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=igenSIaYi1ap+jubdVjaj+IBo5x5mGdiHvIzrLu35jw=;
	b=jdZBrfL7PjVbJC0j4AItSXuv4hPadm3m3cwtsOayRaNMWDgH6BplQG0diJ3y2yE2G7GI
	 NlF7sdd5VkG5M18Jt8KXGDpdY3Imu8LLOrsVof6gLqTgjkANyARp5uNqUXOg6LxHAS/82
	 BMCMlNsUiQ7qJUZVKbj6FZkGdphYbPqMrgZr6IxZr0h6r9ELbOSRhPvHmmQ1bSDTa0ckF
	 7y7KvtwAhaTGd0J59nXtdhB5/c7KMafo8YofLuxpYskUKblqwCBXZThc9Scudrlzk3SSk
	 hJdpI7hb/vaFFS9amkrMapdJTFToiNY88qsD+29MWTeZ/U/Dkny/C++CgotmvCbvptA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYGPQ39n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF2F606A31A;
	Wed,  2 Dec 2026 11:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYGPQ39n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0AC11F00897;
	Wed,  2 Dec 2026 11:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211947;
	bh=igenSIaYi1ap+jubdVjaj+IBo5x5mGdiHvIzrLu35jw=;
	h=Date:From:To:Cc:Subject;
	b=DYGPQ39nlDF11Wt5xp2f2GAS32427Tj06LuPJLrVjC8FFoyW2ktE0/m8DgmvN9CgG
	 2PdZaUnnCy0gEkEJ+3sKfBdUxLB7/kHzT6mnvQUVY+gMVN5GpjowWQRJZH+MGt9uFP
	 VEDMvq6pkm0z8i9RifuLTijScpxefQRw4rzSgtPKMNCS7717qXh0xLGIdrsWKnFn53
	 cuzRxJF/qWkpsWgp6+L/rqtPS7k0mjmGPmLSSB03UEXhhBnNFbPAKO8ByLnFViHjHY
	 TdQ9Ups/1jPHEe2V5+nENZiEKpgRYhbGg8OtZLRZ82CAwIrcMxFaZhGEryXO6xtSRt
	 pEf2/KMK4Y/Rg==
Date: Wed, 2 Dec 2026 11:45:44 +0000
From: Mark Brown <broonie@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the vfs-brauner tree with the
 vfs-brauner-fixes tree
Message-ID: <axAE6J8S0H9K9rZs@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="x6FgvomrRCxgtYZS"
Content-Disposition: inline


--x6FgvomrRCxgtYZS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the vfs-brauner tree got conflicts in:

  tools/testing/selftests/filesystems/mount_cycle/.gitignore
  tools/testing/selftests/filesystems/mount_cycle/Makefile

between commit:

  7803f38d139cc ("selftests/filesystems: check that ephemeral procfs files =
can be bind-mounted")

=66rom the vfs-brauner-fixes tree and commits:

  e0858b3e72f01 ("selftests/filesystems: check that unheld mounts are gone =
after umount")
  920006640779e ("selftests/filesystems: test the removal of a name that is=
 a mountpoint elsewhere")

=66rom the vfs-brauner tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc tools/testing/selftests/filesystems/mount_cycle/.gitignore
index 514e7295abb4b,447236307d082..0000000000000
--- a/tools/testing/selftests/filesystems/mount_cycle/.gitignore
+++ b/tools/testing/selftests/filesystems/mount_cycle/.gitignore
@@@ -6,4 -6,5 +6,6 @@@ mount_cover_tes
  locked_handle_test
  nsfs_rbind_loop_test
  overmount_ns_file_test
 +procfs_source_test
+ unheld_umount_test
+ detach_mounts_test
diff --cc tools/testing/selftests/filesystems/mount_cycle/Makefile
index a2afe7090556a,e541ebecadfbe..0000000000000
--- a/tools/testing/selftests/filesystems/mount_cycle/Makefile
+++ b/tools/testing/selftests/filesystems/mount_cycle/Makefile
@@@ -1,6 -1,7 +1,8 @@@
  # SPDX-License-Identifier: GPL-2.0
  TEST_GEN_PROGS :=3D loop_cycle_test unmounted_tree_test overmount_reparen=
t_test mount_cover_test locked_handle_test
 -TEST_GEN_PROGS +=3D nsfs_rbind_loop_test overmount_ns_file_test unheld_um=
ount_test
 +TEST_GEN_PROGS +=3D nsfs_rbind_loop_test overmount_ns_file_test procfs_so=
urce_test
++TEST_GEN_PROGS +=3D unheld_umount_test
+ TEST_GEN_PROGS +=3D detach_mounts_test
 =20
  CFLAGS +=3D -Wall -O2 -g $(KHDR_INCLUDES)
 =20

--x6FgvomrRCxgtYZS
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQBOcACgkQJNaLcl1U
h9AZ7wf/brca/c2XWEQbYl8KfmV2L6MD5VAcTcMyV/hz53rRKZmY6EBQ69OPG6Ck
1JZt2QZAx/5xyaMK8l9BDypRjjt3KlTH3Qi5e8FFddliiFLE8wiQ5T9xLSTzm3vr
x03dZ/XsVNcKH7lfEnq7pyuAIgjpkYYVQUnfPrlAjBF2+bF1EEb70ho+Nk+OZa50
LiaTiZ7W35RrZMMNmHBt6pYE9e85OgXbNXibvxJfliOkuyci/ZoOQ8NTlPVvbvqA
m678i2mVzx6eXPPY9r5zBxaAZGq82KZbFgTUfphhkN1GWHHt6YZeKIZTj2VQH0Gk
MEtRvy6Jh4hUgpvQpSBIBjeI3VqZ/Q==
=CnlO
-----END PGP SIGNATURE-----

--x6FgvomrRCxgtYZS--
