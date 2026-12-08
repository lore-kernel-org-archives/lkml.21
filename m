Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756801;
	b=BoNix6Oy57PGHe/MkxJ3MvlH4+5MOGecrbFf9gDz1jdQ8mOfCiCMkPpFVFXxgh2wU5Wc
	 Nd1093FDtbdPeNEW2dOz/tMDur7re4YLuSb1KMZS4tD0VjigeuWPd0Hdfb/f5i7wXZYsa
	 5ZVmzTmNG0QoK6+BFbS67IfjEC9LiIZUw2EQNOIUF1D7C73aB6EZc678nY2CYVq6yUuxp
	 luMvzdmjDNCKi9NMjCrykjPXDEuQvum7gy2O5d3aEgmunFkeQvvobxzVWcOB2kqusQtx9
	 unuzdn0fwq1k08AbGjnhANnV5zSYhNQqAbpc3NK5RKrjmwskLrslOCGR2CRmkY5Y6qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756801;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=deggF6pm/HYArDc3Y9jex7ZG1vBfTs5v1G0ypdMsfkQ=;
	b=O4l40vPx9JIn3jIDiDwoByAhKDagcDYEAhSEn7LuN9Sx7oBkXa7wxxze2z9zzK7EK5z6
	 DFO5TmxziGdqab2bYV9iyALVJZfeXBfRVbtKOXzaoESBd/NZqjN7uib+8D2cWS1u09YSc
	 7zV62UNcAcFTYgGUGgChnR//PHSYRhq6kZ7dxqxquEGMr18mV4AahFBFbrZk4OgEy30M+
	 Q8ZuQ1S5kLzOiSVyj0kGXjhEYe+TSpx4zMcpBCh5M7nE4aqWZBU3OC/IbQegkJuD3Ygjv
	 N+KQq/Gp1VcRQkG2tRo/S4vfnYgYFFN7JRyVtXv4W5suZ6xFHsQUJxGO0bAamLYNwAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kjd6gb4i;
	arc=none smtp.remote-ip=91.218.175.19
Received: from mta0.migadu.com (out-19.mta0.migadu.com [91.218.175.19])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DC8606A68C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71DC8606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kjd6gb4i
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YxXneqRiySvsV3nzO4ZeWiNuUNlt5Tvrc/yWU6JMBjc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756798; v=1; x=1797361598;
 b=Kjd6gb4iLusw59aHGmbN8S20qBkQ3QDZtbAJG/Y0q19+JqLHNHXrZsx35+z0DFa3HSgWy9wH
 JFuz+/I8RXO6No9CZbbJxwUPdpqkLyz2bIvEW934i6KCDgtvFajNMRW4G/5m56DQYHCXIU+uPGB
 NvZF2Fy8WQmG+/7+fx0gjm+I=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c5b3e2e5d5134946;
	Tue, 08 Dec 2026 19:06:38 +0000
X-Mizu-Trace-ID: c5b3e2e5d5134946
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:05:37 +0800
Subject: [PATCH 3/4] riscv: dts: canaan: Supply the K230 IOMUX APB clock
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
Message-Id: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-3-1412e6c93649@linux.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756753; l=749;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=YxXneqRiySvsV3nzO4ZeWiNuUNlt5Tvrc/yWU6JMBjc=;
 b=BT9xVLow4WxUnM6SbJ5Zhxjp8Aj/O6cz8TxQkR9E9WMWR7lTioOruxwSEVf6PCndHBK19uqw7
 FDKT3O1hU3jBM3SCdxhqM84l58JWNSF/c+lE7+/TSVHqpTDUiRU1u0y
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

Connect the IOMUX to its APB gate so the pinctrl driver can keep
registers accessible after unused-clock cleanup.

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

