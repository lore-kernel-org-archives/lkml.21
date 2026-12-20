Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755892;
	b=ZMrYetvcbjfNHJKuUqiuX480fW9b4Ir433T4ND8TEkkaYK1OxivzoDTebog3EAgxeEFG
	 KlhTi+4Z5yn3Jxr0x6Vq8VCeMk34t9AIicOOlJe+8uaJPFNSeLnl1DnyWDzOR3a/hjehv
	 8Kq+x15RmnbK8bfFF34Idq7brW7f95NVBlDhtjUsMtwx+lsHI9B3GiLfIWUc8MaY6SZOv
	 dwTTPWB6ZIMdK41B63N8G97nafcy/LtpCCUaPR4CyqenFtQVxZeg71rPYfHuWDt4C7nBv
	 UZvm2LblLP/rGWtfhifx477uvbB/L/R4566v4jQiLD2gOx1S2vhFKB0B1l634hG0b0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oAP4UDy8ZPQFKCgdBnubDK+mW3pEIQn9Qdn3kgz11Yo=;
	b=hA4OFq4HZDzbjo6KDHeTMIXYZUQzx9AnwYDS8zIumbMV8ITI65qJ5EQfRFyDfsV8ysvI
	 +vr8cGVRpgOce1bImUlR1On8D0EM9V4xIx6yQmKpnXd1+XrWyytRv8XxwtIIQ8lIZewYp
	 26eSmwS5r02h8gXyWVtFwsdRqu+yTkRtlKnX5c23XFqjl9lKFQYlakSBJJtH3ltR+7/2C
	 uYpwuxSfIG02f4xOOOXaaWVWIFD7taTnl4xwJemChpyINeMtsu6oGNXO7Y8SLNWp/B53f
	 ErxKAn7CttzZqZjQvEKG2uGc/uxVd/V62+oe0FTf5+IwEsYTddX4qm9gaROClGZlGDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=08SzdPUY;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A387860A5BDA
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A387860A5BDA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=08SzdPUY
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f47a86637fso18080375ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755891; x=1798360691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAP4UDy8ZPQFKCgdBnubDK+mW3pEIQn9Qdn3kgz11Yo=;
        b=08SzdPUYRCY5E4V+qY8U+ahE9uQMJJfE4yu0gYAgxMJVQhJBUDKLhcnTwtGZQcqVLZ
         DgFU2GCNwGfQfUVRWnrn8VGKugAanJQCY5+s4hOrP457xoN/w86DmqAHnY+uiuUuaCNG
         SYNsMA8+kG20zhPIrX/vWfO2togWyTwCnSNo0rItrltRk9t721y9yqu8pWCQ3+Ndb1eH
         sijKQLBDKiIB9wuFkMv4a8zhc9MBHJRXB3jucpGq4sUIcGOFDv1NLXO8aKP8z8uiMEU8
         laU8Ee0E8Jg7R+31N4vmJAucVJ4/CCwHVHkkVcDK9c5FXR56pzwBUTjS0upBjly3DWaT
         2IRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755891; x=1798360691;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAP4UDy8ZPQFKCgdBnubDK+mW3pEIQn9Qdn3kgz11Yo=;
        b=JRqezam5PDWd2Wl/FDfzhigVXEzOpYbRdgTM/pSOimuyVlfLeadYgGMyBlEfYSEE0n
         ZX0a+Zf91q5pcM4cCe7CO8NDdZJxl20eC84Bp6tmdpmf2uO8CToI7G5f8dg2MudKLAuo
         D9kSvsayrsv33FFDUtIskIVExQr1L57rTPTalXOqbCZE23+s+g9zKvo36C5zRyYDeGl/
         uFEjmb8WEXjwn/r0q5/oT+K+M1ihjQoD18Zu5A3lz49bXyCCs2W1jTFJtT9gPsmnOnRJ
         +AMNxa85Qj2UzSL2CKokwfRPqFYZyJZFhVVKExPhxbOUTm6APARGxaahW9XiyvOXpgDu
         5Ruw==
X-Forwarded-Encrypted: i=1; AL+hErFVGXogDrpsuYvXP0wid61NKojpomWwgsTf+T5TlShD8LntjCY7luwBGi9XjRPPYMDIPaPIyAlo3ckW+LE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHqVmZE3M9iPlV6PtF0/C4kXDGP18x6AZjr8TUwkF+pasWPRkH
	sLNFjpc82baT8K3fghJ5006aY8rk1oXOgCVugbJoVhPcvDmaahOr6vaYn8lohUVyizk=
X-Gm-Gg: AZFdTZdgs7vCxLYF100XFIx6j+Vytk53SObk5xdd0t3/IrY/htH6UNR1xBDrSob+W33
	fm5kUDHJiHxOlSsbgYT06lcqhGy2zZqSE3dKy2JbyUIr/bakoqnAWb9D7mfgAfOgP1VmCz6TkFV
	ocQv3y6A3qGZv0pb4Mxs8E9e0S6El666pjT+VaxqHNoZxjdZdpWp4nTjJAQzeK8xhyqm3zPnMri
	JSIiZd3QwFeF24usKwtpXIRNx9ypxwSu0r90aKZRU9hIqE14eNv8CZ5w+dKi8SKrLp4QlI8kpI4
	9/8/jVo4+lIB0K381EmHeg3k6gz9Ca56ehrXpqyNVl8NEEAagQM0RTQGVQLX0Ty64CoIS0Fz7bo
	qxD61HggYx6XT5LDx+QE6SoaQ+2wmp3nsOuTAZk9FmIdpZ7P7xCb8iAHS0lN1T8dJm7pYl7Br5R
	dnwWMgnmYfzqSZ+avRVzmsR5ZCwmkhp5URGqYO2R4jylOiR3HARAFKIwa9MDHbB1lXfMv+iIV5v
	zKjua/nEAhyIFT5vlQ1j0IWVtlN0EZgjTeht/WYmkKVY/K03YvsY8kyno9qh+G7m93a8XBl8lnF
	83HGsYQrZFM1AChWb+2trGVmo1yi2mz91yxbrOklfVDgoPlltvXIgkMZxKwf/ee2Q3kimmtAbmr
	KleEPzbgys6tGFhM+OSHqHEzZhRdBTfHV2ko=
X-Received: by 2002:a17:902:f70a:b0:2f5:5920:f69a with SMTP id d9443c01a7336-2f590ef3f41mr29350185ad.34.1797755891091;
        Sun, 20 Dec 2026 00:38:11 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:10 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 11/11] net: ftgmac100: Restore MAC address after probe clock enable
Date: Sun, 20 Dec 2026 08:38:02 +0000
Message-ID: <20261220083800.1-12-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftgmac100_initial_mac() reads the bootloader-programmed MAC address
from MAC_MADR/MAC_LADR before ftgmac100_setup_clk() enables the Aspeed
MAC clock gate. On Aspeed SoCs, enabling a gated MAC clock releases a
coupled SCU reset that zeroes MAC_MADR/MAC_LADR, so a subsequent kexec
or driver unbind/rebind before ndo_open() reads zeros and falls back to
a random MAC address.

Write priv->netdev->dev_addr back to MAC_MADR/MAC_LADR immediately
after enabling MACCLK in ftgmac100_setup_clk() whenever
addr_assign_type is not NET_ADDR_RANDOM.

Also read back FTGMAC100_OFFSET_MAC_LADR in ftgmac100_write_mac_addr()
to flush the posted MMIO writes before any subsequent clock gate or
reset assertion.

Fixes: 4b70c62b9eaf ("net: ftgmac100: Request clock and set speed")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index b0c74b3392a7f..0163d95de2074 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -218,6 +218,8 @@ static void ftgmac100_write_mac_addr(struct ftgmac100 *priv, const u8 *mac)
 
 	iowrite32(maddr, priv->base + FTGMAC100_OFFSET_MAC_MADR);
 	iowrite32(laddr, priv->base + FTGMAC100_OFFSET_MAC_LADR);
+	/* Flush posted MMIO writes before any subsequent clock gate or reset */
+	ioread32(priv->base + FTGMAC100_OFFSET_MAC_LADR);
 }
 
 static int ftgmac100_initial_mac(struct ftgmac100 *priv)
@@ -1827,6 +1829,10 @@ static int ftgmac100_setup_clk(struct ftgmac100 *priv)
 		return PTR_ERR(clk);
 	priv->clk = clk;
 
+	/* Restore non-random MAC address cleared by clock-coupled reset */
+	if (priv->netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, priv->netdev->dev_addr);
+
 	/* Aspeed specifies a 100MHz clock is required for up to
 	 * 1000Mbit link speeds. As NCSI is limited to 100Mbit, 25MHz
 	 * is sufficient
-- 
2.98.0.rc2.307.g244b56dba8-goog

