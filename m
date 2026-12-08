Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756807;
	b=WMSu3QerlzgBmt6s03nTLIk/J22ckIOTuK45fXQP/kgsaIVmDtWzEfXN+oFshpxKa7B3
	 esJik89sew8upAVJfCg3spH+bZVXnsKXEqhXDOis0+1Zz9yGNR3e8xstS5HNE4+NGlCxz
	 LwpPIlKEkZG1j9xYFZhy3zP8gC6UIRt6yt9V9t8DWv9yXrjNSlc6WLLA3OD1DW7/MQOIe
	 mAAZNWgSB+aYDC3qyNccEE06OlieEpjojaSuxumxXgrqX11FidxQBDCr+0M3fIRde6xtF
	 7oJY4Douz6JxfzYW/TDIdck7LgpFwhKI1GxZM7IEmZt4XaJV3G5may6d51huuY2oLfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756807;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1bD0VGQY7a+34odjg+zKnHy2ufO6y+a37T3W78k+guk=;
	b=hkZKi2TL4BcCGWvT8x3x+kZkRr7bX+HFAywJgozSUihCkzbPAYF27NF5uJ+8XdQ0OZ3B
	 5XGQLDc+ai6fFaylpg8nrdjur1PnKqLn7jZ0DpnKhoMkrNWdNDFpsO3Pix0oILywVdQ8i
	 JwgkFWpHp6OZvtEqFBtL8SZgIobVNq5FH8ohfvgHdBkx3LyfazP93grv5h8ldOkRvdT+h
	 JZ6H1uxR8PlPt/CjTmxgN5OLWKSYR4EC2G5YweSnHWSh4RjBfkmOARTtI8X6dA87rkGdK
	 fGLc11RkmrhJDqvqIWtNyXLrY4KAMss3fiqT2DzXAag0IbfWVlavx88RyujNRrdEvUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NJuz1riX;
	arc=none smtp.remote-ip=95.215.58.242
Received: from mta1.migadu.com (out-242.mta1.migadu.com [95.215.58.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23741606A6A1
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23741606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NJuz1riX
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ldxYdPoxa6k2zsFL47+vlusWKnCeWk+2XDm4jxWksGg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756805; v=1; x=1797361605;
 b=NJuz1riXhSe/8vl3vbBNg9+PiJbHy8KE9y23vq3D/3s47sH6aniv78dzUb+aKp/ExORS+GXa
 WM8NP82JMSI93f9ds3u0Kfd28f5D4UqidK+B7ENRpElZwi1u6mm+fZSkS8rK1+2bLsPPI/K6ffN
 89dFITBYMIZd2xV/80V5VuxU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cfdc446dd901aa98;
	Tue, 08 Dec 2026 19:06:44 +0000
X-Mizu-Trace-ID: cfdc446dd901aa98
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:05:38 +0800
Subject: [PATCH 4/4] riscv: defconfig: Enable K230 clock and pinctrl
 drivers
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
Message-Id: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-4-1412e6c93649@linux.dev>
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
In-Reply-To: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756753; l=955;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=ldxYdPoxa6k2zsFL47+vlusWKnCeWk+2XDm4jxWksGg=;
 b=xGYB74PNmhxb/mPBmdval5ZI1aOVmO/eNuM9DpOClngqSA3KtIflOYIcdKNSDbc0leQXSzFSz
 kDuOaKB9cTEDraBxCgfGGbZTLRHs8XY4r7wjiaaHigIk0GFe7RNwLqI
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

K230 pin controller gets IOMUX APB clock from K230 clock controller.
Build both drivers in so pin controller can probe with default riscv
config.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 04ae305d5511..3178077df04a 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -167,6 +167,7 @@ CONFIG_SPI_PL022=m
 CONFIG_SPI_SIFIVE=y
 CONFIG_SPI_SUN6I=y
 # CONFIG_PTP_1588_CLOCK is not set
+CONFIG_PINCTRL_K230=y
 CONFIG_PINCTRL_TH1520=y
 CONFIG_PINCTRL_SOPHGO_CV1800B=y
 CONFIG_PINCTRL_SOPHGO_CV1812H=y
@@ -255,6 +256,7 @@ CONFIG_VIRTIO_PCI=y
 CONFIG_VIRTIO_BALLOON=y
 CONFIG_VIRTIO_INPUT=y
 CONFIG_VIRTIO_MMIO=y
+CONFIG_COMMON_CLK_K230=y
 CONFIG_CLK_SOPHGO_CV1800=y
 CONFIG_CLK_SOPHGO_SG2042_PLL=y
 CONFIG_CLK_SOPHGO_SG2042_CLKGEN=y

-- 
2.56.1

