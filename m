Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635130;
	b=tCqW+XVuhdnOg5lPE3PWIuEL2/qAQlTA7eR5dnD+TBTL2FzqL233V2nfWSMbdx20wGtC
	 ui98fBy2DxEvBsvl1WHET0nZQMam+zE4eFM1YDF+rrXLcl4qA8bxHOs5ayZPUjwuBLmcO
	 3OWfvsPfzcoc3ERT1Fehotc6Cc3+uq7kkm1FXfqMXmDXLfL2qTRKpinpcDtPzr9cWrYWz
	 41R5GFbUsrLZDvMgLkfunD7WtCHaUD588otmTtDAsGAS7vVFsDyDFLB9WacoT62BB6nbm
	 IhpOmn7cl3GSJK3s+q14T33JpyFoNTv8pz14Lqv6Yt/IZq6tVL7B3YPaNHeSA7gamyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=3X+9kGq7K0+0j95iUcdNynNBQtar+jWu8Q6iax9iVRo=;
	b=Rzg+SnTb7eGl8vXKihSCGXRTg+LDBSA9i6AJ2R5rjI6ks7dj2G+08HSh0g/AF/My07o3
	 OwAmFltyYKeTx9BcPXiwwPyCuLBBpZmVCBFjZg6Ll0IeuWE+FSydXks3wEFX/4sKESsSK
	 Zgz6TshZwya7uSMcXJBWYTBF72eeJrrjtTjKzOz2jAlBBdbo3S1Sp0AARMmSLgFmBcL8b
	 akRZ9IhX32fuUwMe6SD6ORvkfsfQluRaVl32ImgEgl9cQPwvu1vIO85WerewF0CBuQhyu
	 Sc4FWYjCAIYL1tYLYbU3qiDGAEN/4MqsglOiAiJq+1k2RcLv1hURjXIyloJw/BP9lQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=DFufRFsH;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3E5606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E3E5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=DFufRFsH
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso47311875e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635128; x=1799239928; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3X+9kGq7K0+0j95iUcdNynNBQtar+jWu8Q6iax9iVRo=;
        b=DFufRFsHSf04KsqLWqFwHkevCSyP9sxwhCjawEDzw5vFZbDnQbC90IC5Dr6+WkHSfr
         4rpB/JRZsp2GaiCRJGLnnymoyDP9W5Pjp+ecJimMA/WqgCsiyOeOrnyIzNostsuzEISB
         5fNNohlHKI6GuIi5goTU75Qv68dNeSuX5FwZIEmGd9sFX8DsiRKrPYHzEJ0uCt3i5EKv
         KPEmKtSmysZKRW+GzRGvlRjGYlCAFvC00k4Q66yOgSpr7M5FNcmOKN2Zp4SFtxvt97vH
         1+EZXKrx3u1nLsydV5gR73NBEP8xy9UHPtOOw6bz8GhcaRJoe4iEedXLA/TKfk8FQIol
         aPoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635128; x=1799239928;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3X+9kGq7K0+0j95iUcdNynNBQtar+jWu8Q6iax9iVRo=;
        b=I0bmQO6L1zPvbHiPiMvKYVlr17w9ayL/WBVe4UgALSqAev1WmX4gPAiK5uO+m9xY13
         5FJ3Ecst7+i41ZbebqGsC+jLbfa+wOG51RYaloJMnwxhXZTyZg9MZ7Vv8P8KuRcTsuWa
         VWeQ3xiqj7CmHdDox+etfPCPKQsLEqONPBDzXd0bGfU8xHPrrnUo46ToLd/gkF7KmPRf
         cORPkMsPn0TY5KQCy4NdfzGAvAuUo/N6J8mvZSwUjr3oAfZHrorYeD+Fsf1ynlU671IM
         aanlbSGLjuNdAKyta62I1komHuPmiXYKlBANo2fXeV1igH2bP0IZ0B2j8/4xTRFkVYZr
         zCuQ==
X-Forwarded-Encrypted: i=1; AL+hErF5ovlN09AuQg41ZS9Sw0eWXayjOWiKzjts1BRIdtSur0biNOONMlA4HPFXyGpYrGR4LfwQc37E8ZE3viM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjWeOdbnxGiVGsD7Fjf/bCE9rjwXJUm4yJviZLKWMW/bPYb6ps
	9ou2nWHIen0CoM+xt5rnsR3pQHiUDL+LCJkXF4bcd/uNgBxq26VPQ4ty/eAiaYzHW5Q=
X-Gm-Gg: AZFdTZf5b6notxer7vt8yD2LDtECA3V2P2SMvagaU/4NcdRKX8gV4+Z7WmnBTiP2Ily
	DN2pr2Z6ikz+anPneZYI29v9jCllHMiXaeFlb59MwoQhwvtArk9dzv+Q0a+wuNgS5F8T02bZaIB
	6ULNrE/gga+THzm0Pq+enUOWUo7cxYFhbYlQFHXTVnG0s+j5xfeQHXwCHPy2bzbJGD5Mklkw2/i
	q5EUaPtjZSLLhz9P/OcmPOC7DpNHkqmAhgnc0imkIe5/xnhMLW67yslXQkzH7uE1k8EhYkg2TXR
	aXDgMyoT1r4eST43UCledH0iMCfapix2qLGfRywTIm+8IuphEM60dbRgtgc2BzphALe+u5lTlFg
	HmcqgCyjHDh9z8NI75/DbEuT26l9K3Z4PHZ/sUQzAL40dD5LJe+7+NzcoQUiEcToWUCdnH4QDyc
	Zl5o/p+ne3sYT9M8/+aZrR0gmeODNe8chLZe98ww5qQQIbabCTYQWbFhlygKkUFbfBWcpOLyr6c
	6E7M/5J4JtPVo0eDSRFh7doKRAMncwY0X1olPdJDsEJnvRU+wsT7Hx0A/lVn21njZKCU1tX6B3R
	33Kk/IHgBlKjjAVK7qOwfi02gfOQ5cZS1aNTi6XZ
X-Received: by 2002:a05:600c:1989:b0:4bd:ca2d:63fe with SMTP id 5b1f17b1804b1-4bdcf8b782cmr402258905e9.7.1798635128464;
        Wed, 30 Dec 2026 04:52:08 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm735243605e9.11.2026.12.30.04.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:52:08 -0800 (PST)
Date: Wed, 30 Dec 2026 15:52:04 +0300
From: Dan Carpenter <dan@pereq.eu>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] regulator: mt6373: fix error checking for irq_find_host()
Message-ID: <azT-dH3nThxVDEsX@stanley.mountain>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The irq_find_host() function returns NULL on failure, not an error
pointer, so the IS_ERR() check never triggers and we dereference a NULL
domain on the next line.  Check for NULL instead.

Fixes: 688326acd545 ("regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/regulator/mt6373-regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/mt6373-regulator.c b/drivers/regulator/mt6373-regulator.c
index 780c51f2f4f86..a4ca53ed78581 100644
--- a/drivers/regulator/mt6373-regulator.c
+++ b/drivers/regulator/mt6373-regulator.c
@@ -646,8 +646,8 @@ static int mt6373_regulator_probe(struct platform_device *pdev)
 
 	domain = irq_find_host(interrupt_parent);
 	of_node_put(interrupt_parent);
-	if (IS_ERR(domain))
-		return PTR_ERR(domain);
+	if (!domain)
+		return -ENODEV;
 
 	fwspec.fwnode = domain->fwnode;
 
-- 
2.55.0

