Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944169;
	b=vddP8fjjSkuL9pB9nj3wTiHceBac/PvEFm7nbb/SASwihytoLuCphEelp/nOu/zrGP2m
	 5y5B9CkVQ579WvuP6P2CdToGkhANWf0rRAzJfE7gboU9R0L2EtM0+P2RUITLcn6nEDsnb
	 J/8jUpMmpuSZZRRjPM1Gm0oe3aVoWGkWAiMyJgFfRfCOXkN1lTfUvUSIBnyAkcQMGsZMc
	 Qj7cPcCDHYQ8My1Bpuoi2Db2x9w+SNUpiZnPtfa9OkXcqAE+YREOFWA6PUhUFLVcR8lZo
	 iqJmnxygQu+LQurvaBSGYmAfqA8UnDMm6gWY4GRdvarb78XVwMUQe6kIghKYKK17wbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944169;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=6ZNDlzOo5ONFIz/l1Wfu30CkqkqyY031AgEUctMJpRo=;
	b=tNu6AULqgdu8Cz3406Vemzt3cPEQbqY0BeDO2pvg9vIsTv2KfruzeJzsaDsmYVeblUNf
	 WOI5VZbE/hQUILwYNvIx2lh81t4SfM+JJbf9v3l3RSyHqZF4Zs76eDC6PurrvSWtYPNY9
	 +Z3BAHJ2ELlkQCbNbtIjnjqUxNxOea5Lb1ihfAwgE86jgNXVw0iqLlY/EQN2pojmiY4fr
	 RHZYeOOjWIOqJQI0tqnlYU9PWv8BBFOK5XKJl9iQd6R5Asee2bYJ6yjct8TH9QdC1C/TN
	 ARkDMZVBZb2ChprBXyYBVbIamZ57uqIAlSdk7grDRN7n0u46MRstMWN0649pj7RJa7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+btPi9U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB63606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+btPi9U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91ADC1F00A04;
	Thu, 10 Dec 2026 23:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944168;
	bh=6ZNDlzOo5ONFIz/l1Wfu30CkqkqyY031AgEUctMJpRo=;
	h=Date:From:To:Cc:Subject;
	b=c+btPi9UM8WJ1E1kZw1pcsLXmKiSu7o+/JnrLf4DEPkBNQR3LxEieoE1JImpSX21T
	 q85qgx72oUJ0go0XESMjiu729dscpmUbopZddYBn5BCD4vlzZuvo14KiPD4NvI8pwg
	 h1inZjm0Xcy2wEMCSqywiHZily96hFkJ0V2nrzIgt+jCt/EUlsUGGlMpboVhu+3eZP
	 PDX2f3i1TfxMo2Qwczq4efh2Td7Eu/dHIRIOhhXmZs6V8Tcfi2rqhqgsncqhDUIJMq
	 9YJiOQMtLJXY6LOpKTu1Id9mVJLAKb2T244qX7KPXbt6IxLVt5p5GcTkhN98Xjuyat
	 WNSQfZrZJ5OCg==
Date: Thu, 10 Dec 2026 23:09:25 +0000
From: Conor Dooley <conor@kernel.org>
To: soc@kernel.org
Cc: conor@kernel.org, jic23@kernel.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 1/5?] RISC-V soc fixes for v7.5
Message-ID: <20261210-skillful-opt-ab6b1eb1680b@spud>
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
	protocol="application/pgp-signature"; boundary="NKk1K59A1tZce7Px"
Content-Disposition: inline

--NKk1K59A1tZce7Px
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hey folks,

This is basically a fixes PR that never got sent because I never got a fix
that I deemed required sending the PR post-haste, and can be merged as a
normal part of the merge window.

Cheers,
Conor.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git/ riscv-soc-fixes-for-v7.5

for you to fetch changes up to 6fdd47bf37367d2b5fa4318a8ab5b7477e71c8f0:

  soc: microchip: mpfs-sys-controller: put the flash device reference (2026-11-05 18:38:35 +0000)

----------------------------------------------------------------
RISC-V soc fixes for v7.5

Couple of fixes for drivers that probably came people using LLMs or
other tools, hence I judged to be low priority. Two for SiFive's ccache,
one for the system controller bits on Microchip's PolarFire SoC.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>

----------------------------------------------------------------
Avi Weiss (1):
      cache: sifive_ccache: propagate IRQ count errors

Wentao Liang (1):
      soc: microchip: mpfs-sys-controller: put the flash device reference

zhang jiao (1):
      cache: sifive: Add bounds check for interrupt count in probe

 drivers/cache/sifive_ccache.c               | 10 ++++++++--
 drivers/soc/microchip/mpfs-sys-controller.c |  4 ++++
 2 files changed, 12 insertions(+), 2 deletions(-)

--NKk1K59A1tZce7Px
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxsxJQAKCRB4tDGHoIJi
0mqKAQCGpWfGNzsESFVJ8wKQ4LR1Jc8DwqEqY2vvQ9EaJwCSvgD9GhHdf/eXi27u
MmYqz74phiQamSndZJx9oKYrEqcQiQc=
=FyBp
-----END PGP SIGNATURE-----

--NKk1K59A1tZce7Px--
