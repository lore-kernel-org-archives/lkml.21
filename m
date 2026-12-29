Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535901;
	b=r4S4mZMZdzv1nhVcW8ml/XrmoxRu9yLxmI4wyat6bJGbqolQIkaP399FjOWoB6tySzcF
	 /IzSoUEIOPCxh2xspa2hLMIrvaOg7bwGqMlm2/Xz4+xX6/MCMKY/Sb3BydDcKKJ22cfm8
	 fXLVIPt2aMSOO+FQ2UfwYkC4tNpKNeVinlfSeOiD/2ALdpq6bddQHV9pQZP30+azTtuKt
	 Ujy6nhcDtYN5NJgltE5T9meP+esM5+nvTV4HjaOorti8XDFwaLfCd2Snai9qHyah7/65/
	 7byVbT54Mcr8JvLzMivUnr/6ERASKSCMZYXaNw5odV1GZUzv+W1nwATd6j8hdktHeNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PbCfKdh/pWDDAZ9cLWY+I3AQPblVOXW7O48ydg4kq9w=;
	b=kVVyhIhHP5yQu5qI46ddmTbB2wPT1vJ9vSaGnqxrCO3S0I4MGclJ5KT1PuCq2jnbcJRe
	 d20Hl0eDhLpp/pxPblk7MRsInz0LBCp81dAwOi40nZGjZ80MAlMc8IBbQVDdtzM/UI/G7
	 zEAoUdYLCSeSlEDm83GDSRN9Mn61GUrCcGosaZHDrjlm+b+g5rWaL9c+KB+JU7zAeT3R6
	 rBQtuPHrByQMNkdZw9/ooi5/k1WNm3NSbIoFZ5P2eK6yFN5k0FDjAj9bc8x85vcYHXmWX
	 6UujnBQefiYit+KFf7AiEyAhkgPIQ5diIcOcjA2tHvHoPwaPGZjldTJ0+uN2FmkIeow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3baYX7Z;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5617606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5617606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3baYX7Z
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1d46385cc95so3233082c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798535900; x=1799140700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbCfKdh/pWDDAZ9cLWY+I3AQPblVOXW7O48ydg4kq9w=;
        b=E3baYX7ZmUdJt2tNpGmqA8XwHv/KWZCBSLGKrDKbIjy+cZ+p+S/DAVSr23jcqshIyO
         I8V9KvdKspWN6tyaTP7S1cc5Bcq2OEeDF3bWKTdnKao4j1Y1HFD115HfMt7u7vR0pzPs
         pAQ4mOCw9pEFMvTi10WwSto4RtOfATg9gi302Yx/Cf8FI1XPgJZXFRtzbqQRMDgiQ2Ke
         N3qYp9YAot091QZXbBn+N1vg/EUDyK/d4mket6eISdoTjP9eZFWbiEakLhoxrY2qR1Ex
         1ON1i4+Gj10VQnjhs6wQv1fg0zSwswKte1hO6mjQ4FP+YVoBRHRTUjB0HG99ipHOehD1
         2/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535900; x=1799140700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PbCfKdh/pWDDAZ9cLWY+I3AQPblVOXW7O48ydg4kq9w=;
        b=UATVe1NYdvn42x+nzKWuiIi5c97Jpy8Hnw9FUjCrPfUMlnav+y6QXZJ7K9KrdUZbnt
         tkCSSTdTYX+sy5FA9YGMjZK2BHSCmspTYSp3qCNe/TqYtt8zjs/xoIunWwhL4Gg3xXMk
         q+flxRnvfdczNMtAjVgrkYe7lCazoqygumrjYVV3ebp4ioOtzaObmXQsMKNk3LvLkUpW
         cxtF9zQu835w0p2iC2EBDU3wRex8m0AYSF+1sm/dne/T6cA24CHSNt0e5JmAaAamRMSk
         F02OSdhcxKe1b3zN9XadjniMy3tlfSpIYj9BCtv01YmYRamrZyd8ezOc695GBHMSXAmP
         SPXQ==
X-Forwarded-Encrypted: i=1; AL+hErGTGGp9L7TKqpuWLyh1w5N9F9snGcMkE5x//wFw5XH1Q4NPs1jOoqF7XZ6e+56YQhHchtEGcW9ve/L48CQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqCmpq5QpLOLlGNSQZdRAUH5ZgqBKuO5nhWwIhx3/GaAuAVMug
	tbfMeqdvJizoyapNuJ/PGFPV/LXn9RxUMzs0EfXNc2E0BAUPZvay8NdA
X-Gm-Gg: AZFdTZeDqKC7xcxvpcVHtzhU6kKd62eevJaGi3dBOqN57vAunFi4oa6FGT8sSb74Lub
	4UaXcImidAFd3xS97ME/+df3mFP0t/0aUfvs/FrxpgpdsmMQ36TyZ/9biBVH5vNwGwTQ+wE9zNJ
	7k/MiE/4Y7T0uSNwM/uhDik7sI8LyVvMFWczcloMAsbEV54QA2yrfyG20VpwKnRKxbkBY9jtORM
	/yuw38MOr7ljxOqR3n7yXD/KnRp952tXoAV6yKt0eBdnehFh6g/V8LwjWkd9eBlMAcI3oDvQpDa
	uTpHTeU9czdzFSyyFpw1aMm99V2UDBPMU9nEd7lCSFrz8j/56LPxjh7W/VNgvoU0JgZRZYFpTXH
	VYzQc0YanMsHRH3tb9pA8hGoJE2AR0c+/PPGIyhOHEF4HIee47J/ez19EZODGutAo3u3C/6VHKu
	s7viO7zJ2NCQh0CJgwM8kGUgifs0DuDxG2BMqjLxCDJeEh5H2yBaBntIZ/n/uAUNEsU/xQz1oPE
	kmkUFTMsSpJ49zsXunArD6D34akksHQqYnxI68LLpRk0+6qCrXgf2KhV7OVaDaVIHvSSq2bhVBN
	uoF0lAPqmeQC7Gi0JGm+dJWMI8eEnJOp3+EsyecZkRUTSBNtUb4MGl9w1Z1G
X-Received: by 2002:a05:701a:cbe2:20b0:168:3243:c937 with SMTP id a92af1059eb24-1c9b8186998mr20372718c88.16.1798535899744;
        Tue, 29 Dec 2026 01:18:19 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm88894516c88.14.2026.12.29.01.18.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:18:19 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH 2/6] media: i2c: dw9719: Add support for DW9800W
Date: Tue, 29 Dec 2026 14:47:19 +0530
Message-ID: <20261229091725.345469-2-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091725.345469-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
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

Add support for the Dongwoon DW9800W bi-directional VCM driver, which
is register-compatible with DW9800K and uses a default VCM switching
frequency of 0x60.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
diff --git a/drivers/media/i2c/dw9719.c b/drivers/media/i2c/dw9719.c
index 3b7ba88fd67c..a2cb94d8d800 100644
--- a/drivers/media/i2c/dw9719.c
+++ b/drivers/media/i2c/dw9719.c
@@ -72,6 +72,13 @@
 #define DW9800K_MODE_SAC_SHIFT		6
 #define DW9800K_DEFAULT_VCM_FREQ		0x10
 
+/*
+ * The DW9800W is register-compatible with the DW9800K (same INFO/CONTROL/
+ * VCM_CURRENT/STATUS/MODE/VCM_FREQ layout and SAC handling) and differs in
+ * its default VCM switching frequency.
+ */
+#define DW9800W_DEFAULT_VCM_FREQ		0x60
+
 #define to_dw9719_device(x) container_of(x, struct dw9719_device, sd)
 
 enum dw9719_model {
@@ -79,6 +86,7 @@ enum dw9719_model {
 	DW9719,
 	DW9761,
 	DW9800K,
+	DW9800W,
 };
 
 struct dw9719_device {
@@ -144,6 +152,10 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 			dw9719->sac_mode = DW9800K_DEFAULT_SAC;
 			dw9719->vcm_freq = DW9800K_DEFAULT_VCM_FREQ;
 			goto props;
+		case DW9800W:
+			dw9719->sac_mode = DW9800K_DEFAULT_SAC;
+			dw9719->vcm_freq = DW9800W_DEFAULT_VCM_FREQ;
+			goto props;
 		default:
 			break;
 		}
@@ -189,6 +201,7 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 
 	switch (dw9719->model) {
 	case DW9800K:
+	case DW9800W:
 		cci_write(dw9719->regmap, DW9719_CONTROL, DW9719_ENABLE_RINGING, &ret);
 		cci_write(dw9719->regmap, DW9719_MODE,
 			  dw9719->sac_mode << DW9800K_MODE_SAC_SHIFT, &ret);
@@ -444,6 +457,7 @@ static const struct i2c_device_id dw9719_id_table[] = {
 	{ .name = "dw9719", .driver_data = (kernel_ulong_t)DW9719 },
 	{ .name = "dw9761", .driver_data = (kernel_ulong_t)DW9761 },
 	{ .name = "dw9800k", .driver_data = (kernel_ulong_t)DW9800K },
+	{ .name = "dw9800w", .driver_data = (kernel_ulong_t)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, dw9719_id_table);
@@ -453,6 +467,7 @@ static const struct of_device_id dw9719_of_table[] = {
 	{ .compatible = "dongwoon,dw9719", .data = (const void *)DW9719 },
 	{ .compatible = "dongwoon,dw9761", .data = (const void *)DW9761 },
 	{ .compatible = "dongwoon,dw9800k", .data = (const void *)DW9800K },
+	{ .compatible = "dongwoon,dw9800w", .data = (const void *)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, dw9719_of_table);
