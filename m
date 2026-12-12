Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047638;
	b=pFhE4xmYogIAtjJbXFMybQDqfXKklsiKvR5xNuOLWbK6bw2d5rmNP9EnutUTkUKAg9dd
	 LD+2tZZWO3gttvtakpf05AKR6Xgy95G4JwToMxHFd8M/TDo0mO0urXxFQ7zx6mQnWFDp0
	 gVw3eDbqwFScYqvMAkuDtGNrImvAc6YPGZAK8EwzwFk/h368PZ5U7i6XpglA1OBpPFFsk
	 Y3RI0+KhGBk9c6R1zxTX4bFNL630fxs+T8ujlKgv5U4cAuJW+thM2+X+RMCKNGohdgUKq
	 3e5htIClkSKnzmooLp8mr3KbDi5/l3YiRCjLc/epN+Gt2VYV4LD3hjBlI6HfvcDD27w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B0vggwLvuOcKsQIPa5/GdGoRkuJ87ulA909sV4fspNU=;
	b=Ny6gch1dmNIUlcARTn9yUGgtaBJXGk6k2FF3l3XnlbTbdUCpzzfw6ifcOGyTKiRCakXj
	 iPEO4y77gk9asIFJoc1CK1SfAJz3QuUrtQabIJeSdemdYo3C1+tqkq9Eyw5PuHiMXiH55
	 JJWwDFpnsilwYC5xlclEbfXyI5SHNa3gIxSofpLeAxjr1GfUuf17tGJwUQtEa+1zdx9NS
	 7pxS2jUzcfxwrwsiKrDEER9mZMMTIv6Tz1svLCMuog7AlrcWuDmRVfOCPfcuTc+EcmFEv
	 j95ExEgazYcs9pkTExCx/takAT2fWU+kWMb+rDZLQ19E186ycA4b6UuzzCBtMD8D/8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoSr51Ja;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B183F606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B183F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoSr51Ja
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0426a65e0so9042465ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047637; x=1797652437; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B0vggwLvuOcKsQIPa5/GdGoRkuJ87ulA909sV4fspNU=;
        b=BoSr51JaSFA+3zq3e3AcEnxRe5xS1UUIduO0+YAoOHW46/m9zBHmvCEQUT7sOEMHK0
         qn8tw65N603TUJ/5E5puSr7LCjQZuHiFUsKYG6V1vS3JpvjbUYIEPEoNClIZxHWMcB1q
         FonZVlPXxMMbt7TeQBnJKM3jm+MzGSTnwAfC9G+yYflWeWdukc7m5avCf2NSK/Ut2sD+
         amd9gw3Hrfq/YvCv7d68lRGrGR8Uo4qXyRJxv1uXuUslDBNcm5OGNa9XR45uQhnjSImX
         BFaMcm5GoU3hhdl0yrTJ+Z/kG5QVxCi4jGwE/XaFmxEixcJkCLA4niGbON+kG5trtz4L
         +Nzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047637; x=1797652437;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B0vggwLvuOcKsQIPa5/GdGoRkuJ87ulA909sV4fspNU=;
        b=HFVbTzd/nsvT2lfmlVaUIipPb9r9sowoTwkMJJyYbv2v0tDibYgt4dpHI7d/o+dcpD
         ROJTBn7xozy6p0/rYROB7AnXF/At/wME5XOqsf7KpZFAIRbBjSuafnt1lzbNxLTUvf40
         I9VSnvPGM6fx/ub7eMcI5PfrsFG5y232UPKBUzK+jDMI/Tlumd3alr6sCkfY5s2Z1kVI
         XLEMrOM31TG9gDu/EY2WEshGXELqeymtpuG+Cu8TRGVc1GOyXI0TWEiHHYaKAUuSC/rK
         havRC6GdTiVRHB8Yf/bmKhwBDkBzJi5y2YTnVwGZtnoWcyqsV6MN9uvVKs4rZwuJpLiM
         goRQ==
X-Forwarded-Encrypted: i=1; AL+hErGFcLcjYN6QEmC4QIKUr3vNnvIX9xloZi5/v39XfVCIVYIO/EfZ9d88S8P2JzT6kJsrNkLRyh2wwH9+Q8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9X3arWThl/pIIITtlCwTDVBu8tZ6e4idINRO+N/gG13LAxWVH
	Bm8aZVPNNGzUDKE1S2Ge+qqIpIqMcUGJfjdOAEV17H8HgB5JALSN9B8k
X-Gm-Gg: AZFdTZdHMDkJOkNOEZPsyqjVHjWROnhZ01HQ7EDB2uRR+X+/1mtv+7Er2F1EwvGwDRB
	sVEPDb6ZTXfAi7Zy0hZIFvN0hkOIIcuiDxaTPag0isRbQznMzTtNDcrlG/CHGvpEn8n9lF92VoA
	WEgOmPrAe9vsSlzvs8+JoUDCc/Q30oustq5J5UFogXpf/QwqiKcRpbcEzK6tL9H6O8Z7SHLfvO9
	m5bdVJbKXaKIvANQKxQG2uP3SUPPswPA4ZLAa9vCxcGZHjYYZ1gidC/ECRcOjv3dyMZCn3hsyLF
	MmzzjZbxWTCG2A59S0zHs4EebOuhaIZPLI1AQ6G41S0iyHPBR1gERRhgNBepmaheDjJ54CjnfqN
	9m+qtMbCwOKmHG7C2paDZSyiZbQFM8C0Kcz0lqlEVYxaueEYdfoO8a9S4U0ZcQ6wZa4suprHTX/
	ghsQtUhVXWqMqeK8SM8rUDFmxgUoQ+s2gqXprhh3hWSLC8VEuCxZ9bmTHDbXy5mmOGJmKx2yTPi
	79go3sFHUP7p093IOgbuoDoK1N10fXYRLgL7J/2cOwl1v3e7qeetFnSqkvNMdLiGrCKCgmrsbX7
	ZHUzAkpWV2O36FzH5f95floDFRKnFhmOQBZtNkW38vo=
X-Received: by 2002:a17:902:f609:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f49f38930fmr5100895ad.2.1797047637139;
        Fri, 11 Dec 2026 19:53:57 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:56 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] media: exynos-gsc: reject the read-only selection targets
Date: Sat, 12 Dec 2026 12:53:22 +0900
Message-ID: <20261212035339.4046385-4-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212035339.4046385-1-nirvanahyj@gmail.com>
References: <20261212035339.4046385-1-nirvanahyj@gmail.com>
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

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

gsc_m2m_s_selection() accepts the CROP_DEFAULT, CROP_BOUNDS,
COMPOSE_DEFAULT and COMPOSE_BOUNDS targets and stores the rectangle in
the frame crop like CROP and COMPOSE. These targets are read-only, and
with G_SELECTION working, v4l2-compliance reports it in testBasicCrop()
and testBasicCompose().

Accept only V4L2_SEL_TGT_CROP and V4L2_SEL_TGT_COMPOSE.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index d873ea53baf5..9ee5500c7f58 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -499,13 +499,10 @@ static int gsc_m2m_s_selection(struct file *file, void *fh,
 
 	s->r = sel.r;
 
+	/* the DEFAULT and BOUNDS targets are read-only */
 	switch (s->target) {
-	case V4L2_SEL_TGT_COMPOSE_BOUNDS:
-	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
 	case V4L2_SEL_TGT_COMPOSE:
-	case V4L2_SEL_TGT_CROP_BOUNDS:
 	case V4L2_SEL_TGT_CROP:
-	case V4L2_SEL_TGT_CROP_DEFAULT:
 		break;
 
 	default:
-- 
2.47.3

