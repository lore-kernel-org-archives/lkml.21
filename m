Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114393;
	b=thb5PEtrklvvYD0U0KR8TY4mlYHMRsERvtHeMtlYIL4qpxGBUu6uM5yIaob3c7dz0/PY
	 GAMkJKvFxy0iSgRu3MDaN7NU0Wa3js+wYOiXQms5xGkE1NvmC9S0JgN6K6bbRSCDvSI7x
	 9EoU1V091huTbz5FfCehRIm4h+3pDwmnNnv1lzEXsernHnPTxca9bLB/N4aipd/L8n5dS
	 jQiYQJ4zXeOha/+pmOT57b/FEj4coj38ChbaX787Bxn8BXWgcSSgUUQkCTlFvtFMN2BxI
	 MeJWQkb8OlIjtVORg9GixJw5p0isIrz6pc1wYHxJ2qcU9FIjhTvKO+NUFau6hMHKbZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SAiOeEVLDNcNs/51cj3GKrZ95hp5P01A9nBgcHAPcaI=;
	b=DI7tgv23seEtQmpG1JzgfLs2U+KZoLY523gE1nsGbsFrc8hQqN6I89gZugDcYbCSXeHB
	 0KasIlYcGF5N+GBAGvvsc50vdGspjd+fDZmiXHxQamJryiCEbsv4KULRUuyIFb0EHH9u4
	 WRbTCXrNpkpQO4SA6GI9YRALxnUU6g87MVZDAvB/4QeSg5LZhybecXOjy9XFOXFNX1KzI
	 U552pFa0TaGstJeE813KDG6PODOubdU5WxEzxucLUr0j4pHL3q1MmHqCSLiqPFDK0z4iD
	 LyBO1nJv/sU9QVNy9I5MqWIDepFI/AX1LIcxRlvumZ84TKlWQBUDAp98MBS90b/cpzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SW5g2YcZ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8BF606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8BF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SW5g2YcZ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1483899f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114391; x=1796719191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SAiOeEVLDNcNs/51cj3GKrZ95hp5P01A9nBgcHAPcaI=;
        b=SW5g2YcZ1c+s8MG5Sb2qVgXC/iPTUprN99J7ylfY2Pfsky6enkXr95emOBJ5KzVPMh
         q860WyS7mWDyxZ2UkecQ48IvgIqXSUYN3yqAKHvJYMYRP1RGJ6W43RytLWl3J9pJEyqz
         +REZTjq/3XsVPTXM0A8wJE6tgNWKFugjEaHBAvZeV9WOzoB9liBcM24pPUerxf8tEmpP
         1etmL/ZnRD9so4YRo+dBqGaLSfPBo3blzTxHFbC9KVeLDbf8pw/BAZ3kQcM3tJzau279
         yLkIBkl7YsmYHb887mO5WmJvcXBJLNBO0w/mLlqba8etFnNUSPoQ8IoB5dl3u2aOECkW
         jSIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114391; x=1796719191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SAiOeEVLDNcNs/51cj3GKrZ95hp5P01A9nBgcHAPcaI=;
        b=T2j2LjhstXoYlUHr7s0FWxcDbn/HVhtXc6H62/ICG2XTY6Ch+BMIhmJZq1DjEOBIFa
         Gh946wUqNdnLtQKVHnT0PA7y7gJqlAhc0h9itKqHRfnlMS97ydfaKZroT8DsWKfsEryU
         7Q2USdijcTtnc+IEOt5iw0PcnNrysEjy/a96NscajNO5eL2XnPqUamSTGMe3VddW/c7k
         1LtxwTpJ2Dz5GBccoo4Ckne4rKAsGiTOTW/2XfOskqBfp0HtBB/cD/I2BAwOrQ34sFhH
         8FGRJeJiew54tGWhbzrv/qplWu6R5mFHMx9PDxa9mcw2siwwygofIa2OS0XsY9ukBm/g
         BLHA==
X-Forwarded-Encrypted: i=1; AL+hErFIkZgfdM80eYn1FnSuxKAGfjOyBq96rOVfu0T54U3Pqjj/4zV86WrA/ufzPzcTdJzvAasCLe2OmfeLgoo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vGc+oQRYh6tZtwi1G5W66TvlxKeiGuupWiPPKUig51Z1WsmcB
	PnTwX5cXuMkAkkHKjmT5sBfLYDkBcK+QCc/VhRDRci657tRQRo57tbxMChZ3Y4sjIIU=
X-Gm-Gg: AZFdTZfZoYLXAQppWxCZtpGeqdHJPIx8/oA4ltLIqmnMYc8ZpClbeAOIGtDF7LnyY4o
	p0vQRrnVr7btokYAeGd+pgbhO/FEh7zNviYJhirt+d6fHANzdoZNVQNsRbtCN5iRaZgfvzkLvEL
	8rnbDNEqXCB+OyUAi6ZQLooILlAKw26gCF9M+2O2E3KIg9cv0uqs395Sn8+wP5f4cSewAF8my1N
	v/TJWMkx/t3ufJrhrwYU4qoo2ZtyorG8rfCuXD6t6dDopmGC5bdpaEzrkLrVfRjqsb6+X3P3eyn
	8GdIRkhzgBtUyLdlX5kL1knUvMJ6jEfCq0aMp3ciLtFVZvE4QF31F4t1BKaVfhvGkrHre707d8z
	+4bebgDMXvcG7hHgkJJa17WZ6OeMbWNhYnubsMjbewN5RU5fa6PrjP6Jtw3mLKrigcCKw4neg9B
	ESCMdwHscbLzCx2fvL//eCXAzwfI2Dxs8cAjaeyykLiq/qPZqueVUX9QexC9XtOtrELC6iUrSaW
	CWl/Gg+6DdsMa2xwsiKlJRvZLrxuiu68w5lgY093Mx6tuKBal6ihzaQGJgV6Q8iy8yB4z4GRtJ8
	+hoxn8OE5zyOZG2fJMXTUK9j09nzS3MAy7sPBea9+royOYe/MDjuX2NtUQ39ISuHSYHBdI0UyOl
	2yMDFnGbtNMt8dXAwPdScQ/tMB4LHfL5Y+hrwOxxqSDTnWt4PHz3wVXXzQZoYpFGcJIAstYPFvu
	L12KUSb+fWUTnWomD9crh1+1U1/BZ51r55MfkbDgtMK1S/212eNFcIPVgqwKueX+68mg==
X-Received: by 2002:a05:600c:1389:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bb88826937mr671370855e9.9.1796114390898;
        Tue, 01 Dec 2026 00:39:50 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm914260125e9.1.2026.12.01.00.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:50 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 02/12] wifi: cw1200: check SDD element lengths before reading them
Date: Tue,  1 Dec 2026 09:39:38 +0100
Message-ID: <20261201083948.2283803-3-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

SDD elements have byte alignment. Read the PTA and reference clock
fields with get_unaligned_le16() and reject short elements instead of
using incomplete board configuration data.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/sta.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/sta.c b/drivers/net/wireless/st/cw1200/sta.c
index 5d8eaa700779..db9f0c4a07aa 100644
--- a/drivers/net/wireless/st/cw1200/sta.c
+++ b/drivers/net/wireless/st/cw1200/sta.c
@@ -11,6 +11,7 @@
 #include <linux/firmware.h>
 #include <linux/module.h>
 #include <linux/etherdevice.h>
+#include <linux/unaligned.h>
 
 #include "cw1200.h"
 #include "sta.h"
@@ -1072,28 +1073,34 @@ static int cw1200_parse_sdd_file(struct cw1200_common *priv)
 	while (p + 2 <= priv->sdd->data + priv->sdd->size) {
 		if (p + p[1] + 2 > priv->sdd->data + priv->sdd->size) {
 			pr_warn("Malformed sdd structure\n");
-			return -1;
+			return -EINVAL;
 		}
 		switch (p[0]) {
 		case SDD_PTA_CFG_ELT_ID: {
 			u16 v;
+
 			if (p[1] < 4) {
 				pr_warn("SDD_PTA_CFG_ELT_ID malformed\n");
-				ret = -1;
-				break;
+				return -EINVAL;
 			}
-			v = le16_to_cpu(*((__le16 *)(p + 2)));
+			v = get_unaligned_le16(p + 2);
 			if (!v)  /* non-zero means this is enabled */
 				break;
 
-			v = le16_to_cpu(*((__le16 *)(p + 4)));
+			v = get_unaligned_le16(p + 4);
 			priv->conf_listen_interval = (v >> 7) & 0x1F;
 			pr_debug("PTA found; Listen Interval %d\n",
 				 priv->conf_listen_interval);
 			break;
 		}
 		case SDD_REFERENCE_FREQUENCY_ELT_ID: {
-			u16 clk = le16_to_cpu(*((__le16 *)(p + 2)));
+			u16 clk;
+
+			if (p[1] < sizeof(clk)) {
+				pr_warn("SDD reference frequency malformed\n");
+				return -EINVAL;
+			}
+			clk = get_unaligned_le16(p + 2);
 			if (clk != priv->hw_refclk)
 				pr_warn("SDD file doesn't match configured refclk (%d vs %d)\n",
 					clk, priv->hw_refclk);
@@ -1147,7 +1154,12 @@ int cw1200_setup_mac(struct cw1200_common *priv)
 			pr_err("Can't load sdd file %s.\n", priv->sdd_path);
 			return ret;
 		}
-		cw1200_parse_sdd_file(priv);
+		ret = cw1200_parse_sdd_file(priv);
+		if (ret) {
+			release_firmware(priv->sdd);
+			priv->sdd = NULL;
+			return ret;
+		}
 	}
 
 	cfg.dpdData = priv->sdd->data;
-- 
2.56.0

