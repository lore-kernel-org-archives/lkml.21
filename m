Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440481;
	b=GMXdsl5ww2eTEfhtuqc3zKG2BlH4kZHb8MbbiMcdBA8pBpyrmeG59XphzImTAcd6osE1
	 jbR+nvUmXdpMODJmQ5ador9U8aeggRRjg2YDNQLp9KwH+BIGf8Yw33eXfUe+DACPlMe7F
	 3004bFnJvozb+dJVmufEnjHz88CkzA92KQ+mVn09xFB6tgXA6t3eTsRoqimlTVlYEEzLL
	 qoHmDgs9VSNG2/vZcVe0WUY+xOfIc1VNjcJ5k7SzKN1Dc/akFKG1zjE26UNpBmzUKvK1q
	 LOHq6BPOeHG8X8R+2ShKgm66v5NTH0qqy7MqX/UJnR5rWIiE191hokY1VYSN+21Ic8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440481;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7y+0VeXCthiV0F8OTm0fn0ayNeRaoUGItAH8MP+3PYU=;
	b=hL0lsVRSdDSp+XYQTC5fyn0gru/AR0wI4Hv29bafAsXcmZTNeL4R1uixe6IrDDK/RSVB
	 GTEBxvWVhmCNPajEERzxz9YY0yfANoyPqJVpvGWaYR/sCKkufM2UJu2dEimQesttWuL1E
	 YjFKd5rwpZtAzb1nyTRP+HPHzs56WJ5f0Hm0ZOW5MKm4Yj8yVat0l9nKHoQoOdHXjzwVx
	 +qxcsL9+fHzGZCvmLjd3aR1DT8Brn4ipRy3RO/6tSBXuzsHkSoXuLZMydK9PCWO7uAET0
	 ZAZ4bLacNHnaq3DVc66Rw8z/rQmp5LqbsPM91Xp2b6mlXA2E2LGj/WFIVhwjgp/6oww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TKRb+DbC;
	arc=none smtp.remote-ip=95.215.58.128
Received: from mta1.migadu.com (out-128.mta1.migadu.com [95.215.58.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F443606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F443606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TKRb+DbC
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=D9FZIQBhbjrsqaOAGIJt1etj05hw7W0QWZ+3M8iG96g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440478; v=1; x=1798045278;
 b=TKRb+DbC5KSfTO8/peYCTNvHE5dUkX2hTMFube1A115c/BuIlW+el2idtJHBk5OejHsOW5Xt
 QbR8N7Ue82ZZpfNkzUcF2AOv/xldu78dKqbROtygf5Qx9b0d9W8QmiN9N2sNaQMqCwTI4e/0b8f
 2Q30jx4qEkgbvYKMdozA7Wuc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5cc5199f6b050a98;
	Wed, 16 Dec 2026 17:01:18 +0000
X-Mizu-Trace-ID: 5cc5199f6b050a98
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:59:50 +0800
Subject: [PATCH v2 3/4] riscv: dts: canaan: Supply the K230 IOMUX APB clock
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
Message-Id: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-3-c22810a91272@linux.dev>
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
In-Reply-To: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Xukai Wang <kingxukai@zohomail.com>, 
 Troy Mitchell <TroyMitchell988@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440410; l=909;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=D9FZIQBhbjrsqaOAGIJt1etj05hw7W0QWZ+3M8iG96g=;
 b=05oY3dRL3dedo/qOI7r39ghFc05psDukyC0iT9Y1Q23HFYxpx04rxMlUVJF9htQ3FjSzcPFE+
 Wn81h5tVbkPBB+ShvydvJuuky4MSTiLEIBE+yXnG7m9tICJ0NzGJ7pv
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

The K230 clock provider exposes the IOMUX APB gate, but the pinctrl
node does not reference it. Connect the clock so the pinctrl driver
can keep the registers accessible after unused-clock cleanup.

Fixes: 8f0a393b7d91 ("riscv: dts: canaan: Add clock definition for K230")
Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/boot/dts/canaan/k230.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/canaan/k230.dtsi
index 6dcb628a960b..1eb1e3936051 100644
--- a/arch/riscv/boot/dts/canaan/k230.dtsi
+++ b/arch/riscv/boot/dts/canaan/k230.dtsi
@@ -98,6 +98,7 @@ rst: reset-controller@91101000 {
 		pinctrl: pinctrl@91105000 {
 			compatible = "canaan,k230-pinctrl";
 			reg = <0x0 0x91105000 0x0 0x100>;
+			clocks = <&sysclk K230_SYSCTL_IOMUX_APB_GATE>;
 		};
 
 		sysclk: clock-controller@91102000 {

-- 
2.56.1

