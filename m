Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233108;
	b=V5iL7ujUxPDlIOB4UU+taxfm+xfxFWzSqCHL+F2flEAjywUu6znOSQ7gJV17Wcq19kp2
	 IqeJ461a7lSNHkdOVaBk9lQaJ2PPN+mDBcGKXcONNtgthKN739hihvt0WTlDN4K17X1kj
	 LayDBqfCMc5OPkVy0TOLzT7JEHaFsftzphfvLVQxQRXL5Gvmr1ZgAylHC+gDBF3fJdb6a
	 zYdpmuCDJgEABqoWDdf8a2DVHoLNWLbQHohWB27rRAZim9qRr+CFPAo2EjKtzvv9v8Iv3
	 f3aVLOTSd9taBFxcITdZFrQxeTJlfT+jFV5KePL72xNmGYXE63iFX1KGNt6nxxTL6pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233108;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W/22WS6zsmY5/pqDQ+SMmLBfpVpLG3EM+wrxEOgmuaU=;
	b=vA8liF51xbjHx3M8KP4FZ0n14g85nXP6I9heBjVD+MHmNq7JUy5Hz/qmJB4hzamKXe0N
	 ZEHMhIwL0IHSfxSQKEN3lEjM3mJb+eb1+cXnsElelaNcUKSkKZutYV2niyCzeVJ6AODgd
	 yfsCT7HkpI9lc8u1zmKAjBp0qMgqfd84Dpe6XwGlvLjvhmsw/0IyWQfkCOljO5zqpz+pd
	 Z9RIfIKw8QXoaQ9AH0nwQf5PGFUwXEGi+y8usMSOI6Qm2S5WgqC7ZMkLdC80/l2UJ6xCw
	 eDZPhYCQZw7dSBRktrANScEBwNkC+4531Z27zP+KO2BCvy/rP+i08Pc+3e/KJ4AGWoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6+OtMUF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF11660A2611;
	Wed,  2 Dec 2026 17:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6+OtMUF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796233108;
	b=LewcXG9kAtfrtzOmD7Kd4yBhlOY+cn0qc0ki9aoH4aoaLlFQ1hnk4OC9JN/eteV7YRrs
	 pqdubm6Wo2WBxWMgQX3A9HSI8XamowNevRuU6Amv893hb7dgmvxPeQ9PW0+RoE9BR03SJ
	 UNDjwRxQEE6SSXVs56JyB/J3vHYkCUq6bTEXKE6o8PLls+pTI664fDIsYpsztwa9IZbRB
	 PewdIj4B+yddwGVtCnJA+M7IivK1Ot52SZoYQhcpAjaGciHBFk0ily167ThUxx+dKEBd1
	 LB0WxnyZtnnNQmcDXpJnve/unjFppxbU7bJjU5D6dUCAyUfUrEYAJ/plyrhnxUZzZ6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796233108;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W/22WS6zsmY5/pqDQ+SMmLBfpVpLG3EM+wrxEOgmuaU=;
	b=ZpEjHyN7h6QTSEtS00P1B+3Z4V2DqClD1SK9lQS64iL/s14gGS+KybwtkrU2o1NfqGPk
	 KTx1qIUa3+KLUMps7QsXrki/lg6b2bcrhqQxhSRwg7OUUROUa+LWwQx1SqbRRMfzVeoWc
	 aAZq9jkNnzonW+6Vy0O9P4HNmw/r7zxDJx4vNOGBkkObu5kt8k0Cyfdqp/5O8FOlVhfEY
	 GYu7Ir0uZkRqWrAofUcjERhdXPFTSHNy39pITwd9QKAXg1uiv4B/uzcd38as5x7PzL/NA
	 yp1HBUvXu6rNTLeJZ4SDfwI/Wrc4J7SP9SuZloI+Kfuyd4z7cYDDea6tO0d4wJ5pGBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 70E071F0092F;
	Wed,  2 Dec 2026 17:38:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233108;
	bh=W/22WS6zsmY5/pqDQ+SMmLBfpVpLG3EM+wrxEOgmuaU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h6+OtMUFnPIFM2bGBv512x2/VIeo6mMWMjSIoxPsQ2own3KtNM9RGmqov7K1Kuu4j
	 Cd7wgh58Vf74xlnqS48G3eIxJwBZ96DH1FPFJM3ml6Lg7ycTw2sKwx3F75TNvcgcXT
	 o7/tigFoKVW4yWDYKCAoUEJeS27WcIIe31fpOk1TaLfUgwcQOKFLzIHM1Cm41fwoDK
	 JvneJ1NaPoF5cwHGpfaZktqwBkLuJhznZwjAPTm9WcR9aa78Y9z8t1qQNLSYK/HGiL
	 Cdj4BHVbGjKKfWgDYTpq4bhZJMRVBoLr158AWlttFj7prSiOEzPFm8thl48Y3jqa1Q
	 lDzw8JJwZXScg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2129E4F5B0;
	Wed,  2 Dec 2026 17:37:53 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Wed, 02 Dec 2026 09:37:54 -0800
Subject: [PATCH net-next v13 11/15] net: phy: ncn26000: Enable enhanced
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
Message-Id: <20261202-s2500-mac-phy-support-v13-11-a2908fad2693@onsemi.com>
References: <20261202-s2500-mac-phy-support-v13-0-a2908fad2693@onsemi.com>
In-Reply-To: <20261202-s2500-mac-phy-support-v13-0-a2908fad2693@onsemi.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796233066; l=2467;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=csx2+CJbsQIczyXGMP2CqXgq9hSMEjLYu+i+73OS/54=;
 b=NpGvU4/KCqEEC4wJ3L9nku3H2n7HzidBSSAbmi16IzXHAg0MWHDj1bhBiTLI/FbJ9gTapX5QN
 Je+MEEun8TFBohQjDe2LXlcZb2uVh7VRmnb9tTtgSJ0ZgTc5KhgS6Oh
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


