Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012700;
	b=ZcmJoz8RBsQ4Xr3PflW8tXAzvQFmw5SUQZ6hfF16IzI21XfFJG3Fv2NeuenNR0NQURiJ
	 s/UQ9cPWwrHtnaEd00TDnoCvDPzyCJ01VnVXpRc+XZ5rzo5qvFagl611FHcBtqXnAY5rp
	 vZkar9PW81r9GxaFndaW2JeNKC/CEKFwP4C1xLPwp/g+kGUUTaW96tjfKllYHIQuaSQnB
	 QoXUpwPdMWp89uyv4/9/u28D2cuNlM0urcWFxp0Lt5nvW4OvqLucp4K4IP7j1wbz0vpWI
	 6i5dTVzS6wNAtFOjk01IXzp2T81mjviTLjaN69BR+In9GzJn/CgRORHpDkShIchAr2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012700;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZHJQt4tHC3igw7eEiBvfg3w69U2l3ulXIxg7aoMESL0=;
	b=KpMBJZDdexrVttPhnq5gQYH1mYMhy3LmQEi68bMNB6GmPSJJq8Nw9PV1/YA/JFGx3FGc
	 dTZoEYPhfH86PdFsOMKRny1BDXTcJ3vpZNBIVbDTfD0oJb0cUhpVPIrAcY7gtamo4K2fb
	 fxotxsdLyhBTtgFilDMPh6IIyKYJUvzDF4dtz71nqb5WTP2lrrkViTHVNXeyCcKBl+sTc
	 akPjLYWBJvES0yNQOuEh73v+ZZV5Knn03FshcbPK9Ls+qtTBUaN18z7mKUdXcr2IiXFGX
	 R8EYozzGhqF3j1VGiYy4/HhmXpku2x/JsoHfTnHyJF5/F3Mx3M6+wnAB6R3xgf4zUXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Ns48pfM3;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60A36606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A36606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Ns48pfM3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Ns48pfM3XaNScUkxXui6lmJHPXgZmw7If4kOtSxmLfoVykKycznijTKo8kXQXIka/JeBJUomJ1KBv
	 IgZCx7wPzur3gAe6/ax45oWLfWKK4bLdpPvyLcJYYQ0MAahq7PQntIxKTX50POAkW8wMcQWJHkDlJ9
	 UqOmszRRHDYA1iBM=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b0cfa97ab6-7ca75;
	Mon, 30 Nov 2026 12:24:56 +0800 (CST)
X-RM-TRANSID:2ee96b0cfa97ab6-7ca75
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b0cfa95eab-e6421;
	Mon, 30 Nov 2026 12:24:56 +0800 (CST)
X-RM-TRANSID:2ee56b0cfa95eab-e6421
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Li Yang <leoyang.li@nxp.com>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Roy Pledge <Roy.Pledge@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] soc: fsl: qbman: fix OF node leak in qbman_init_private_mem()
Date: Mon, 30 Nov 2026 12:24:53 +0800
Message-ID: <20261130042454.1862-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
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
Verified against current upstream master.  Leak found by code
inspection (OF reference-counting audit of qbman_init_private_mem()).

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
 
 		prop = devm_kzalloc_obj(dev, *prop);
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


