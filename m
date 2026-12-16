Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380199;
	b=Whb48YufnrCZHOAtjp68jeKoTzYQ5RsmKMc/TGnXygqjSld4Es5t6eJ4oQ8mApRHP7wj
	 12U7Yfwzog8XeKiF3x9BhTlBuNlc0AJ4PSRVKkzU519EF1cj3SLrz5mFS3MXEhUNi5TWs
	 veaQlM68xNI9gzfJobtAJIzoPCeSXuiYB3lOJI9qV+Xz9TUx//8w33XH3K29fBbfucVd+
	 RUjRAl7Mnxi4PM4xvn840B+e9T0XOGfWsO59N0Tdpg8x/KRJa4nOivbiQBM4rShMJGDbt
	 R240NRFwPZJaRhOxCntSFB5oknwOu/gkSRut1fV5Bm4/aI94WmnZ8++EeWkMAjobZIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380199;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OIsuMXTFCiiLv08nRdvrZMTZS/1A1Ad1VcTmaV5v6bc=;
	b=3/wu2ZBHF748cTiKBw2BaDlnAt2/7I2iLftXnv+kdqIG7Tp/MMy1lJMunjguecbCn/7P
	 ZNo1+uFcIqsQZvX8fSn1exc/kAbnpowlnuiJefhrcHTvSUiFlE0Fzo0Rc5fUsUlA4nDTP
	 nOHptXnq3APECX8yqzNSeb8vGJvqJZMLf13GPO/1MgYroWVKkJExdZPDZiM11VqpLMHHo
	 DOmgi8LfnC8FiYZ5C6oLDs+mQud1365QVOEnBwgCleKfrbURJFZSFzdmZikd9RqAGQ8+O
	 iW9MR7TM0wlCUaqgiZJIosrgHKiStOoQEBIjgUKvIhtHxnSPLyZ35rrHsUG8qW/Nuaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vg2UXAWg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="o/dbY5W7";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79EB606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vg2UXAWg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=o/dbY5W7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380197;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OIsuMXTFCiiLv08nRdvrZMTZS/1A1Ad1VcTmaV5v6bc=;
	b=Vg2UXAWgaSPGFVSMcbb9T55jjy72DlAiMfh1DWcptf+rnf+TWP9CMj/SMxpGBVnoZpMoQu
	uGYkIE5n65EP0HZYFrB5tUO7EL/gqxlKTX8cXtCU0MmpE/DS8+xEFHLufDYbK4xcBlN0gT
	GrfkmgEl3otfK8PyG/iJfZnSm+7j/Ms=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-353-9WkTdrKrNtGo4Anm4NwGxQ-1; Wed, 16 Dec 2026 00:16:36 +0000
X-MC-Unique: 9WkTdrKrNtGo4Anm4NwGxQ-1
X-Mimecast-MFC-AGG-ID: 9WkTdrKrNtGo4Anm4NwGxQ_1797380195
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso3826029eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797380195; x=1797984995; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OIsuMXTFCiiLv08nRdvrZMTZS/1A1Ad1VcTmaV5v6bc=;
        b=o/dbY5W7Pltp9FCmRxCkBvqRolOwwOBsuaOkJQNoIJRQ0BL3K/Sf+E+ZsF3QBkfvMg
         /9A9V2SquR2q40Gboy1yilvetFq2i8XtI8R7FcDkxBC4VmdpsNj+6wyF0fJdNHJotKyW
         hV00LD2lz0mRFfKvMj2UIPqOj6TDV4yPH1/r7SRhvvqfx02QCrHKOkyRkA8ikjMUQy1M
         MHX0T5qpPOvZ6Pneryv1T5513hgaXoMff9Y2QVq22isEm5QZWzf3JZMy34Qp2CDDimxp
         Vx51fogMn2bVWVCl5mgRBQPH3nJg8Dgwcbx8LTs5bMp18X2hy1GQs4rP7u6duRsysYQk
         MVjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380195; x=1797984995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OIsuMXTFCiiLv08nRdvrZMTZS/1A1Ad1VcTmaV5v6bc=;
        b=0DSIoZ5Y30FgIXZBSKapKIkI0qFscvQn9gIk4qMZSp5KfwQP0PLJSub8AIgB3135wN
         1yCB2YNsmWcWE6vI86//W6gF2eEV1GdKxrTSWL9dQDrC9cSFopc6iNJ9RlFjNIn8OfjS
         CeOQTggqPRhei3XF/ERbrVa8JsMDcTqYYfpVnaWOio1CEUPSL93L5EFJfMzJwfRTmJEU
         MrPS8PhBo1hq59HqK1FW/EiZhMkWayVT2bWKDEVZBCR25/4VYlPT+d0kxJ6ZGRI8ysAV
         SSC+bDcFRA3t+tLYlKQIksyVKU/rs8cbdQRKPyYKi4DjTi0pjxcnVe0o1Z404m3kfx+d
         bz4w==
X-Forwarded-Encrypted: i=1; AL+hErHtKkoUEiQl5l6Fo7WMD7JE+bAWxZFMncuTksQ/ATg2zIFDrw50jtH2s0Ug8ySlVtOC4pQ3kkWWclCNATw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeRDIomnVauoTKtg7/a/DBQ8krQb2j/FTwrtV9tkg8jk/VFpSU
	wmR5FeW1FNOaeQVnpfwxwCV6WWqHxrtalAEr2AVahf/uQQOX5nigAgceAWTf5BK6qMkW4fTUwsc
	D6v+Nd3hjrZOWn4IRgYBRThu46gNqY6gZWxN2wn0TTTyo/NUMuAfM5nIoKZWxavq/5w==
X-Gm-Gg: AZFdTZe7orNRZjevK4k+3xqhDpSKv4P2G13DtWcvdha8UnLKicdZIS5ptY2ULZlZtNt
	0UTK8Fus+byTM5M945AcQEi86Ww4+CIkCjjHTbCpeGMpAhtOUrkCQtwrPFp4AxhyzqbvIxJNRK3
	65kd8fX8Jt2vyKRIMTjXf/4r06V3fQ9qoowvDonO25paM1gxq1zMic9xqJCGQvs1qtkTLgCbG+I
	92dI8qUWvrVfVTp2pjhkC9iSOBpOJ4K6JuLl7z5ZD/XIx1EEzMFm/j/QJpgDRgoOuMOLC3jSVww
	ExHzRpKJzO5Ag16EESBFMgQ1W11WS62h07kk+ORdKUP6RvNYVwFaEhr2i81l8TCKsLStuOv4NAQ
	4UbE6X/NQHj8N9SXiJqHaJ/4Q03/68yhWleqo0Rk6lvREoaognE+Xq92rZE7hGryU4TJlsFEFyz
	q0JpSlfs8pqlIvaI6O1MghMYVIbDw=
X-Received: by 2002:a05:7300:148b:b0:386:ebc5:4747 with SMTP id 5a478bee46e88-38a5760571fmr466998eec.11.1797380194717;
        Tue, 15 Dec 2026 16:16:34 -0800 (PST)
X-Received: by 2002:a05:7300:148b:b0:386:ebc5:4747 with SMTP id 5a478bee46e88-38a5760571fmr466961eec.11.1797380194187;
        Tue, 15 Dec 2026 16:16:34 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:33 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Tue, 15 Dec 2026 19:15:57 -0500
Subject: [PATCH v2 1/3] dmaengine: convert to subsys_platform_driver()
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
Message-Id: <20261215-dmaengine-subsys-v2-1-3b1313a6c2cd@redhat.com>
References: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
In-Reply-To: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Paul Cercueil <paul@crapouillou.net>, Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Zhang Wei <zw@zh-kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-actions@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
 Brian Masney <bmasney@redhat.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=8835; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=kkGHn/jid11r4yJ7PWwXqx7ZZDGYcAorNFHJCp5CYp0=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVbwTNlL/q2yvj/fXcpDVzdSU3GjdNX/hOe2bWk/1bD
 u22Sn70q6OUhUGMi0FWTJFlSa5RQUTqKtt7dzRZYOawMoEMYeDiFICJiL5mZJiyz6VRPWIh4xQH
 hub3qy5UcGiceBnqopj3dUULCxOPbAHD/wJXuaVzkk78qb3fcpJV4Ryz8Hpn/hVmRet/m367cOy
 LET8A
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Reduce boilerplate code in these drivers and convert them over to use
the macro subsys_platform_driver().

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/dma/at_xdmac.c          | 12 +-----------
 drivers/dma/bestcomm/bestcomm.c | 18 +-----------------
 drivers/dma/dma-jz4780.c        | 12 +-----------
 drivers/dma/dw/platform.c       | 12 +-----------
 drivers/dma/fsl-edma-main.c     | 12 +-----------
 drivers/dma/mcf-edma-main.c     | 12 +-----------
 drivers/dma/moxart-dma.c        | 12 +-----------
 drivers/dma/owl-dma.c           | 12 +-----------
 drivers/dma/sa11x0-dma.c        | 12 +-----------
 drivers/dma/sf-pdma/sf-pdma.c   | 14 +-------------
 drivers/dma/ti/omap-dma.c       | 12 +-----------
 11 files changed, 11 insertions(+), 129 deletions(-)

diff --git a/drivers/dma/at_xdmac.c b/drivers/dma/at_xdmac.c
index ef0dfe9d37ba..2853b476cb5c 100644
--- a/drivers/dma/at_xdmac.c
+++ b/drivers/dma/at_xdmac.c
@@ -2486,17 +2486,7 @@ static struct platform_driver at_xdmac_driver = {
 	}
 };
 
-static int __init at_xdmac_init(void)
-{
-	return platform_driver_register(&at_xdmac_driver);
-}
-subsys_initcall(at_xdmac_init);
-
-static void __exit at_xdmac_exit(void)
-{
-	platform_driver_unregister(&at_xdmac_driver);
-}
-module_exit(at_xdmac_exit);
+subsys_platform_driver(at_xdmac_driver);
 
 MODULE_DESCRIPTION("Atmel Extended DMA Controller driver");
 MODULE_AUTHOR("Ludovic Desroches <ludovic.desroches@atmel.com>");
diff --git a/drivers/dma/bestcomm/bestcomm.c b/drivers/dma/bestcomm/bestcomm.c
index 310792ccd748..fc2e1575787e 100644
--- a/drivers/dma/bestcomm/bestcomm.c
+++ b/drivers/dma/bestcomm/bestcomm.c
@@ -462,23 +462,7 @@ static struct platform_driver mpc52xx_bcom_of_platform_driver = {
 /* Module                                                                   */
 /* ======================================================================== */
 
-static int __init
-mpc52xx_bcom_init(void)
-{
-	return platform_driver_register(&mpc52xx_bcom_of_platform_driver);
-}
-
-static void __exit
-mpc52xx_bcom_exit(void)
-{
-	platform_driver_unregister(&mpc52xx_bcom_of_platform_driver);
-}
-
-/* If we're not a module, we must make sure everything is setup before  */
-/* anyone tries to use us ... that's why we use subsys_initcall instead */
-/* of module_init. */
-subsys_initcall(mpc52xx_bcom_init);
-module_exit(mpc52xx_bcom_exit);
+subsys_platform_driver(mpc52xx_bcom_of_platform_driver);
 
 MODULE_DESCRIPTION("Freescale MPC52xx BestComm DMA");
 MODULE_AUTHOR("Sylvain Munaut <tnt@246tNt.com>");
diff --git a/drivers/dma/dma-jz4780.c b/drivers/dma/dma-jz4780.c
index e610aba09418..fd56f9f9cf48 100644
--- a/drivers/dma/dma-jz4780.c
+++ b/drivers/dma/dma-jz4780.c
@@ -1128,17 +1128,7 @@ static struct platform_driver jz4780_dma_driver = {
 	},
 };
 
-static int __init jz4780_dma_init(void)
-{
-	return platform_driver_register(&jz4780_dma_driver);
-}
-subsys_initcall(jz4780_dma_init);
-
-static void __exit jz4780_dma_exit(void)
-{
-	platform_driver_unregister(&jz4780_dma_driver);
-}
-module_exit(jz4780_dma_exit);
+subsys_platform_driver(jz4780_dma_driver);
 
 MODULE_AUTHOR("Alex Smith <alex@alex-smith.me.uk>");
 MODULE_DESCRIPTION("Ingenic JZ4780 DMA controller driver");
diff --git a/drivers/dma/dw/platform.c b/drivers/dma/dw/platform.c
index 7e76391475ac..02a70b38413c 100644
--- a/drivers/dma/dw/platform.c
+++ b/drivers/dma/dw/platform.c
@@ -195,17 +195,7 @@ static struct platform_driver dw_driver = {
 	},
 };
 
-static int __init dw_init(void)
-{
-	return platform_driver_register(&dw_driver);
-}
-subsys_initcall(dw_init);
-
-static void __exit dw_exit(void)
-{
-	platform_driver_unregister(&dw_driver);
-}
-module_exit(dw_exit);
+subsys_platform_driver(dw_driver);
 
 MODULE_LICENSE("GPL v2");
 MODULE_DESCRIPTION("Synopsys DesignWare DMA Controller platform driver");
diff --git a/drivers/dma/fsl-edma-main.c b/drivers/dma/fsl-edma-main.c
index da5139911488..ddf15474f35c 100644
--- a/drivers/dma/fsl-edma-main.c
+++ b/drivers/dma/fsl-edma-main.c
@@ -977,17 +977,7 @@ static struct platform_driver fsl_edma_driver = {
 	.remove		= fsl_edma_remove,
 };
 
-static int __init fsl_edma_init(void)
-{
-	return platform_driver_register(&fsl_edma_driver);
-}
-subsys_initcall(fsl_edma_init);
-
-static void __exit fsl_edma_exit(void)
-{
-	platform_driver_unregister(&fsl_edma_driver);
-}
-module_exit(fsl_edma_exit);
+subsys_platform_driver(fsl_edma_driver);
 
 MODULE_DESCRIPTION("Freescale eDMA engine driver");
 MODULE_LICENSE("GPL v2");
diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index 77a73cf679e1..bd69405a2f53 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -281,17 +281,7 @@ bool mcf_edma_filter_fn(struct dma_chan *chan, void *param)
 }
 EXPORT_SYMBOL(mcf_edma_filter_fn);
 
-static int __init mcf_edma_init(void)
-{
-	return platform_driver_register(&mcf_edma_driver);
-}
-subsys_initcall(mcf_edma_init);
-
-static void __exit mcf_edma_exit(void)
-{
-	platform_driver_unregister(&mcf_edma_driver);
-}
-module_exit(mcf_edma_exit);
+subsys_platform_driver(mcf_edma_driver);
 
 MODULE_ALIAS("platform:mcf-edma");
 MODULE_DESCRIPTION("Freescale eDMA engine driver, ColdFire family");
diff --git a/drivers/dma/moxart-dma.c b/drivers/dma/moxart-dma.c
index 45233d59d358..091a803fd3d6 100644
--- a/drivers/dma/moxart-dma.c
+++ b/drivers/dma/moxart-dma.c
@@ -646,17 +646,7 @@ static struct platform_driver moxart_driver = {
 	},
 };
 
-static int moxart_init(void)
-{
-	return platform_driver_register(&moxart_driver);
-}
-subsys_initcall(moxart_init);
-
-static void __exit moxart_exit(void)
-{
-	platform_driver_unregister(&moxart_driver);
-}
-module_exit(moxart_exit);
+subsys_platform_driver(moxart_driver);
 
 MODULE_AUTHOR("Jonas Jensen <jonas.jensen@gmail.com>");
 MODULE_DESCRIPTION("MOXART DMA engine driver");
diff --git a/drivers/dma/owl-dma.c b/drivers/dma/owl-dma.c
index 31a6c6e01a75..b4b8e56eb412 100644
--- a/drivers/dma/owl-dma.c
+++ b/drivers/dma/owl-dma.c
@@ -1254,17 +1254,7 @@ static struct platform_driver owl_dma_driver = {
 	},
 };
 
-static int owl_dma_init(void)
-{
-	return platform_driver_register(&owl_dma_driver);
-}
-subsys_initcall(owl_dma_init);
-
-static void __exit owl_dma_exit(void)
-{
-	platform_driver_unregister(&owl_dma_driver);
-}
-module_exit(owl_dma_exit);
+subsys_platform_driver(owl_dma_driver);
 
 MODULE_AUTHOR("David Liu <liuwei@actions-semi.com>");
 MODULE_AUTHOR("Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>");
diff --git a/drivers/dma/sa11x0-dma.c b/drivers/dma/sa11x0-dma.c
index a6fa431530e3..70b191519053 100644
--- a/drivers/dma/sa11x0-dma.c
+++ b/drivers/dma/sa11x0-dma.c
@@ -1080,17 +1080,7 @@ static struct platform_driver sa11x0_dma_driver = {
 	.remove		= sa11x0_dma_remove,
 };
 
-static int __init sa11x0_dma_init(void)
-{
-	return platform_driver_register(&sa11x0_dma_driver);
-}
-subsys_initcall(sa11x0_dma_init);
-
-static void __exit sa11x0_dma_exit(void)
-{
-	platform_driver_unregister(&sa11x0_dma_driver);
-}
-module_exit(sa11x0_dma_exit);
+subsys_platform_driver(sa11x0_dma_driver);
 
 MODULE_AUTHOR("Russell King");
 MODULE_DESCRIPTION("SA-11x0 DMA driver");
diff --git a/drivers/dma/sf-pdma/sf-pdma.c b/drivers/dma/sf-pdma/sf-pdma.c
index 4770ec3470cb..c8e11ae6dcbb 100644
--- a/drivers/dma/sf-pdma/sf-pdma.c
+++ b/drivers/dma/sf-pdma/sf-pdma.c
@@ -638,19 +638,7 @@ static struct platform_driver sf_pdma_driver = {
 	},
 };
 
-static int __init sf_pdma_init(void)
-{
-	return platform_driver_register(&sf_pdma_driver);
-}
-
-static void __exit sf_pdma_exit(void)
-{
-	platform_driver_unregister(&sf_pdma_driver);
-}
-
-/* do early init */
-subsys_initcall(sf_pdma_init);
-module_exit(sf_pdma_exit);
+subsys_platform_driver(sf_pdma_driver);
 
 MODULE_LICENSE("GPL v2");
 MODULE_DESCRIPTION("SiFive Platform DMA driver");
diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
index 93b6a4682085..8861f9b41e85 100644
--- a/drivers/dma/ti/omap-dma.c
+++ b/drivers/dma/ti/omap-dma.c
@@ -1939,17 +1939,7 @@ static bool omap_dma_filter_fn(struct dma_chan *chan, void *param)
 	return false;
 }
 
-static int omap_dma_init(void)
-{
-	return platform_driver_register(&omap_dma_driver);
-}
-subsys_initcall(omap_dma_init);
-
-static void __exit omap_dma_exit(void)
-{
-	platform_driver_unregister(&omap_dma_driver);
-}
-module_exit(omap_dma_exit);
+subsys_platform_driver(omap_dma_driver);
 
 MODULE_AUTHOR("Russell King");
 MODULE_DESCRIPTION("Texas Instruments sDMA DMAengine support");

-- 
2.56.1

