Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453513;
	b=C2ZpZqXouURoFrNcTf920YjM3LtD60Uah/KET1F2wQkomJsnXcG3OSPZ8Atv8gi6hgog
	 vbGLgMW2K6ARTZ57jBgi1QW/4nVFVf9CQHCBlsGPypXh4jXpkQkIUgNpUVNAnj4lPtTbg
	 Ut9HQYrLdAFrl1wNhQCGOG5cp6SF0LiqqwUawiblwrPyWvFAUElbWPgUbpnghSc7PDLAz
	 57JYKKtFsMnw7wmx2oCriNovoELW6G9++COzFR+MC2va+3vJPFOquI8eml5nLczSR7735
	 wiYmNcZv0zOiWSKuFv+DHiUmHqSuM3KK0uUiM1uXKxhP6BANF/gfh3LqFMlXIdFkYHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O8mVGG/2AGk9b8jfxJxnmOWTv5e7vif3PSQQAE5jzd0=;
	b=FSs2rv3mmNVtOo3HwKWruPu+78oZ+m7nnUmcCEStur4Xto0n3F3nOmoo8RQ+jq9KQdtt
	 Ad7aKfhpOYV+tNvKQNwLz5knQvcUqvP37gCqwuMvKMcPLdEwHeCzcsakzdFrh/QmDl8on
	 WTDxlgjtiQKSbrHhn47VvMjXaEI8JxsPRThHnOFylpvkzU6JEIWrCSruDIoOVv5LKRPqX
	 fadU1xoyq9s2avs0hd+P52TK+hiMAZ2BssEWg9TLjxOrP6mSsrOWgG+hlBtg+bx9apQ6P
	 HeDdX8ajicp50x7n/tszJJEWrYIVOKM2xOuFrmZbgKiwLl6WkrqcgcqsBHF/ZBA9Gcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y29PqvbP;
	arc=none smtp.remote-ip=74.125.225.134
Received: from mail-wm2-f6.google.com (mail-wm2-f6.google.com [74.125.225.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21C3606A6AF
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21C3606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y29PqvbP
Received: by mail-wm2-f6.google.com with SMTP id 5b1f17b1804b1-4bd8a3db5c2so19101985e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453511; x=1799058311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8mVGG/2AGk9b8jfxJxnmOWTv5e7vif3PSQQAE5jzd0=;
        b=y29PqvbPQ9epxE64a0tCwZc3SnjEMMnxWbhoIVVq09qB1pdKLYNBqD2N7Nca3Bcbdr
         wpTbF++sniQWuneHit0QkrZIT5EBKUg9ZtojQOi8s4su4rvyy8eLSMrmFRVXlutSzonS
         Jc7OMrHnLM96Gsol5SPft8iw5hSWv2IdlEHSiRFZBoyxpvmIiKvW3/69p3ZJVdSQ10qp
         qFLxu0jEGaVypBmb7eByiGdlkG7j8elOfmhptke4f6I6FWzEHxSHTWQDpsiEA75Zo0rc
         GR/4SsjHcRPoXfW1jxrIuc4qk9GBpZ4h+72jbCkuaKtaRYiXj6E0Yu5yJocdiU3LhMaa
         AMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453511; x=1799058311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O8mVGG/2AGk9b8jfxJxnmOWTv5e7vif3PSQQAE5jzd0=;
        b=hkrewBBk4rJKPrZ434AP3xHeEnbz+SNdM6z4BAWqsZnd9K8UZI6ZY6sDUdgph7iuJw
         E+THBJkuNnWxxz7ywMDW4abCV1EVuzo7TFW20Jpx6Jf6YpYDIlUEfpZPX5z9HYv41Shh
         IE66M7Q1hH3nU1Asqrf4JToyeT7X1SU4hKMymWJT0UlTii/tNA83dHNvN4E6ltLA7zSK
         gs/wS+urvq82eyoLckKhdmY52+Gc1pi1YCUIsiXzH0DOTvsUxk0Xg8u1jd2UBi4rX9a6
         P3tjahFgMEnBd9Ms5j0lWwAZHmPV/rdBFTpB4KpwLL+PuICfCQg0Fk/6Feux4VtyKDj1
         O5yw==
X-Forwarded-Encrypted: i=1; AL+hErHppivy5xRgB2B1xbczieGgeWnoaVWb0U8CcGVtaPN4O6hmHkCrWovZbFTA490gHm2RIhouCbl0EU/tDgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEczyjHnwT0uG9VjNCH6nr0gmJbuuXv0nntHYgGh3QA+6eQjCt
	pJzgnBWCKmRQGqWhATf/8//F2lF1CH0dA6wkjP19wA76i93z4XU5EJtq
X-Gm-Gg: AZFdTZfTR6isLPuP52dt3vnNY16VNOsF4xst9M7ojIliBwypg4HfjLWXzMwKfaBGcCB
	E26PsOyeb7LvVXYvS0OHWW51/b+g6d7QTVBQaK1NhvNYGEgymX25mCnXhJMr06G7f0qaCDzBDns
	PSsixOo3V34bnD6zhjMpU3aS/I+aU0IMDZD1+Ic497Rj3aqrUoBvTer6M18YIJcQq06jhe/m2ZZ
	KRYlrFp/HXkK40T6zXF2Ru13VjpnvM8OxkxIz0Fu2nwAkdkR9M/g41bllqnggmlFMjlS5OgPWbO
	QHN0MUE7bUHQKpO/DlM1WI9BK5s4K3vQemfRlMwd+Z0BASWhHF9SFQJrdphgH/V5VZxFCBWnIj2
	OxvIYO4t+KspcBMYfUhvc8Ku5GrLN4xTwEOWTfedESIqO0AoCNJ6Cx18I9Vn5SiuVS6nYpcmPI7
	BVe9Aa+IMootd/ivP74ulBJ2/F3Bni8/i67A6dDXxclZgWsBcQQF+4mGW8ppNkSSO65Eo7/rmJQ
	vspMqSuZwyH8YvDqH7afa1k8LfkfS5b5TWAouMK7HgdzHRlVtgYDfknGA6Z0lzNF/RjDgtt0gew
	RbiR/A5a5NPDrAT7tQ3J3uM4xWQGaOmdyk2xFf1Grv1xI4Ikcssam80oFWLL/aXWOhYV96gpG1A
	2CGNGHlVQhDmHVbBGxGMA00lHTmaK3kWJ
X-Received: by 2002:a05:600c:8b71:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdcf8dca05mr299007205e9.31.1798453510987;
        Mon, 28 Dec 2026 02:25:10 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm541115185e9.1.2026.12.28.02.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:25:10 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v3 3/3] ASoC: codecs: ES8389: write one register at a time
Date: Mon, 28 Dec 2026 12:25:03 +0200
Message-ID: <20261228102503.3804047-4-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228102503.3804047-1-alex092lap@gmail.com>
References: <20261228102503.3804047-1-alex092lap@gmail.com>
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

The maple tree register cache combines adjacent registers into one bulk
write when it is synced. The ES8389 does not acknowledge a second data
byte, so the sync on resume stops at the first such group and the
component fails to resume:

  es8389 3-0010: ASoC error (-6): at snd_soc_component_resume()

An I2C trace shows the volume registers 0x26 to 0x29 sent in one message,
which ends with -ENXIO, while all the single writes before it succeed.

Tell regmap to split bulk writes, and bulk reads too, as the other Everest
codec drivers do. The driver has no bulk reads today.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, with suspend-to-idle: resume no longer reports an error.

Fixes: 0319c26889f7 ("ASoC: codecs: add support for ES8389")
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 13c749c6ab10..afcb274d329f 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -1145,6 +1145,10 @@ static const struct regmap_config es8389_regmap = {
 	.reg_bits = 8,
 	.val_bits = 8,
 
+	/* No address auto-increment: a second data byte is not acknowledged. */
+	.use_single_read = true,
+	.use_single_write = true,
+
 	.max_register = ES8389_MAX_REGISTER,
 
 	.volatile_reg = es8389_volatile_register,
-- 
2.56.1

