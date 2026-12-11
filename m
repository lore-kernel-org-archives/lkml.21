Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009564;
	b=zzWVQir+hh/8Hbsfp8n0n+rB9osP65RmTET8N+BVWisfgkOu2eMrwfAiVmFoa1qeI7oC
	 PNGXvg5Hv//APny1fc6YesMmMkW7FbJDR+8LKFDSEJ84klxu5XlqIF+51XPSLxwgp6xLw
	 Lwi2bujd3aHWOYP3+8NUjJCPL9rPmxWwuyNnF0T2woVlpX1SrkZfd7Q9S1gW4z//WLnT0
	 0DSVcNKHg0oYfsVar3E7lzobOAxj/A4t70Lm9Eq/IRKGhV55GX+rD19V8JZVTf095k1RM
	 hf/y4HzrkVYBMPCoLEFbyWkcgVUDdfj+f6tz1Mga1U9vf0M7rHRbmi/M9sabARdwvuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009564;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oe3EgKvr9VtAd1/99k5GRvWpTDlAI8w1ci4Bk/A6RhI=;
	b=wXQ4iYyeK4kuYV9WxcXIzI6TTNwOa+Ke32HpvJnmQ/TUwkumAuRdfkqkhDrCWlAtLovJ
	 GIPKmtcC8bjYDyxqCuy2CVYdwCfsaxuqqBtIbOoDlPQkxoZhQvjux/H2DxTqwzZzEndQs
	 JlmtGa8ufVZ308DjhBg1u/toMBjXq/arR1fFTipZky07MtkQ7FTPD6OIlZnnLRH1/gdOk
	 P0vABi603svpUGPXaVCsEP9gZsNDtIUfnPuIK+V5752UdW/02pxxBud5WF8qxc0V6c+sU
	 DWKbZiAEltAC/0iC76HA/TA6P/p4SE/wmhrhK5ZeSnFc5lksKsKaJ7okIet3xjwY9Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=UTXYeG54;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F8E606A6B9;
	Fri, 11 Dec 2026 17:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F8E606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=UTXYeG54
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 320F0234D0;
	Fri, 11 Dec 2026 18:19:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009561;
	bh=oe3EgKvr9VtAd1/99k5GRvWpTDlAI8w1ci4Bk/A6RhI=; h=From:To:Subject;
	b=UTXYeG54vmhUTcAwH9s9mzIHEl3BeTUZlmd8PLs8U8k9IMCNJzrZbM6Zc6Qfggo3A
	 NBUJWxXf4iO1+fb48MxUek944+EtOwYMXr+HxjeOvGbY0+YKyLQqCtaN3tbkdc1EqV
	 sjXggCPn+9YTqrrjbRxlnsc+4Xyw6xc+g3ZAObT/a2mpII2FMolxiudOxeLZeDRfQU
	 vg41fduTxqiIIJTtiXkEhDwIjKhbHnUWAP72VNfkWDX6ejhBjLnvYqgjIFuf/pw9nK
	 QvnLgF19q7zF5YzecjuYYq7yQCv56Tpi09OhUC6cdDJ7giX1B5LICpi52Vk0wYJfpg
	 6wxceBTZv8isQ==
From: Francesco Dolcini <francesco@dolcini.it>
To: Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 7/8] arm64: dts: ti: k3-am62-verdin: Add SODIMM_202 gpio-line-name
Date: Fri, 11 Dec 2026 18:17:42 +0100
Message-ID: <20261211171745.213077-8-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211171745.213077-1-francesco@dolcini.it>
References: <20261211171745.213077-1-francesco@dolcini.it>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Add SODIMM_202 gpio-line-name (Verdin SPI_1_CS), the name the Verdin
iMX8M Plus and iMX95 already use for it.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi b/arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi
index 8388a4d1c54e..bde18cc5f796 100644
--- a/arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi
@@ -934,7 +934,7 @@ &main_gpio0 {
 		"SODIMM_58",
 		"SODIMM_60",
 		"SODIMM_62",
-		"",
+		"SODIMM_202",
 		"",
 		"",
 		"", /* 10 */
-- 
2.47.3

