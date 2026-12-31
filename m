Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740269;
	b=l+olKKr9/m4Xw7Y5DptenUY8or3pl3HcDgbfKgWTw1RLe0obR5A4+h6TCcyt15FwxmLK
	 hsx2lQHhshUTXX/19qWrh180iUj8joWQ3ld1ZJoWXqKTJXwmhvYsyiwr6l8HoRI1VWJN+
	 RpU1eafs9f49hwcsfalFDw+8vP6kkLaiijJLYFgqcNQNX7JVYWBxn9bX+Ug3b/mGD9qyX
	 YjVCThESg1+b8WLmD8tepCn9rylMfBXPfbmZRPzUY+S4QYKgZIiZV4c9H/magQPOghSVF
	 fQvnspQcxc5ZXC+gQQye5lgD9YyUWSZR5JRnaAAOmwS/jCLky25VX/BPpXyghqzFqfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740269;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Message-ID:Subject:To:
	 Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-CMAE-Envelope;
	bh=bETyVJ0qqTNMXOcXDyR3GxIXizqx4u59HypU/JepU6Y=;
	b=5SygQ2twEu3VNmf1Dqe/s7eNscl2+9WTmbSysYHe/Abq+9Sk7qBC8QSatNZ2zzNsvv9u
	 PebiZ2+GnXeX0mQeaFw1eK1yg04+B9+3S9hNJn9jj+3C3O6jJOs+aBxCMxG/akhjb7hqs
	 YMfMl4Ul9cJyKctEUgk0QnBFx83McdHmoUfUlf+EPiXpVKFUPaFFSKu/i7o5LRY6grZ6j
	 rjl6SHMikPARQ+wO9ReeNwQDapecI6IJXHUoEhztoxKwARMYDubAPikz03EiQnX7Iwbbh
	 1/PG0+x3KYQj0nGYWajT6XhBXCRJrqG6NCKLQ1LUO1vDz2CMRvGn4mgihDiINY/dbFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LFE4jJUG;
	arc=none smtp.remote-ip=62.149.158.218
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43823606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43823606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LFE4jJUG
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id jKVix12fULOpzjKVixQCoi; Thu, 31 Dec 2026 19:04:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798740265; bh=4eqXb2w2fBbLPtdU9ka0hsYmbMIqllR3nag0u36kXMs=;
	h=From:Date:Subject:To:MIME-Version:Content-Type;
	b=LFE4jJUGcNE8rmfKoecYNrQLtSfr0HRjiTjWS5ZDOtHKZhudKrYDSCWpSxFT860GL
	 0Rw/MPaNhWRRQLCWR0jRF9XWYL1l0QENw4789lmwj1oHv0k8+zPwqjPUGuvYxlHq9H
	 7vW0h33yh9sQpM8hkGS1AME96k0UgOHjKeV7AIOAmu+JWLK1yUSeDMIap2IKoa4VLK
	 vw1/4bkEt5svsbEE9gXQRHvkSz6LqQUK9qN4cZMJhfTgIGuKVbqMmwS6sniiGyXuBb
	 0Lel2tO/mHOrWk+AhkP4IRJTRWAv4vKv51v7gplLGveeqZmR47XpkBlMSYEDSZ51DT
	 h7CpgnNBCdsZg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 31 Dec 2026 19:04:22 +0100
Message-ID: <179874026250.2065838.6055071206807447815@benettiengineering.com>
Subject: [PATCH net v3] net: phy: realtek: Reset after clock enable
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfA+46LRBPe/WKeOFgNM2Oj6FrTKy2CnsRQrmZc9u9OCebxhndsAlJkRhdngI0Gp/Cmk/WGDslHNnx0FFlXyK0GgaIomibVxVjAy3wUbPoWFbH7N2mTS0
 IMoD/RkWN/Vaykc3cLWWAZSONSH2SCaWG2Y1F5KjEftAS7KMxKglvDpJv1bGlFqqu+LvWjabcb9jNg9jm67aTOEX4Ll7DjSArgP5jejpvwmdcd13BurEPBiT
 si/YcE6+/uiDVcCq3QW0yJsJD59nNwzIfr4HbDWHvqhlolJeVhWIdfjRi5OLZrGqZnbrrigBTYcMLTPhFXD3uicYg3JGtWU3ap+Sl4tK6F4ur77Bls2T3LOH
 8WseEx6S41KCsBf8pGQZk+jpomotTf9wi/z2EAkxgZAmu1GrDHMDxxHltfz7b2VflOkDHZUzRP7A7/+ceQq0KjM5byrqU2pbKJXt0H801oP3FcP0fmJNshpD
 oJ1di4nItgqaxqrVNGfGmODVmGoOWjdSdGWIIKsupJ/V5u+o0PookbdPFlEuEw2PM9q+UXgm62rGnZOku334Xl1Cp5gTxgzfL1GK5WBDF4u0oCtrvU31JosK
 JT1O6eP0gF9v6J5FQ73ZFGVI

From: Sebastian Reichel <sebastian.reichel@collabora.com>

On Radxa ROCK 4D boards we are seeing some issues with PHY detection and
stability (e.g. link loss or not capable of transceiving packages) after
new board revisions switched from a dedicated crystal to providing the
25 MHz PHY input clock from the SoC instead.

This board is using a RTL8211F PHY, which is connected to an always-on
regulator. Unfortunately the datasheet does not explicitly mention the
power-up sequence regarding the clock, but it seems to assume that the
clock is always-on (i.e. dedicated crystal).

By doing an explicit reset after enabling the clock, the issue on the
boards could no longer be observed.

The Rongpin PRO-T507 has the same problem: the clock of its RTL8211F
comes from the Allwinner T507, and the PHY is out of reset before the
driver enables it. Autonegotiation completes, but the link drops within
a second at 100 Mbps and never comes up at 1 Gbps. With a reset while
the clock is running the link is stable at 1 Gbps.

Fixes: 7300c9b574cc ("net: phy: realtek: Add optional external PHY clock")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20250724-phy-realtek-clock-fix-v2-1-ae53e341afb7@kernel.org
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
[only reset if there is a clock, only at probe, add the PRO-T507]
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Tested on the Rongpin PRO-T507 with Linux 7.4 and 7.3.11. I don't have a
ROCK 4D.

Changes in v3:
- Only reset if there is a clock (Russell King, Florian Fainelli)
- Back to phy_device_reset(): with PHY_RST_AFTER_CLK_EN the FEC driver
  would also start to reset this PHY
- Drop the reset in rtl821x_resume(): it also runs when the interface is
  brought up, after config_init(), and would undo part of that setup
- Add the Rongpin PRO-T507 to the commit message
- Drop the Reviewed-by tags from Andrew Lunn and Florian Fainelli, as the
  code changed
- Rebase
- Link to v2: https://lore.kernel.org/r/20250724-phy-realtek-clock-fix-v2-1-ae53e341afb7@kernel.org

 drivers/net/phy/realtek/realtek_main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
index 460184e1e6d5..47839d9768c8 100644
--- a/drivers/net/phy/realtek/realtek_main.c
+++ b/drivers/net/phy/realtek/realtek_main.c
@@ -747,6 +747,12 @@ static int rtl821x_probe(struct phy_device *phydev)
 		return dev_err_probe(dev, PTR_ERR(priv->clk),
 				     "failed to get phy clock\n");
 
+	/* The PHY needs a reset once its input clock is running */
+	if (priv->clk) {
+		phy_device_reset(phydev, 1);
+		phy_device_reset(phydev, 0);
+	}
+
 	priv->enable_aldps = of_property_read_bool(dev->of_node,
 						   "realtek,aldps-enable");
 	priv->disable_clk_out = of_property_read_bool(dev->of_node,

base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
-- 
2.47.3

