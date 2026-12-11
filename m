Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969277;
	b=ayjakROXy/1NcjbKSHe6JuU1Lmxy+P1nTGYOe/5bv4MsVX/QjL6PIqNI0fFqjfZYwHkX
	 i8Bt9cF3GIZpEBZnkDq/RMjnjzCi5nfP/fVsEMZODcUcR0Tdqlifi3aMyqsAScbN7y7PC
	 3L0TE0H7BXbGqYCReJr0/L4MJ2FKlKivSg1U6gkb1Ju4+pvpUwmBJDBpmVh74efU0yPin
	 au3x5umuvNBPo0wzJZ9iPI2Po/4bMI71Q+qOXhkfjFG6tK7fsuVnVo3R2cfXXCCGV+Nr4
	 Ddxh8ekYPvhu7+vU7CqiexUC5oETpSiv8eNOC0BMP4uqfR11pP+RGR1Q6jL4jrbeDHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=44v6KtyQHlKDjxBRLz0JvUcVR/HFDHmdgJx8X70B37M=;
	b=qISuU1qwBLlBGcpLhcosH/m5LPp1AG6iJJ3gc2EFoJ0E9Vsqx+5oQtznGm15ZgFYnk6m
	 k8rwtA6pUObc4fUriWMxeU8AF2pyJJTv6Kv4QaEmiINdc/Ilo7+PSDqC4bxSt7a9CqtC/
	 gUeZUi+giNnPp1Xn5aCAW74fd3icYPFZdre/WPxCl6N6EZyUDsZ8Yz2C2bNdVnHWA7XPJ
	 N5swQ5j0xEonL4hlIyqRJS4D2AJL7BiGX5sCQQCEoC+GRjKKySA8WFi5V3yIUOcCR1v6W
	 LjuKi98+AkLy4FoNi9UKwmMLIoR2kdS4DkhRmbtBxGAOMeg1J/O88yQe/PKRK1SkQxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5euEQpX;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FE7606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9FE7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5euEQpX
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0213202fdso3040605ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969276; x=1797574076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=44v6KtyQHlKDjxBRLz0JvUcVR/HFDHmdgJx8X70B37M=;
        b=H5euEQpXHEiDml12ujFX4RiGMRwrhd6sxZsr/9yu5tSyL02TiMVROEVFNEfLl5aELT
         XttoOrLCtz6i2SkgeShDWzboPji1GafsjpngK5VxUYBsLeDPK0Oho/knp1OEtAmrWnme
         c279XtmJVHw0LonDq5VUPNDunW/dMNX6h6jjTWC7UpRZG1gv0J4zmvxs1YHXVqr1kPMO
         9sojW46DQ8X9m65dOvbpkCzXj/nM1GebO99D7+q9QPWgoFZgGWQnOws7Te/9W1p2r9x3
         mPITIaURekC2QbWPBNOtpc/VsmLewYJsJe8yW3Z+7baSH27WJ4yM5bwKJ5AZO4jPntAd
         YxFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969276; x=1797574076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=44v6KtyQHlKDjxBRLz0JvUcVR/HFDHmdgJx8X70B37M=;
        b=t/qvuZJ2Tn8whEzq7b2IXWKUHG/9Soye7G9MxhhVXK+j1YukZ0rbdBWA4ucPT1uPkd
         3jiQvkmswb/o8/WT2M9ewLfNYOWQOx3ruimL+HRu4TEERoVMldp99mXEGiNXfZzmi1uy
         KJfGzLTb0R+O83IhynsRMbZwCQOJ4TMNbgNEbSoxGauiguCaPy8oy5dzceObUHve5QDM
         2J+7z5s/ioudl40wiV97VCuwZ05JbGLGpOHkiRp9XvXr7Zml/C4yhJFHiFs2qKkNYKJg
         u5hoT5St2cwwTIb7WJKHRtYiQcFIgHasApEGCAsWLgu52NPqVYNODa6kORbfpjN+mJ+j
         jkrA==
X-Forwarded-Encrypted: i=1; AL+hErGY0xyKYPL/dgpg1U0AW3a11ce/wnQ7nyP7lX8Y1ukfmg1JSV6Y68VoiDuU6E492S/g7rg0/TAhRQ1y2k0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfb83JKGbWd/HWxrO8KTZR8p+RJR8s9tNhn3d0EFY5Oza7HS6a
	G/RheQ0KfGNdO93/TbWkQI6YnWvdAl0r09zy4eDeI1MnddolRLzxqwXq
X-Gm-Gg: AZFdTZf3t7bsDWCpxRcz6e6tsJVOJsA6+hVRyZnhknfE/qh19Q77f3d3udwpzhkG7DI
	TAaKbN2KfFldjxxZDWT9etmqaB9lUAmXdNOP9Qnsb79/sOp/SHg1ADFvXfYFrAcSwFJCUnRar9u
	BrB8TyPV1ofkgdEyNv5iY/L80o++O76fEP9rTsTZj0ZC69cSwdSQKZmflWf44QYFkRa2UwnuVxd
	0r/+ypjnaeaZYCHf/gYglb5/wa5R4RGOGR8pHFnjf6eXiOVuM5ZNZz5i/EzpcW3vqahfMB0yu24
	glg8uLgKKHzrXQ+Q7/S7GWD8WA+a3s2JL9oG6HlTz5bO88SyXr6PnrmKpAx96U6K5TPW/55Gx6I
	QTBO4ObFRdpnNGhu7Ub9nW+EoN06MjOoXA0VWvnUAqgxsmytQjMT3GlizZwJYIr7/onDpppQmZa
	flVK3TyalpG/E1ZhXBy8ZYokkbiK3ZtmdYvd3OR4A9lGg7mqf2gSohQLQnamPLvHcl38BHxgMdI
	CPOECTFdmLmNkqxnpgaOvU2xhx+Tr+rblPjoH+yyTdVTqX0TdMbdLP8lAkwJFI3ax5Lyu7OTGh6
	PxhLWRKL18aPMHEpNMo2Qhnr6+ZymCb/uy8mwO7FJY4Up8pEB8M2Wbc9btGe2Q3mQ7qlX5o8Dov
	vcg==
X-Received: by 2002:a17:903:3888:b0:2f1:98bb:3c79 with SMTP id d9443c01a7336-2f47bc63aebmr17506315ad.38.1796969276160;
        Thu, 10 Dec 2026 22:07:56 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:07:55 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 05/11] iio: adc: ti-ads1015: use dev_err_probe() for error handling
Date: Fri, 11 Dec 2026 11:37:09 +0530
Message-Id: <20261211060715.22557-6-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

Simplify the error handling paths in ads1015_probe() and
ads1015_client_get_channels_config() by converting dev_err()
calls that are immediately followed by a return statement
over to the modern dev_err_probe() helper.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index d18a2ac1205ff..9fd07ee21ede8 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -896,18 +896,16 @@ static int ads1015_client_get_channels_config(struct i2c_client *client)
 
 		if (!fwnode_property_read_u32(node, "ti,gain", &pval)) {
 			pga = pval;
-			if (pga > 5) {
-				dev_err(dev, "invalid gain on %pfw\n", node);
-				return -EINVAL;
-			}
+			if (pga > 5)
+				return dev_err_probe(dev, -EINVAL,
+						     "invalid gain on %pfw\n", node);
 		}
 
 		if (!fwnode_property_read_u32(node, "ti,datarate", &pval)) {
 			data_rate = pval;
-			if (data_rate > 7) {
-				dev_err(dev, "invalid data_rate on %pfw\n", node);
-				return -EINVAL;
-			}
+			if (data_rate > 7)
+				return dev_err_probe(dev, -EINVAL,
+						     "invalid data_rate on %pfw\n", node);
 		}
 
 		if (fwnode_property_present(node, "label")) {
@@ -1018,18 +1016,16 @@ static int ads1015_probe(struct i2c_client *client)
 	data->regmap = devm_regmap_init_i2c(client, chip->has_comparator ?
 					    &ads1015_regmap_config :
 					    &tla2024_regmap_config);
-	if (IS_ERR(data->regmap)) {
-		dev_err(&client->dev, "Failed to allocate register map\n");
-		return PTR_ERR(data->regmap);
-	}
+	if (IS_ERR(data->regmap))
+		return dev_err_probe(dev, PTR_ERR(data->regmap),
+				     "Failed to allocate register map\n");
 
 	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
 					      ads1015_trigger_handler,
 					      &ads1015_buffer_setup_ops);
-	if (ret < 0) {
-		dev_err(&client->dev, "iio triggered buffer setup failed\n");
-		return ret;
-	}
+	if (ret < 0)
+		return dev_err_probe(dev, ret,
+				     "iio triggered buffer setup failed\n");
 
 	if (client->irq && chip->has_comparator) {
 		unsigned long irq_trig = irq_get_trigger_type(client->irq);
-- 
2.39.5

