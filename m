Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333437;
	b=Ly+NeJpMxWwvXWCvtsNr1cqW+77lLBhwmS4c1btdK5O6FHcCu2d3EGqdvJ+YrYJXbOTc
	 raLmv+ek2LltjUJ6tZ5KKW1KJbU9r8gA0PfU8w9Mtd2h3ux298ZxkuiRiCRlW5Fflby9s
	 hIrNeFLTyPJtv1/fnnK01gap5B419NrjuO9fMjQznZp7NcEYGt9QEjgWpa3gBMhpNCloO
	 EqTIjvjS3gHYrXBQ3DLlNL8mSiuThpHqDpALBbdzo+gzpuGTlA9f7iqMgOdn5pVziUvqW
	 +V8m48ZaDTj/gDojSfjhQlUVPOg2y8wGuECk8ZCtpXAa8oweBlb05EGVmrHKjaRkkKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=OXnKdij54pS+0JUsh/HFYN2dweI2ayy1TJJ/KDzv1G0=;
	b=qpMIHel4sUF5QfHTkRw36H/RRNiPWDQDx9ir1y40rpb8V32VW+H4nJdPo6z/mz4jqubk
	 mQE5y5AF2ZhAKg2V/q66gY2wMGLtAWsp2o6cbE0UWlWm0Qo4b0E/UNFg2dS+iIG4Iflw5
	 x6+trq/nR7Nj27/skG3MIrhIIbhaXhINysn0LG2pzaeon4TU7XMOHW7yNHkmSgFqbII5Q
	 JL5KwPxNfeZ6wpqIZEawska5BQ5ur5fq8VMI+tHokoPmXvpM4ZsNrnu0L+ojwvvZyFNIv
	 889PmA3n6K/v7yMsviXSHXsfOY0HT2GXZOq6KcNoJ1HJIYLCE0oxT01ajJYezBO7sjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dz1qDwdN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84FB606A31F;
	Tue, 15 Dec 2026 11:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dz1qDwdN
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 35C722006B6;
	Tue, 15 Dec 2026 12:17:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=OXnKdij54pS+0JUsh/HFYN2dweI2ayy1TJJ/KDzv1G0=;
	b=dz1qDwdNSwz++2tFTnHyG7lNjPvnC961nORCipgQv9hTFQfJiDyW3VVO5dvDxAxAXNmHS1
	eJJBjHvKv6YjJLUf9hmVFLQuboEKxf5m0MNRN1h77FzfyWJkNT2VPnHzGHeGaD/eo5Xwjs
	BbWsk+1PGV72CngD1yuszOmQZTWQzJB3weaJjJLV725n8SQdocOS0HZJIbObLL6vxUmeMp
	3GZwsYBdAnyj8buMbh0x+c/aL5bZ8lhFrjZpD5jpados3nYZJWW7WDCg04vxHaT25eAEre
	PfgCV4npiIYe5KNzOgY+vhteWQF/H/CxGZkBKlq1cLMZ2b4qs//y/PZCq/Pv0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=OXnKdij54pS+0JUsh/HFYN2dweI2ayy1TJJ/KDzv1G0=;
	b=A0qYZt4z63DLmnOE1iQZvyUwkUhDx6TpebRZ1Q3J/liId9aU8XfmqRkfPqSU8/84I/3n49
	mbgkbjVwv+a+qqNFzkFFzylwuZL/Tht4UBoQX0gSF4HUMiLx1fauQ5rTS08ulVCW1Cu5XP
	3FRK12nazxcuXc55C+l7l63A75SAVnY3duiQjy94K9BBJBqOL3Kg5/IEY/+P6mdFu0cYEo
	vxYea1aIw3BsW9HRuT/jLkSkCiUNafS1xbhEKlmTfU4T+ljmD00Qzxblu2jxKHhzsksloo
	S1TrBJIxCpN4vxi3rEemp4kQGXklXx0SCVVY1mHx+t2KyYGy0BgyAGX2cQl8Ag==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797333428; a=rsa-sha256;
	cv=none;
	b=gDYAO4ZHLg4NdY4wX9h6RwOdQO0JokmshdME2C+hPHVTxP2eqj5u368K0pIYkOPJj2DPGW
	Lcptm8PR+Q9cy4k58DFtkSF8JFxY+wyUCC0XDAbJ/F7MalErd7qO7Goen44hcuYkey0dZc
	cpPxwhjhCarfnIigDyViJ80ZSm1S9sPS+OEkVMNSw5+gbbAVN8BdwFX88Lq6b+wa6v0LHc
	QuM14WgH3O4y+L5L5MbCmo/ojxeQOlaCpx2DcAuaphTyS7ocZoBCdcP+0Ba3S7bymC9lDh
	XRQFMqvP/od6HsP0PFCJuFDA5fsTAbhVqlfASNpkwS680dDeGgtdGvMdEe0Fww==
Received: from ptz.office.stw.pengutronix.de ([2a0a:edc0:0:900:1d::77] helo=[127.0.0.2])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <f.diener@pengutronix.de>)
	id 1xdQWq-000xXO-0J;
	Tue, 15 Dec 2026 12:17:08 +0100
From: Freimut Diener <f.diener@pengutronix.de>
Date: Tue, 15 Dec 2026 12:17:07 +0100
Subject: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK
 5B/5B+/5T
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
Message-Id: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNMQ7CMAwAv1J5xlITUUCsSDyAFTGkwYYAjZHdV
 pWq/p0A491wN4ORJjLYVzMojcmS5AJuVUG8h3wjTNfC4Gu/cd7VqBKfzYRKnYyEQ9AeWaXDKNn
 kRbjbBubI69b5BkrlrcRp+h3OcDoe4PKXNrQPiv23DcvyAfkW+m6IAAAA
X-Change-ID: 20261210-rock5x-remove-uart-from-console-87affcf4b125
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Freimut Diener <f.diener@pengutronix.de>
X-Mailer: b4 0.15.2

Remove the DMA properties inherited from the SoC device tree
to avoid unnecessary DMA setup for the designated serial console.

UART2 is routed to the debug UART pins on the GPIO header of
these boards and selected as the serial console via the
stdout-path property in the chosen node.

The 8250 driver deliberately disables DMA for kernel console
ports, resulting in the following warning during boot on the
ROCK 5T:

  dw-apb-uart feb50000.serial: forbid DMA for kernel console

Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
---
While UART2 is designated as the serial console in the board
device tree, it can also be repurposed as a regular UART, in
which case the DMA properties would need to be restored to
make use of DMA.

Is the designated use of UART2 sufficient justification for
removing its DMA properties at board level, or should these
resources remain described regardless of its intended use?

Avoiding the warning requires the separately submitted 8250_dw
patch [1], which is currently under review.

Tested on the ROCK 5T with both patches applied.

[1] https://lore.kernel.org/r/20261214-8250_dw-skip-undescribed-dma-v1-1-6557b6dd6617@pengutronix.de/
---
 arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
index b8d90936fc20..44770b2b6b37 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
@@ -1013,6 +1013,12 @@ &u2phy3_host {
 	status = "okay";
 };
 
+&uart2 {
+	/* Disable DMA for the default serial console */
+	/delete-property/ dmas;
+	/delete-property/ dma-names;
+};
+
 &usbdp_phy0 {
 	mode-switch;
 	orientation-switch;

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261210-rock5x-remove-uart-from-console-87affcf4b125

Best regards,
--  
Freimut Diener <f.diener@pengutronix.de>

