Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036668;
	b=4gBUKwEkWwGY9ClnGnW+gjZgRsrEkybg3z91cm+q0LTqSDW7qyeMpd5C0NpRyGEmTRIp
	 CoILaYLRuwmll4+fuKrent1WRu8Nz/umip4Ag8NkLpPUp16eRMBHWigBJiWaufpQbRqX8
	 8/Yb7XYl9NtMJZ0VUAbqTydT4czmm0VvE1o1T8u/1Yu1giKGC+Tn/zrui0thz8gqg2Vsw
	 qbN+H5ytLmNlJrbyMXdwDcF+72f9jO+7PREwAUVC4N13TiJjeicA6wN3LITy89EIrU3gc
	 7qlI3oUSD8BpQ7zlC39xW8GfuIqWyxy31zALTKLbREmxLzN7omKsA2+d2Nes152KE0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EUk+UysylNWmSyJNNRMO0uJXZ71DnwqM3YtqR81XcWo=;
	b=YSfp1kYrWPctkPGJlDA0o/DrrFnrhzNozZxvZJPu1VQn2yCEXPtg6eExkodtVX6V1ynl
	 Bd6FCNkxKLt9BgPC6DZxrT+oyOx18hIMgYroMIlluKpslLawF/bBlpa0DQSQpDR2TXLhR
	 8sVHr6dYrA199/7i5goGS0ZObEd7bGsK2WUCoi6XRK1z5D8EPo8f8RPx27YI/98D1wwDY
	 xTHYrBGaQxwPFigXmZNE6Di7naK4oak0X/Jzz130I2SU9YLpW6NSib2JJ/Uy6X1gxxc52
	 +8yYwo7LbN9kLi3Dyx1Sf6r5rIsOUxp/l25m5vmsNGvu3lHBjb2eIojLrqzSm03t/dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tMOdWqtr;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E43606A685
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E43606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tMOdWqtr
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5edf97136aaso6175171e0c.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036667; x=1796641467; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUk+UysylNWmSyJNNRMO0uJXZ71DnwqM3YtqR81XcWo=;
        b=tMOdWqtrG4dcV2XRSwPy3bnATHM57nVdZlPO1tTdIsrs8nN0h1BEtZFWlZoqaYSksd
         lwo6F7X1bRrjEuLdEF7iHNkiafw8qdZMvD3DgAd+5ECKSZFXO6eONG0mD+5E9VtOcrtX
         WpjRt2A2GdfdbrTllllj4USi1QhIr3ykh6GkbQKv4+n0O52E8VMNGX+a1M2c1NnQjHII
         SLPOdCxv9IhugaAGEE6+rONt2O16/wwMFFb30SlCj3ui1NGimRbaPjL4CYv5JobLCsjb
         wjox+dz7besf7HF9vKgawQHrkpGKZfNqDplG+cmymDt2/nszFxw9t0Kr5sNk8UGgG5Z+
         viZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036667; x=1796641467;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EUk+UysylNWmSyJNNRMO0uJXZ71DnwqM3YtqR81XcWo=;
        b=a3fkvxX50QYOReK5AZBQSkKHH5SiNP/2zaG5r3Opm8KjeRPvQlnsIpnKRxOM8diNeG
         TxEZXsIz8CONJVPS5ZQ2XAIOrMoXpKi33bsAPX56MWncvbr997hb0YZMSas/CBv5YFeN
         kuLZcm+BHG8BjJzBn64Sc6cQoFhBaSvwYYojFIC3aEHuInSNJsGfltc8nLmge2AqI8+S
         yc/kuYxfdr8npNONJgZorXdW3jEZRnI9ii2ZpWcEaA8qNhRMe3f1izXuc+khRtWeIUwk
         S+I1rYu9TCp4EyZgi4Lwbnq8AD+hCIJzNWh4GXr1A8RX5jm+6TzYA6ZatX3Zxf41h8Uw
         7Iow==
X-Forwarded-Encrypted: i=1; AL+hErGcQnlVYo7/oA2Zr40adPxwMdSaex23OtnIh225DW9DEIyBBk52jGOfrOr8Rh5kr4hA6wUmdoEBmH0/X0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lr5AW4fZdrZDWjk3czOsgZ+x+kb54G/eh9mESCkoX1vy37Qiv
	FS3/XM/jb4pj/ulImzNhZvG/tFkpVQpONSuPeBtolnPgn1OmKWPdjWb1
X-Gm-Gg: AZFdTZeCufrgJLwzDsWNEp95bsfTGzqup5+t+5Lo/SI9L6gIiLDZ5mkbEXTV40zhJiy
	In3miBY0nPZAaQXOliXEL2ErisL/9yO0QnwuuZuL6B+xSqDdC/CcfK69hdEpw6KcAtKDvuL01X7
	rPknJnYKvSpUk+1Ti8/Ii5wiQDQlzqYiubDLgFpZdzrHYdbEkcXHBHBj44j5KOIBZSUlUi3K+WJ
	RiD6GrqNH6qCJSpEycjFgTS6OYkYR4v5NGP7Q5PHJyk3D4j0RL+UENC04LcEmkpbBqBamqmkeHC
	qp6GiUM1LZ+1LjdX7lZa+jd0Z9S8Clb4Rnb+UXpZkjCydWxbXPzZwJJNSjdlGZVDrsuSVHTLA19
	TjhjEdSmq+MJwKwS3YiDc44JuF97YC4fVofNXLhp9XzL+udvHawLpi9cEpnHLxvITszvzyzRj49
	ar+/gWC/cHuIgoQJu8RSiA4KBJpD+uL8PYppbFv/cMHol0S8SEWaRvihYq1MT7vKZVbRu+cF6N0
	4Ve1qTrL0thKTH1unNiBd6W/4lAzsnvQFjr/bZt/qMm+A3w5OPobibb8Z//JxXsQzo0ld8YqIz3
	1XnfuswdF8ewRKMSTzE6VXcGWELyGQv3R5Z2vUsipJfHmYUMwJGQyYjS
X-Received: by 2002:a05:6122:17a2:b0:5c9:a7af:8178 with SMTP id 71dfb90a1353d-5ee8adf15bcmr19517651e0c.2.1796036666676;
        Mon, 30 Nov 2026 03:04:26 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:26 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:45 -0300
Subject: [PATCH net-next 3/5] net: ethernet: ti: am65-cpsw: Add 10GBASE-R
 support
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
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-3-d2a3ca4f284f@toradex.com>
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
To: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Chintan Vankar <c-vankar@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Matheus Barbosa <matheus.barbosa@toradex.com>, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=2207;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=fUPgwxhZvByea+JHu8U7hAOU1hubeaJy9DytvV2oQKg=;
 b=QuT6RwnbnynjccSFFAT18nLK+7T2gym8FrOGnW8jmaLGOFanJC1hRRvYTzyO7XMAOHjGbHTdY
 8ECskAZtrVUAV+mI3haEhDXueVhUdnvjZSIF39bkUznPl9qeIdY4ipz
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=

From: Leonardo Costa <leonardo.costa@toradex.com>

Accept 10GBASE-R as phy-mode on SoCs that list it in their extra modes
and add the 10G MAC capability to ports configured as 10GBASE-R.

Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---

Running sashiko locally, it pointed out that the MR_AN_ENABLE write at
the end of am65_cpsw_nuss_mac_config(), which runs for every extra mode,
now also runs for 10GBASE-R. This enables SGMII in-band autonegotiation
in the port's CPSGMII block.

        writel(AM65_CPSW_SGMII_CONTROL_MR_AN_ENABLE,
                port->sgmii_base + AM65_CPSW_SGMII_CONTROL_REG);

We don't think this is an issue. The ports on the CPSW9G that support
10GBASE-R use the PCSR, which doesn't have in-band autonegotiation,
while this line configures the CPSGMII, used by other interfaces, so
the write is harmless.

Ports configured for USXGMII also use the PCSR instead of the CPSGMII,
so this behavior already happens in the driver, and in this patch,
10GBASE-R follows the same logical path.
---
 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index 30e054dc57985..f04ed95ba2ca8 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -2072,7 +2072,8 @@ static void am65_cpsw_nuss_mac_config(struct phylink_config *config, unsigned in
 			cpsw_sl_ctl_clr(port->slave.mac_sl, CPSW_SL_CTL_EXT_EN);
 		}
 
-		if (state->interface == PHY_INTERFACE_MODE_USXGMII) {
+		if (state->interface == PHY_INTERFACE_MODE_USXGMII ||
+		    state->interface == PHY_INTERFACE_MODE_10GBASER) {
 			cpsw_sl_ctl_set(port->slave.mac_sl,
 					CPSW_SL_CTL_XGIG | CPSW_SL_CTL_XGMII_EN);
 		} else {
@@ -2827,6 +2828,9 @@ am65_cpsw_nuss_init_port_ndev(struct am65_cpsw_common *common, u32 port_idx)
 			  port->slave.phylink_config.supported_interfaces);
 		break;
 
+	case PHY_INTERFACE_MODE_10GBASER:
+		port->slave.phylink_config.mac_capabilities |= MAC_10000FD;
+		fallthrough;
 	case PHY_INTERFACE_MODE_QSGMII:
 	case PHY_INTERFACE_MODE_SGMII:
 	case PHY_INTERFACE_MODE_USXGMII:

-- 
2.43.0

