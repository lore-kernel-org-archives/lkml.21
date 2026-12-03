Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280547;
	b=yS8VFfJ95C8i6ZLD8ZC8yy7fsAF3oUK+KNYee2poFYpoFYLTb/ZVu0HDL6gj5lO1x/BX
	 +Cd1AWqjxH9zQDq4x0Zwk2bauHyDeS9XiTEtVTfAyDDoaPECK/wxx4GlOIwmDOXVU+lES
	 h3V9xHpUAhF9y8pxzCkx2ND+RcTR6funaHi0zl2awcqpirI9vPGX7vpCKrC0TgkUwJVPz
	 nwBj1+UacSpvudPulda3STt9qwnCW1vWzfnujo76E9OfzP4ohlvivx3784en9iDQzLGYX
	 jLbVxEl85ghsXQOTVajAZsiHn0RDO97YmsUCwSThqpyQ04VNx2rF4sN2l9uX7rB465Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280547;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=3CrYVoU3zFvqVscIbBNpIR9hMplk05KipIzTfhQmqdk=;
	b=ylLmIRzJXrZozSqKmGJVJSzdcGN1lAUsgFCBaxpWwpSdycSuXvksCJiDtpMq45XwNBkh
	 hO1v5QnEq1MlubvCVq0L58jq5yuDr3IlILG08QNkqgK6sEuQXsxoG7idNQoA38+3mpXVc
	 HBwBdlrFnZFeVlwYM3mqtyIuJyFGZYatsQKzDRox4Pvq0GWcGSoxv3BfUwlqMgA8ObDfJ
	 oxjAWnpSvFYkakReE6qeutwaTUvZNBGQL4WDee7FOGy/yrkymxbtPhOWTvSIPZgmCiYr7
	 N/YnEi3bTlmVfrZLYUvjT1hWtQrA4gmp5k2Dt1YHg0FslACTnJ4Y0ox+XZoVx4FzAkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=T8U9Ihcq;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21BCF606A691;
	Thu,  3 Dec 2026 06:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21BCF606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=T8U9Ihcq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=3CrYVoU3zFvqVscIbBNpIR9hMplk05KipI
	zTfhQmqdk=; b=T8U9IhcqxSbX7bjKxrUAIVKwWkfBNBDEgzkQSmqRICW8eZmZ6P
	Qj3TpxTQpt78tjulkcH+KrIgmCyojXZZkR4/UmZYIUs1zxToYLch0+hKAC63jF1n
	T8m9Gs1BaRys0dzYa4qS6wN6nk0py1lPbaQvqXzlXg98sDQJiSoTxDh7I=
Received: from mt7530_v2_final_04.eml (unknown [58.206.202.11])
	by web4 (Coremail) with SMTP id ywQGZQAn5QLREBFrn3J4Ag--.16173S2;
	Thu, 03 Dec 2026 14:48:49 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Chester A. Unal <chester.a.unal@arinc9.com>, Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>
Cc: David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 4/5] net: dsa: mt7530: disable regulators on setup failure
Date: Thu, 03 Dec 2026 14:48:23 +0800
In-Reply-To: <179628050300.1224.11499384961750115678@mail.zgclab.edu.cn>
References: <179628050300.1224.11499384961750115678@mail.zgclab.edu.cn>
Message-ID: <179628050300.1224.1593272316374071708@mail.zgclab.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:ywQGZQAn5QLREBFrn3J4Ag--.16173S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCFWkuF1rCr4kKFWUWr18AFb_yoW5XFykpF
	W7uas5tryvqFyFga4qyr47Xas0yrWxG347Ka9Fk390yw4FyF4qyr18tFyFvF1fKF4kJw43
	A39xAF1ruFWkuaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBGb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r
	1DMcIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l
	FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r47Mx
	AIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
	Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwI
	xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8
	Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0x
	vEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07br-ewUUUUU=
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgQKD2sQnNHwowAAsm

Once the core and io regulators have been enabled, every later failure
in mt7530_setup() returned without disabling them, leaving the rails
enabled and making the regulator core warn when devres later puts an
enabled regulator.

Route those failure paths to a common error label that disables both
regulators, and disable the already enabled core regulator if enabling
the io regulator fails.

Fixes: b8f126a8d543 ("net-next: dsa: add dsa support for Mediatek MT7530 switch")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/dsa/mt7530.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index e784123fb79c..1ae0ca278969 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -2444,6 +2444,7 @@ mt7530_setup(struct dsa_switch *ds)
 		if (ret < 0) {
 			dev_err(priv->dev, "Failed to enable io pwr: %d\n",
 				ret);
+			regulator_disable(priv->core_pwr);
 			return ret;
 		}
 	}
@@ -2466,20 +2467,22 @@ mt7530_setup(struct dsa_switch *ds)
 				       val != 0, 20, 1000000);
 	if (ret < 0) {
 		dev_err(priv->dev, "reset timeout\n");
-		return ret;
+		goto err_disable_pwrs;
 	}
 
 	regmap_read(priv->regmap, MT7530_CREV, &id);
 	id = FIELD_GET(CHIP_NAME_MASK, id);
 	if (id != MT7530_ID) {
 		dev_err(priv->dev, "chip %x can't be supported\n", id);
-		return -ENODEV;
+		ret = -ENODEV;
+		goto err_disable_pwrs;
 	}
 
 	if ((val & MT7530_XTAL_MASK) == MT7530_XTAL_20MHZ) {
 		dev_err(priv->dev,
 			"MT7530 with a 20MHz XTAL is not supported!\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_disable_pwrs;
 	}
 
 	/* Reset the switch through internal reset */
@@ -2546,7 +2549,7 @@ mt7530_setup(struct dsa_switch *ds)
 	/* Setup VLAN ID 0 for VLAN-unaware bridges */
 	ret = mt7530_setup_vlan0(priv);
 	if (ret)
-		return ret;
+		goto err_disable_pwrs;
 
 	/* Check for PHY muxing on port 5 */
 	if (dsa_is_unused_port(ds, 5)) {
@@ -2573,7 +2576,7 @@ mt7530_setup(struct dsa_switch *ds)
 				if (ret && ret != -ENODEV) {
 					of_node_put(mac_np);
 					of_node_put(phy_node);
-					return ret;
+					goto err_disable_pwrs;
 				}
 				id = of_mdio_parse_addr(ds->dev, phy_node);
 				if (id == 0)
@@ -2597,17 +2600,22 @@ mt7530_setup(struct dsa_switch *ds)
 	/* Flush the FDB table */
 	ret = mt7530_fdb_cmd(priv, MT7530_FDB_FLUSH, NULL);
 	if (ret < 0)
-		return ret;
+		goto err_disable_pwrs;
 
 #ifdef CONFIG_GPIOLIB
 	if (of_property_read_bool(priv->dev->of_node, "gpio-controller")) {
 		ret = mt7530_setup_gpio(priv);
 		if (ret)
-			return ret;
+			goto err_disable_pwrs;
 	}
 #endif /* CONFIG_GPIOLIB */
 
 	return 0;
+
+err_disable_pwrs:
+	mt7530_disable_pwrs(priv);
+
+	return ret;
 }
 
 static int

