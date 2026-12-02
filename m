Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233103;
	b=yhQm2nq2OwKJtDcc0Cjcr6tFT1cyxJ1XaTno5g9BisRTfad9d46wbELtnF/7Udo54pSk
	 uctoGHkiaOuY8TTA2r+HO5El3VeLT2w3xtL14m3oDR4Z84pwXkgRKJPT+wFAk6pZ1pT6y
	 6SdK8DpkyZlOHUY3NA5WLrLaWZG7MJtEFm1OqLlDsIvw0FXA2hiSaRdVA53bGkqmcD2qx
	 Qtu82jlcL9OXGcTgcglqGXPscSZqEyk6FeQSkPeCjjFKO1K0RDQdO5NNaFL1bY7Sr71MC
	 rg/wXhRE/5BgtVduWMBoII/CdOI4A8dH+5jkVjyC7fTqzxQAbb8cZaOecJNHNFv2nAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233103;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=88kZ4KSj3rUkvP8OhQP/zc5oPuDOH/NdckTnZtRwf3Y=;
	b=GDPY1r4FeziGRdnAmw6PaCdJhLfxC5wfAezXQuPMfY+xgaGGGRASauBYg1enetI/170n
	 fjohYMkLLWiikqh96OaCi8wlF42CIqZzCWCrJo7wY8exKNHFpYo8MRvbu9ts2QPSbN5Lq
	 fIg4n75YjJL9eQyC9tVVKQwsiF6baRY6X91ri1HJk9S/Q3ROMaJVIo3utSAJ1k7suARqE
	 QmvaKGLs/71wbUYz2d2vYDrEDcJKYb3JYx6KLnb8l+lh7l77Kr3Qp5Aifws7Cig3TczmJ
	 uWEMsup6WVGy5IeMnCMspwP/2jjbTePLXiGzCEwAfI77rz2NfGPjjC+H9z4cIE0pGjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9mqBV9y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AD660A3807;
	Wed,  2 Dec 2026 17:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9mqBV9y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796233103;
	b=euP3eYoczQTY3B1B+ljTCZBGKsFOXPHfwd3nPyxA5BLnq2mH1+Qo2pLpYVAORupmN6Iw
	 vHhMgLWbVVxJX4OwPeSA4RW113qKlWvySKV90O6hmnmUiILCLXo4V9T7uBLnXNmweI6vF
	 oYXhs/HFAfo2VJ1JYlYUibLrv09DZxoKa2KZXe/2X6Rh51Q73pVr+demxSDvFyW2nl52b
	 JPfEmpJdQv8Tc8IDYI4sHyHVbFSbiHQqgWqFatU+xpapaERtBimoI00IwulrbEf+Si0iW
	 U46G6n4peW9lzm9gWY4af/2eZfmJjCJKIkTcM5UXLPywB1O8k//OQaVM1o5c1qqzEGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796233103;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=88kZ4KSj3rUkvP8OhQP/zc5oPuDOH/NdckTnZtRwf3Y=;
	b=UgFy0Dxmkl2w0nNsdlYLAZWEjK+GeErKlYGLq5otboZKX6Sfk+RX/MDsupYfzBKcr2HM
	 6gG3LZQF340nSdIMGMra2tSmiNs8JdJyfse0ovVpK4RXxjQU7pYEXWOCFvM7Z5t0c2tcm
	 X4I2fj+AvY56ZxUqO78wSScikgS+ia/XMrprWkufjFyrBRXkzcAoZFl5qQ6AYAUTrI2UN
	 TtsZWrR4qN8y2VlidIhMOb804gs9UUndHSF3i5lkvzvocElm3AYGi1VC5Oo4lPtXIhntc
	 ddslxFXj4PtWd67NjVagmolfWrsSXkb5Xe3tTIEMJwiGSYSIZCDt1Tqa1iRHY5WJD+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74D171F00930;
	Wed,  2 Dec 2026 17:38:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233103;
	bh=88kZ4KSj3rUkvP8OhQP/zc5oPuDOH/NdckTnZtRwf3Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G9mqBV9yb/OVjZm6k9J9+mJB7X+KEZFnQTLyq+A7hhJzeR2JCLcrPDANcBhTR2Zjs
	 eZf0jJat1yiiDQz+PuosecirWvwv1alYuKDbeimKHJgP8OCgt85ZYR9Tz65j80E/jQ
	 LRc+YOI7eYSS34SQaHKqXA6kgz8166QVZ+/WN/8YeYdqJohJ4xdxceBM4m/2Dzcu3m
	 o5v1tERUwizhNCzkZW+Z+85OZjUWxuGACu0+STY+V5mn7Eq92++qcyYdmNBh45p+T1
	 gYS8t2/QmxwWrIejUuktLzsUqRe6P8+azrLDdo3d5+WO0q9QB8+jFrQ9/7PL+P0wWe
	 UGgJJOE+oqt8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B53A4F5B4;
	Wed,  2 Dec 2026 17:37:53 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Wed, 02 Dec 2026 09:37:55 -0800
Subject: [PATCH net-next v13 12/15] net: phy: Add helper to modify only the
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
Message-Id: <20261202-s2500-mac-phy-support-v13-12-a2908fad2693@onsemi.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796233066; l=3244;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=r2vcpp7nSXwWLzktMQ9Wp448P13HWN7dDfvP7xniFpE=;
 b=9cuMBuNVViwVebFrLS3XMhI+6FFKRyfPXWk1idvMr3pcwbUEEN5b8joeJHTkKL3gVt+ONMgJe
 Z9epf0KkgbVCs0qtM1SHAvJ7jnMBQ9TlbtT8kF41kEKLMyp9isXOVv8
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
index 60440b62e6c7..9b8490949de8 100644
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


