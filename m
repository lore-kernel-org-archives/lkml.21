Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903349;
	b=5X1r9Sv2vyNGzJmi7KpooadgEBFd7OC/H1Ac2TEkb0fKmoj8WJIa1XNhPrFICVCTYct1
	 n3FAgoibNAewRlghSWwpfDURpekxao8G60JArIB8nTUchWCR5O/FrPWXvYbRaR6LX7QtC
	 MpkeqjeitEM4SjC8/3mlbHoR23mzeDVgwYHrnG01+9Utw/2BE8q7Ocoz/41JDHpThlwiz
	 OCXF/zWE3JySTQ9PsMitGzaAJPXfchEqIe1zmw8B/zKqAMluQ2JffDa0eWxZ9GDHMFHZI
	 3zn/7enaTP31KaORSp309AzG4ORZP0CljgOd1QbY+9HveNG6spRFWEgL4o1b6vzgUYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nnOYhCxpx6V1dqI51MovTgJJlvo4opDZEUL0hqPJSak=;
	b=bF8krLaP334ELEsusMY/fabnFPVRO4ggvW8mMgLQFGuw6icVWqNqlabh/xBTzXc9WcbP
	 H99TiE4aYFVuEcXHnMRVCHUpL9blaxMn5ghp3YepoBhM1EaPmvU0kuMOELpyqufdG7u6t
	 2pbK3o1ddZnHIkv65VYOGO88/Hw01oyvLg8uTy2jmGiY+H1ygTInvJZoLURj/1aOBU7t3
	 evzdpaTUF9MNOhN4zbYvwUdQzq0HhbPxwlaTJlj6scJHUG5vesdiMS3gRiXkAlZuykaIs
	 JrZZg7gpxRlvThOuU+gvhemAMJr7jrCchVNflN5eVre9oecXOTW/xiqT5J0LlfBnzOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dum+KtLc;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA69A606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA69A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dum+KtLc
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2efe591a1f6so2412935ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903348; x=1797508148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nnOYhCxpx6V1dqI51MovTgJJlvo4opDZEUL0hqPJSak=;
        b=dum+KtLcD7vPW9YZNqYrqRqYb99mwD5uyFchywTK66K3E0E9fZKMg6Y91PXGb+5GWe
         1A5g7poRiMr6po+Pm1gE6zw5wntaNSRb65mD+7zoOuwVL9dchUG6QrUjGCP+9gKi4vtA
         WJ0HWWTRKFcvzvab7vBc5MoLTSjD6ThQcMLOjhORkyGc1KNwFJGGtGBIOsYCQzMnI4Nl
         C9JGvgGJUNzpKn6M9zx96jTxTuCPDOtkN9jJMsYgKC3GJXbe7iTULpvH7PJTy7c3GabK
         7JUn2csPVXvlSyuu5C/A6wlJgWQshL/p3Sr0JOWgVZ0dGJuPXzSHHQ+j2u5G9C6JtVXi
         Jenw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903348; x=1797508148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nnOYhCxpx6V1dqI51MovTgJJlvo4opDZEUL0hqPJSak=;
        b=N5+aWOUJbupcUDlePiBYRAF7Fqt0ZuN4wnuXLCDcY4JFriDFMzlqR5+CCxVaYSt64o
         70jhJnH4A3kGN1eS0r4n2n7s+xlNfJ5IwzeycIxcV/V+9sw9JCStR3OCOTIsY9seUEK6
         zxz7UCS90yu12/upg/9sAHuzVSW8q6DUI0oFDtY2rcRdeqgXOQ6Dg35tcue9xCIRQcHa
         En94BsYwX7srw91r5MOZYNkGKaowyaShVtzhbQZ6q94095ArDUQME1p3q5Mq9iiR5xFA
         n91eeINIBiCxoXonYwxk7qeg+rrkOqYulDqhalVUo9z0PxK4L2QvSgOrTGEcwN7GP23i
         yCvQ==
X-Forwarded-Encrypted: i=1; AL+hErFZszp8XAQq7D63UohFXb1cMune0KelFchXp7cxiQDMj/m0PBzsXeXgNmY2Kc8R6008/E+RwaBzD9RKTNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCPEP+eEqHaWxJD8gBbGKeLOVGyUgw60dCcRfIGkMi3dQDhsNs
	UhDnuYVz0jEJ2e0FM2lsrYXDxV92vRQjRYz04VTuJCxYa5zMDzcWwqA4
X-Gm-Gg: AZFdTZdVp255iExBCkjWv2ttYNnlGmzUnhfdAGmM8oUL6ciJE0bvNhMALyS4XZqBI/r
	jKqdye0HNrzZ68BrNIeex+CZJedHpFBsyV2b5eg/JQvLgVsRFcQfdl0rBMQP2Ieb4A4AF79QF9g
	uZRvpzddnu4Pe4ys5eaZ+JSo+ApbBRhkWvyCQOz1IAmsPm20PxGc5ZJKAkXy5XBSLCXVsZq73w8
	B2Mr50a+ZF0Ld3vcn0SOrChVFBuVIR6DKrcLRkGEdFTi9MGzXnc7YmjRM0Bep0/I+B2H3kOu72x
	hwX4PRNtSTptP9jBEXDB9cJ2viMQWY35K9teAVn0Xjd9L9E8cLXLoeyRDC3dDJCEGHWkaMx281N
	ax1nN2fmQ33qEK+Ub+CuqOMiqpZqpMnjEuA/K2ODgSgU2JxG/US6P9yjie9V+4/toKsWFJVl1EG
	YQnDNzLu/YnJTJDfad/rMh3ZAskFh7C7N3rXOoarkG7WfDzlf4GWcFy4J4EridPjckj0S3Cgpvw
	JfBDf07+VZfgiHZPiGjMtzG316jw7g8ra89v8b84Ze5bjfMpLRSo2DsMSOp0Z78VWqkOv5gTbjc
	00/B9nej4LfTyV4JrInfDzMt3ejU6BUx1lDjaqeqfD01DEJD6+i3G2yxwdkb4a/c7W7gi/9w+Fr
	C6EWWZxtbflSgZl2/aTO9mwSTDibOZMZ4IZEI1PJIBZe6
X-Received: by 2002:a17:903:41cc:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f42c586649mr68330305ad.39.1796903348358;
        Thu, 10 Dec 2026 03:49:08 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:49:08 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v5 08/10] ASoC: amd: vangogh: Remove redundant error messages
Date: Thu, 10 Dec 2026 18:48:03 +0700
Message-ID: <20261210114805.355101-9-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210114805.355101-1-phucduc.bui@gmail.com>
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

The errors are already reported deeper in the call chain,
so additional dev_err() calls are unnecessary.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index f9b67fa9259a..7dc0da7ede15 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -412,16 +412,13 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp5x_i2s_component,
 						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
+	if (status)
 		return status;
-	}
+
 	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
 				  irqflags, "ACP5x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
+	if (status)
 		return status;
-	}
 
 	return 0;
 }
-- 
2.43.0

