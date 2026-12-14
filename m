Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291524;
	b=5WcsXweZj8ndUDCNat5arMjsWtC2d+4sSeIAZYnVgkrsEv1cPq8m/obmKQujEnEA4J3L
	 ylpTBxKRWSTlF0hztA2pEjKSzm+kNopBMNylsWZ1TlSq7LmgDPE90IH285XpbMfg3Mtg6
	 nGO48DPspUMbdGPbfGb3kv7d/Dtlra5v5qS8JnEXtY8EQAVGh14D2uDUjcsTQ63XB3wPn
	 C4+NIoVAlyeE0UGKL9eSAAIwj2PjOZ8/xj/pEKlWTAGIlAr53WZbNkWcfAzksHHlhyQPa
	 18BbRFAhPYCpWBUfkYZDdnyVOauUwA3gyI4PxJEM4FUTnsbQCKhXWHtLEy+13b9TKOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291524;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCENhCprXNzC5ZgrEh1UpS4PDAecGe2i22LugWO3uXY=;
	b=HxHweidIdqJ6Q+ZmvSzWA10QCBGiQRhbnnb8QdAq+ITOp7Dyg+Fjb6oXf9IaH1CxvpI1
	 ADHKtIt4VH4EHusWoFoapp6NJmxnqtcr58Sd8XiBRrcE6T2rmI4M2lTLMQ1jk4MMdbNJK
	 2vUljT0fTjVow8/5Egt/RdafubaAtLuY1BQymNUBXsrFsJLvLWNa0PHyLO37ClNzt1Kbx
	 t4JxKhvY+fpCEHcMzOHXh8tHFHRpilCAfVQWYi16NuSf4Fx1WI3FCjqWR1ZlLX//drFT0
	 btYWT1cp/IAruFwEstLamMQgVgnD+EA2t6j4/9nVLEZgouQ4Okfu6h6sphga4UIDVEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONoBJKKc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D1B606A32D;
	Mon, 14 Dec 2026 23:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONoBJKKc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797291524;
	b=oJZJsceoQyInPWXU+TWoJ4WTF8jhn/M57//nea9MJWco53dY8dzB9Ag+TnjGOk3dH79s
	 psoYoqAZK1GzfrKxsEH/i09iCLLxcTQeCgjH/3+3P8ePnKYff37bfnZRrVk5gieHph3Dl
	 IRq85NHtJG9/cCR3Xc0kJ3Ux5TLv2r6PaoRuXvDuSoNEH0qqu2ENkYh4teESZ7L/BRlHe
	 v0XKdLIQHcpoC6ImFOeYTPGkMNKtU9DXCf88UvLd2qZHh3TXDnB0JvdAX9oQGR/LAyth0
	 sztus3jLpuDvGIgZvQFI4tXTRUS3Z+09l7eiiFV0hdDPl+DHMR5BRci6hvf3RSMrfsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291524;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCENhCprXNzC5ZgrEh1UpS4PDAecGe2i22LugWO3uXY=;
	b=w0VDpKNYkd18YUrI89EGLQq9uuUoBrkJhN5Yhm+Od6VSy+y5lSorKa+Yf5qJkTGV66/c
	 CfRtbRf4k8HLjp7s/mEFnWeSwXSECOOxDMmOpuwJJoq4JeBtG6/FBK5khB9gsLCoaPESd
	 ghbtAr5+2y7TbGCHIzYMIE2zqbp32niqtm5S5TdSn9vIF211J0OtOw13TWqh2QY/1ajf6
	 qhRVNgCfiJ/MldYjkwgOS11/debjTDe8cG74C1iAEN4D7uuX+6HLOAdBVKeCCUMPsF7Sq
	 C17VnGCirquxGL2zYvhIKlt+0p26lLB2VVBkw3hPj2+uBZyzOYmrn8ZQudKBkmKXSYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 607B81F01571;
	Mon, 14 Dec 2026 23:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291523;
	bh=cCENhCprXNzC5ZgrEh1UpS4PDAecGe2i22LugWO3uXY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ONoBJKKcKKThbksj54rKV2PHtWJ4rPBXXItrFyUpuqHPGsg0wxF4EoRcHKyD0/eQG
	 qFykdLCBRsazf6Ge7M1HdFs6lkc4KO9UHibTDXooPq4yfok3IFJPMg/xhXzODmG8Yz
	 OaQbpeU3mf/HHsYQ57dmzXllvs9Eq75NoDnTyyl7uJAfcYwRavH8dIf9tKEdVgbVUs
	 fZZvqf/C2lyfvKAr+vYvT1IhPdCk6ZrDT34zze/GUs+szfMeyyh0Uj4VBumhlCOct9
	 MvgTbs/G8hmZHKPjK0k0X6TSV5rd7RyDm9cCFaaHRNn+P+vn2YbpftsOH4++9mpx2K
	 Zz3mgAXZvJWhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 098A053DFF;
	Mon, 14 Dec 2026 23:38:40 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Mon, 14 Dec 2026 15:38:11 -0800
Subject: [PATCH net-next v14 12/15] net: phy: Add helper to modify only the
 PHY loopback bit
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
Message-Id: <20261214-s2500-mac-phy-support-v14-12-75475944266b@onsemi.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291488; l=3275;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=aTQ8eSL8ALCWRgSkVUQrJVLsBFFtHpjnZN8ZOV7b8bQ=;
 b=Ovop1D12hybKNz5Dwzg9DPFBcNx7IanApHyg/wh2jHj1cNB1dlCynAV//MYOlkr+Ou7hsihNB
 qzCP4PyrJI6CjAsR3gEcBt+G3lAkoRzCIyBz/Rq1gv65Dmrcsvlbzk3
X-Developer-Key: i=Selvamani.Rajagopal@onsemi.com; a=ed25519;
 pk=5QRdM0HS/LGWWcUZZ9hVfZ+qbPQGZCumcTXOiN7Fyug=
X-Endpoint-Received: by B4 Relay for
 Selvamani.Rajagopal@onsemi.com/20260531 with auth_id=803
X-Original-From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
Reply-To: Selvamani.Rajagopal@onsemi.com
Content-Transfer-Encoding: 7bit

From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Add a generic helper function, genphy_loopback_no_speed(), to modify
the loopback bit of the PHY only, without setting the speed. This will
help the PHY drivers, like 10BASE-T1S or any other PHYs that want to
handle the loopback bit only.

Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

---
changes in v14
  - No change
changes in v13
  - No change
changes in v12
  - No change
changes in v11
  - Made the changes to phy core into a separate patch. Previously
    changes were in a patch that also had vendor code changes.
  - Documentation in the comments section is made accurate.
changes in v10
  - No change
changes in v9
  - replaced "fixed_speed" with "no_speed" for the API.
  - Improved the comments to be specific about not setting the
    speed.
changes in v8
  - No code change. Changes were in two different patches.
    Merged into one.
changes in v7
  - No change
changes in v6
  - No change
changes in v5
  - No change
changes in v4
  - Moved the onsemi implementation to a new, genphy API to
    make it vendor agnostic.
changes in v3
  - Added loopback functionality for onsemi's PHY driver
  - First patch
---
 drivers/net/phy/phy_device.c | 24 ++++++++++++++++++++++++
 include/linux/phy.h          |  2 ++
 2 files changed, 26 insertions(+)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 4730105b15f1..1ce1aeffd046 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -2944,6 +2944,30 @@ int genphy_resume(struct phy_device *phydev)
 }
 EXPORT_SYMBOL(genphy_resume);
 
+/**
+ * genphy_loopback_no_speed - Enable or disable PHY loopback, speed unchanged
+ * @phydev: The phy_device struct
+ * @enable: Flag to enable or disable the PHY level loopback.
+ * @speed: Speed setting. Not supported: -EOPNOTSUPP is returned if it is
+ *         non-zero when enabling loopback. Ignored when disabling.
+ *
+ * Description: Only BMCR_LOOPBACK is modified. It fails with -EOPNOTSUPP if
+ * @speed is non-zero when enabling loopback, or with the error from the
+ * BMCR access.
+ *
+ * Returns: 0 if successful, negative error code on failure.
+ */
+int genphy_loopback_no_speed(struct phy_device *phydev, bool enable,
+			     int speed)
+{
+	if (enable && speed)
+		return -EOPNOTSUPP;
+
+	return phy_modify(phydev, MII_BMCR, BMCR_LOOPBACK,
+			  enable ? BMCR_LOOPBACK : 0);
+}
+EXPORT_SYMBOL(genphy_loopback_no_speed);
+
 int genphy_loopback(struct phy_device *phydev, bool enable, int speed)
 {
 	if (enable) {
diff --git a/include/linux/phy.h b/include/linux/phy.h
index f1b1ad1dd82f..38a60ad4f68e 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -2318,6 +2318,8 @@ int genphy_read_status(struct phy_device *phydev);
 int genphy_read_master_slave(struct phy_device *phydev);
 int genphy_suspend(struct phy_device *phydev);
 int genphy_resume(struct phy_device *phydev);
+int genphy_loopback_no_speed(struct phy_device *phydev, bool enable,
+			     int speed);
 int genphy_loopback(struct phy_device *phydev, bool enable, int speed);
 int genphy_soft_reset(struct phy_device *phydev);
 irqreturn_t genphy_handle_interrupt_no_ack(struct phy_device *phydev);

-- 
2.43.0


