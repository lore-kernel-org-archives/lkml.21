Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198559;
	b=eXEGdXKXrw7NuYgss9IYlK851b9YerBtFtpJpHdOEq6Tvm/8YZw01ECXAZRiCT+i35o4
	 fUiZr+fOjm2DZvilwvmUAe9sKHXw/9AiF5IYk7gLASsiFRv3WQoeINaNDtUnsl2vN62UK
	 cRpiU4aPZMRvIoytmJl9rXDlJEsJ9jWrf+WasQV07/minezjFuNJyei80TPW8VPRzAxPe
	 3Afpm7GlmxY/OHFUPdJkeyN9818CfNi3pxPY2pWA9oL1LczwmrwxKbagReTyaabsuT/tg
	 v5kvAZLJAqt2x1yeyarB83nq7vgCwmYkSuDJzXrUsd3JHWss2dFvLqpiCqMOcMFjWdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198559;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=WpjQQBkJstpS39T3jsPhHyeHu8Bg3UmNcIqUsr9OGFI=;
	b=hMNPevu4ryMdDesLTY1Qx5gt0dQjzFnBMUuw+C673CUIIr1/ysdu2W7Fd4mE2TlmZCoU
	 pgSXXYqR7xxtlGZdawisNfLo+WMs/3AqnMO3LOG5InJhFn2sCiRMSgCGueSbHgeOjIwm+
	 qlFnRj2czK5MvmJofAHRbmlw6R3Ie0dyIHuEgL6wutXJritR8N6ZTfty07nyY71QySkXC
	 324FoEPoziMQAJdue7T3+2lkfF2YFfscMTH8FcQZWhOFCeMDYJXuNKEdCCS4BlfvF8ixV
	 Kcfe6ll9cP/0n9QyObAW69iNFf2QbrkgEpPBd5S6lLo7+pYuKq9FJuXHmM6XhdaxEZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=HjLoUOmE;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E182C606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E182C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=HjLoUOmE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WpjQQBkJstpS39T3jsPhHyeHu8Bg3UmNcIqUsr9OGFI=; b=HjLoUOmECt8yt
	VVWX1C4Y7NJ1n51JmpvOWEyZhLwETKAaYnFjlag4KwaOkLTY0qRL+FAe4j7mlMY4
	TrlDoSOnVlA0a9GBx04BdMftGmOoUwEZRVg+tfrAdwTbLYtaJzoIQ49ibf7bbY15
	x0Kr+GXFqY3BOL2wZ17AU82dIEBDQk=
Received: from berlin_v2_final.eml (unknown [58.206.202.11])
	by web2 (Coremail) with SMTP id yQQGZQBHc2eQ0A9ryO5_AQ--.16799S2;
	Wed, 02 Dec 2026 16:02:24 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] phy: berlin-sata: count available child nodes
Date: Wed, 02 Dec 2026 16:02:17 +0800
Message-ID: <179619853724.28192.10295220010402583530@mail.zgclab.edu.cn>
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
X-CM-TRANSID:yQQGZQBHc2eQ0A9ryO5_AQ--.16799S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWw1DtF4xAF47tFy5Ar1UJrb_yoWrZF1rpa
	9IkryrKF40qF12kFW7trWkAF1xCw47ta4rGF10kw15CanxJryUKF40q3yFqFySvrykGayF
	yF9FqFyqyF43Z3DanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9ab7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
	15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r43MxAIw28IcxkI7VAKI48JMxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r
	1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_
	Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8Jr
	UvcSsGvfC2KfnxnUUI43ZEXa7IU5A5rDUUUUU==
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgIGD2sLVtCTdAAHsP

phy_berlin_sata_probe() sizes priv->nphys with of_get_child_count(), which
counts every child, but fills priv->phys[] only from available children. A
disabled child therefore leaves trailing NULL entries, and
phy_berlin_sata_phy_xlate() dereferences priv->phys[i]->index for them. A
device tree that disables a PHY but still points a consumer at it crashes
with a NULL dereference in the generic ahci_platform path during probe.

Count available children instead so priv->phys[] has no trailing NULL
entries, and bound-check the PHY index in phy_berlin_sata_phy_xlate()
against ARRAY_SIZE(phy_berlin_power_down_bits) rather than priv->nphys:
the index is the hardware PHY number from the reg property and need not be
contiguous when a lower-numbered PHY is disabled.

Fixes: 942a31b52191 ("phy: add a driver for the Berlin SATA PHY")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
Changes in v2:
- Bound-check the PHY index in phy_berlin_sata_phy_xlate() against
  ARRAY_SIZE(phy_berlin_power_down_bits) rather than priv->nphys, so a
  higher-numbered PHY stays addressable when a lower-numbered PHY is
  disabled (Sashiko AI review).
- Put the Fixes: tag before Signed-off-by: and generate the patch with
  git format-patch (Documentation/process/5.Posting.rst).

 drivers/phy/marvell/phy-berlin-sata.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/marvell/phy-berlin-sata.c b/drivers/phy/marvell/phy-berlin-sata.c
index 084671ee7d56..e58c7e7ae2e5 100644
--- a/drivers/phy/marvell/phy-berlin-sata.c
+++ b/drivers/phy/marvell/phy-berlin-sata.c
@@ -154,13 +154,18 @@ static int phy_berlin_sata_power_off(struct phy *phy)
 	return 0;
 }
 
+static u32 phy_berlin_power_down_bits[] = {
+	POWER_DOWN_PHY0,
+	POWER_DOWN_PHY1,
+};
+
 static struct phy *phy_berlin_sata_phy_xlate(struct device *dev,
 					     const struct of_phandle_args *args)
 {
 	struct phy_berlin_priv *priv = dev_get_drvdata(dev);
 	int i;
 
-	if (WARN_ON(args->args[0] >= priv->nphys))
+	if (WARN_ON(args->args[0] >= ARRAY_SIZE(phy_berlin_power_down_bits)))
 		return ERR_PTR(-ENODEV);
 
 	for (i = 0; i < priv->nphys; i++) {
@@ -180,11 +185,6 @@ static const struct phy_ops phy_berlin_sata_ops = {
 	.owner		= THIS_MODULE,
 };
 
-static u32 phy_berlin_power_down_bits[] = {
-	POWER_DOWN_PHY0,
-	POWER_DOWN_PHY1,
-};
-
 static int phy_berlin_sata_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -212,7 +212,7 @@ static int phy_berlin_sata_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->clk))
 		return PTR_ERR(priv->clk);
 
-	priv->nphys = of_get_child_count(dev->of_node);
+	priv->nphys = of_get_available_child_count(dev->of_node);
 	if (priv->nphys == 0)
 		return -ENODEV;
 

---

PoC reproduction (7.4.0-rc2, arm64 QEMU virt, unmodified kernel):

Device tree injection, spliced into the QEMU virt machine DT:

    osc25m: clock-25m { compatible = "fixed-clock"; #clock-cells = <0>;
        clock-frequency = <25000000>; };

    reserved-memory { #address-cells = <2>; #size-cells = <2>; ranges;
        phy-regs@7f100000 { no-map; reg = <0x0 0x7f100000 0x0 0x1000>; };
        ahci-regs@7f110000 { no-map; reg = <0x0 0x7f110000 0x0 0x1000>; }; };

    sata_phy: sata-phy@7f100000 { compatible = "marvell,berlin2q-sata-phy";
        reg = <0x0 0x7f100000 0x0 0x1000>; clocks = <&osc25m>;
        #phy-cells = <1>;
        phy@0 { reg = <0>; };
        phy@1 { reg = <1>; status = "disabled"; }; };

    sata@7f110000 { compatible = "generic-ahci"; reg = <0x0 0x7f110000 0x0 0x1000>;
        interrupt-parent = <&gpio0>; interrupts = <5 8>; phys = <&sata_phy 1>; };

phy@1 is disabled but the generic-ahci consumer still points at it via
phys = <&sata_phy 1>, so xlate() walks a NULL slot.

Trigger:

    modprobe phy-berlin-sata
    modprobe ahci_platform

Result:

    Unable to handle kernel NULL pointer dereference at virtual address 000000000000000c
    pc : phy_berlin_sata_phy_xlate+0x30/0x60 [phy_berlin_sata]
    Call trace: ahci_platform_get_phy then ahci_probe

Note: the PoC was generated with AI assistance and the vulnerability was
found by static analysis. The device tree is trusted input (a bad DT
requires root or physical access), so this is not a security fix, but it
prevents a potential resource leak or system failure on a failed probe or
an old or malformed DT.

