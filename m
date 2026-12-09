Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796877;
	b=N4fBKGHzn9LrstYaTqz24lUSNA+9mq5aMjZwRFl46EZwRO5e9ukv89tOTCU4EM92TeIS
	 Z+yvKZpkrkhuZpQMydtyvLM8E/Woy3jREZlRwYJNaTWXvJ/263WfsBQpB8n7yZv+GEHdf
	 bGnU1rXFgLRH76I1w1rooPnXIjt+Anskn0IAKo2PvL0gm0Bafa6zmg2+KO0VeZcyDvsXK
	 frmqh3RnrsU+vxTGslMzzDY39V/A+GuNxY7V9mCrVbIgng0DTEv1uGFkdVISdk1y7LZ+9
	 nLTfxsC4u32/CvMdIIM94HZ6xnyOX6hcoIII0am08sHenH0usAIeQwGjUdAGB4c1Eyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796877;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=O19BGbyVwnB3L9MUh0z33pksNDe7PoH55xIFD/TAlMQ=;
	b=EwgnWhenLhenr/AjW1JCLO9cyDvt3haVm5iGs6VuxuYFGo/tfGR+/rrKsqycBCZmxsBY
	 gSi6B8ZHyinyMohKN7Jdr77BmKuvLuXEH19y6AXQER6yjzWbhpcAqpS+7K2wZ3TeqVc4g
	 gMdNqgJHO3Ce+yrPCr3sfsxlEPG9wKSF0vWNY6wlN5UCqf/h+M5iWCwTiRCaE50dFV4YT
	 9DU5pEX4lI1a4Mum6aHRX+StVNL50VsdIGYPYNJsdfPmYsmLPpBMUT2NSjadzZj9yq5um
	 JCjZv/ge8LzlGGFfEa5wpobgwwW2CIFPTm1OUFvGFpv6KAmY5pnn0ffB1J9qYX8XWJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=JnyDWgNh;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4328606A693;
	Wed,  9 Dec 2026 06:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4328606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=JnyDWgNh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796796790;
	bh=O19BGbyVwnB3L9MUh0z33pksNDe7PoH55xIFD/TAlMQ=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=JnyDWgNh2z+aWHuGeCKw2zeLM69tCBSMucKDHfoauSL8hkhfkQQzRZNtX39/wsf6p
	 d8Rv1JfNTKEZvbw0hyHhS7jbU3NV10lIGELELaEigafe2aZpciqQN7Cu9sK7FpXRF6
	 2tH+OdIcRZwTySPaX/ewyqHs7E3x6sIykMtoPZpw=
X-QQ-mid: zesmtpgz1t1796796788t889463c7
X-QQ-Originating-IP: j2jaXvIP+00hzmR1e7o7QO4B3xhP0xDp+vY9nhba1D0=
Received: from = ( [183.48.245.196])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 14:13:05 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4178874071767953873
EX-QQ-RecipientCnt: 18
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Wed, 09 Dec 2026 06:12:48 +0000
Subject: [PATCH v6 4/5] riscv: dts: spacemit: Add the K3 APB timer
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
Message-Id: <20261209-spacemit-soc-timer-v6-4-88c540359468@linux.spacemit.com>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
In-Reply-To: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1546;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=eQMxzwcGT63jJp9/lADCdUWTiw98Ed6NzEV5vLrvKZw=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNkSH+MCAlY8d3+ouNJpiVr8w0TBmPB76xSeX+jxWHteT
 mfel9CVHaUsDGJcDLJiiizdD3i2FfhE2RYIFPrCzGFlAhnCwMUpABNpz2Zk2PebyS6YZd13l/4b
 0Q7sJqvmJk5Jq1ASy+s9kLbU8P6KYEaGk408y19ee9T1X/OP0dwnMa9y70Vtuf9oR0RWh9P7Jl0
 zJgA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MA1Hj+LbltxIQjZIhXeywy9FmS+Rx3OYLT9MKXfPd+ELgblzH0Z7deWB
	FPBBs7juvhbyHnHwbBLNV/m0KK0t3lz4kMOjLnPyD+hugl9MdIBDRnTtd7qZKuv9yr/Ey/j
	fn+S5zE7DGr76yMqSnfLyxel3omy/QXA6n8gifzLjyPIXzMLCiGIC9dnWKQvaHsOkBUCaeG
	jjwsVUrHr7zj+TH6SW/ErIM0aeA+8TdQNNBF8lh5a2VEQBr1a/dxyf3FpLkpfJUwfZDpz/5
	BKmIQuxGH8cwA3YE83wSZK8EONVY6LliZfCG0QczxXpX0+ijfefAGBF+cu6tCNTg24w1OHP
	nhUw/0Lut64jbuR7g45sG2SV61J0xwuc323NefGWv/4lRfwhsfQQ93I9JtlkvPe06ZPSgym
	tvco36WRMf+/w0VhltBA0dOAHSEy3PUT0qsx2q08WGTe345DZGxjz0fZbGO+cQ9MXwyDC8e
	bSDTpMLKsqjnXHgS0ARafjMLff1wj2q8yjacoaF4CDTidfK7a35SDeMVWpUXEfe5kukMzTp
	BPg7h0p6fVe1Dx0Ig1hq1KWoq1oyR0781AaJNOyw2wH3iovb/i6VCqpcoU6TljoOpA2XeEE
	YR+TULlGJ2cYAL1r5yBsNQuThCx3r9QsiXSsAkzfZgJ60MozLLc/dZruOR093MRdY9CXMMt
	f+itE/kXId+gVa8zndgQIQnt1YWtnjDyNMvu9DmAP3eIqn+nbxY/S70B6Td9izS76RHrXvC
	8pRMlDwGqXJns1KK+xVlsAEC1+IDj/pebGUH20rFy8/SE/6YEk2GjiZSS8uXB/yr3AkxWEt
	J2vqjMwkXxOOhEewW9FfAlWJEyDPsGUBZuH5LscLWf5GdOo3/ykBjDzQJNTcupNagC5nJbD
	9HJhd6F2dARs39G0eF5nhJcyaXdRk6lHMtwRVIW7XURTAQkve3K7l5ZHzfXnzEmADwUYKEB
	Zisn9CRKS/FHjHKSeDnP6fzuo4tnN/TLc//NiFMQH3NzGx6Khc7XWPrzcUVkm6Z4gFVGUC4
	OCq4+2rTCAdVUYPT4zGHZsuldSTMCabDlEJ7mXrHQay7tbs24lM0sy9ZomC2jaYCijg/NRJ
	INEDNMFbv6KghQrON17F2gbJYQUUPA72rpwKWYtFjSHijDHg53eB36bnKardwvN2Q==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

Describe the APB timer at 0xd4016000, select counter 0 and wire that
counter's interrupt so the block can provide a shared clockevent.
Select the oscillator-derived 1 MHz input and connect the functional
clock, bus clock and reset.

The register interface is compatible with K1, so use the K1 fallback
following the K3 compatible.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..9584bb93bf33 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -777,6 +777,19 @@ syscon_apbc: system-controller@d4015000 {
 			#reset-cells = <1>;
 		};
 
+		timer1: timer@d4016000 {
+			compatible = "spacemit,k3-timer", "spacemit,k1-timer";
+			reg = <0x0 0xd4016000 0x0 0x100>;
+			clocks = <&syscon_apbc CLK_APBC_TIMERS1>,
+				 <&syscon_apbc CLK_APBC_TIMERS1_BUS>;
+			clock-names = "func", "bus";
+			spacemit,counter = <0>;
+			assigned-clocks = <&syscon_apbc CLK_APBC_TIMERS1>;
+			assigned-clock-rates = <1000000>;
+			interrupts = <26 IRQ_TYPE_LEVEL_HIGH>;
+			resets = <&syscon_apbc RESET_APBC_TIMERS1>;
+		};
+
 		uart0: serial@d4017000 {
 			compatible = "spacemit,k3-uart", "intel,xscale-uart";
 			reg = <0x0 0xd4017000 0x0 0x100>;

-- 
2.56.0

