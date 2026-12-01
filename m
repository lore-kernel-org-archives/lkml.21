Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088330;
	b=UTiqdAQ4RrRS1Y7mKFNliHSZTqwsXEIpBUbyoYTnE7ec7NpU+q0meJF64k6kCKf6eE/x
	 M/nlpGj/pdOQWuLZcAWXfIezSTN9/GU544sY+XuuG/kxObLOSP4XASH8NdBqvowUN6g/q
	 H3taGg6ejj1IEwcBdiCx/XGqlnS5ybzlqobXd1B4PftWCz9zbS/ROI6yOQL1OSupv5ym0
	 O7fUGTQMHelUcwIuz4uYNNFR+ujM/sFjHQPJ05zKn88IrFXOJFb07tLdXR3eKI2ievPKD
	 fhKiVcyKxZo0TMzg/z+Wml1Pv6vCa89lgInYEuCatF3L3PBqYsr9jF21y66AxNigtqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088330;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ww+jnDwBT8lFPic7bo6bzvO73PNnnTLxTDdks8F5rFY=;
	b=gM+2+eQAEgGiSuC64XB/rArX5Zhi8GFJKj/Kfr7TNowBtG3NVvsZtKvBH3MeWfrbdii4
	 jW5cI6awsbmHJak9eZH7j72UV9RpJIM+CaxGS3iwORDCjhKITh3yKOcVXAg5F/zKru1zQ
	 zIZg8s3jq+r/5+lESenOhKCuSaSR7DPplLWQUEph2u1s1alMX02lRCu5UYOyJW0BgRzj/
	 2WI4qBfcOcWqGIMtlIffbkDIfijhW/W0v3WAAHvJWlgchpIKgzdaANe31O+ErDDM0EaSG
	 tx2q9FAADRV9TS6/Y6kifqcpr+gNk204qJBZONG8gcXpa2M4mmKcKOtytdIdVuwYUWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="fSr/UswU";
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3003606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3003606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=fSr/UswU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=fSr/UswUp9TngxRjtDfbQ5ZjR4J763CpOarTaykZ6Bkj1jIk9qJyyfe/LTCeFqy6Lq6GEQBIO1gQn
	 87ayVPwJKMjCg9qa+M2ApNaY02zqv4tl1VqsYD23pChfHDo3CrNlvVlHTQZ7WPNILoP/w9wJ64afDP
	 N4JXSuN9kFAN2aQs=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b0e220488c-7ca36;
	Tue, 01 Dec 2026 09:25:25 +0800 (CST)
X-RM-TRANSID:2ee56b0e220488c-7ca36
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.31] (unknown[223.108.79.103])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b0e220432b-08a52;
	Tue, 01 Dec 2026 09:25:25 +0800 (CST)
X-RM-TRANSID:2ee76b0e220432b-08a52
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: vkoul@kernel.org,
	linux-phy@lists.infradead.org
Cc: neil.armstrong@linaro.org,
	mani@kernel.org,
	p.zabel@pengutronix.de,
	lpc.li@hisilicon.com,
	xuejiancheng@hisilicon.com,
	shawn.guo@linaro.org,
	shawnguo@kernel.org,
	kishon@kernel.org,
	linux-kernel@vger.kernel.org,
	yana06070@163.com
Subject: [PATCH v2] phy: hisilicon: fix UTMI reset leaks in INNO USB2 PHY
Date: Tue,  1 Dec 2026 09:18:59 +0800
Message-ID: <20261201011859.16873-1-yanxia@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

hisi_inno_phy_probe() acquires an exclusive UTMI reset control for each
child node but never releases it on probe failure or driver detach.
The leaked controls remain acquired, so a later probe can fail with
-EBUSY when requesting the same resets.

Register a devres action after each successful lookup to release the
control on probe failure and detach.

Found during source review of reset-control lifetimes.

Build-tested the driver object on x86_64 with W=1 and reset support
enabled. No hardware testing.

Fixes: ba8b0ee81fbb ("phy: add inno-usb2-phy driver for hi3798cv200 SoC")
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Xia Yan <yanxia@cmss.chinamobile.com>
---

Notes (hisi-inno-v2-20261201):
    Changes in v2:
    - Drop the stable Cc as requested by Manivannan Sadhasivam.
    - Wrap the devm_add_action_or_reset() call to stay within 80 columns.
    - Add the Reviewed-by tags from Philipp Zabel and Manivannan Sadhasivam.
    
    v1: https://lore.kernel.org/linux-phy/20261111085942.159625-1-yanxia@cmss.chinamobile.com/
    Review: https://lore.kernel.org/linux-phy/179578227492.13164.6236523920077624562.b4-reply@b4/

 drivers/phy/hisilicon/phy-hisi-inno-usb2.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/phy/hisilicon/phy-hisi-inno-usb2.c b/drivers/phy/hisilicon/phy-hisi-inno-usb2.c
index c843923252aace2afeb41e5082cd8e4a16625966..353d15c76ad260bc8786f09d8300b39f27ebeb24 100644
--- a/drivers/phy/hisilicon/phy-hisi-inno-usb2.c
+++ b/drivers/phy/hisilicon/phy-hisi-inno-usb2.c
@@ -132,6 +132,11 @@ static const struct phy_ops hisi_inno_phy_ops = {
 	.owner = THIS_MODULE,
 };
 
+static void hisi_inno_phy_reset_put(void *data)
+{
+	reset_control_put(data);
+}
+
 static int hisi_inno_phy_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -169,6 +174,11 @@ static int hisi_inno_phy_probe(struct platform_device *pdev)
 		if (IS_ERR(rst))
 			return PTR_ERR(rst);
 
+		ret = devm_add_action_or_reset(dev, hisi_inno_phy_reset_put,
+					       rst);
+		if (ret)
+			return ret;
+
 		priv->ports[i].utmi_rst = rst;
 		priv->ports[i].priv = priv;
 

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4


