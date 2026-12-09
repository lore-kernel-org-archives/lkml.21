Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796870;
	b=hQ/EtysXfGMzxpAKIsQV3Uo3rR/obvdXnOLynoyy1dCpIfZpVy91NLKe0tiGqhuVWe/S
	 XKHGXpCTEeTISuLS/U5D6U7IYfaSIBUB9HBT8Q4kRV4LOUI8hAm5Kqmp3ecc8fkfRRB5b
	 PI9fHOzLJi0h4zJAxopLRHyYOk2hPDzd0d+iixBoHt6vzg8XTaccdTvrZnSKMdDYUeCjA
	 XulqhWYZCjxwDHUJ+OGchTpzzKtriG4k+yyWD7daBcG6rJAalCyS1Phk+zGms6T+WjRK6
	 Ig3ccpDl8eylqmVtTNoYCZ+fs9eJb9JcdxFtY++5bkWr0xhPwC09ADNqLZO6mvL8v4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796870;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=yRcvuVXWN3PygZxPmf3RysNd/BjqiBlwGpVn/bvwSqU=;
	b=POxU3qlt+A+YG77BVbOodg93gWiJYP/WJrjryya3hr+sB0NYU+j4YXq8lzrB/405RXBW
	 uFJBCj5AK8ETtWa/zjoP2V/MQ6joA35AfR9ex5yuIxfdX4bBicwFfsPCNEpeiWvJevNZG
	 SgrrzOgrIzrmXzqpoc0K+TG19hNPrTF0XdUk/EmSJpR/gnyMPZapz4UUFyT26AVuu1Sq9
	 uPnUDw8QOwNSduKECzKxsgWt94p2fPFOBgiVwQA90WoAGId3pHfxecPYJluA6UAsnD/g/
	 NleDRJcW+52ulk1GqdJbdiWtcAdAPSicc+k8lKuAKWc5noHW6AAEQvWcvtOWMNVvpRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=YITvgnbX;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE37606A320;
	Wed,  9 Dec 2026 06:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE37606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=YITvgnbX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796796791;
	bh=yRcvuVXWN3PygZxPmf3RysNd/BjqiBlwGpVn/bvwSqU=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=YITvgnbX44SvdkQHpO0vxRwGJy/0NMg1T4x1CZb3k5UPadg94q84Uo3S4Ue6jY8Hw
	 YfEfHyYC6Ckj6UbDx+PCobGAaJwHanQ+QOd87WcnfOlWLfH1MHMJewxCC1bCBm6Ipj
	 RXX9yhmYS5HAAj0Lpqtx79J3IrNKTD1KJfF6JkUk=
X-QQ-mid: esmtpgz12t1796796784t173731e2
X-QQ-Originating-IP: IvS1EWh5ASFrfFK/wuidwe2vDkPrfFjJGHHslQvQMgg=
Received: from = ( [183.48.245.196])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 14:13:00 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16055686995512977754
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Wed, 09 Dec 2026 06:12:47 +0000
Subject: [PATCH v6 3/5] riscv: dts: spacemit: Add the K1 APB timer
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
Message-Id: <20261209-spacemit-soc-timer-v6-3-88c540359468@linux.spacemit.com>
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
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1525;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=HN0SZ1xhrNfuLss9rehl48gEkBQ6DlYUt6bNyLF1vVI=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNkSH2O38LPnyLwsKNt920/BQ1ijkjtRZMPchuSfyy7G/
 Y0PbwjuKGVhEONikBVTZOl+wLOtwCfKtkCg0BdmDisTyBAGLk4BmEgII8NfmWuqfDYfPFqTa/23
 1O3eqt/RIrN19qJPt701lWSu+GRdYWT4nKTLp7eqx+9TxO38u8JZ0zerss24zPPZtXa23onpZ26
 yAwA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OJxrSQW+uqfyIJAoQcjufFKfAMMlOXiKKmkQbGML/lJ1R3KIJjiIdd5Z
	9aGiadjMIW8xIzUyiRQ9kDAV818qJGu1WFwPF4Yt4MhKkr3YPMO1J7wXs4Mq1e5iJpGdL/+
	TZ7J6YKYavYSRtVy/5liAAGDT1dCWkpllqXAUHmwpJqji2WOXOw0Ak+QvxqMt1AhqDkfR8n
	ODagmOyvOqJsCiVJ+Wtr0LS7eL8zEr9vLb54oLAYbLeQmH7LhquIT3miSRX2npuDzUIwWDE
	YxhZ0ZgJznmt1hvauXzVbkMV7LBA8sJ7bQIiwqk6RViIWTwK8fbzOhiu4aNUTQRjWys/Gyk
	v8FUuic06ABjhoxjMgHJHm2ThaAqHZpEOw2eSqZmOZbPq/7i2eENKtCPGyCEXm8XnWhT4aT
	xvKbMyEUA2VG/mdtfcye6ULiD7IRGGPzcuNvWPMLt8NVJDRGSr7MU1tM1q42NLj75C8OuSp
	cwKws1Uj7RnXSPI68x5+jv3frEFuAdUj0jMhuwknwyfiExx0zswPp2GVoFEFWGEUqTm3VNo
	XUmldbmgB7oejy3eriiMeThQ1Sh5BFpMWhzvIwpBoO8olulb1Or6bElx/xGNPJyfx0Ej6yI
	EH354IRXBguYn4D4YXd3LIUirmNs40H+5HbCLAbFWjjB1zKnovgPKB8Fqyare+hcc5TjQoi
	RHhB+qCl+XATQ6ab3LfaVBgpBm4lWJxxF3ZNPTj7JDm2GswDxeaSmbpvv83SuJ7wK9MOiTf
	2B33zU1InK0xxKh3IXrwm2yLnqacOC0Kc9sCREPXgVWxql0g7Cn6LKeYn+y23v8oUn23ACf
	8Iffoar40gm+BsYLnsM7Q8Jw6LazcwsbU8y5IeOpRPW9+rXGI4ZvNN82pDUeUmTvxp6zZNG
	NeAJzRmyG6/3HXENYOalqLUVVfElduw3XLG+GS2AwFOck4KbeUbFFwJdgu+bYVrahVspi7U
	fWpJGdudO+PVielp2DJai5yvy9davVDx3X5i6lGP1XW0DwGV+4opZG8+v/+/uVoCN1rlSzp
	JbGisBSRDYdQrnhLNCNRfDgdlwIiuupZVcT/CSC8vLJ7ZOAhW0SpEhFxwGtwMy5V4xM6btI
	vdwC5X9T+98
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

Describe the first APB timer block, select counter 0 and wire that
counter's interrupt so the block can provide a shared clockevent.
Connect its functional and bus clocks and reset, and select the
oscillator-derived 1 MHz input for a stable counter rate independent of
the PLLs.

Tested-by: Frédéric Mahé <frederic.mahe@cirad.fr> # BPI-F3
Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Tested-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 arch/riscv/boot/dts/spacemit/k1.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k1.dtsi b/arch/riscv/boot/dts/spacemit/k1.dtsi
index 542bfc0d19f5..f8bee7490bb0 100644
--- a/arch/riscv/boot/dts/spacemit/k1.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k1.dtsi
@@ -583,6 +583,19 @@ i2c5: i2c@d4013800 {
 			status = "disabled";
 		};
 
+		timer0: timer@d4014000 {
+			compatible = "spacemit,k1-timer";
+			reg = <0x0 0xd4014000 0x0 0x100>;
+			clocks = <&syscon_apbc CLK_TIMERS1>,
+				 <&syscon_apbc CLK_TIMERS1_BUS>;
+			clock-names = "func", "bus";
+			spacemit,counter = <0>;
+			assigned-clocks = <&syscon_apbc CLK_TIMERS1>;
+			assigned-clock-rates = <1000000>;
+			interrupts = <23>;
+			resets = <&syscon_apbc RESET_TIMERS1>;
+		};
+
 		syscon_apbc: system-controller@d4015000 {
 			compatible = "spacemit,k1-syscon-apbc";
 			reg = <0x0 0xd4015000 0x0 0x1000>;

-- 
2.56.0

