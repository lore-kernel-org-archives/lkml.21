Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057500;
	b=oaOL565gJitlQvxU53zBr06fhhbf+VuCg6BFPcAxyzhCSCXOgaCPMR1//G2GAtitj51d
	 WV6df9Kykr0vrnYDN8yMkHrFy4WTwWaX1LYFmPK7sT6FAvXrebfvgLIMeqQtiaEc+oJgd
	 X7j2nBnY8Kj+5egjUYdPmPH7cl0w9KiynrC92CWZyeoTVgjiswMInqlYOPn+9Ftg8QqAE
	 mp8ITc/Z47nIeCDG7TuCH7NlC12t2Cn/Zo2MNSa5M0xSirpIAMEGZ00mWjDkJyKN8VTy+
	 aMM/JspUpX4tSZP1KwUqSNEIz1KgPqgpSMhkLvm0qsXhs/JHVCezSjLskU0JJzXFXRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057500;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=RrscvMjy8YndOeEcdCZVae2MKURrneA5H3IY8RQ2XNs=;
	b=sBuqnpkWWMLT3QB/uew+ettTVYFKRrcvF0OZFptdYFHpNj8PmpUAQXud+YbX5gzbvjaO
	 9sCy4o69g6ZsKdjszNKMG4c64CJbIxPj/jrt4ijvpA4bSjHQE72hlrVSrq8ovOoP/HhmK
	 yhLUvw7Zl1anxw89D7D/CtqbhsXsnC/sx7ojZn9ZkEBZ/p+Cgj+56fBqeCAytKJvi6iCN
	 1tVB1fOgO2pD3rL9M0baHx5N6I41Lo2sHqRH8VdEBCN/F+oPaOUJzMtueYW/HUH9jF8Vb
	 GNiym1URQy+9uK8QLc3jM+r8U4e/4OaKkSXCvx4RbokeUfxag98sauNtfnj5P74pEBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=I0Jy1vdm;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5173606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5173606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=I0Jy1vdm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797057497;
	bh=RrscvMjy8YndOeEcdCZVae2MKURrneA5H3IY8RQ2XNs=;
	h=Subject:From:To:Cc:Date;
	b=I0Jy1vdmKOmLQ+NZ/Qu5t2wbDnVeBBknNNLQe/LrNLAKVk5qtg6mZqN7t90zzmISj
	 1YdamkUc2rez62JwN2nds6zAu78a1wq4TZZbEhRdZB/RV8KaZ2zZiDEc/1k5B2Aqc8
	 fQ93bwelhRL121Fa352UtkJk9V9X0KvqmvJnkXu/GuqUSMHD3lCafNN9ANBTdeMx37
	 b45iR24cbC/POc73azBvkgYutODHVRAmnRMQhbBS3a4bvRAi8O4H7TN8U+opP4FZ1v
	 nBbj5vqOwUcnmHEqKaw9Bve9mIXgsp8DjQuM4o5MHhO8Vz0BqKNTbwkXX6wagnOzgS
	 LxnEkTrBgVBZQ==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 4383B60866;
	Sat, 12 Dec 2026 14:38:17 +0800 (AWST)
Message-ID: <16cef29f19d4844fa4817c7c05405a7b19fd34a6.camel@codeconstruct.com.au>
Subject: [GIT PULL] aspeed: First batch of arm64 devicetree changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc <soc@lists.linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:08:16 +1030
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

A couple of updates for the AST2700 here, chiefly the EVB flash layout
change to accommodate larger kernel FIT images. As discussed below, I
feel this is less drastic than it might otherwise be as it's only the
EVB that's affected, and better to tackle it sooner than later.

Please pull!

Andrew

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/aspeed=
-arm64-7.5-devicetree-0

for you to fetch changes up to 5a0befde4391369359c16ea3884d55b801ff4179:

  arm64: dts: aspeed: Enlarge AST2700 EVB kernel partition to 12 MiB (2026-=
12-10 09:39:51 +1030)

----------------------------------------------------------------
aspeed: First batch of arm64 devicetree changes for v7.5

Significant changes:

- Enlarge AST2700 EVB kernel partition to 12 MiB

  The 128 MiB flash layout of the AST2700 EVB reserves 9 MiB for the kernel
  FIT image, which is no longer enough. With the LZMA-compressed kernel and
  ast2700-evb.dtb built from mainline at v7.4-rc1-132-g05441d697f7f using
  aspeed_g7_defconfig from ASPEED's SDK [1], and the phosphor initramfs fro=
m
  ASPEED's OpenBMC SDK, the FIT ranges from 10.8 KiB under 9 MiB to 69.1 Ki=
B
  over it across GCC 13.2, 14.2, 15.3 and 16.2.

  [1]: https://github.com/AspeedTech-BMC/linux/blob/76457d3afe2bd4022ca82dd=
9eb8fc48b84f0e9ab/arch/arm64/configs/aspeed_g7_defconfig

  The fact that it's the EVB is a mitigating circumstance for the breaking
  change.

Updated platforms:

- AST2700: Add reserved memory regions, fix ADC trimming by specifying sysc=
ons

----------------------------------------------------------------
Billy Tsai (2):
      arm64: dts: aspeed: ast2700-evb: Reserve coprocessor, IPC and VBIOS m=
emory
      arm64: dts: aspeed: Add syscon phandle to AST2700 ADC nodes

Chin-Ting Kuo (1):
      arm64: dts: aspeed: Enlarge AST2700 EVB kernel partition to 12 MiB

 .../dts/aspeed/aspeed-evb-flash-layout-128.dtsi    |  6 ++--
 arch/arm64/boot/dts/aspeed/aspeed-g7-soc1.dtsi     |  2 ++
 arch/arm64/boot/dts/aspeed/ast2700-evb.dts         | 36 ++++++++++++++++++=
++++
 3 files changed, 41 insertions(+), 3 deletions(-)
