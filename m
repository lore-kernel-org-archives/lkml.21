Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823401;
	b=GJLqWGkbyKWnqEAqxtBpvukHlf2c3NUSHeGSXLoUXALddbWm+4AmOK/8qF4qQ7xAJfr8
	 d12lkN57Btf8jn3fFBj8x0UzgyE0D9Oc4FFAPNGZa7sebUQdTyzUy3nSGXdiiMq9x/Gvs
	 3FabsogDfYRL0cjwYqFnb/4PCmuUHzopPN0+zxXsUaJxsz4CF/9rdQuf1hcXD46CDtbwu
	 oJNnVkXRQN6yChLrVF4t76I+qxl8PPmixzzh3vk5iCmMfR4yu2NMrbSrSHKOoQL7EXfUs
	 5b7hhiEu8BzswjTVKfrsXoN3SSUFRGFsM7+pi7thNOmbrrqayFLgyLmLmAhOBBl1i6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4PbSQnEYMp/Bnv0gETGlzZd4r2+HEQ022p6H3k8PKx0=;
	b=qghiSs3jQeuv6wyZo2oTtt0VMB44K5345tnzo3tuEFOVp5Cgdkt8QRGFWKrkjeSXgWfW
	 Jqxtl9QBAkaNgOHTbQu/km210Ubb4DO+BQ7gzLWfYJGPxwi8sSafbyXxTuETYVxelAcua
	 yaRovS3WYva8J/gmt14O0NCGAHwry2s5bBwFskfVkFnPJ2lkZyx+HUPyWj+6kVHV7xvrZ
	 a49jcY5tudrfufQ4zMb3djHwzYMZaljc2RXSLxhAQLWRqRJH0LmQqNp0wHOJ4VHCR1jdL
	 sh0xUFw62JqlnFRhNPZgxL9BwpBipCGAin4ROP2gg7UPCT5cvQJRwvURF9C6vpfP/LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W43+3obo;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30C9606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E30C9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W43+3obo
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c336eab8so2131810eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823400; x=1797428200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4PbSQnEYMp/Bnv0gETGlzZd4r2+HEQ022p6H3k8PKx0=;
        b=W43+3oboZQEj2WCz2cD992x0oY4F6Qvuz17iPLwVuF/N7IxazOT5eVlPXkBrlZUlVo
         nJTjzDkYDA2ewvK0YKtGjAm7igPnM1oUyPhVWCyBq3Xmi+5/mNCdzobMlNt+MQp8E090
         9QKNt6Su393/vwYvQYKcuWBKM121i9rzUY7S1pla4NsI4EBZTQZY3BhWrMRha1p0H077
         c4OzpvufEtp6Qy47ZL5EJlY9EKiK8Yk8z2MLq2+IZzmLEawGQh+x0KTGT4vqRVOmT9iJ
         LwpWYT1dB4bkJ84MMi5tzMe17jSaOnDibfwyVpK5YZwsT+Y/ZODbjh6IJY2JQxbSqzV+
         3ySQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823400; x=1797428200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PbSQnEYMp/Bnv0gETGlzZd4r2+HEQ022p6H3k8PKx0=;
        b=teWXAT9ZBwQXxSGT6Ut1x4RhIFr4eQyIP6rQnN1n7bRNWfLyMDS4vIpFoKK3RbDFJJ
         wGJHXmNrEv+2FHax6orWIA7UQzqITFtIzB6LtIwZwOj/okWvyRFHKdCpRQReiABfAM1R
         yn8y0wHQ/saT++yAv++N/rmF2ClIem19ryo+yNYUwy5V9R4mw+0tdH+g6FL3GmafQvUF
         JBB4UkBpN6ElkxUG2RoKomZxFMfbuMZ0DGxUns1bocDsnrYrapLAUkONSHbcjHiyBKGw
         2uyGs/RGSZWXfLTDQmm4SMqik00pY/inT57CX0m5wjSAeo+iffAR6irbVhgGReZTvkmd
         56Eg==
X-Forwarded-Encrypted: i=1; AL+hErH3177KdTmqkQKNwqJy7PV4DpmsmrcYe6ND4OXWyY6SPblx+Fmf6Uoo3DHwj6T4KMlQ56XG8VIBdCf7rnw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZF6KiVMoh/9ezAL5r+2HznSnqvda8tYet5SwGDLH1a5wiAUpU
	DYOAfvJK6R4kEWXjfFX2AzyYMsvtoOUeJuIVArAj3JSBbtALZBPtNL9A
X-Gm-Gg: AZFdTZfRv+yEMkEgDCSYLViFeRUZ68ppID9EYbeYOsB6BmMgRkq0CLAbunZ+H4B3m/m
	48WKvgIFaWoxmF303bO0rKNoQ/64+oz0IBVntt1NILL6LzwfTp8fUL/ABZsShp+YRVRgnQisaDl
	JWxjzcLXHZ6sBiiEL7XPiUS59x7Oe6Hb+uW1tK8+huTsHJnzyYRFNubKEP1Zh1g60a3U+qGYWRN
	B1fQpFa94Sl7v/katX67kCDQj4JtJsQ5yVQDT2QF3+Id/Gm1/1EPax0K9zjNM5CnuOs/GG75GCC
	OXHhWGqJ1BISseqtNUhoqLjI5wZwYsd9Nnmh+5mi5D8DuvqaXj0Ck8jxOYH/poL2XyNkQPB89bh
	jIk0+HhnlHoQ63ybZEItoSw3yeAjWVNM//1egN3phk9OLlDHXB0qcixjRtFu+MnlSZ7p2PT0hod
	VsEHJBQWwzof84wbo8Bxut4rMEZ90SdD1GfmNJICQUzN8o78DLwme0mYaFnjBDvvVLf1hJNAUPA
	Zm9he/vaxS5/wXaqR+R2Zk5DKXYmErWnprgAAt4PAEDQSovLcBLxipijMQU96bs9tjp0bOhn55e
	egJdp/7wdR8eQbZOiOS1Wj9645YfDHZXoSRZv5Ar1JnnxIFobzZQYxVVxjb9rE/s6VGbh5cAxxP
	wVkcBmDgzjqOSVnmC2EpTRKk7XeSljLZ+R5A/giqr0GNrJa1iOg4h/NiIF/8Cb5QaRcERxJ1WS7
	bX
X-Received: by 2002:a05:7301:7509:b0:386:ebd4:c0e4 with SMTP id 5a478bee46e88-389abfe45cemr5863021eec.16.1796823399568;
        Wed, 09 Dec 2026 05:36:39 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.36.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:36:39 -0800 (PST)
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
Subject: [PATCH v4 00/10] ASoC: amd: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:36:09 +0700
Message-Id: <20261209133619.1215-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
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

Use devm_pm_runtime_enable() in AMD DMA drivers to
automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.

Link v3: 
https://lore.kernel.org/all/20261208111409.59054-1-phucduc.bui@gmail.com/
Changes since v3:
 - Move the ACP_EXTERNAL_INTR_ENB restore before
   pm_runtime_set_active().

Link v2:
https://lore.kernel.org/all/20261204111644.63432-1-phucduc.bui@gmail.com/
Changes since v2:
 - Move devm_request_irq() back after component registration.
 - Add a patch to remove redundant error messages.

Link v1: 
https://lore.kernel.org/all/CAABR9nEtxzKfPEfD_ayUf5m8yMY67SEyH4fytz06UE4W1AZD2w@mail.gmail.com/
Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore ACP_EXTERNAL_INTR_ENB in Raven and Vangogh probe functions.
 - Preserve original error codes instead of converting them to -ENODEV.
 - Remove redundant error messages.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (10):
  ASoC: amd: ps: Use devm_pm_runtime_enable()
  ASoC: amd: ps: Simplify component registration
  ASoC: amd: raven: Use devm_pm_runtime_enable()
  ASoC: amd: raven: Preserve probe error codes
  ASoC: amd: renoir: Use devm_pm_runtime_enable()
  ASoC: amd: renoir: Preserve probe error codes
  ASoC: amd: vangogh: Use devm_pm_runtime_enable()
  ASoC: amd: vangogh: Remove redundant error messages
  ASoC: amd: yc: Use devm_pm_runtime_enable()
  ASoC: amd: yc: Simplify component registration

 sound/soc/amd/ps/ps-pdm-dma.c         | 20 +++++----------
 sound/soc/amd/ps/ps-sdw-dma.c         | 21 ++++++----------
 sound/soc/amd/raven/acp3x-pcm-dma.c   | 35 ++++++++++++---------------
 sound/soc/amd/renoir/acp3x-pdm-dma.c  | 31 +++++++++---------------
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 32 ++++++++++++------------
 sound/soc/amd/yc/acp6x-pdm-dma.c      | 20 +++++----------
 6 files changed, 61 insertions(+), 98 deletions(-)

-- 
2.43.0

