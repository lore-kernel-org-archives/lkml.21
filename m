Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226188;
	b=pqa9vFVhJ9Voeqdj1SYIjS6129IZBqa3ljW6oW8nTLqbz93Ttvppcr8Q94YG8M91mpIT
	 aVKhVVRzMX3Rx4vPo2wlunrU92mqY+ddGLcuObuyZYFVsQDTk9rwY5oRC1OvkH4Oy91ts
	 AdEjWu4qeMjdh5wiBxF4sbLO60vrRQ52aXbhV3YFMan332UCE5bMSzTFVpCuGDIkbflQS
	 0+6NpQsoUF9fpmri7RzgCxaGybW0fkKQOHr/WMNLtH47DCnQxRQmtZWITst/1QsiQ7NyC
	 tFBvCMXx101ARQd8NXecXp+sqZyIObzY0gGezQRPd0BUdNgc5SpDZ1TfSsZJHVBEtWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226188;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/eb+zEA2daZo33312AI0NfNM6Qdu3lGclFickkF2cqI=;
	b=PKQs0+ZPiyPxnhOczusNizeqFGT6NDHMD0wF/Q9MTw0nkWnEb/JukBBXR56rwQOC174a
	 Ky9iIRbCtykkk+RjP/4Pdgp/cbgEYY4DkzDW386gWe3u0IPfG28a7bugi/+d/AdZW28rV
	 WFqCqYU9oV867tyRR1osCpzjYyXsqeuHS4qdJ5LOQYthtb+lXt0xQI6WH0vX9Y4/b7NmK
	 iwuUjO7GXR53WM4UZQCK4sWJXhVoMJ4HxM9y0BMqVGjh3n2zAwG4sEJfrpN6dFaXLblPj
	 VG9cI8E9L09tWWnAeVMErQfrts4Xm8Kqkaql3fM1HXrZCdSFohPt7CMhdMNL9iNMhzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=matheusmbar.com;
	spf=pass smtp.mailfrom=matheusmbar.com;
	dkim=pass header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm3 header.b=ugbhp0vj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=evpPiCPc;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78866606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78866606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=matheusmbar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=matheusmbar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm3 header.b=ugbhp0vj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=evpPiCPc
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 8E536EC00E7
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:43:07 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 02 Dec 2026 10:43:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=matheusmbar.com;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1796226187; x=1796312587; bh=/eb+zEA2daZo33312AI0NfNM6Qdu3lGc
	lFickkF2cqI=; b=ugbhp0vjsna0bDx1JGhNyHoUXex+22j6elUsqF6YYGwAO8J1
	ynKB4y/Xv5ZEZsEqpHis4GMrDvRTrbW5xPSuit2bvyaLtGBAKUelNPSCL0zLUOWa
	/ZsiGWXxpG44jmK+KTUWETs03ez5FGNbjVcHu1m1lc7yjOaCvvcJiHrhI1725qag
	yJ+OVMbY5VN7BtRi7foOTzd2qCqBtvfbXDMXX1/7HpOOj1p4Zha1IwV/N6O2Gh9X
	8ZbuWPaB2Map/VP5ilooDmuayyKVE11SrcEwFMVZDNnbDvofYw+BB3ha7xqiHSRD
	HqzMJrI5/g/5hXpAxCDzTEYp6k+klE/0KoR9OQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796226187; x=
	1796312587; bh=/eb+zEA2daZo33312AI0NfNM6Qdu3lGclFickkF2cqI=; b=e
	vpPiCPcyVSm2Um+x2vk1ltN3f/lWrq98lx57Rz+wStROZbMX4RkLyEd2cQWNZvR6
	S3M42nrEUQ7wPZ3TyrapvFEQYQK+VYUzjIqjmSrILGgVD88AO3d5BejfD6vKd5vr
	xRVgka9YRrbtrRHH3fQow8Y5khl3JGPHg6hC0pCIqu4IeTXYcgaPfGRbQnRXKd5R
	We+8WH+C4MHhv6cXNywLz/Em9wb8ehp6nzHwtKPKyhXtHjbS0TbXOzwBQ6H+BR/Q
	2Ibt2JKsRN6yCByra7CMD4M7TUDkzyfGNlZDISyKs6a99Ub5JRPtPmdMRYcZQ2fR
	0fSAWSFZK+9tpBCELC40Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=matheusmbar.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796226187; d=matheusmbar.com;
	mf=PGNvZGVAbWF0aGV1c21iYXIuY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:V9+sIhQ97ruMjWTN61ev0gIAAwihbSV55VIAvtLYPlYywRS
	AbdSvEk2QrhbQ+lVu6guxzlFZoZrcFS1Z4JyW2huIhvLW8u+w/T7waPsOekCRrwW
	jcHnSLe/uqb/7A0krLqbznPnJspVg/5e+j/3r1f9d1+DRJupB04qLK5LIImJIpsV
	GyB6fpMdu71Piz4Q9rbcj1/+ftg+qy3WNQzaJeunJJAcR/1SgyKrIqbit5Fe517d
	nAaWqq5HpsrdnBiwIf5FDl/E2hO04fEE/mxZ3NrFwYxkkNNfkrtcvIpw7OUPVfOu
	8RMN+bXjgJQ1RZyB/FoJEBP1m/de8fW59H2m+BA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:alcJ/yowuBmr7p9r2E3JIZ6rnBn1ESz9htVUu2SbIPM=:aAEdFQY3GxAuQJzAm/mEL+7Rndob/Ge34dr2qVBqVe4=;
X-ME-Sender: <xms:izwQa0hvM9o17PFoyEByeePWgf0hcQkX4b_SrtV9CCl_3NDmNIk6tQ>
    <xme:izwQazCJQ_33x4I7bK6ggr14bTSdg5DAZyq_WjGjHuU_zVBlVhxzIM_aYh-TZsYfy
    wWn3DEdFMy18HZzu-5jucJ7P_BMvgj395Z2j3SgR0-BWYhEgK6trZ5x7g>
X-ME-Received: <xmr:izwQa27yAi_ObBlmA_EhAjBPcezZzPesU6lMTbe4Kf1S1IbK4ld1_wJ_8P_-4Z0>
X-ME-Proxy-Cause: dmFkZTF028PYOWlzFr671xCAbWgkgvsq75hfJhx+ifKhWimXufDRoKBkuOreu5E0zOzIFv
    g9MDlO6ImLrgx8ME9dbFyWh7N8rhiHcZfRZZ073MrGBiV87OmjIPluLp9okApem05c7Qcm
    bV7wIB4PgjphsZ8VLBohn0ns/HUHiTNg122MjnOhd4UI3HdSvCJddAWhC2GCNQGTI9FT60
    dof6MdSNyzTnzd/vUT81uzc+Yns6aBP8/D+Hc0yLEb5VB3GqN7xnNOj/w5H5WbK3YgpGWY
    wLhMZB+daqpz52uDLz8sCC6bbnHtIj0IHMjgYW9KC9BnO97MyO3/lNHAH3NjYxgYjA5olf
    MppUXZd69Ukq4kkh8MlOEhk9Lv+1FIrvHA8ZwsAhrMXmJ5jBCF4XYpRp99U4BxCitVwJ3b
    G6RxkJzSXEZAavY3AfMl6yHFC1WhF72bRHYwPwRMPRO2AR4cebA6AAGsDgU6nAw/dER0rs
    kzm0ySusWaJqEj3Ug7Am2VFv7319ecgtPLeqWqG2skE59ck3vPRQzvRYCuAmh4ho/zKfTz
    6bJCkqg/m9jUkAygQ8/MCm8K1hfpiQoeXWFmxQsWSvnwFly5a2PnCLppTwg4AFIZtnggQW
    jUiJ2vHRarrXM6k0hNUKmPd6S+lAVCST96HYLpKWrMWqdzYIiyCLcQztHKSg
X-ME-Proxy: <xmx:izwQa4Ed6k0GCubIqt7TEu8ZRSy4SbRrEOjIFoHskjEkAhqRFfPz2g>
    <xmx:izwQaxA4lx0a78fgaINmnhj7pab7-c5HNvyDHUW67Jv31e6h_Yf_vw>
    <xmx:izwQa9zE-WaA-bCpO8sUZaIPFFk_VI47I80waobgU6wwJxRWqxA8kQ>
    <xmx:izwQa169VHkzTLNaT34iut38LlGu_kANllxKgQBLCcJAper_QZHLOw>
    <xmx:izwQa2MYxG1dFCTXI_1lx9j6qHQtysQwWPU5fC6Pxjqq0kdBPye1Py32>
Feedback-ID: i91de4862:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 10:43:01 -0500 (EST)
From: Matheus Barbosa <code@matheusmbar.com>
Date: Wed, 02 Dec 2026 12:42:20 -0300
Subject: [PATCH 3/4] arm64: dts: ti: k3-am69-aquila: Add label to ADC node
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
Message-Id: <20261202-am69-aquila-v1-3-b0cc598db8e1@toradex.com>
References: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
In-Reply-To: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Matheus Barbosa <matheus.barbosa@toradex.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226155; l=999;
 i=matheus.barbosa@toradex.com; s=20261126; h=from:subject:message-id;
 bh=o3DoKlc+4wv19dpm1pv4ldFTzhoP1w/bBIqBibD1Rlw=;
 b=eT8I0UUP9VyzO80JrZvXa8HppaKH+ICdLIKQAc/c2vx3DC8qz4MtxKhyFd4f5iU/P8DyjXSrQ
 xzIxDyweVP/ANbTPIlt+HS1yJjFJrb8FLhz3pp9Of41jDGcKGEgQWu0
X-Developer-Key: i=matheus.barbosa@toradex.com; a=ed25519;
 pk=nbRbrhyVEeV4PdOEJwdbmmXZlxYfdmLcWcWWHCJsIbQ=

From: Matheus Barbosa <matheus.barbosa@toradex.com>

Add the aquila_adc label to the tscadc0 adc child node, so carrier board
device trees can reference it as an IIO channel provider (e.g. through
io-channels in voltage-divider nodes).

The label is needed because the IIO channel provider is the adc child
node, which has #io-channel-cells, and not its tscadc0 parent.

This will be used by the Lotus Carrier Board to monitor its power rails.

Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
---
 arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi b/arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi
index c2410fa3d23e..e6da45d62970 100644
--- a/arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi
@@ -1566,7 +1566,7 @@ &tscadc0 {
 	pinctrl-0 = <&pinctrl_mcu_adc0>;
 	status = "disabled";
 
-	adc {
+	aquila_adc: adc {
 		ti,adc-channels = <0 1 2 3>;
 	};
 };

-- 
2.53.0

