Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051394;
	b=sSPXHD0NaIUFrh75pd+ivb9RzyZMY+xHd0Jkrpblj09jAhHXbceYZFgg6fzWM4C3P4ey
	 vtSqND0M4cgy3s0UcqimOlT+j7XQLdVr9CmFrJDdDH5O8wQ6HNVwUT9p6grrH/F5dmy7k
	 MyKFo3M9jkIErlFcskkN+ekwL7XPW2DpwYrC+Jf5eTzeEKuzQgb/AyrQ8bbhnuT2V9xTV
	 FjD59ROYr0LmoA2mLxnKpXsoUAdA+bhKww+gkCkSNs08Jxxr497/c5ApW+El8Pfxqcdpv
	 nJHQzcrhJmWjUsKIvN6wzikTTnOlfjjN5mKkgJlSnF6/bDVKxaWwuJJptnXpfH3o0sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051394;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=boK2XKuAPnivxN6mtQepvagOUQ07cCPMlR2zHaK8h5U=;
	b=nzMUqNqJW8ebZm3yYwl1f4DE2ARureENb5N2A++O4UWYITuMDpzJBTy3J6FlLmMEpnis
	 h5Y9teDb527yGloNDPYlXdNxh0RVFnn9LXclM/ku7YxHeChxgCug7YLmAwQewMcQrcqQS
	 ZHLLte782VGIaYch1sewy11lLmrUixo1Hdbm/VN7B/PI+gyXFLB5zKz3ur+/M0tBJ5WU0
	 3WFyEOZAVmHRiqAhvUa3XXl2RXmQTrbrmYz1SKeJwVXLH+Mppt6oPbRCzzYBquX/ZZQ7e
	 Zl9PPKhALSeM11Uv9D6q5wTMKIcznPFSB0znd21jVnt+wLNY2I8QF3U8uq4AbAn1I2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGBT4qlS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60409606A31C;
	Mon, 30 Nov 2026 15:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGBT4qlS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B10D1F00919;
	Mon, 30 Nov 2026 15:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051394;
	bh=boK2XKuAPnivxN6mtQepvagOUQ07cCPMlR2zHaK8h5U=;
	h=Date:From:To:Cc:Subject;
	b=JGBT4qlSjSthHUWu2Auef0csuyq9ya+EpYJgGhaBPn8ZwOfMPbUVaC2WR99Aelc6q
	 LtKXzR7mEmoKyk4xxITonPE7IAuzWZFaapS8XTAOrPy80inGRqfvQgt5C9eeUxeepq
	 lnZ5GFGv9lYQ24f3fQb+A557gG4vYbjG3A/gpaW6USjsndHvxwjl83EFs8o8nXrR+j
	 662Q+5ir6U2iQwSo1ZUyTS7MApn2drrrkL5jaiOm49flJgt33y83Hj3FANX3yeSLfK
	 rylG5Ju9NemcLHQRuzaGMG/BwuxBLMcL7Ovwo0QGh5mwRkRLIcnud5lMU2Z/XzMAdN
	 mXr53YruYDnmw==
Date: Mon, 30 Nov 2026 15:09:50 +0000
From: Mark Brown <broonie@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the arm64 tree
Message-ID: <aw2RvlzRomXViNR0@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="JNQd3vmAWR5uqQ0u"
Content-Disposition: inline


--JNQd3vmAWR5uqQ0u
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

After merging the arm64 tree, today's linux-next build (x86_64
allmodconfig) failed like this:

/tmp/next/build/include/clocksource/arm_arch_timer.h:113:13: error: unused =
function 'read_sched_clock_is_arch_counter' [-Werror,-Wunused-function]
  113 | static bool read_sched_clock_is_arch_counter(const struct clock_rea=
d_data *crd)
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Caused by commit

   71c11e8be95d2 (clocksource/drivers/arm_arch_timer: Add read_sched_clock_=
is_arch_counter() predicate)

(it's missing an inline on the new stub function).  I have used the tree
=66rom next-20261127 instead.

--JNQd3vmAWR5uqQ0u
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNkb0ACgkQJNaLcl1U
h9CS4Af8CM8XcBHqD44HO4CuEHifpUlISoKRv7QC764GYFp1jL81mN/0RUDh+Shi
TkuyDo44Y9Ah3FitfcVVYOYFuNOX+KuXm9PPKdjDrWZF0TjBmnXRRqf0U6HNtZ5A
6ludY/OLUEIM3bP7PRmDOFKKIQ9BmSFFOlAmDXbucaW0D4KeZrW/UKhZPPGdjPAT
cOKDXGNvBuUby1sBpWQ/edUhFb0Wr4JSJlnLemw6rQbN8iNbdAeFXTDaOGNw0PSI
k+yUuJ9LF6EZpu5tJfxyaDROwo0IvZazk3Dje90fyHd6VlANQrcsjJJwoOxVBDUt
47qy9fRugTHPY/5o7aGEgQ76cZ6EsA==
=y4lW
-----END PGP SIGNATURE-----

--JNQd3vmAWR5uqQ0u--
