Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796507317;
	b=iRvDmqmfl6LlNdegE6QgsUx9THPq9IebLBJ18gz4C5npxSFLRwQYG/R+xpnQezSYQA2Z
	 NDyKCblhe1GLQ6K6kY8aIHhxc8f1TwQRCA1+43KzL7fQZF3WJgp43a4BkbnmTOIvvuZan
	 wW94BXXUiSPhkRJUJZP5xshFlv4Amaws1hDdeDDT473w6vsAEVp4KLm5IfCiD6etKEEZL
	 5DgCyKFEcJStVK2+iQ+q5OHGNbNUtU+3Lrp0UGWJlDora/fCn1i8823LwRk2K25+Nq46m
	 /a6OPh/gNaH48tncOiPjX4R+lbvnuvZA3K6G9sxCOXwJy/ew/SsLM9xZl2J/1zPyfkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507317;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0nu/EeaQXxhyKk9NTU5Vdb2Mz/LIY6i1sJkj3c9vXng=;
	b=qjpF1R0UEG7FDZ3aAF9QmiXs15r1+j8lBugE363YCgDU6pkbq+zXldfRBa5A7iuVS9Cu
	 XmECEuEv4oc+XTyVk5oPTDPOt9qVrsMUgoKLUbNKoV5gdCnkzT1VrYUFSaJlNljh+9sWx
	 riZUUYoQqN73j6S/KzwYB0EzDF50ll42sqdDG6qGc7qA7CCLszD9k6J+5QGFDl9OB8e+2
	 w0aRN2vksrEJAE0baPwAYYBKl53qf68Zx5H1biDzdM0nQMr0j56ThTiDwPMUV75NYvQLn
	 XtT1rRiGYkdhY0r+4N5APkHmJnPjIEFmNzNbDNAeLnzO9oRowsABjfe/W/VrjqCXXag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8piL0GO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0FC606A330;
	Sat,  5 Dec 2026 21:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8piL0GO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796507317;
	b=uxzujb1/XA2fcBEzEBEy4kfrGKhdUu47pJOfe6LO66jF5dBhVy85NRHbC2niZSGwuK/O
	 JObng6lfDF5dP76OXP++afbQHW/vOCLrMoRdZNZ3HhZDnqFQ/mTRcVI3eIaIPVlxIr+xY
	 A4txb9qfDCLGKBFUjm6Fk4zch/NEe/c8e5DFWOHzcHFjmyCjD57pNFeGYU5hxezHfj2iV
	 3mkk3ht0muPLModYPDEZqLbRXojYbFkEkNb+VpnCZB7k+WIc77j34p2RLESNW2M0Yaghp
	 7NVCq+OJp4grwcIbEyogZcNxXTHPbJ7d4+iijX4AwHD26KMmnaGrzXpwEpr1r4xtTRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796507317;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0nu/EeaQXxhyKk9NTU5Vdb2Mz/LIY6i1sJkj3c9vXng=;
	b=R0zSRv+tnFevwNDPv3WxkWpEYlkhUN57kc+dxCmf5axWl185bnnfEzAUG8B41KA1Cj/b
	 WNTKOf/PLPTnS+JtU/TBQ6duFXMMRmRhXxIxJ/tgObLyFZWR11ovwgl4IIVxbKUOBDmw9
	 GNzUySBMsHLJuNyj9S+DdadqGTYZK8tJoIXFvSNDJtXS1cQZ28dRsYe6kZjctonnfv9iA
	 zpTW1W540rJ7ud10ccEwZYR8aMhc0LKQmi1+lL3UYjQL0w9E6lQQckdTHvZDpp7/rziEB
	 35Gx0ZV8/9jtpoeYCcqKrI5KmMvyXbudo10ESK2jt2qIXxKaJoRPnzLGud8tbL/toWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC4ED1F00A07;
	Sat,  5 Dec 2026 21:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507317;
	bh=0nu/EeaQXxhyKk9NTU5Vdb2Mz/LIY6i1sJkj3c9vXng=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T8piL0GOcqnAHk8G8zRgP8j70Tu1H8PMsfm3Cq0yuSo494rq1Lqd+cYYE45BWaebg
	 ne8k7IHsb/OMe7c/2h+8uuyl5q6SRsfsRvmgThbBCl+a1azAHDhZkiD4PPXrNFomIQ
	 viuxPfFkh3X1JGpD9dgwaHFBkLAkYAphVQWyF+/6s9yqQO8cjyRihF91PBtHSuMOZa
	 lZGGltKvSvRPGj7KW8HWW+zXYY1ZMzQE8/t+WHoCNiXQIUVovmWFpHvGAV2xwimi9S
	 qQLGe/x+gbX0D9iceAvVKw/x7Srm+UYjfeJ/Uk8FIVRGpIyna5bxXE6CaQXZebyC/T
	 T3zOhEdum0rKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 48A1B504CB;
	Sat,  5 Dec 2026 21:48:36 +0000 (UTC)
From: Sylvain LE FLOCH via B4 Relay <devnull+vantom.protonmail.ch@kernel.org>
Date: Sat, 05 Dec 2026 22:45:35 +0100
Subject: [PATCH 2/2] arm64: dts: rockchip: Fix the microSD's default sample
 phase on NanoPi Zero2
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
Message-Id: <20261205-zero2-dts-v1-2-eb08c4eb5ab3@protonmail.ch>
References: <20261205-zero2-dts-v1-0-eb08c4eb5ab3@protonmail.ch>
In-Reply-To: <20261205-zero2-dts-v1-0-eb08c4eb5ab3@protonmail.ch>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Jonas Karlman <jonas@kwiboo.se>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Sylvain LE FLOCH <vantom@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796507315; l=1913;
 i=vantom@protonmail.ch; s=20261205; h=from:subject:message-id;
 bh=6w/5Dch+JMRd/+Wl6dnm9tA1W9rYJ8geeKUD2/vFsm4=;
 b=y0lwRtDjQQehkbP3aoXdrEXAZCtCDxZrzDMEnXNlH1eHSGciNDXKEopfmOeeKivq36IKDcSbH
 Av5Kv3sQCUxANPozCleRYdt75TS9hONZP0hbVF4uQ3qwO4WmVE5pmeZ
X-Developer-Key: i=vantom@protonmail.ch; a=ed25519;
 pk=ORBr5XNfveJmgl+kBwhJe88MWmutg2SXHQM+1fWxdMk=
X-Endpoint-Received: by B4 Relay for vantom@protonmail.ch/20261205 with
 auth_id=1756
X-Original-From: Sylvain LE FLOCH <vantom@protonmail.ch>
Reply-To: vantom@protonmail.ch
Content-Transfer-Encoding: 7bit

From: Sylvain LE FLOCH <vantom@protonmail.ch>

In SDR104 at 148.5 MHz, some cards pass the tuning block at every sample
phase. dw_mmc-rockchip then reports "All phases work" and uses
rockchip,default-sample-phase, which rk3528.dtsi sets to 90 degrees. On
the NanoPi Zero2 that phase is outside the window where data reads
work: with a SanDisk Extreme 32 GB card, reads fail, the card is
re-tuned and re-initialised over and over, and reading 1 GiB of it
gives up after 8 MiB.

With the same card, default phases of 180, 225, 270 and 315 degrees
each read 1 GiB without an error, at 56 to 69 MB/s. When tuning does
find failing phases, the windows it finds are centred at 241 to 281
degrees (281 with that card, 241 and 247 with a Samsung EVO Plus).

Use 270 degrees on this board, a multiple of 90 that needs no fine
delay element. With this change, on two boards, the SanDisk card reads
1 GiB in SDR104 at 55 to 68 MB/s (seven boots, five of them on the
default phase) and in SDR50 at 43 to 47 MB/s (four boots), without an
error, a re-tuning or a re-initialisation. The Samsung card, whose
tuning finds failing phases, is not affected: it still picks its own
phase (242 and 245 degrees) and reads 1 GiB at 58 to 60 MB/s.

Fixes: b944112abef4 ("arm64: dts: rockchip: Add FriendlyElec NanoPi Zero2")
Signed-off-by: Sylvain LE FLOCH <vantom@protonmail.ch>
---
 arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts
index 2e43f1f4c2f3..eea46b07368e 100644
--- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts
@@ -71,6 +71,10 @@ usb20_host1_pwren: usb20-host1-pwren {
 	};
 };
 
+&sdmmc {
+	rockchip,default-sample-phase = <270>;
+};
+
 &usb_host0_ehci {
 	status = "okay";
 };

-- 
2.53.0


