Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467831;
	b=o8FZsrPFgKR2bmhdPLkqrwBEufWWXtDLXesU2iHkkLCr7NInvlyfLGKdc3/9ZDONUQSx
	 Hi+fny703NWrXJFAxXFWk44WXWCoRWO5TQ/8FfgmbOSnv6i8Jcmb/9ROAPS/xCvLAcdCC
	 VwdMojxGu/QxbRoxx1e5XT4ky5TAaLqOkl5L05jL88ba7B7qGnMllw61wXRzTrs01lEAl
	 CvzrjK/1WNz8co38tvtfDMOvtOevpWC2TA6mzAjKHw/tOmNVLqrQ7ZLk+EoIWwUhLcCkY
	 wE716U+KUYL16RAuEqDAxVLwaTpfeC0LmFylLiZ+BJB3TKIe9naB9UMutfBep4IxwBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467831;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Scanned-By;
	bh=md7hNrohXx9HyZQNCy2ZMDipw6hWz/xmuDoo1mH5/0o=;
	b=tkXjacK3E3q04sMsoW2dcgmTwR8+ReLk3+ncxEStcihoHIZZ0qNI6MVJKaK0kQ47d0Zr
	 MURvoFUoGy0mwqzUIYXpsIG5u5FcIMONDf6DAWZ5XJ5rtCMzI/Kxw2Mv5hagU5LbDNYvh
	 kYraGgdwPgos9YngIZeD741GRxtLhy709JeFuSUQVGaGdzZh568ir9yKXEJGKqWpqYM8z
	 pSwUfl5IEjKrbA7LvIs1S1CuaUCYSRkTlzlbLrymrEA3Ti1YFPgAfZleR3zK97gSVgHtb
	 9AQ2/SOZ9qEPxjokN9FkbBQGMM77VJp/G5vtJrL0M5LmmEPkYvZwQFNpdsiy2HxsBsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ACEsboyR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74B3606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74B3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ACEsboyR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798467829;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=md7hNrohXx9HyZQNCy2ZMDipw6hWz/xmuDoo1mH5/0o=;
	b=ACEsboyRpvPVpUgJGt7Q+ooQvLf0csr6ZhORVwKkencbiP74U+iw6JnWsVZBh0GvegMmwP
	Ng/O8s4BcfRUnNYcnIf+KKJ3oQklcFsx2muobX66diGoX8DRJIJhyFIIv0BbgqZokc+LxC
	5aFMA+CILa5cqQ6T4gQsDOnw4ZyYBlQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-592-MlaeJ7gLOhKXCjxIXcZQpA-1; Mon,
 28 Dec 2026 14:23:43 +0000
X-MC-Unique: MlaeJ7gLOhKXCjxIXcZQpA-1
X-Mimecast-MFC-AGG-ID: MlaeJ7gLOhKXCjxIXcZQpA_1798467821
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 903FD19560AA;
	Mon, 28 Dec 2026 14:23:40 +0000 (UTC)
Received: from ipedrosa-thinkpadx1carbongen12.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CCE4B1956088;
	Mon, 28 Dec 2026 14:23:35 +0000 (UTC)
From: Iker Pedrosa <ipedrosa@redhat.com>
Date: Mon, 28 Dec 2026 15:23:13 +0100
Subject: [PATCH 2/5] phy: spacemit: export USB3 port init helper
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
Message-Id: <20261228-usb3-phy-driver-v1-2-afedf9d632da@redhat.com>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
In-Reply-To: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
 Junzhong Pan <junzhong.pan@spacemit.com>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Iker Pedrosa <ipedrosa@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Rename the static k3_usb3phy_init_single() to
k3_usb3phy_init_port(), make it take a struct device for logging instead
of deriving it from the lane group and export it.

The dedicated USB Port A PHY driver has two separate register regions
instead of one lane group, so it cannot reuse k3_usb3_phy_ops directly
and needs to run the same register sequence per region.

Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
---
 drivers/phy/spacemit/phy-k3-common.c | 9 +++++----
 drivers/phy/spacemit/phy-k3-common.h | 1 +
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/spacemit/phy-k3-common.c b/drivers/phy/spacemit/phy-k3-common.c
index 0b289e63db99..0dbb55982aa5 100644
--- a/drivers/phy/spacemit/phy-k3-common.c
+++ b/drivers/phy/spacemit/phy-k3-common.c
@@ -135,9 +135,8 @@
 #define PCIE_PLL_TIMEOUT		500000
 #define PCIE_POLL_DELAY			500
 
-static int k3_usb3phy_init_single(struct k3_lane_group *lg, void __iomem *base)
+int k3_usb3phy_init_port(struct device *dev, void __iomem *base)
 {
-	struct phy *phy = lg->phy;
 	u32 val, tmp;
 	int ret;
 
@@ -215,12 +214,13 @@ static int k3_usb3phy_init_single(struct k3_lane_group *lg, void __iomem *base)
 				 (val & PHY_CLK_PLL_READY),
 				 PCIE_POLL_DELAY, PCIE_PLL_TIMEOUT);
 	if (ret) {
-		dev_err(&phy->dev, "PHY PLL polling timeout\n");
+		dev_err(dev, "PHY PLL polling timeout\n");
 		return ret;
 	}
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(k3_usb3phy_init_port);
 
 static int k3_usb3phy_init(struct phy *phy)
 {
@@ -228,7 +228,8 @@ static int k3_usb3phy_init(struct phy *phy)
 	int ret, i;
 
 	for (i = 0; i < lg->data->lanes; i++) {
-		ret = k3_usb3phy_init_single(lg, lg->base + lg->data->offsets[i]);
+		ret = k3_usb3phy_init_port(&lg->phy->dev,
+					   lg->base + lg->data->offsets[i]);
 		if (ret < 0)
 			return ret;
 	}
diff --git a/drivers/phy/spacemit/phy-k3-common.h b/drivers/phy/spacemit/phy-k3-common.h
index 49009c3c313a..ae0de39e8134 100644
--- a/drivers/phy/spacemit/phy-k3-common.h
+++ b/drivers/phy/spacemit/phy-k3-common.h
@@ -23,5 +23,6 @@ extern const struct phy_ops k3_pcie_phy_ops;
 extern const struct phy_ops k3_usb3_phy_ops;
 
 int k3_phy_calibrate(struct regmap *apb_spare);
+int k3_usb3phy_init_port(struct device *dev, void __iomem *base);
 
 #endif

-- 
2.56.1

