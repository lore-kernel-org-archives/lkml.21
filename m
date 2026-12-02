Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.42.104.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203280;
	b=VpAfklvrif3PA36/RhKlXyC3ohKhU46Ra4X+uiOd+1yV+kGnuOTWYGFVMxbX+lK/fcuq
	 Kozw+F5DkeT56DdggqrmXbxHyBGHQaJMZ+bfsndhpdtzeVyDI0xG8t9uGs3xxuxUYiC1r
	 M+G4gqps8TIfg7NAX6j42aDJZC1SVJlNxmKZ+VJERfEgGKDYqIWgEtwl5T5pbwWJ//slJ
	 snpypeBrbYhhCcs5/D2jqJGSLj1anUUu5+RVyaTBmQqk8eDJopTnPmVYbfYnlvSgCh3Uj
	 TNzd8jFe1g8Z8Po/erJa/2rNjewrZWdqgu4Gr+rDL/ENfn9sgzNnqJW2JegeHDr8arg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203280;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=cSzyp1f8+9gyjiQ+vgJdk2bPjXyZawx6xGoX/Uh8Lng=;
	b=LW89wFIYkxZPUZc8QWLxiutVADXksq8TuoLDfR54v9x1WhofNIzkDO48LNUpO4xwzUGQ
	 VPomeKYmgFNjDdsL8jBUwRg0KPFR8N2je2ehzNH5k30cN/ChkNsXTlLbhJ/5lgWgMJB9p
	 YDRZPjiihnrD180nRseSZh9w2Z40+dvQCJveAiB7OZprMHyGIyEIIM+gRJYtcm1uT8NVb
	 baZGekhrf7we45GutafwYMsdZKwt2Zc+jadUXtMigRX1xNVUDGDxZTOX/KY85FGO8W2xI
	 NLAOTy8F3G1YQ/xGXnz6Ss5M8uYmeSValu9ggHt7Y9/7RevwTkWro9ka8SneZ1Q2T1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=superkali.me;
	spf=pass smtp.mailfrom=superkali.me;
	dkim=pass header.d=superkali.me header.i=@superkali.me header.a=rsa-sha256 header.s=default header.b=XFFGAjYP;
	arc=none smtp.remote-ip=92.42.104.18
Received: from fr5000-r.dnsiaas.com (fr5000-r.dnsiaas.com [92.42.104.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D716606A692;
	Wed,  2 Dec 2026 09:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D716606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=superkali.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=superkali.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=superkali.me header.i=@superkali.me header.a=rsa-sha256 header.s=default header.b=XFFGAjYP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=superkali.me; s=default; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=cSzyp1f8+9gyjiQ+vgJdk2bPjXyZawx6xGoX/Uh8Lng=; b=XFFGAjYPzTzml85ODXj/bRv64H
	KP+hr8WjT2mk9OmIWf8btpQTzjKOjRy4jAAfRZiQp5bqKCmets+KJkgrDFuox0l/Of2pqXF8y8sb2
	SehhPAKACihSUHs5OFRv1Vl90WKfvLh1DPVL2TBq2Jub4GTripAxI+cKuD5d2zWSuBBWO/aTF372Z
	g4O44D5TRQuigIMfLlvHwwLokXnSgNZEElUtUmToO6VHnOP6kFQTiLHSMETYLzbH/0faXV0+InRER
	sbQ/Yrt+EwkZkK1kG//7H4Q51NQPgAWUBd0vNYv0jldkH7zyZFImQhRO3fc/ppyM9sf6NF7iqWifg
	hf6Pc11A==;
Received: from [81.57.40.39] (port=57552 helo=vscode.iliadbox.lan)
	by fr5000-r.dnsiaas.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <hello@superkali.me>)
	id 1xYgWW-00000001LgX-1uPG;
	Wed, 02 Dec 2026 10:21:12 +0100
From: Daniele Briguglio <hello@superkali.me>
Date: Wed, 02 Dec 2026 10:21:11 +0100
Subject: [PATCH 3/3] arm64: dts: rockchip: use the I2S0 MCLK output gate
 for the yy3588 codec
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
Message-Id: <20261202-yy3588-dts-fixes-v1-3-3a6316af5df3@superkali.me>
References: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
In-Reply-To: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniele Briguglio <hello@superkali.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796203268; l=1285;
 i=hello@superkali.me; h=from:subject:message-id;
 bh=GYqEYe52D7tbkVJFPg34TmgPE+RNKh3cqggLu44MLDI=;
 b=GmMXuwjGpRn579ItUApe8cR5jsTlWQ0cBMyBeKO3tjJpMUYObzFEM1WmFkJDQw0z9PB/KHKAB
 JhN5tX2nqK+Abbg0SMHEodlz41Qj00LurztGNNgC5hffrDTb0/fzJGr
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

The ES8388 takes its MCLK from the I2S0_MCLK pad, which is gated by
I2S0_8CH_MCLKOUT_TO_IO in SYS_GRF. The codec references
I2S0_8CH_MCLKOUT, so audio only works if the boot firmware leaves that
gate open. CLK_IGNORE_UNUSED only keeps the kernel from closing it.

Reference the gate instead, as the NanoPC-T6 does, so the kernel opens
it itself. The rate stays assigned on I2S0_8CH_MCLKOUT, because the
gate does not pass rate changes on to its parent.

Signed-off-by: Daniele Briguglio <hello@superkali.me>
---
 arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts b/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
index dcb913cbc280..f5f048236f94 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
@@ -485,7 +485,7 @@ es8388: audio-codec@11 {
 		reg = <0x11>;
 		assigned-clocks = <&cru I2S0_8CH_MCLKOUT>;
 		assigned-clock-rates = <12288000>;
-		clocks = <&cru I2S0_8CH_MCLKOUT>;
+		clocks = <&cru I2S0_8CH_MCLKOUT_TO_IO>;
 		AVDD-supply = <&vcc3v3_sys>;
 		DVDD-supply = <&vcc_1v8_s3>;
 		HPVDD-supply = <&vcc3v3_sys>;

-- 
2.47.3

