Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745170;
	b=xtsCAlF1Vg0IiP1e7OA57B/YWhSGqUYdyzVlk+v8Csd441wfD4ZO1mDkAReGs92JMhmf
	 q08YmqLEi70MLQT0S3Jw/nKXOSh2D74Pc9SP2gjRHjTPHSr60uO7KuchyevTdb7GZQ+gl
	 TP9BGfR98/5ymBqYLVlysNjTYFU2+WCIsSol/R+lBr8CC8RL8Z1HlVaX27V7ghjv6UnmY
	 QI5oxucNyK5VOpLjI5TBCaNJjy7u0qOdCl1N7fKzkAXZ3O5cIEmwwfXmrHVWiIYWfwfBq
	 8yMIxBMGdZbT8Gfc6PjmY3MXmbycKuZoPezWIg4hI3EESA7s/mpu60W8kH+COfWQ+hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745170;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=x87/V6MtfeJAqPUx8s1tbsg7npxBiZwGzKbT/QBo7Fw=;
	b=N0BG6AoynY5Dk8uLNF9ikuaLuO1pvlovpbcwsFxtGGHRiEILHeXSr5EuUAqeOYD5VjhX
	 xQcuPGv7T0Ouh0lZq0gHYMyt7SS3S2lwffO6b0ltTDB/G/a/FhGvedynUIrEbi+mHrA28
	 HXGK87zYrJ0WVeqWEEHsK+dIUV/IOHbAB3W6dISkz5cmK3laR6VHNRS24c2XIwcgjxpi8
	 Q4Yt6djoXyxBbExyHD9c1Vmho+tF9NKFcSpqayH5Ji2VQscLEIO+NtAIH+m/qvekRYY+5
	 HY+Bx77IvWpMEGd4oar0M4yCE3piswOybWqm+gXTCNYaKn91Pm6+jRGMYRfiGKcTp7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHcxxoLL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73D5606A31D;
	Tue,  8 Dec 2026 15:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHcxxoLL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 231BA1F00936;
	Tue,  8 Dec 2026 15:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745169;
	bh=x87/V6MtfeJAqPUx8s1tbsg7npxBiZwGzKbT/QBo7Fw=;
	h=Date:From:To:Cc:Subject;
	b=hHcxxoLLM7Itp3gBVesw4UKVM0xpDf/lE8DwL4gm8mK25kkplFwvkaQsDPu8r3vvd
	 2ibJRmTVrRcJW26By3AtTXeDH7I9vL02XbjPWIFR0NNNPbRKqnmZDvNS+bbCW1CNoO
	 1iPGLuuvhUA3mXbbOp+GBHeiyzVlLX4MxGuIWuQ0q3g3cZmS6wsxykx7sQSiNS6rIb
	 TtOOgi+AxyWynCvn3PsKenzv3mbhLEmEqmV/WLuWp+lKSmReNIrTtA+DOq3YIv4gA0
	 6Pee/tu4VQg8vjMx9yicMrDGn4DJgqHXQf0Z0vAmRE+crnsL76He5YeyiXgzAPJdhM
	 jlI/UlEbmHclg==
Date: Tue, 8 Dec 2026 15:52:46 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 8
Message-ID: <axgnzp__HT7tb6ds@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="Org3jyFmcNuSj/u3"
Content-Disposition: inline


--Org3jyFmcNuSj/u3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

Changes since 20261207:

The vfs-brauner tree acquired a conflict with the btrfs tree.

The pci tree acquired a conflict with the arm-soc tree.

The net-next tree acquired a conflict with the net tree.

The drm tree acquired multiple conflicts with the origin tree.

The tpmdd-keys tree acquired a conflict with the vfs-brauner tree.

The liveupdate tree acquired a conflict with the pci tree.

The pagemap-headers tree acquired a semantic conflict with the iio tree
for which I applied a patch.

Non-merge commits (relative to Linus' tree): 16923


----------------------------------------------------------------------------

I have created today's linux-next tree at
https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
(patches at https://www.kernel.org/pub/linux/kernel/next/ ).  If you
are tracking the linux-next tree using git, you should not use "git pull"
to do so as that will try to merge the new linux-next release with the
old one.  You should use "git fetch" and checkout or reset to the new
master.

You can see which trees have been included by looking in the Next/Trees
file in the source.  There is also the merge.log file in the Next
directory.  Between each merge, the tree was built with a defconfig
for arm64, an allmodconfig for x86_64, a multi_v7_defconfig for arm,
an arm64 build of various kselftests, a KUnit build and run on arm64,
and a native build of tools/perf.  After the final fixups (if any), I do
an x86_64 modules_install followed by builds for x86_64 allnoconfig,
arm64 allyesconfig, powerpc allnoconfig (32 and 64 bit),
ppc44x_defconfig and pseries_le_defconfig and i386, s390, sparc and
sparc64 defconfig and htmldocs.

Below is a summary of the state of the merge.

I am currently merging 439 trees (counting Linus' and 135 trees of bug
fix patches pending for the current release).

Stats about the size of the tree over time can be seen at
http://neuling.org/linux-next-size.html .

Thanks to Paul Gortmaker for triage and bug fixes.

--Org3jyFmcNuSj/u3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYJ80ACgkQJNaLcl1U
h9Dxcwf8DMtWEkCySS/GrqIgeFVQ9OfP5vinASvVcegzvl/IAp9ZLWj57oluiGy7
bGzndw6eGAyyszclqU/q0d77hlxN7qH/lNc76Dho0cAmY7MXKE2HrsrBLXxPD3O7
qMDpNJZ74YKChJivvUQ2FfcxwhAS8Aulrn8fLNnuNDC8m7ZSPh6FsHIvx6FULPg8
S/nKKQScd5QEJ3q9wn2e4eegp1bFaGW0IULW/ENR5hFAbu6ZRCqv6chdmfjP2eO+
/OMD+a6JLhIifIhYRCaFXQ5WWCTPXAYgihwfdtZRfFqclqJ5kH2oqOdO8mKwlx6R
4lQLSpjVe7Uq5b95Dlbq7sRZ6YTIKw==
=8vng
-----END PGP SIGNATURE-----

--Org3jyFmcNuSj/u3--
