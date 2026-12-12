Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058327;
	b=q6DNQRHuQMtsbammla+peSLLafGlYlopUopzbptMhxf254WkI4dm0PQhcQxMzme3x45g
	 IJlgX6RSwKy85jEAu7LPXkB5KVG4KMhspzIpg3aVaVO36fpCFNobUT0sM1S3IVXwHfv12
	 IdhMoVLlRSh7PfAbITU3KRasB3HzzwhVFUnQFrbf4v0zBBXjQuMkhbQiZjdl51BRG+VO7
	 xj4Wr8IRqTo2piE40hH37GJ1vMNotVUTeoUCeJhQTLzS9ke/DJbspv6g5ZEeABCV/Jk2N
	 G2BFJGYwWyfNKFacBs/qKSIFzz87yeFNIJZD8t4u1QpwbRfH82sERIyC7yq40/LCC0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058327;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=TsGRCRQvKUVSPH9oYMPeJOZUKz4TzQ0tm0YGa7v2keo=;
	b=HTVRpBJNwJWZCGJxA3Zg5XaWGFcDyfP4CocdBuxPyfr28Yg3t9SdLfUmVRbJ9K2g6/r7
	 LFyf5RsinZ6AktBwKvJSG8amu/fpLAiAXFNvJ8u4h+xw/mNAluDsIOxF2iaZfEnCpupxh
	 Zx70aXpV5E4IUd7BXLUjjkZDFfqck/+Zi5VbpWue9r8UuQ4IeiPgUD0iV1114sOgbEepB
	 0fHq5omiAyBcFGecXeih3pivsKYGyeAw6JiuiDiUXRb/eOY8eq1d0uNVfUzBOmqOO+Ly0
	 f0+7nPGsZN36sGjbwD+Eh1XODcefbgG4zesMGQjdGm65W1xBTN/BJuGaaa9I5ryS6Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=a4KoZCHD;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EBE606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64EBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=a4KoZCHD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797058324;
	bh=TsGRCRQvKUVSPH9oYMPeJOZUKz4TzQ0tm0YGa7v2keo=;
	h=Subject:From:To:Cc:Date;
	b=a4KoZCHDDekjUMqkTIrqlVBRqUJIi1vcNgGAPoghosDMWY4AZ/fd4idIJveG4EooV
	 Aunp4elIMS0LTgVA/mixAyWvrGQ82zFvEdcN7qZIRzu2WiVHc7bplH9+sTuWAsPOo3
	 i8y83xaDIuvmTHzE2wu2qGxobrJmaHzhAcfelkEr3I1x9Lc3xHEMET3na2faEUdTlt
	 3UHDFbo0aOPwXCeA/SaEBXJFBqyCBrPXPspid1hC/6PAS+LypIqLijzHFYKH1/YOWv
	 KqPp98dz6u3lxO9GTVsb1rq1+X1YFKlAcrRtJgNwAmvksAsGBmEtyveD7rA4MvhIGs
	 /qGrwpwPR56zw==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id CD1B860866;
	Sat, 12 Dec 2026 14:52:03 +0800 (AWST)
Message-ID: <08cf881529c9edc4797efac85cc5f627b7894ef1.camel@codeconstruct.com.au>
Subject: [GIT PULL] aspeed: First batch of driver changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc <soc@lists.linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:22:03 +1030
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

A small one this time for the ASPEED SoC drivers.

Please pull.

Andrew

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/aspeed=
-7.5-drivers-0

for you to fetch changes up to d44af30861244de025488fc7f56f54b6006caffd:

  soc: aspeed: lpc-snoop: Switch to __nonnull_args() macro (2026-12-08 17:2=
1:12 +1030)

----------------------------------------------------------------
aspeed: First batch of driver changes for v7.5

Just the one tidy-up, adopting the __nonnull_args() macro in the
lpc-snoop driver.

----------------------------------------------------------------
Dmitry Ilvokhin (1):
      soc: aspeed: lpc-snoop: Switch to __nonnull_args() macro

 drivers/soc/aspeed/aspeed-lpc-snoop.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
