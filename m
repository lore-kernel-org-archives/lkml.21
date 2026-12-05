Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796507318;
	b=KREpFIcSJaw99sdh9jWjetdHt+/v8tvvkbA4tJJJVU1uQfDZZF1kAIaamz85oUGQQPFq
	 0ssLgUdCofFadozt8XfMUHsS7jnuLAdmrRTMZNeOvANT8iMHWbQbwd2IgT+EtdVCnJvbE
	 Pyh6YePtc/WljsjqotEKgGSvtjyLDhSBi40bnLi4RKX+8fYlILHTaIXLKGwYjgjhKtViY
	 u1Yg136Y1gGZiydb2xsSRTeKTq2GpcJ+BmI+cGzUx//PjxRKyY2rhCrf236L4vhrIRKW7
	 ee/7qH7svPLGbpqlrdxwqMG5IvxfTAMBFg3856RC5Sl7/HG1EXmIU2LVr5oyRkvcDoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507318;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WnsxW1NoMcjymIN02FFp0qv6nvNGpO0e65ia5hODrF8=;
	b=jeGS1gg9UtjdoWG6HPZiRSTRK2vllRY8o2DDWHn6emLv1peif+v6Zv9igoWoKXJgxGsM
	 vbjbRrf+T6yNHcyCmNXpq9ZXqAX7kX1rqX2gbOGz49AplVQg48LCG/pY/WzSI0RjAy0cv
	 nR++R3S+NmKsuw6MJ6kWOAakHLLGdViYR53By1gWQbS+azx4ABrH6/kgJwHtaq7xvZhB1
	 /7wnVozU6oaOP1V/nfyBE07hqaNXAruQrWICOhRPNIJ0KTk29+7vsATXvyddG4027UwbO
	 yS0ICjpGcu0FTNfkforN4pOSCg1Qf4l5E3SDC6mWcBVUtvR5aDjHddSQ66jd9wLfxNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j/CgUtAD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7665F606A33A;
	Sat,  5 Dec 2026 21:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/CgUtAD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796507318;
	b=utl8GJj+79uy3L/PPEnObn0A4HHXINvvSrZTitiksSNBI70XNz7nnYKm9qM9+Dj9FVsw
	 5Lpxzjgsz3IktQTCAqzQYB9fEDPb2jXA1vV1sFlXL3qrI1plwNs/nLtruhcwg2/p1dW7I
	 TduFrrUhxwgc53r1Pv0NDUyZHUEEvyScjCIL/D/oo+tgVOhz89I08QpTbw49tdv34SdCZ
	 fJyx4AAgKhtx65xwpuDGfhtjErTVVJAqUznVMGnYQ6guV0OO1yHqHktO69A5FRMEMKpHt
	 erOMkyVdR5wxeZefzZSWarpjW/GJ1caouHbA7rbwk66LoUBFcMPptNCKLAnP4/zXLtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796507318;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WnsxW1NoMcjymIN02FFp0qv6nvNGpO0e65ia5hODrF8=;
	b=r2u7N74pFu78+qXZL0+Oi6jhLzmXmLwifAO926s4gGMhcISHYfo1Ilj5Vct84SX2nahE
	 93KaCJF2V7TZGF6Bh3O1t+heeKTDJ2ykHn1d0V7At2mRS4JJDJw5RsGQVUM9dqmw/EX7Q
	 T/AR8eDA89K2mWsfPrVE9Ef6q0UCzYgVA4HNhHVuwO7NOZAsXlCemUYf/JcGH3MY3P0rt
	 T5LDOvm4O+OT1mS5oJOb0aQlsmvn/wWSHsRSQogn91o47q2qKzxzIGRGZpQUjcOrrvBm5
	 yQhPko7dHA44nY/YKuiFozYEgCRIw3UULJz8VT2nAs1+bxy8Q3tjyNeKOcNyhfyLO1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BEBE1F0092B;
	Sat,  5 Dec 2026 21:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507318;
	bh=WnsxW1NoMcjymIN02FFp0qv6nvNGpO0e65ia5hODrF8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=j/CgUtADUm+eBmk26EcMhTcLk/TtKcZ5NB+rbAhADr+UyunpUseCrHeNDB7GddMr3
	 QMPq0u+aRLjysYEDiOT1lvrx35VggqXyfdkqOIBXLbesFnOAHxozt1EguU4sUru0JE
	 Qhoq8OAh29naiy6xHWebUXbLA2rLbm/Hy+wixj1cOBA5FALcgs4Slvb7VLnG3FJFXN
	 fDOEyJCzHV/ZXj+9FLZgnf/M0nJOvyyY1DN0NocOPOdibZrf/J6MlL1VKWuLhyxn6T
	 4p9Gg7u+I+xcmiFB0Ua60kpi0F2MfLIvf1CqfOuMMAiKZeiQ6i6wVHwy4mE7STBzDd
	 V0d02Wn6AEo6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0248504C3;
	Sat,  5 Dec 2026 21:48:35 +0000 (UTC)
From: Sylvain LE FLOCH via B4 Relay <devnull+vantom.protonmail.ch@kernel.org>
Subject: [PATCH 0/2] arm64: dts: rockchip: NanoPi Zero2: enable PCIe, fix
 the microSD sample phase
Date: Sat, 05 Dec 2026 22:45:33 +0100
Message-Id: <20261205-zero2-dts-v1-0-eb08c4eb5ab3@protonmail.ch>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNT3arUonwj3ZSSYl3DpBTLtFTLpCTjpFQloPqCotS0zAqwWdGxEH5
 xaVJWanIJyACl2loAxoYgRm0AAAA=
X-Change-ID: 20261205-zero2-dts-1bd9fe9bb3be
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Jonas Karlman <jonas@kwiboo.se>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Sylvain LE FLOCH <vantom@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796507315; l=1759;
 i=vantom@protonmail.ch; s=20261205; h=from:subject:message-id;
 bh=41DmCkEg3NkK/K+W+hCXRae/Ig0ypZ1SI4vSDOxuUV8=;
 b=7DWeXn/XtZPZQ7SFHs1z4GF4y+Qltlymz+eT6PMgmpoC5OqwPMEZXMDRaF3hdpCXORW0hB77O
 /P5Yc92lmvvA4NOrPlA5mVBghKXh8BZBTimHBOl3HK0khy9YeR1Pt7L
X-Developer-Key: i=vantom@protonmail.ch; a=ed25519;
 pk=ORBr5XNfveJmgl+kBwhJe88MWmutg2SXHQM+1fWxdMk=
X-Endpoint-Received: by B4 Relay for vantom@protonmail.ch/20261205 with
 auth_id=1756
X-Original-From: Sylvain LE FLOCH <vantom@protonmail.ch>
Reply-To: vantom@protonmail.ch

Two independent changes to the NanoPi Zero2's device tree. Both go in
rk3528-nanopi-zero2.dts rather than the shared rk3528-nanopi.dtsi: the
M.2 slot is the Zero2's own, and the sample phase depends on how the
board routes the microSD lines.

Patch 1 enables the PCIe controller for the M.2 Key-E slot.

Patch 2 sets the microSD's default sample phase to 270 degrees. When
tuning finds that every phase works, dw_mmc-rockchip falls back to the
default, 90 degrees from rk3528.dtsi, and at that phase reads fail on
this board.

Testing: two boards (RK3528A, 2 GB), one booting from microSD with an
empty M.2 slot, the other with an eMMC module and an RTL8822CE Wi-Fi
card in the slot, and two microSD cards (SanDisk Extreme and Samsung
EVO Plus, 32 GB). The tests ran on Linux 7.3.7 with the same nodes,
before the common NanoPi parts were split out. On for-next, the series
builds and passes CHECK_DTBS without a warning.

These patches were prepared with an AI coding assistant (Claude Code).
It read FriendlyElec's vendor device tree and the upstream device trees
of other RK3528 boards to find the PCIe pins, wrote the changes and
their descriptions, and wrote the diagnostic image that ran the read
tests. I ran the tests on my boards and reviewed the patches.

---
Sylvain LE FLOCH (2):
      arm64: dts: rockchip: Enable PCIe for the M.2 slot on NanoPi Zero2
      arm64: dts: rockchip: Fix the microSD's default sample phase on NanoPi Zero2

 arch/arm64/boot/dts/rockchip/rk3528-nanopi-zero2.dts | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
---
base-commit: ef6427a0fcc86af4f434bc92b9d01fdc5c094e5c
change-id: 20261205-zero2-dts-1bd9fe9bb3be

Best regards,
--  
Sylvain LE FLOCH <vantom@protonmail.ch>


