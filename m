Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781244;
	b=AfiJgJk6XdV+kUPvzeIVyEytGSfZb5zXSwPiPZ4g73b4XHbET1NmBWgQeU1V6JejGb8/
	 MX2cPfpZ9g5vNUJ8LLpNw4pN9ezYVugme0RYf4jffFxHvZXiHueQdOV8B4pSmLrwJZ0FX
	 PnVsFhNcN1QRpO3GtsbGtyS27mMPL0+MFAcd4YoCx+N/tMaonTNyj/xDEk3S8SN5cBuvE
	 CfNIkpu8UqFb8rKu4T8EIsw6EsahUD+4HCyrVxTsM4gt6rVGta0X0ZjIsEbihaIJ5Rdh9
	 TCVk6TpUaWGGvH05APU/3LUT73cBuZp3jTGrEwaxqlKjzwXO+ziVZZMzEatg1Elk0Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781244;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fcc1pNdn8+SD3Ek8ZvaiHh6sqAkOy08c34QCIfXrwDY=;
	b=ztZD9oFAPo+iR6DbgLo5JRS1Jeh7KMi5L9s7thzRHykqyDUynLoS3DIvvLVm0+JRLe2/
	 ORyQUGwPglic1p9c5EHERF7VzAWtP+nS4MDUQ2lqwZIBU+x4lHS92RgiieJC9NAKOM7j/
	 86hJEPxgN1E413kV3pCP+Rf562BuWPqgUILfCd80UNLP4bOlmXTclRu/R09ZG/LPisjWY
	 OZmCijcdL9boBqGC7ito+p1H4k4cG1Jm1Bx1qOKqxxBga5SGMOkAlJdYRo0zIuDcVhx/E
	 OdcNDmSCc5NuGYww5dJ1YUkmhA+Ud0N4AqWYf29DFRGdMtIp+UZNz0ie4a4VM6njOyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eSc4gQVO;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA0D4606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA0D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eSc4gQVO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=eSc4gQVOc5YoVT2TrTRkYhfCRpzVLrt0dQxHaguhQDXNQwk8F3KE7zwLw9Galrq30Mh0nJa5oiCNg
	 paI+CWPO6yz65zqTxKDlkmK35SPM18iYBlgbqw8PniUkRPx9Lzdzxe7majbCJeH4An8GuNHL/Bt6yV
	 /anqHit1XuNRszYY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b18b4b69ed-cc65d;
	Wed, 09 Dec 2026 09:53:59 +0800 (CST)
X-RM-TRANSID:2ee76b18b4b69ed-cc65d
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b18b4b40bf-42131;
	Wed, 09 Dec 2026 09:53:59 +0800 (CST)
X-RM-TRANSID:2ee96b18b4b40bf-42131
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Li Yang <leoyang.li@nxp.com>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Roy Pledge <Roy.Pledge@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] soc: fsl: qbman: fix OF node leak in qbman_init_private_mem()
Date: Wed,  9 Dec 2026 09:53:54 +0800
Message-ID: <20261209015356.508-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261130042454.1862-1-zhaofeng2@cmss.chinamobile.com>
References: <20261130042454.1862-1-zhaofeng2@cmss.chinamobile.com>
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

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

qbman_init_private_mem() obtains a reference to the reserved-memory
node via of_parse_phandle() (falling back to
of_find_compatible_node()), but never releases it: the
of_reserved_mem_lookup() failure path, all the reg-property
insertion error paths and the successful return all leak the
reference.

Converge the failure paths on a common out_put label that drops the
reference, and let the successful path fall through to the same
cleanup.

Fixes: 42d0349784c7 ("soc/fsl/qbman: Add common routine for QBMan private allocations")
Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
---
v2: rebase onto v7.4-rc1 (devm_kzalloc_obj() was converted back to
    devm_kzalloc() treewide); no functional change.

Verified against v7.4-rc1.  Leak found by code inspection (OF
reference-counting audit of qbman_init_private_mem()).

 drivers/soc/fsl/qbman/dpaa_sys.c | 29 ++++++++++++++++++++---------
 1 file changed, 19 insertions(+), 10 deletions(-)

--- a/drivers/soc/fsl/qbman/dpaa_sys.c
+++ b/drivers/soc/fsl/qbman/dpaa_sys.c
@@ -39,7 +39,7 @@
 {
 	struct device_node *mem_node;
 	struct reserved_mem *rmem;
-	int err;
+	int err = 0;
 	__be32 *res_array;
 
 	mem_node = of_parse_phandle(dev->of_node, "memory-region", idx);
@@ -55,7 +55,8 @@
 	rmem = of_reserved_mem_lookup(mem_node);
 	if (!rmem) {
 		dev_err(dev, "of_reserved_mem_lookup() returned NULL\n");
-		return -ENODEV;
+		err = -ENODEV;
+		goto out_put;
 	}
 	*addr = rmem->base;
 	*size = rmem->size;
@@ -70,24 +71,32 @@
 		struct property *prop;
 
 		prop = devm_kzalloc(dev, sizeof(*prop), GFP_KERNEL);
-		if (!prop)
-			return -ENOMEM;
+		if (!prop) {
+			err = -ENOMEM;
+			goto out_put;
+		}
 		prop->value = res_array = devm_kzalloc(dev, sizeof(__be32) * 4,
 						       GFP_KERNEL);
-		if (!prop->value)
-			return -ENOMEM;
+		if (!prop->value) {
+			err = -ENOMEM;
+			goto out_put;
+		}
 		res_array[0] = cpu_to_be32(upper_32_bits(*addr));
 		res_array[1] = cpu_to_be32(lower_32_bits(*addr));
 		res_array[2] = cpu_to_be32(upper_32_bits(*size));
 		res_array[3] = cpu_to_be32(lower_32_bits(*size));
 		prop->length = sizeof(__be32) * 4;
 		prop->name = devm_kstrdup(dev, "reg", GFP_KERNEL);
-		if (!prop->name)
-			return -ENOMEM;
+		if (!prop->name) {
+			err = -ENOMEM;
+			goto out_put;
+		}
 		err = of_add_property(mem_node, prop);
 		if (err)
-			return err;
+			goto out_put;
 	}
 
-	return 0;
+out_put:
+	of_node_put(mem_node);
+	return err;
 }


