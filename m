Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280546;
	b=uFVibMMO+3nqDsIvh9LlFaHRBDuZfyZSzbD2n0W8wCDPgtZeiN3NIe+2rlVeG+lNspz+
	 4VuD6YYQmhXfnsag2jNkXabt8ySb0H4sgR2XMmYIZJfveP5L9pA5MC4kEkbtQKxSY58WA
	 FhiK+RZnMDq8gZ3FFZjGCrFHqj5pRN21u+ukGR3q72MWO7PYvm3Pn2Zr2E/uTqI+s2DtO
	 ewb13CujRgOhZPiFQppkoof8XNWQjwhKZXIBdnMKXc9rHho4wpX7ybrOPVLdPmSZQ1WER
	 OQjAGhCPGUEpTGux+UaXeI2IVeDTJYmvH0azPVapLSsFufy9a4VxBNt/w44C7kqeXiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280546;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=VDMSJljmAfhZVy/AlenbYWmd5UPXBejR+7yr7y9Bf0I=;
	b=ygdXX79SrutPaFtGL+WakoVzShmi5tOrAXIhxj1LzfJXAWROsOSeo1cQL3tcUskOfJAz
	 dm7Be9ehShlulDfGa1sodQdIbrcGrFABRQg3TFeIlYbxivkrf3XsdrSbNK4nT/LmlCjdk
	 fEj7Xotm5rr3PW7PXqMjqwNxFR7KZ1+TdVMz03zMlfs1wmCJofW1aplqCAIWOdKplSC9w
	 ILfG0W20VjizSWXCTJmmsNOAqSyu8G+R4VtGr0QNlG4DcbPtZ6yqErFw6TzfZrm4EWJR+
	 Ltc06a3XNeYnVBpL+PQV/dJlfGTzu/6WHRvN8xXRlVUyv2hBFRjmssfu44tz8HCr04g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=iYJmtaXv;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90D31606A335;
	Thu,  3 Dec 2026 06:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D31606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=iYJmtaXv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=VDMSJljmAfhZVy/AlenbYWmd5UPXBejR+7
	yr7y9Bf0I=; b=iYJmtaXvqVhgtUi/mhTFslSaIeZ59bC0xZEFgM/K8iDLOMhAKi
	qHdidvtjPTPiC2vWTwAcunaBO949FGwNOHgm4SBamO704cUP78q5wbzUxGKt2D+V
	5NZXfUwnFEUWtCSrY7KDf5paPiyOUIqVabzsgLup/PF0z+hrfVFoU4GXk=
Received: from mt7530_v2_final_05.eml (unknown [58.206.202.11])
	by web3 (Coremail) with SMTP id ygQGZQDHbI_XEBFrPMToAA--.22156S2;
	Thu, 03 Dec 2026 14:48:55 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Chester A. Unal <chester.a.unal@arinc9.com>, Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>
Cc: David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 5/5] net: dsa: mt7530: disable regulators on mt753x_setup() failure
Date: Thu, 03 Dec 2026 14:48:23 +0800
In-Reply-To: <179628050300.1224.11499384961750115678@mail.zgclab.edu.cn>
References: <179628050300.1224.11499384961750115678@mail.zgclab.edu.cn>
Message-ID: <179628050300.1224.2090604648819997374@mail.zgclab.edu.cn>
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
X-CM-TRANSID:ygQGZQDHbI_XEBFrPMToAA--.22156S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXrWftrWkGr1kCrWDtFy7ZFb_yoWrAFy5pr
	WUua4kGr4DJF17CF9rCa10vay5JrWrG3y7JFWxK39IkwnIyr90qFyUtFyUZrnxKr4UJw4f
	Z3yrAr1DuFsrXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
	xGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8
	Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0x
	vEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07br-ewUUUUU=
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgQKD2sQnNHwowABsn

mt753x_setup() calls the per-variant sw_setup() (mt7530_setup() for the
MT7530), which enables the regulators, but the steps that follow returned
on error without disabling them. The common case is mt7530_setup_irq()
returning -EPROBE_DEFER, which leaves the rails on and re-enables them on
every re-probe.

Route all failure paths after sw_setup() to a shared error label that
frees the mdio irq and disables the regulators, and add a sw_teardown()
callback symmetric with sw_setup() so that disabling goes through the
same per-variant hook as enabling. For the MT7530 variants the callback
disables the core and io regulators.

Fixes: ba751e28d442 ("net: dsa: mt7530: add interrupt support")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
 drivers/net/dsa/mt7530.c | 32 ++++++++++++++++++++++++++------
 drivers/net/dsa/mt7530.h |  2 ++
 2 files changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index 1ae0ca278969..32cf4a1ce2ac 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -2395,6 +2395,14 @@ mt7530_disable_pwrs(struct mt7530_priv *priv)
 			ret);
 }
 
+static void
+mt7530_teardown(struct dsa_switch *ds)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	mt7530_disable_pwrs(priv);
+}
+
 static int
 mt7530_setup(struct dsa_switch *ds)
 {
@@ -3232,11 +3240,11 @@ mt753x_setup(struct dsa_switch *ds)
 
 	ret = mt7530_setup_irq(priv);
 	if (ret)
-		return ret;
+		goto err_disable_pwrs;
 
 	ret = mt7530_setup_mdio(priv);
 	if (ret)
-		return ret;
+		goto err_disable_pwrs;
 
 	/* Initialise the PCS devices */
 	for (i = 0; i < priv->ds->num_ports; i++) {
@@ -3248,15 +3256,24 @@ mt753x_setup(struct dsa_switch *ds)
 	if (priv->create_sgmii)
 		ret = priv->create_sgmii(priv);
 
-	if (ret && priv->irq_domain)
-		mt7530_free_mdio_irq(priv);
+	if (ret)
+		goto err_free_irq;
 
-	if (!ret && priv->bus) {
+	if (priv->bus) {
 		mt7530_stats_refresh(priv);
 		schedule_delayed_work(&priv->stats_work,
 				      MT7530_STATS_POLL_INTERVAL);
 	}
 
+	return 0;
+
+err_free_irq:
+	if (priv->irq_domain)
+		mt7530_free_mdio_irq(priv);
+err_disable_pwrs:
+	if (priv->info->sw_teardown)
+		priv->info->sw_teardown(ds);
+
 	return ret;
 }
 
@@ -3268,7 +3285,8 @@ mt753x_teardown(struct dsa_switch *ds)
 	if (priv->bus)
 		cancel_delayed_work_sync(&priv->stats_work);
 
-	mt7530_disable_pwrs(priv);
+	if (priv->info->sw_teardown)
+		priv->info->sw_teardown(ds);
 }
 
 static int mt753x_set_mac_eee(struct dsa_switch *ds, int port,
@@ -3484,6 +3502,7 @@ const struct mt753x_info mt753x_table[] = {
 		.id = ID_MT7621,
 		.pcs_ops = &mt7530_pcs_ops,
 		.sw_setup = mt7530_setup,
+		.sw_teardown = mt7530_teardown,
 		.phy_read_c22 = mt7530_phy_read_c22,
 		.phy_write_c22 = mt7530_phy_write_c22,
 		.phy_read_c45 = mt7530_phy_read_c45,
@@ -3495,6 +3514,7 @@ const struct mt753x_info mt753x_table[] = {
 		.id = ID_MT7530,
 		.pcs_ops = &mt7530_pcs_ops,
 		.sw_setup = mt7530_setup,
+		.sw_teardown = mt7530_teardown,
 		.phy_read_c22 = mt7530_phy_read_c22,
 		.phy_write_c22 = mt7530_phy_write_c22,
 		.phy_read_c45 = mt7530_phy_read_c45,
diff --git a/drivers/net/dsa/mt7530.h b/drivers/net/dsa/mt7530.h
index 2bbbe617b52e..c413a3836ff5 100644
--- a/drivers/net/dsa/mt7530.h
+++ b/drivers/net/dsa/mt7530.h
@@ -853,6 +853,7 @@ struct mt753x_pcs {
  * @id:			Holding the identifier to a switch model
  * @pcs_ops:		Holding the pointer to the MAC PCS operations structure
  * @sw_setup:		Holding the handler to a device initialization
+ * @sw_teardown:	Holding the handler to a device deinitialization
  * @phy_read_c22:	Holding the way reading PHY port using C22
  * @phy_write_c22:	Holding the way writing PHY port using C22
  * @phy_read_c45:	Holding the way reading PHY port using C45
@@ -867,6 +868,7 @@ struct mt753x_info {
 	const struct phylink_pcs_ops *pcs_ops;
 
 	int (*sw_setup)(struct dsa_switch *ds);
+	void (*sw_teardown)(struct dsa_switch *ds);
 	int (*phy_read_c22)(struct mt7530_priv *priv, int port, int regnum);
 	int (*phy_write_c22)(struct mt7530_priv *priv, int port, int regnum,
 			     u16 val);

