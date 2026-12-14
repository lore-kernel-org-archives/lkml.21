Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291525;
	b=1fiGtPsmeOABSa7MSh3kcxvPXpm8u5+wzPli4IrYrLPWZ2KUBqucceJeN4T5Mk/56ycP
	 6ouoK65SgUm02hoCrZ6Ii7sEdY1JjxVTJFs6gGjdNeycBI1Xq9brDPERnAV+4X5tVllpc
	 QXb45TtGjJe9I9pUAmL0nVzeZuI7aNiSE7l2ozZDw3Zd+JBq4+3tIUU3OLIzq86HxPNZI
	 oiD778s5QAb5uu/GUqC8+tyisrtxYiMCNwyKYLkF0T/RXRx9P9qJ81tZRSloVxlcZRp9D
	 qcDZ09zUtLW4uNqZKQpkMlckIKTb3AgFWeuq9CfJAcqb9BSV5wtTkAbaAFxMiOVi+CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291525;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1YI4FJRMBfLvjgVJqmbUnoD09n1Rs4jJ9ChdVtao760=;
	b=VbwSG+vQ4bI5G4Fs5O1InRCY+RVq7MIyRM8KXiCqlUAWj3utv1VoHtD7VDO8mXuZAAxQ
	 xTxxlIyKSjvnWaK0fzamB0N8sG0bqvFBKfxd35WYQOGBA6+GLoll/N7ciw5dxLEMSG9nM
	 5AkgOVaseRlzgFGo/HtlwhRSCOoIukYZ09j58VHanDd3jJSgNs/zyo2WQ3SaAGABwxK29
	 cqLFfuobO47AcMtotAEwQpgawpbSfIK88//I8Qvi8e4ALAdSfoBI3T3UYx+WiVMnNS6oC
	 d9xafnphb1cvx/UWN+TYOA7wYhwxxh6h+US6rF8r4CxPs6Y6SXsncwFJXu+P2SAhsqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJp7SXGd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CB6606A699;
	Mon, 14 Dec 2026 23:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJp7SXGd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797291524;
	b=FOHYPIttTKQummfC3O7ztn73A5CBvPbIPJZmZXRPBqpzgpGyrSfNf1/9dnMibiqzgulJ
	 jDQ7Ae/5Qq19OeJc7d+kPQ+/75Eng7b4PUBoS8gUP22icuFMsYXxpOgYoeoUY6nWTdtl6
	 j2ELreEwvcR+kbr4OvW2wl5fnqbcua/zLZ0f3ZY2m4Oq4Z3qVhYsnFAGa3poMRGc3m1oH
	 LRh79IkrVmPA3jW+rLeFYpNdEm9iyqWF5+3itvwTs6QLsyK+AU48nzSSQfibH6YL5VRp2
	 XeB9GwOsEqQJF6wFDK5YB1K/quDxaByISLOwCAEflWyydfcdPtmSki6XsO8XzZGeSsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291524;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1YI4FJRMBfLvjgVJqmbUnoD09n1Rs4jJ9ChdVtao760=;
	b=a+TxA2wxehmma69o5t4sPqqIKfBw89xe9GxN3e0Li9KPxD7DgPpHDEXDiO5omV3+MmGb
	 e2Z0V8CghtYiEKqVG6KJGj3MNGqUUmIqvQo2BqvJkZ0iLy/ZRKF35rbhcfamXriK0D4li
	 zR4YXeXjVcizIinvA3ARy8XNlGHbcxQXK1umBK88KWAVI2Yt2qKBWHAHoxQsaGdwf8eeF
	 8A9V0XcjbA08yFQuIxpgSX1jLHG4Oj9NCUpxao978We6CeVWaw8ViKnr6mrRzdofwNP0+
	 TCJHOcmx8mrkYPNWRiBZY4Bk7Fk+OjLiYwhM3E3aEbV9jZlIVr2vEL7Mw9lKXhV5e7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F2451F01564;
	Mon, 14 Dec 2026 23:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291524;
	bh=1YI4FJRMBfLvjgVJqmbUnoD09n1Rs4jJ9ChdVtao760=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jJp7SXGdBAmyDzEjVZS3Nap7GfleUxTU8nYRtUlyi60dShmcPzYLNLfnAGUNVjVwf
	 JJF7LNJ3xdZzcJR9tcUvz7o5bOVgMZ49KNlW+qEBh3+meZ7xizwl3VXJ50ZjJRU1lD
	 G4VCO4yUb1hmTOFyMp5se2+BTGUpChQT6KddMJStzv696U/LGdmXSr2FANcytK9tEY
	 kKe8j4SJz3AmX5FrZQ6eoLjIbiU9K9LAkEJetgjOK4I7avOJgWG3gWnyhZTS0EmLjd
	 5XvKB8GUoE4JmRSE9WoQwu7gs6YmcWhjIIKKsW8L2EnZh/PNz7/mvs0NWLGlD0CW3F
	 lzeyG+xs5eyDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C353753DFC;
	Mon, 14 Dec 2026 23:38:39 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Mon, 14 Dec 2026 15:38:10 -0800
Subject: [PATCH net-next v14 11/15] net: phy: ncn26000: Enable enhanced
 noise immunity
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
Message-Id: <20261214-s2500-mac-phy-support-v14-11-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
In-Reply-To: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
To: Selva Rajagopal <selvamani.rajagopal@onsemi.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Richard Cochran <richardcochran@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Eric Dumazet <edumazet@kernel.org>, 
 Piergiorgio Beruto <piergiorgio.beruto@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>
Cc: Selva Rajagopal <Selvamani.Rajagopal@onsemi.com>, 
 netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Jerry Ray <jerry.ray@microchip.com>, 
 Ciprian Regus <ciprian.regus@analog.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291488; l=2498;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=81T+09fFpJMgOtRnLKkDEsBmIuH9N2Leu+DVvDY6hwk=;
 b=bKndE003/OA4hSD5ddnAFmBvrrFhx6nQt3xNSXfcfhUJQ8g5ohBKmiINH5tOMQVH729/lmWgl
 KAef0isEMulAzdAPMjBksgQSQvxU3HnzQSSOaIGDn3OzsF3O7jke0V9
X-Developer-Key: i=Selvamani.Rajagopal@onsemi.com; a=ed25519;
 pk=5QRdM0HS/LGWWcUZZ9hVfZ+qbPQGZCumcTXOiN7Fyug=
X-Endpoint-Received: by B4 Relay for
 Selvamani.Rajagopal@onsemi.com/20260531 with auth_id=803
X-Original-From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
Reply-To: Selvamani.Rajagopal@onsemi.com
Content-Transfer-Encoding: 7bit

From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Intercept PLCA enable/disable requests in set_plca_cfg() and set or
clear the proprietary ENI bit accordingly. By setting the ENI bit,
noise immunity is improved and it is specifically meant for PLCA
enabled nodes.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

---
changes in v14
  - No change
changes in v13
  - No change
changes in v12
  - No change
changes in v11
  - Updated commit message to be more accurate
changes in v10
  - No change
changes in v9
  - Added Reviewed tag
changes in v8
  - No change
changes in v7
  - No change
changes in v6
  - No change
changes in v5
  - No changes
changes in v4
  - No changes
changes in v3
  - Moved as a separate patch
---
 drivers/net/phy/ncn26000.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/ncn26000.c b/drivers/net/phy/ncn26000.c
index cabdd83c614f..888d74b83125 100644
--- a/drivers/net/phy/ncn26000.c
+++ b/drivers/net/phy/ncn26000.c
@@ -35,6 +35,9 @@
 
 #define TO_TMR_DEFAULT			32
 
+#define NCN26000_REG_PHYCFG1		0x8001
+#define NCN26000_PHYCFG1_ENI		BIT(7)
+
 static int ncn26000_config_init(struct phy_device *phydev)
 {
 	/* HW bug workaround: the default value of the PLCA TO_TIMER should be
@@ -100,6 +103,24 @@ static int ncn26000_read_status(struct phy_device *phydev)
 	return 0;
 }
 
+/* Intercept PLCA enable/disable request to
+ * set the proprietary, ENI mode accordingly
+ */
+static int ncn26000_c45_plca_set_cfg(struct phy_device *phydev,
+				     const struct phy_plca_cfg *plca_cfg)
+{
+	int ret = genphy_c45_plca_set_cfg(phydev, plca_cfg);
+	u16 eni_cfg = 0;
+
+	if (ret || plca_cfg->enabled < 0)
+		return ret;
+
+	eni_cfg = (plca_cfg->enabled) ? NCN26000_PHYCFG1_ENI : 0;
+	return phy_modify_mmd(phydev, MDIO_MMD_VEND2,
+			      NCN26000_REG_PHYCFG1,
+			      NCN26000_PHYCFG1_ENI, eni_cfg);
+}
+
 static irqreturn_t ncn26000_handle_interrupt(struct phy_device *phydev)
 {
 	int ret;
@@ -151,7 +172,7 @@ static struct phy_driver ncn26000_driver[] = {
 		.read_status		= ncn26000_read_status,
 		.handle_interrupt       = ncn26000_handle_interrupt,
 		.get_plca_cfg		= genphy_c45_plca_get_cfg,
-		.set_plca_cfg		= genphy_c45_plca_set_cfg,
+		.set_plca_cfg		= ncn26000_c45_plca_set_cfg,
 		.get_plca_status	= genphy_c45_plca_get_status,
 		.soft_reset             = genphy_soft_reset,
 	},

-- 
2.43.0


