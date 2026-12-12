Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058969;
	b=MejzX60ermiZm1mNj5lSS6zLhXhgJzN1Fwu79cehKi1V/1bnBGJd9H55rMokBASpHoRP
	 2kvWZbAYES7CB4WtdXhqJN4RP8+VYrs5n0CrV2iqH0DUwepZesR7Z9+gEqVLWkvPDGWfQ
	 Uqlt3U9QL2Pjrx8PoxLFh+G7qY3fiWqLfJw+afeMA9b5n9jrSiwhnQOhurpeqidlUDzgu
	 wm2uFn/M/5DcxfVgPcTgSC6KEXRdYhuL9OUTVMowWRCgidznN/mOZjWLxOqPUuBtZvODB
	 g1K9HIQ2hgH7PNgFcRHVfvc5rFApspOtRLSoZmQVjyMC2zU0aBccGeDoJDjWsWqHhoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058969;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Mj5gWy9pMxEEG4ikmk+ga3thTAWrUfk84lsjuabERqk=;
	b=nwI5e4diB0HEXo6UebpjVx0UfQluH1iz5uHXjLkd/LlkLS0hAOuFaftwEkLDb28p7UYS
	 I5klkHUP1ECpmxtW8Z+CdtKzPaVO32AybYS/GRLH2hNf3U2PsdgYs0D3Jm5Z3IK5Oa88X
	 oTjZjr1VuoUKQG6fD74YDZEtmPXmvm9ixFfNrR13KAUyVRwYJUVa1EE0WkG3ynRVUkYPK
	 NKtOKpJPVwduSp8ki0NSsTlpt8kPF9GPKt+hec2fvhVGuTzRIVruw23t/hzfJoumhz98y
	 wk6HzfAwqFzv9zSSa1l6hrUjFSTnOyCjcKAhf0GppmXSTIVKgnYVhGYRhYByUA7GGhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=CSIVyWTs;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A12606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=CSIVyWTs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797058966;
	bh=Mj5gWy9pMxEEG4ikmk+ga3thTAWrUfk84lsjuabERqk=;
	h=Subject:From:To:Cc:Date;
	b=CSIVyWTst8G/rQv4Kenikb7SxxfAo0vuhvgoXtcwjNqZboC77gBhZIvdI6qH9pcSP
	 MBCLWbuCULSLgFRltJQkLFmXFKNniegC49I5kzLhC4YNXwJeORJHvgxrxZpZAFiK5P
	 2xGeo/wzvZzgktv4t54tAd7CmgXcEypR3oBeJLwQGPvSea7tn1Dg2gks9t7iCiBQET
	 dWG2vgXExtDV4FF/7fakr2jXJFr294vofSSdwArfhWrbuYPcSB/jiT7zpGLmCqbTeF
	 ec948ZJXaPAHmGMfV7b9q1q+iSX+0l9cm+Vdx9EHExYSYhiBMp1FhffVf0mDooToxe
	 Ik29iWT36ncQg==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 9D7A060866;
	Sat, 12 Dec 2026 15:02:46 +0800 (AWST)
Message-ID: <a19015d03d889bffd20be3c6d02d0a24cd2cbcb2.camel@codeconstruct.com.au>
Subject: [GIT PULL] nuvoton: First batch of ARM devicetree changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc <soc@lists.linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, openbmc@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:32:46 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello SoC maintainers,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/nuvoto=
n-arm-7.5-devicetree-0

for you to fetch changes up to ab4a5520322a625b314febfd7d695424097fc2b2:

  ARM: dts: nuvoton: npcm7xx: Add nuvoton,sysgcr to watchdog nodes (2026-12=
-04 11:52:50 +1030)

----------------------------------------------------------------
nuvoton: First batch of ARM devicetree changes for v7.5

Only a couple of fixes this time around, for the PECI and WDT
controllers.

----------------------------------------------------------------
William A. Kennington III (2):
      ARM: dts: nuvoton: npcm7xx: Fix PECI controller reg offset in APB
      ARM: dts: nuvoton: npcm7xx: Add nuvoton,sysgcr to watchdog nodes

 arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)
