Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728413;
	b=GOFupee0B87U2Wc66zGP7HZzSy1J9Gv3YSyEy9ewb9yNRsV0ID8UBTyY9XZk0wOOulQ/
	 GzpsSkBAqiTdoEctwKTSjtXkUkEMBTdhI5lMXkms9AxrjMzlCl1qcVLWSKowj+/L8CLV7
	 xF/1mfKM0mDY1WRzNNnIAMZzB2hxuwHfkjWFWdXMt/GIDyDX5kxOPsNuhmfYDrPGOH/vJ
	 fCdL+YPOAPw0b47bTzAZwjycEBQU4q4klWpjv/OAQdswTWwNnMb1PH+re9dtgHpBdQ2Aj
	 o4OOFKXmyvaFZX9hTsr6NBlfLgdm2DNMskCItqNkTN3y+2yEEfYdJcWZStGicuNioQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0QXthks1LpY/TA24RvlG/0SYbWV56KjNhmKxWWMJdrM=;
	b=MQQtSkPELl/31NujzZ1rh2qId55nyGg+v2k1Qa3TzIUjzUJdKnPwqKNv5Y0JjAfwX7Pc
	 8Va2B3Qz0+NbP7uF7NIo8m/BNmqVy9LWJSIDziw5jOXugLalSj2A0HEjlL9q8wUP4W2K5
	 i633Pj1yALlfZ4DvA5Gzyp/as1nNeDZMLbL31GbSzBbJjOGtTfTl+FtXxhYUCnBkAg2jU
	 gDerf0EsHWYneEdluAxqoCXy9SZF17e8Rub8x3bP2hHycUBPXgF/OkJBbaj/NPhCt1mlC
	 jD/3x1CbT4aS/fFPpgdhcaVqjWFfTg0GVofqb541zhQifFs+L1mKuJMrSdO6S97HyKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNX1nPfk;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7681B606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7681B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNX1nPfk
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1948069b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728412; x=1797333212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0QXthks1LpY/TA24RvlG/0SYbWV56KjNhmKxWWMJdrM=;
        b=oNX1nPfkJi5IQszxxNPm7nsK3BiXCrYfwNkSi/h5cTnA6Ya9CzPzQmW3uNZUYlpUsO
         KaBwber3oBDfWZ2TGWqyerdfwMuZRHXTqlYsqEHopsTYhX/uASu9YZF3SJu9cSP+OqpI
         mH7/ZQ4M1CfT6tlwsgHWNXBG31nGHPOA6rhMdIECuIpK6fXVjCQCme2Kv+rW5RXKKBOR
         xQCLfE2dZ+/fLAhze1663f//QwkfKVfIGMOtCEvYsNihxRq/+hhF3cBAEfrVX77ul6s+
         aewIAP7rSGqiYy1fl6tJ4QBrfpnNPjb+wHX9AWPTP35AHv3br71Qw1Arq/D53uR5hF+v
         68bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728412; x=1797333212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0QXthks1LpY/TA24RvlG/0SYbWV56KjNhmKxWWMJdrM=;
        b=1WuBeAsw+32ySEDA/O7tEuF8SPnB8N40b2JdN3BMQoORoJeo3e2deq3FIXhKIFLL6l
         1yNsIZWqTx9DPASPB38w1JCo5lURK+yIVVgpNnRPhDgPnkLcyys7M9Bn110b0veP312q
         huGvzlssLgH+2CackSCHr4nW9v65RyqBMG6oP6V48v5e80z08B+CkRgmshFBCHWLqIpE
         62OhLm9e/WHbTuoE1gHwYRaYg9X9wm34KFNzIph4Q+RR1M7VX9je07oL8ZUrDtnhi98+
         1nEnuU5rAHleGHObYd/Qnk47p05I3V4X9YoVYqnVCAcoydJuk5lYzeXHjYppAmfVfSDK
         AoHw==
X-Forwarded-Encrypted: i=1; AL+hErEqaNh8ER7q5NmyDHZazeyAuMfd5vMa3kZRXsVZUhh1vikFQJnfU11Zd8PNHkEoIDYleCr+dcphBpNP+Fw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8p80OnygIxyeUynI3IbClCYRQPgwHRKJee1mObNInoaO5r7txG
	JvQeGFHLo/94X4IINokj77a/OYtK5cc0DfGdLEchXmAKsEGJXwiPK7Vj
X-Gm-Gg: AZFdTZdLItGpieecAa1ReisPWtJC9FHZs615kI9msxsbVIcw/hqwB6TaGzDgHEBOCmM
	2tA2IuVlMeOtL+IG6Yyl7p3LnyDaF64weP6HKSbDlSgtCS1S5niiQL50h/4JM9gf0SZLFDvq+bH
	UjVIQH7M0PQQLBaHyh5MnWmKEiOYePjZVm9V21hYUdS66Mn85guHmJms/ERBsrpv7xqxotP78nl
	R6aL57r1nLuswxQpKiE6XGjwz2LcnY/8v4rBNPJX8a4ZaehkC6YM2kduYLe/ADOc6dkIyE659l6
	l536GJUS7T27caN/llroq0MDwZ4i22fZcFIkgbkfToeu5+mFQ0y45HR+f+u478+3dLDdO6uVa5s
	Fk2UHyMqiUFtqvqmT+3Vet8UPsnrYVkegGRymQSKvqyz6cG2hsZwJOKWTVTt7A3CsC97DHRvDq3
	llNGlr5b2evWrLB7VeeOQ5uXCwPpqMGJIuAlpVhgZwF1R+OcAS3D0s9HZGLMUK6cjz2ZfOIWcOB
	kZ+BS8tAZfqym8IufQ9vC+Aa4ZWHKoX1c2bXBLGlQcLPj0xLUQc9Ch+FQ9pv8fNhEutSmG6y9fy
	YDFGWGvNM+h7uV9lx2Dvg28wRBgsjSKeboWLPo1yinZj04si4Ymldr7Xoc/zPTzSzzvXvlg+VRu
	0ZmA+50AA0n5HnqMUlF0pD1kiCprB3VHAkK25PG/tq9itzwh8EyLLV265a8oc7NbGKdQ=
X-Received: by 2002:a05:6a00:950e:b0:88d:20ff:15db with SMTP id d2e1a72fcca58-8de2e7c484fmr12451565b3a.54.1796728411145;
        Tue, 08 Dec 2026 03:13:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm7614011b3a.9.2026.12.08.03.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:13:30 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com,
	Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/4] ASoC: codecs: Use devm_pm_runtime_enable() for I2C codecs
Date: Tue,  8 Dec 2026 18:13:11 +0700
Message-ID: <20261208111315.58981-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi all,

Use devm_pm_runtime_enable() in I2C codec drivers to
automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.

Link v1:
https://lore.kernel.org/all/20261207113926.491450-1-phucduc.bui@gmail.com/

Changes since v1:
 - Added Charles Keepax's Reviewed-by tag.
 - Updated the da7213_power_off() handling based on Sashiko's review.
 - Dropped the wm8962 patch from this series, as its refactoring may 
   require more review iterations.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (4):
  ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
  ASoC: codecs: cx2072x: Use devm_pm_runtime_enable()
  ASoC: codecs: da7213: Use devm_pm_runtime_enable()
  ASoC: codecs: rt5670: Use devm_pm_runtime_enable()

 sound/soc/codecs/cx2072x.c | 22 +++++++---------------
 sound/soc/codecs/da7213.c  | 32 +++++++++++++-------------------
 sound/soc/codecs/rt5670.c  | 23 +++++------------------
 sound/soc/codecs/wm8994.c  | 18 +++++-------------
 4 files changed, 30 insertions(+), 65 deletions(-)

-- 
2.43.0

