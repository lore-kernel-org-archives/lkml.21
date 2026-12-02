Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.42.104.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203278;
	b=HYtwujvC1Io5Oo1pGT+Yc1C370z4DxurSuuI5m1tVLctRsnuLRvDghnjc2fVCr8YS5zj
	 DJ9qGMrgzyatqZ9Lj4KTx8tHt2XAEfuKWwrvHo5pi2UUO9yUr6ST8EERd7ygbHufVRvqT
	 WwgemnsZQ78uHLxIV7IUnKfVypneIpur/b6b8VLIEPxTjKETBPXL30w3tmFNSh+YFUAx5
	 C/qKjg4OAe2XumWSp4u7US78TZo7VXV5DX9fwy0/nInHDYzqm3WW0IwWp8IWl3WW+wHSr
	 ki951yjFfOKWnjGyH0UhIe7XQOW4N+VyHaW+o8TFE2KJujGULiMDlW2tqmqJsP6pg3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203278;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=Vk92AqX6Lg4P1D0IFHpXMmJkKw465Z9599AWUg33YYM=;
	b=UwHqMGVZcuZVjtH9bs3ren64oPEYPDPzmFTC/WN7f0dFzcIg3J0MKC4jjQZ5wo8NiApX
	 6oennTQWPi/GaMsuEMuDTOpkKUUAJUB+oOw/xeULtSABCHTk3Q7YhIaMbQy4W89IoDgxx
	 mnTU83UWYwidTuHD2/vTptOqALWe/GM/6tZTPIfV4nunYSTftNbymTzE9HYrQUTo0KQE0
	 mKPWehAyhIGMu0rrkcUhXWJyMWCSGZrvICQIurtzJAL7B2JcJmTyITyh3Q/XplWK+Tn4c
	 HrGCkKCETYU64eqxXBLdGHqwUC2UKo7uTH7ymFBfno3DLCIecXJG6uVQg+c8BEumOjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=superkali.me;
	spf=pass smtp.mailfrom=superkali.me;
	dkim=pass header.d=superkali.me header.i=@superkali.me header.a=rsa-sha256 header.s=default header.b=b82I7ijh;
	arc=none smtp.remote-ip=92.42.104.18
Received: from fr5000-r.dnsiaas.com (fr5000-r.dnsiaas.com [92.42.104.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB233606A32F;
	Wed,  2 Dec 2026 09:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB233606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=superkali.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=superkali.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=superkali.me header.i=@superkali.me header.a=rsa-sha256 header.s=default header.b=b82I7ijh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=superkali.me; s=default; h=Cc:To:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Vk92AqX6Lg4P1D0IFHpXMmJkKw465Z9599AWUg33YYM=; b=b82I7ijhiVXiNg4p/ygtw63KDA
	wUyDhpjpp2dKIrqRKHTKUNwzDQmFYw633MYSoEh7vUdL6cVq/zwbnk0dQquT/Z7wZj4vbRfLDZhy7
	Nna9JCoGfNjFYqM8ZNIdiz6Lqb3pcIzx/TgixgbuD3O5z2roQ6Ix7nOlufLMhESKKaEzUpd0hicGx
	AlbfcP2swmREW0mJBvaRM4LRAzsu6F+pAK3eZFwZcl+vlUZwR1tMO5VDZ/UWL/brnkQ5GeEzQleRu
	/SUkbUKcPXUxUMqhNDJpH0dcWRCtf/o4P/O77dgESStk//EV12VUxxDj9hIWvpr9eWUvuMdSSdfYt
	fQZe8YNw==;
Received: from [81.57.40.39] (port=57552 helo=vscode.iliadbox.lan)
	by fr5000-r.dnsiaas.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <hello@superkali.me>)
	id 1xYgWT-00000001LgX-3MJg;
	Wed, 02 Dec 2026 10:21:09 +0100
From: Daniele Briguglio <hello@superkali.me>
Subject: [PATCH 0/3] arm64: dts: rockchip: yy3588: LED colors, power domain
 supplies, codec MCLK
Date: Wed, 02 Dec 2026 10:21:08 +0100
Message-Id: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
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
X-B4-Tracking: v=1; b=H4sIAATjD2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3cpKY1MLC92UkmLdtMyK1GJdQ0vD1ESjVEszc5NEJaC2gqJUsAR
 QV3QshF9cmpSVmlwCMkepthYATHNYRHQAAAA=
X-Change-ID: 20261130-yy3588-dts-fixes-191ea2e9674a
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniele Briguglio <hello@superkali.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796203268; l=1117;
 i=hello@superkali.me; h=from:subject:message-id;
 bh=U/CGbkY2SzG4HapeSuDhSQgjLVkKIp8qWqfEvquSi2Q=;
 b=88cECAj+4idBV2n78/Grusj4JWrU20yiV7D58BDyIfz7UR0h8OwbwYT1s6gLp1hK+soKP2vlU
 /u0aMI/rq6RCyCKYQlABitbt/54KOAGT7mUbeBK7q56X54fjfqHqew6
X-Developer-Key: i=hello@superkali.me; a=ed25519;
 pk=5tynRWQdL93CDcapJ73FkcCRY2PeBOJOIAoIhRig53U=
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - fr5000-r.dnsiaas.com
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - superkali.me
X-Get-Message-Sender-Via: fr5000-r.dnsiaas.com: authenticated_id: hello@superkali.me
X-Authenticated-Sender: fr5000-r.dnsiaas.com: hello@superkali.me
X-Source: 
X-Source-Args: 
X-Source-Dir: 

Three changes for the Youyeetoo YY3588 that came up while checking its
DTS against the schematic and the other RK3588 boards.

Patches 1 and 2 fix the board as added in v7.3. Patch 3 does not depend
on them and can wait for the next merge window.

Tested on the board with Linux 7.3.6. The LEDs show up as green:status
and red:heartbeat and light in those colors. Forcing the GPU and NPU
domains on and off switches their regulators with them, and panthor
comes back after an unbind/bind. Headphone playback works with the
codec holding the MCLK output gate.

---
Daniele Briguglio (3):
      arm64: dts: rockchip: fix LED colors on yy3588
      arm64: dts: rockchip: add GPU and NPU power domain supplies on yy3588
      arm64: dts: rockchip: use the I2S0 MCLK output gate for the yy3588 codec

 arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)
---
base-commit: 3e016cc87fb9ff7b4174f9338cbd31314428c1a7
change-id: 20261130-yy3588-dts-fixes-191ea2e9674a

Best regards,
--  
Daniele Briguglio <hello@superkali.me>

