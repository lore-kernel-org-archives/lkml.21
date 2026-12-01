Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136321;
	b=KjGmmL+dUrAfxmbXqKN62LKK93Xpx39Bh4NcudzssYXjCUHzDdx7YNw+Fn6zLS677GSj
	 DXEgX1gqtuODnhPct/UbSQqDOHl3txpgO9pkLornlYdDJcFyCS0lLGcdTxEObfR11PVah
	 zLx+YDuha5RcweONb8CYRkz9tCLuMCrgcJ25NWY8djNo12P81c3ZlO6+qnc1ljrOubft6
	 HtoUgZbngwBN3RLcoFSsJunm8o12/TAaCil/Ys8W+M4FBPqz7CR+QI6z0vt600z0bjoQH
	 nGexqnabI5KITSNVh2xFADak3TRojC/xVIhaHqyxX10wFJRq9PecMSsiiIXuRMchwjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=PZ7OU0SSM1vq5zb26wqA+OBKsjIXy29scSBZ1L4KqSc=;
	b=h4I4fmahYSj/xkXJDzbhRM/nI2YsBwWqoW9Zd1l1NTh08ZX9wE0gZ/Ef24dS9cPl2Tpc
	 jJge3G7CtT2kLxBS4rL1pD17/6RqP5Co2ncEuflouPHlVBgt0CzjEHKo3/8W6SUhMjazn
	 4SyRn7WcAvzlPAgvuB3cizrDTYRl+vyjw6AegY89h+fm+lUil8Xn+jRFKlo/udXhftYe/
	 ALSd+QwWQWSb10zJFNe/2TnW12uG3zEze25awQtCITAUdXEXmWzG9JhFKOohRAy0y+1yt
	 CHKN3gaOBj1wnlYlscihUerdvejzJj2Kowwl1oPcQ8G/x9alfwwCxJw7QhJRxUzJt9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RbHADoFh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C0A606A331;
	Tue,  1 Dec 2026 14:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C0A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RbHADoFh
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.4.pengutronix.de [10.17.1.19])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9827D2029FF;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PZ7OU0SSM1vq5zb26wqA+OBKsjIXy29scSBZ1L4KqSc=;
	b=RbHADoFhWUMycp6oTb8ktW4yfIVXz1NGjlUZVtICxn6fk0P2BdB72m8uLbMVyf2BrXMnfW
	RAEwH3npsTPjeUcxevOMX9J9Z+CRkbUsFlSp0fQq6XoRcQZQf22JzC+lQQry3bZkRVtERZ
	rsXW6xP9Q16JBmyasCioUAFxBBMC/jg15VouV3mwTsjU+Okd/FT9T2hjlJ8RP95CHG9hs9
	swabZG3TU8My+xurn94BMzOc4w7r7CBjXhUT7zJsaI4RohOJNNa3gX4GZ0zisNXxixFkj1
	N0Kj/uvhgOPK55JjCwXpM+qh/dOhcLU4ZA10UuTdzQep+n8pRJFYQ6NIvreN3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PZ7OU0SSM1vq5zb26wqA+OBKsjIXy29scSBZ1L4KqSc=;
	b=BV2SMrHMo6uI6GNaNoQYZ9H+91Vsb2KxCY72RpLoNHJwkuDaqaVGBPUCjbiV0i9pyh8jPY
	JYp1UtYTzrXTGIP849BRtohN69sl3WVRahPpz2WM3c2r6kLTUusPqVriYNbEahCjUT+jXk
	PJ73fmTm3UWxtivBKGNNSSkqGtRMMB9K9bHV8wo/LVC5vscUJFlmqRxpHfxRX5XuJtWQiS
	iUZ0+Ojzi/ZtXvnQIcOlVW2yHsgjbihyanPXXjUfhmOBLLcwsmj2RDD7UcnkKxqSTARl6m
	Ii0qpuOi7t2FjNVnnN+22zqnjXUI/ah3cYYchbRJJ9XsdmFslDzu4e1hY2WqMw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796136318; a=rsa-sha256;
	cv=none;
	b=aaiWRr2cuz3a8gJs1jDIpR+4KQtOHNw1Z4r/k9GdrydQ1mTtpkiYGe42Fw2G8wzUZZyhoG
	801r1401wYh/j41nxTVpFNRsGGwHbRzrfcfxP4vIWFX7yN3VQT7a5sin8hQiLrf8OHqlMO
	7qtEfDw+3wHbGoKgcI0JL0F04CjoJ2vTish3Pq8Ea54Q7JEBNabu7ONBY9AqLNIHTAG0Ls
	QiBtQ/4LZEQXs/u6aV6QU9Ckel+DXQHJoi7N9XBaYwMkvxIULxS/bGra4qzd4bzCr05gcP
	hpmiY3yflUvcF4Bb9DoS9VbnXLxvU6skoerwiLcsPAPa0hdqUMtbdpK4up17PQ==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id 746AB74176F;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Date: Tue, 01 Dec 2026 15:45:20 +0100
Subject: [PATCH 3/3] arm64: dts: ti: k3-am62l-wakeup: describe DEVSTAT as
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
Message-Id: <20261201-am62x-devstat-v1-3-f4ad99454fa2@pengutronix.de>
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

The mask ROM code of the AM62L reads the boot mode from the DEVSTAT
register at 0x43010030 on every reset. It can be rewritten by software
prior to warm reboot to change the next boot's medium, e.g. to SD or DFU.

Let's describe the register as syscon, so a syscon-reboot-mode node can
be placed below it. The reboot modes themselves are left out:
Board device trees can describe their own or the bootloader can fix them
up as barebox already does if it finds the parent syscon in the kernel
device tree.

Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
---
 arch/arm64/boot/dts/ti/k3-am62l-wakeup.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/ti/k3-am62l-wakeup.dtsi b/arch/arm64/boot/dts/ti/k3-am62l-wakeup.dtsi
index b5b70e71a0b7..d37395c9b886 100644
--- a/arch/arm64/boot/dts/ti/k3-am62l-wakeup.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62l-wakeup.dtsi
@@ -137,6 +137,11 @@ cpsw_mac_syscon: ethernet-mac-syscon@2000 {
 			reg = <0x2000 0x8>;
 		};
 
+		devstat: syscon@10030 {
+			compatible = "ti,am62l-devstat", "syscon", "simple-mfd";
+			reg = <0x10030 0x4>;
+		};
+
 		usb_phy_ctrl: syscon@45000 {
 			compatible = "ti,am62-usb-phy-ctrl", "syscon";
 			reg = <0x45000 0x1000>;

-- 
2.47.3

