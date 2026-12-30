Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593001;
	b=4KqEBvuHs6P4i6lbRpbW9yyKcMoaQtIgV5+SirH8aKXeDye9b7MTQ7E5gDgkoEJNP5fY
	 dIuQB+hZfHFVVQ+jDs8d5hewKq86kUlYqLjPTtF/AYlfmqdd81ORJr9zNDqYLMYFjV3nd
	 EALaQaU8oln1eJUyDurgbF+dAeIg2B7de0sK2Pw5ZDIQEDGiS+eVwTU2l7+lLCp+KPIuC
	 yyB3mm86AIJFuQSEupMc7FwMngmsC6WJj5YcNhChmSSr99V3GlCDR4esWretRE5cNWCUo
	 BxL0m9gGkJCTz/hxTVUhlMGFvLoDrvADwMo964i7Gz0FY9RXzOUpbXReuHZXXPDRjGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593001;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=YZdDjMTdm6t94UT5NnFGj5TvReqJc4y0C3RXXBf7UEk=;
	b=iNrxjRkWrE3oLkjwfzt5wVitiAYLjUS+o0KX5gqt9HxlC57N6EqT7U1zQaiWYXiYndD7
	 RC3JaKBexzTjZKwVncRULl4fmZp384pRPcv0YZCuH4K1SKbKoeyIMTWuNvaI8wGU0i04G
	 HbbCcBh4/BkmQ8JkArbN5sukomX0dEAQ793NDlxHSuRWU4nk9ovHJa+Ov0lXv1qTQbmhl
	 70ykNRrWV/4xsHbySOMNrfLQuKJRHbh/p4v4+nKk6PtElRRWyxvwKM6zoEMZPC51DzmJs
	 /0Ks1Eu6p77eUEOM+Ox3AfFvZSp8bQQObiN310xU4rqAVdyS5VTDopeNAaywShrIchg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=ZECoAI4w;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECD0606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=ZECoAI4w
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1CE75179D4D;
	Wed, 30 Dec 2026 02:09:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798592998; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=YZdDjMTdm6t94UT5NnFGj5TvReqJc4y0C3RXXBf7UEk=;
	b=ZECoAI4w87/nH5xeumkiFQKUJjtFHFzkZA3bWwmCj9frvvS2amt/kPsC991Ub48/HvSDDT
	GuOFIlTC3uAycKju6iIBDpF3eGqEnvrXlcdApAMSiMFIffHGslJdhTKiYqoUHQwd8+Nd79
	uQ3ajPZZkhOXAH7vPrSrjgq0xJ8Ozr4Aofw1MOU3nlo9bhEhJkvTUFhpjyLwsDzixhFfPK
	dyPMilN461eqP0XRa80iqwNRLTmzZ7XrymWdmidDAYBp1ROmWkmReld4fgj7hVtN8oVq37
	CNwMum5Qinsar32uZHJSdaayyw4ZEGcsBnE/Z2z/X2zRM7t+9O1pXYi9Y51B4A==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Victor Krawiec <victor.krawiec@arturia.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] regulator: fan53555: Clear the PWM mode bit in the right register
Date: Wed, 30 Dec 2026 02:09:55 +0100
Message-ID: <20261230010955.2073064-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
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
X-Last-TLS-Session-Version: TLSv1.3

fan53555_set_mode() sets the mode bit in mode_reg, but clears it in
vol_reg. On chips where these are two registers, the regulator never
leaves forced PWM mode, and a bit of the voltage register is cleared
instead. On a TCS4525 running from VSEL0, that is the enable bit.

Clear the bit in mode_reg too.

Fixes: f2a9eb975ab2 ("regulator: fan53555: Add support for FAN53526")
Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
---
Only compile tested, I don't have a board with one of these chips. No
device tree in the kernel uses this mode on them so far. The review bot
had also mentioned the bug in the SYR82X mode thread in July:
https://lore.kernel.org/r/20260723094001.120264-1-victor.krawiec@arturia.com

Claude Opus 5.6, an AI coding assistant, found this while reading the
driver and wrote the patch and its description.

 drivers/regulator/fan53555.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/regulator/fan53555.c b/drivers/regulator/fan53555.c
index 374cd1caa..2530877f9 100644
--- a/drivers/regulator/fan53555.c
+++ b/drivers/regulator/fan53555.c
@@ -201,7 +201,7 @@ static int fan53555_set_mode(struct regulator_dev *rdev, unsigned int mode)
 				   di->mode_mask, di->mode_mask);
 		break;
 	case REGULATOR_MODE_NORMAL:
-		regmap_update_bits(rdev->regmap, di->vol_reg, di->mode_mask, 0);
+		regmap_update_bits(rdev->regmap, di->mode_reg, di->mode_mask, 0);
 		break;
 	default:
 		return -EINVAL;

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0

