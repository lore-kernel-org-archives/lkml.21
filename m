Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105008;
	b=mJObS2+MKipOVKHfDXScU3LreGMffQwUEgPZZYfe1hSKFnrLDDxWvWNoqE2qyvdbwH/T
	 q2GajdSzCxlNZu/mGrwjcMt4vcW9P4g8yJfsLhkNTdYyyllrBGAeKlvGVcgG0tl3xCbbT
	 CZSsF2roN6jYNX4GDQdQB1wTpkUe80I/wO9ON/e4TlgHlVBxbeTSr8PysKA/RAqB9wCDL
	 L707J1AeG4cnfFIFu+eZ/1g/gJ+U/QnQmAB7EeAXBQR5C4uEaq8kX2Diqn3CpmEn6t2m9
	 XakrY0EuGYAl3wFRxQtYpWMjaWz9YFf5QECTI9iGuUwy2a8slBQZ2zY+dWWnGTKrluQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105008;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=Udh0KePVPz2P+KEgRFK46HCNnvuPc04sotWantSTAnA=;
	b=kxMVP8NK+QhaTY5LoyTPe0xLRXutMfXpLydTcHMdc1NcLQDdMvIATySiao0VYtoiVbav
	 kcnQ1qBxsYb7l6xP3TURoceblIsyzP60JPCaX2avh79LoSA0aiZPkJhAh+PHrZ7ya/hah
	 qOom4TU0m+joEXaK/dRR8Wx+w6/cMmsd6CQUpqZaQewLb/8ZN05QcsxdzT1NpjJxrpQ2y
	 8irESktFUf3MKT+tY8j3JLj6SG2twFabDtL1GFMDpyZgPEIUScweWr85A3osN1DuWfFOZ
	 A+WgP5JEcsXsUmy7ZRbyLkWJsSjT62zFFiVjmGv1QvUPzhDXbdai7WAipwEl0vhMaLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=YAA0KzQV;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9892606A31A;
	Tue,  1 Dec 2026 06:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9892606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=YAA0KzQV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796104940;
	bh=Udh0KePVPz2P+KEgRFK46HCNnvuPc04sotWantSTAnA=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=YAA0KzQV1oyz1s+kBSdP9pTYSLj6JR+XP1RKxk7YSwTycC+6o+N/At3xhfh6PV4ur
	 znwW3E+/S7i+LTbtP6bzSt0/tXrSu9smyFgNFA7Vlud1nQcTWLDmqtvwJ5a8aDTe+7
	 ghO+IYw6ZDllTQbnwYiDMC0Ovps8DchFByrC7B1E=
X-QQ-mid: zesmtpgz7t1796104932taca65fbb
X-QQ-Originating-IP: MS52KnJRYmU0B3+3FFxARVnk3dWTMdr4pc0rKq72y9c=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 14:02:08 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4550521981940924734
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Tue, 01 Dec 2026 06:01:37 +0000
Subject: [PATCH v4 4/5] riscv: dts: spacemit: Add the K3 APB timer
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-spacemit-soc-timer-v4-4-738bd5a1f8ec@linux.spacemit.com>
References: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
In-Reply-To: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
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
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1594;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=7/IY874s/sYEZO78iYDi7Jrey4zx4KW/QQs4LHu1slo=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNl8ScdDrm1Z73n36MI5K7k1jhQam6f/vnmm63Dx8VOi7
 /42i/ts6ihlYRDjYpAVU2TpfsCzrcAnyrZAoNAXZg4rE8gQBi5OAZjI2zyGf6a/f3fY/xVLuscj
 oDZpTtnHRdPzNxo0Gs/IaHQ+1BGvz8zI8ONrXvFU5+nbfwtd3P2Pqc4tImHLAdWtQpFfnTLeN73
 35gQA
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: ObFHHlrAm4402bIyQrGT6st6w0fivSEd1nUyVWw5xW5f+yj6xOw1JSBo
	azlYVsYqAariFoo9B+PIRrSQ7aAA14vn0mgE6HyllUTc7dwxyol/Lc9h3bF4uOmQVWMHmPS
	LI0w71jA2sUxKK/ebDq8YIcBlJKS+il1q7vHIxYppflIZEyU00JSRL8jUlEuI1Jbg4JHA7D
	2aHjzVs/9ugO58G/iSZPsQQ84a57ypNy+mXC1pF+jI+5G81nkbuiKKQ/cYynq4Qp9Z36/6s
	Z0+fZwp4ee+SyunuuyTf6R1wfWb21wH6cAqmjGyzBqtkNacMCffh+0AFfxtZQBAsH4FycUG
	fn84l1L57HTK6JzzKTWDYxQFphySREtzLfF/COJ7n2oUSremzPaEFZr8SLcVCukqEP/TGpU
	2BqNEsoYJBN6Z4NLtjwMyqaH9E/o7sIYcLr9Hsu7Ss8Ucjh54fAXBGystdVyDQOKiivsMjM
	MLyfkbBT8JCGTDmx2Z5ZT3xaQwfwW0UY/Is4fnB2fOP/lHyKzBwYxh0hALSfgR/EkBQwTln
	TGl1tfpfKVFRJZ+AH5Ye9/LSOQYZ1Il77MKhC0p3y2P20/qq41a0xRtauP/Wc1SGOkdi1Xc
	L5qgLyY1gHP4crQqXwIPI3vJbzfkAnT+40afCXH6E2rBtnCo0594b+DJG8AOCAhx7j4eQ5f
	YmJlGiOiY5xZzKymhvTZBmxkvogMThrep7HRffibYynDqZjNvPlwzR0FefkWaqRndLsx83+
	KAFu/G6GoCGI4i5gqGwTwfMbvsHLbWj3oesb5uHU2g4TJ/3NsMexCcgfokxtqv0U4BFjbhk
	C3sjIS/r/IlcD/w1m5zjXywoYxcyNYUi0R4BAMxaiq0IWpTHuT4byAy5zagDhryLnCIDceB
	hF4q8mCMwPBZI9gPibDERCt3yVY+9UqizJ19dmx3UPFpjbKBLPssc6gXZDjVWtRLitlppVs
	sfIRQXzh7Ms5vJGFbGuTl4K+gAH1KG3hYKtCOnFBVt+Nex77EfjgrWHUWQ1PHRzfRkw6q4V
	8AYObsCFyTFJeKjq2RTHIRUhvcPAFx+NnMmpzjs+sRYZKxoaIy5QhaARj1ZMyjnwx9CeLHR
	gjjMw9RbzaOmk8yG8YA4dA=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

Describe the APB timer at 0xd4016000 and its counter 0 interrupt so it can
provide a shared clockevent. Select the oscillator-derived 1 MHz input
and connect the functional clock, bus clock and reset.

The register interface is compatible with K1, so use the K1 fallback
following the K3 compatible.

Tested-by: Frédéric Mahé <frederic.mahe@cirad.fr> # BPI-F3
Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Tested-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..7c78fce0ebec 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -777,6 +777,18 @@ syscon_apbc: system-controller@d4015000 {
 			#reset-cells = <1>;
 		};
 
+		timer1: timer@d4016000 {
+			compatible = "spacemit,k3-timer", "spacemit,k1-timer";
+			reg = <0x0 0xd4016000 0x0 0x100>;
+			clocks = <&syscon_apbc CLK_APBC_TIMERS1>,
+				 <&syscon_apbc CLK_APBC_TIMERS1_BUS>;
+			clock-names = "func", "bus";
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

