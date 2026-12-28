Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453509;
	b=FRd7yOZdb/r9VB/rvNTHwi1GO3ACTRXesfi4eOY7zUu9C4OXymZfD5LfygXJW/EI22tW
	 VcqtU29+TzJK61re5gsnIiQoDHVr6OICKtQbFAbmWiTpTvkzY1PFKsW/at5f4q47EkWRe
	 d6dfEj3MFroFAGMDF2lXjSl8OzrNJEZXvStC4MA0PGrKA9I6DZByveD9Oj4+Hehs+8R8S
	 x4nUGuf5oRlcnfeVUUDn+0quvn6KbeE4pejLM2QAaTmpUqP/F+WMwzsSSKCuysbhvhHtr
	 5vS30jlftDkBxf/4tyEJoqbXJdB3jcTAreMMrPp9O8wVkH5Ga3JfTGqFB3QCxuLMuEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sG0syDgmPGBh6uynYD96xKgZD5v4x5DAvBXTqH11H50=;
	b=pzf+aRK/PYOh40aaxpkEVATo8VlXVZCIHO3JQ9wmScAmmrf+o5MA3F5Q4F373dZn4ecK
	 nIS/kuP33UnQEAAJwpWBmeLbNp8QEFH2B6gGDvlPgm2NrmSp2h10W0Q6DsfA2CipZLGXP
	 WS9L/H/GI2eRvT3iyXR2qtCy/hA/HPyaexzUyjEKU1EcQNE0fnwZ7sQps+rgqC+p+TqVS
	 S/rsV/NOw6bOgf6TtbIU+t7ViPQr0Jx7uO/DhmllI8L86ppG9Q4AjY86Ycj+BLaejzG7h
	 ryyaHvsLxEAliiP+ZQRSbmVAabUwzEsSyxGeaWCN9gBV4E1zkPEo5xyV3ijTkwwFzqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r13w2g55;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCDA606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDCDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r13w2g55
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bf2c07f124so8934725e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453507; x=1799058307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sG0syDgmPGBh6uynYD96xKgZD5v4x5DAvBXTqH11H50=;
        b=r13w2g55ONSbT4SZSbdka4DiSA1xdJ+UGngVKjf49LS0m7S6VDo4BFMU//uloSCbNr
         JRBTT5LinSKOYpswqcc7u+HrHYvDGss0GLXifHcDJruVmxPO/LG5glwLJyAHe+4hv91i
         ii95mdxX7UzjDHr5QD9tSlcHeh6TjU4r+cH2AvYY3JWn7yfMJKm+SpUgdvRUvzQNMmvY
         kx85T+Gt/W1PfOaxvMYCVaquKBx0QUY3m9PWN2iiasORF3Zkg8fMQx4gxgiHLIPxLjiH
         PtMtRfaJAnoqGLCWsqkEVUvdw8m+mdG6/QOupw0/JUsHIpQQ5pByhIOjnujZUHcCY9rM
         a/jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453507; x=1799058307;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sG0syDgmPGBh6uynYD96xKgZD5v4x5DAvBXTqH11H50=;
        b=YdOVYq21yrqa9YBzHUeZkC45d/jRVCCysy3gf1OcYNcJaH9FCPZRDcSrHLDQK8wT29
         YqpC9dHQyBDzxCxcCqf2svhQMFRPD15bx3nWOb0tolO7/9fB2+mB3BVyetIpDAQi3QpQ
         mOpzfd2S8FtQaPIqWiJgEgKpd4iuKFQTAHPNpIf+81/ckWV0Z7bVtv2TFawZ3QSDQj4F
         7nnT/wdXV8AzT7SVclBZe9Dad/s1abETlPYEFN0uWh9y4bdS6A47PQntX4xYOGTxRYEY
         f4dD/20WLIHEbXEtyA2j7EgkVpwEKndgQiLfWY4AmDKzcW+HQxFNYWGkrxZWzkF9dtU2
         4urg==
X-Forwarded-Encrypted: i=1; AL+hErF21lniz55GAm1zd9bcAbNMz5wg2j0ljPbi4hUdXGR/6OkKeAbzzXXXtm+CQfE6qpf5gkgN9T34ooUKJ0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqk2KFZo/0gb9pfPOuwK/+Btz6tMu8dthpIt5Io9B5SShqznxc
	P7S03S4FaLvRAKkm06v/5as0xAPj0+1pbkE1FL5w80u4v5XvfNCmhNyCWNV6oBzY1HSEJA==
X-Gm-Gg: AZFdTZdKbe4SDOZuf21kJ4RH2bUDmjZWQzaudSIH4qZSeps3rtHqJoAnSRB/Ln2CTCT
	oShPa12yMPWL9bHYoPoSLSOz2aLF21gF16Z3g2gYqMUKfmf4HRJ/mKy6x8MO+BcI+9bQo02MmhK
	8qAp96WKDe1ET0I8QKQQC8lPrbJ/XJhcV1xdEf3S8mQHS3yTwqLqC3UfYze2kSmHV0B7KARzCWa
	AyDzu+Et7+CjwwyWUSUKM/UuhX3By8CNXVAOBVm8dcnJxExbP6PJJXeGNQNa6RJC/eUsT5pfmpX
	bloe8uxkX3lfyJe2UFSeOenycl8rBfn8OS8uDQcrkJqKaIJr4343EqGuo1W6Q/DkeEfWYv6lcZC
	i+ZXOBaVR1fyBaJ9NfUaGfVXEzgWcWqEF6P+PRPutTHYNPBZjVWV+h3COphZEIAFbAJu7t1JBt9
	AZcj05zGcupxL6FA7SAbRG+z0nsyWKBnSpd2OVIu5QppqbPhz48++MjRLCuT/AcLITOWL0V9jd/
	VGgf0r4jGEMughZ8TBNr23yfXRhlbVYJv+udFGqW47MUvWWCSC2BlVtS1OxNozA/904C6y60jME
	5By4ChHluv9t0bwSLQgH9ikdXq6Axm30hrZrUTGxuJVsn6fhYpso446r8Aq4mZSdZgtijSU1WP5
	u0jNh6KGy4wiofrLxUbnvQiJa48mdPn6V
X-Received: by 2002:a05:600c:e41a:b0:4bd:46dd:e650 with SMTP id 5b1f17b1804b1-4bdcf85bdcdmr247989535e9.1.1798453507219;
        Mon, 28 Dec 2026 02:25:07 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm541115185e9.1.2026.12.28.02.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:25:06 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v3 0/3] ASoC: codecs: ES8389: fix unload, rebind and resume
Date: Mon, 28 Dec 2026 12:25:00 +0200
Message-ID: <20261228102503.3804047-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Three fixes for bugs seen on an Orange Pi 4 Pro (Allwinner A733):

  1. The codec stops answering at its I2C address after the sound card is
     removed, until power is cut.
  2. The core supplies are left enabled after each removal.
  3. Resume from suspend fails with -ENXIO.

The board needs A733 support that is not upstream yet, so they were tested
on a 7.4 kernel with that support added. That kernel also had a separate
fix for unbalanced MCLK disables in this driver, which is not part of this
series. On the sound tree's for-next they are build tested only, each patch
with W=1.

Changes in v3:
  - 1/3: write 0x10 to ES8389_PULL_DOWN instead of dropping the write, as
    advised by Zhang Yi.
  - 3/3: set use_single_read too (sashiko-bot).

Changes in v2, from the reviews by Mark Brown and sashiko-bot:
  - 2/3: drop the register cache when the supplies go off, so that the
    next probe writes every value to the chip again. Without that,
    removing and adding only the sound card left the cache claiming values
    that the chip had lost, and writing them again was skipped. This was
    reproduced on the board and is gone with the change.
  - 2/3: add a mutex so that shutdown and removal cannot both power down.
  - All: remove the Co-Authored-By trailers.

v2: https://lore.kernel.org/r/20261227223450.3282818-1-alex092lap@gmail.com
v1: https://lore.kernel.org/r/20261227152631.2812750-1-alex092lap@gmail.com

An AI coding assistant (Claude) was asked to bring up and test sound on
the board. It found these bugs while doing that, wrote the fixes and the
changelogs, and ran the tests on the board.

Alexander Grec (3):
  ASoC: codecs: ES8389: keep the I2C address on power-down
  ASoC: codecs: ES8389: release the supplies on removal
  ASoC: codecs: ES8389: write one register at a time

 sound/soc/codecs/es8389.c | 50 ++++++++++++++++++++++++---------------
 1 file changed, 31 insertions(+), 19 deletions(-)


base-commit: eaaf7f79bea5c7341e435014631eea2bdba91ee1
-- 
2.56.1

