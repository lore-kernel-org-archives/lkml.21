Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136325;
	b=i7oNoR2BpoD0k09Q5YwjMtz5cgfcbqgJ7eOZ3WX7D0VSvF8CTL9q4s09/uVpNsLQODXK
	 J+3PZj7ti9c7QX/rs4xQlHXHxu4ABfHiWn2oRaO9VF+MT70prRSn79T4N0hFWV3Mh+35E
	 AGoS1FTYk/MQyTlV/nJbAKkVGY0As4yAKmIOwy3tDMRT+GbRjCApX90X2CQoqgknx3NGg
	 ZO56FmV9cmko8uUjDSHOqG4jXY9IT8o51Fr9jI5L9tUoTXvVjDIl+ioTZ/+XKcL3kD7dd
	 yDvahyDnjCEJ+7ad1iBq3v2CK8cLZ2Q/7DgmrOZg4iVNofm9jDzf++WmHoU6OF6XyYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=tdCvgEKdafYXKchlhcACzt7PPi3+ce/HBqmtTvWnWOY=;
	b=qBXf/E1jHbY4uEISp1EJwri+2yTFN/R32X7mY4BlIawGJq+w7fM/x0VptRJJBlhT5a5W
	 hkdzsMvX1USZ6+QFlok/eOHusjrI3RHQwWCbXjRaUIKqsCSWMNWCzAvmktPRHP6Ea4RF/
	 e2rr3lRGUyM5c6fOTIaFJTRqULqYqYSAp8MyFt/MMjDAxi9jnkXZCAm+ALEwQsHw24gOb
	 DvLxMNuS8jr1bbT7glVY+TbuwAS6SsQO15NXLFo4ndNnl1yf40Ri0FatzeMqSygrARS2U
	 INn7MjZkZN/lH/vpGqg1Ke3KSbZziY1VwiRAnbHV+Dg+gFe6FaEWEjjM2mT97KxEZ9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZkEuKf9N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E17A606A690;
	Tue,  1 Dec 2026 14:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E17A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZkEuKf9N
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::54])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8E4EB202860;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tdCvgEKdafYXKchlhcACzt7PPi3+ce/HBqmtTvWnWOY=;
	b=ZkEuKf9NZzSw9cEzyBmURJu+i6OD4KmIrQzs9e3u1v9Ji5x/oxft7edYWoNW7eSCwlGx2t
	RFSDFVT5NWWxoAMNNC5Sqc60w2RSXNFIr79n268iRRXwYHD3gNuJVFgvut3CCexdY1deYl
	pi4tVl16SwIvdpVZtl4RG7rvinTivoj9QYe6Q30IkmdUS2FQ46UWvDYLUS6wZP43MTEGMd
	wDe2tOKRQjcMDM1wFSshjqAmUM1lcB+U/vibosTJA+dQ4DtQbl+sTp5nkGj7azdkfCbFVe
	38CNQbwvC1uiyORvMS0ao7bkK70kUt/5oojtqwlmqxNp0jSwNtK3Z5bVPqsWiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tdCvgEKdafYXKchlhcACzt7PPi3+ce/HBqmtTvWnWOY=;
	b=hDS0BG3vFckd+qeJX0oneOxwFHhsflwloscJXMzDvUIH5XE2/UObsWwLbQBxAb5I61iIZe
	yphJRUAEu0sZaroAGY7i0FsYhgCustKi23JdJAV0Fo67aoziC2pbxRq5ecPrYWz+L3m5Bh
	FokDncIdWwwpaSoJ/EDwH6JkjT2cv+2wdRDGGfVvfE89NIoZKKx96jdIh6notu3tNklUnH
	IJsMSQxgj4Aue0vZ6rRjzEs/rMp4cCLMPWXBUWKdijKZONm1N4xe+857Y/T6x4wD5gpOxl
	jjUHPy3PSsK4omvSvjx/NnJDWfDjQSK4KQlrB1+jHnv9xvBxRvPDdIJec2TpUg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796136318; a=rsa-sha256;
	cv=none;
	b=QFHb5E6pwTAgaZlHErKHu6jNedkATlML6z5a2tTWWlmJ4sCAFknD54KCOf0M5apW3/STx6
	MLy8CTHm3Px0wnk4+KSa8IdtoGfaxCE2P8QMxYryT2YzgjkwmmLwjaGkvW8ZM7VIpaSlgX
	ukKRp8V1YPcdF+wJ2X7vciF7hHnCgbpPgosd/vUAUtA7aVwIGC2wURvd4djVgfeGD11Wj1
	pOmEPBrS8hu6isqzDODAUPOPmmnzw2ozDEiP7xonZn9bhtKJohR6j66mO/NfWMTo4QmiuS
	qwHukJ8MqZRnXYshome9BBMFJecNHeJc+Mt99iwhQjaRlxzAho/B+OhXwRlVbA==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id 740AA740E2B;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Date: Tue, 01 Dec 2026 15:45:19 +0100
Subject: [PATCH 2/3] arm64: dts: ti: k3-am62-wakeup: describe DEVSTAT as
 syscon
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
Message-Id: <20261201-am62x-devstat-v1-2-f4ad99454fa2@pengutronix.de>
References: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
In-Reply-To: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 kernel@pengutronix.de, f.diener@pengutronix.de, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

The mask ROM code of the AM62x reads the boot mode from the DEVSTAT
register at 0x43000030 on every reset. It can be rewritten by software
prior to warm reboot to change the next boot's medium, e.g. to SD or DFU.

Let's describe the register as syscon, so a syscon-reboot-mode node can
be placed below it. The reboot modes themselves are left out:
Board device trees can describe their own or the bootloader can fix them
up as barebox already does if it finds the parent syscon in the kernel
device tree.

Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
---
 arch/arm64/boot/dts/ti/k3-am62-wakeup.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/ti/k3-am62-wakeup.dtsi b/arch/arm64/boot/dts/ti/k3-am62-wakeup.dtsi
index 75aed3a88284..d7eaba599d03 100644
--- a/arch/arm64/boot/dts/ti/k3-am62-wakeup.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62-wakeup.dtsi
@@ -27,6 +27,11 @@ opp_efuse_table: syscon@18 {
 			reg = <0x18 0x4>;
 		};
 
+		devstat: syscon@30 {
+			compatible = "ti,am62-devstat", "syscon", "simple-mfd";
+			reg = <0x30 0x4>;
+		};
+
 		cpsw_mac_syscon: ethernet-mac-syscon@200 {
 			compatible = "ti,am62p-cpsw-mac-efuse", "syscon";
 			reg = <0x200 0x8>;

-- 
2.47.3

