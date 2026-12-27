Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410925;
	b=HWx64pv7uqzynYdS+n9JhgqF8haY7ca65m3+ui9SzQoizVR4AgSymKKtT7pmgB25iCtZ
	 jNYi4lErkyeOY7VTx7PUUhUE6skQEd1eUxOb+C0uj7ohns3FslMHAERoNZjckTAU2dQj1
	 c6VfnzR6ssQmZ3Z9ZaaUZ3uaM5i5J74isTccJeytHNvUVwdk4JW6Rvmlwv33UIcmyuWX6
	 pzaJFMCbzncAeY41ZwnGGH7M59MY6HCyCqt3Z9f+6cXLqVONZFIiAdxYG4o7+LDKKOJUV
	 voBg+NRLt+EKkeGq3MoQbYqlEbEvKUlVtqLJkMSZKTntHZuFqr88LtinRSyicL+jaMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=15q3xHRlsANUGJGn0KoA27+UMmQxNV2h4tvXuOA/WiE=;
	b=rgyGrcKJsKsQAm4MDdgl8E9pttyVQNfTY+I1CuoeFKSQHFna65kRmZTmkXhvtDw1rZ3P
	 /gTMH1VpYGFW3sLbfGKBC7T8B3VSWArhNxTvbEWQZzGLzL40s4/Kq6iz5MRNw+uksLPdk
	 5/cowpVIgBG99jAnP3v6TaVHh8xekqrGztOCQCJVn/oKpnx8Pv+JWJE2SqDFysM7bvBtR
	 rjd5hiCyeV2hdYQcZtDRfcprdo5GR1BrqAkA15IcIQGFeoEELi7DplrwnhAnvSvjfiMPh
	 1DExO91FoHkuX19AVoEXDrOXsY1tc+Gvki+YLGxd+kQZSTAVlnRYvZeA1wtzmozfmYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vgg510Ae;
	arc=none smtp.remote-ip=74.125.225.133
Received: from mail-wm2-f5.google.com (mail-wm2-f5.google.com [74.125.225.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44FE606A684
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D44FE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vgg510Ae
Received: by mail-wm2-f5.google.com with SMTP id 5b1f17b1804b1-4bc1e2f10b9so15806495e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798410923; x=1799015723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=15q3xHRlsANUGJGn0KoA27+UMmQxNV2h4tvXuOA/WiE=;
        b=vgg510Aed60tGRgaM4+yxb06Ynpcb3SQNaHd4DJZ4qmmZkf81fOrj1IbcIOVg+xsHt
         fT78/KCavqxP3x7kCsDUElsCcQdkZzITEIXOG6SaiK4RJ2siZAy2n+jCqbsbtljB7Mo+
         02ja7ha6S6tkW/HrB7khJ15oah6cEr1AiL/JR4RBkxAXNNAcDJ8Z3kR6eLm4wuh8eO/A
         AXtK+J85oPgXoP6McexFefp3s09ceDc7couAEPiSn859TLl/dryVcYILKVONBL7edyaA
         Xz4iKSM0kiBTTVF3TehSxObEj1OnGF250DPvk505EP/yM07fmsVeXUYlMVAMCLgfHoY7
         En/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798410923; x=1799015723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=15q3xHRlsANUGJGn0KoA27+UMmQxNV2h4tvXuOA/WiE=;
        b=2srRuuZz0ImbSpj2SJcR7ZyNzZlN/IxPT+nDfo8qVaaAP0KqzYLUGlZipuz0GDO8WJ
         lE5VS2MgBvfY813NjzByHRC2UPQI5aXinPjGTjnH8spIx5TPOoTV2CrplC5VLB1Vd3TW
         GmSTnQOiZ2LSCFmw7TpKjDv1mKfBqAaocfIVY5PIKzke3HbrhVLPY0muxnqUcyf+mC4v
         cAhziA0olzlPNYq/Uq7Pv9krfz6/2cK88y9YG7K/Gumz0/6+kKnvzDwNLBeAakwMH+CL
         aJxqaMP/1yLVdz+N7GSuv3kmlqFZ2fVERuuDatjFibdRJB1ACZSjZlQwYdgYkhBVh0o2
         yV1w==
X-Forwarded-Encrypted: i=1; AL+hErGt+bvyxi75EryP6px9w+aKiudThuD65MUVrwmZrFFaIOEAAAsWpeeM5B1CP64UxN0rZqy8PMZmyjIaLxw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm+C9BXjz6S+35RxFUEpa/MhJTMeADjmedbCm6ce7QWiYpQkxs
	4pAc8ls6O49VJfqsi0IWizWP1RS7GOIpMuiQy3/gl1LGzZ4jwhLNxplu
X-Gm-Gg: AZFdTZcv2PpAqbTVf45yIt863ZxRAZbPWHG/eBxUi1nyuEHz/NmdNJUjex++X+oDSjq
	q1AXKdnL5QqZqNIyA7ifLrlYLU78RKvLTGmFBURYRDojRNXulnnE1pUcRMwPA0vj2AFDkhPom9L
	83u4dzKwHK6MIsZAnIEkrOQ8UD9bLl1Ak0kGiytJT9P66/OQI4OZ+x9gF94pRPjdWslEYjB7ggp
	Re7oC6dGFS2C02H0jazDOsqpgS4pSodNmsO0j5RHyRw3JlGnrXDk3REDm0MSElUJJr7SOZW0nYk
	kitP4sFTPc4P8MTg9nBq1Kth2AVcvIRCI9f1g4lYY+7+nB2aEGJ/U5Y4n1SbQ2z/4pgXiBKeF/L
	sPiLV95A9gwJIhDayhQT/X1Fm4v3GG8UI8HocA1/uTRkZSy9vjRdbZsd+E9UuXUWRuTHkgqmCDu
	ed5rLmo4RmIqEAxVTWCJyYHH5d49oVt+wp4h65IB7eivBqAL2qmJgFHQJkiKj68PkyDuPeQP7Zq
	l/xj5Gbfim0j1of+5iDOwbwoWdBUNeycxSUuq+j9TRp7mrthS9KT7iF2dGcjTjaeENpmTCvGz/1
	ziPXpeYp0kPxAyQJsIyfL09zGnbRjQIWscUtSAeEg26KQFN7u0BKKVS7pCuF1iLPsawuUsMJN+T
	5TDNq4mBWkoURl2SYoOuDGq9qG9hAmodf
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr251164445e9.30.1798410923185;
        Sun, 27 Dec 2026 14:35:23 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm561511795e9.11.2026.12.27.14.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:35:22 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v2 3/3] ASoC: codecs: ES8389: write one register at a time
Date: Mon, 28 Dec 2026 00:34:50 +0200
Message-ID: <20261227223450.3282818-4-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227223450.3282818-1-alex092lap@gmail.com>
References: <20261227223450.3282818-1-alex092lap@gmail.com>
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

Tell regmap to split bulk writes.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, with suspend-to-idle: resume no longer reports an error.

Fixes: 0319c26889f7 ("ASoC: codecs: add support for ES8389")
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 8e1b5f4cfb1b..84b7a4846a24 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -1144,6 +1144,9 @@ static const struct regmap_config es8389_regmap = {
 	.reg_bits = 8,
 	.val_bits = 8,
 
+	/* No address auto-increment: a second data byte is not acknowledged. */
+	.use_single_write = true,
+
 	.max_register = ES8389_MAX_REGISTER,
 
 	.volatile_reg = es8389_volatile_register,
-- 
2.56.1

