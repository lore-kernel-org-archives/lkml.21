Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556552;
	b=Mt41tzcHx61oR8DMErvaHkbRBKFa4hA0/3YO1wZ313BVgENLx8mfMftIJXB1z9jyi6Ba
	 leaIitzFlw6hDKAvQnYLRxMiqiNQ08Kxi2yQVWGZ6pv25rLAoSXUCk6M6bBWJ/0njfalr
	 X0nV7NpeU/qJm0h9zMx9wMvdwA3bzLVoMAyviUqV17Avx8FDAFNv5yWOwWMQMivoO5INu
	 MxpdjdwGx1LyWB//LZb1u8GGAHZqvlXQ2mnltFUVK7pLeUFUSV3pDTpO5ULQSGatbeAw8
	 UOYMwuz7xzMiPk1L7jdfUoy0gSstdYllT/fpAG4VttgFECxwYcekxm8Od9jq07WiyDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WJ0nQcEfG6Drnm1psvsWkI1udeeWjcdgBe2HWhFI6UA=;
	b=PxBdYnHll22cPJ71091f4UOBLkwQobX0GDyqsXiDuu+1ihhhE/KeZO3num4kG6oMcitM
	 GO1pp/qP7x08ahF9LGzv/TX/o7wAEFkojw64wDZ2OjudvRSEq7hNAV21NrzLdl753if4N
	 3Exl1JGQVUfIVw2LODXGIouuhZAZQDSVSInoH44SU0jGRQfIQR0Mm+D5DIcRvwbe+ynOF
	 fJLvWpTJ2xt46Xgv1d8koNHey8FHsokvJYp5O/nUt9YMVUjxSse6Z81e0Vyns9yz+T+/O
	 ED2Mro7PxD2qtZlaxStz1bUmvHAK1EWueSA96LnPZ/WxqyOTW8ESB1Ertmmjs+YPn5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xg/W095M";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADA1606A683
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADA1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xg/W095M
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so3885182eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556547; x=1798161347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJ0nQcEfG6Drnm1psvsWkI1udeeWjcdgBe2HWhFI6UA=;
        b=xg/W095M/XGGqWvQD2bc5ZsoZz2dekHQZ/TW+RYnijjmBE6xCdv+GPCTiuY6FjTp2p
         YNyO+bP27xYwRznoWhilY/PZ4Ch1bp+jGacOK5qFcctnRwo7qJ+aF+L8qe1nzzPwe5mp
         smgEoS5nCf38DFtyS+ZJEivmQ0fRTsWtjIDuinzWwgKsA9CqgqmtHV6AJNLAViqMK2Ki
         zO3272T9CwN+e+jC/gx8lYVDnwnrgRB3aVgxHwoFjxzl/xN9Cam5k6wWEtIFkUFVatZe
         +/g4eeUh0iM7Fn2VpIixDmHnvyQqnCYS2LxF+CpylU6ADdmo6l+Rd7ijeQDd+pJSc+u1
         cgww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556547; x=1798161347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WJ0nQcEfG6Drnm1psvsWkI1udeeWjcdgBe2HWhFI6UA=;
        b=Bs0w6lFPVmP96ZjowoDvHpHY/DjYL5LfCCARN81aa0EBTZOQF67orh0i2mV8OMuRJP
         5sZ9pauJVOtIRdIfoDPrVEzycKL33AoiQ0I1tjgNxl28GoXrEe24d6f42Y9OiwvmLsBe
         7UbcCILMQgzV/nbjnPJZn0QtZhS14vceHmjW57nBDEaFC4ePrxMib1K5oYccryfPCKgt
         4v34EMy6NqPmHYvxHs6jA8WxqHLgWH5DFqkAClr0HAZu6gTCP44B3wEeD8I/mPdOFEGh
         G1tT7E4rrxb5FLer/xgDa7ZyioSgFEtwcv99rg49rv4WEhQIECeSwBndSZY7JZktXV+d
         PkzQ==
X-Forwarded-Encrypted: i=1; AL+hErEypcDBEpFigoLnnO4GwIdiZiQT/3F7JMSpFXxHjXeU6Qp2bQy7QP/Yrl5ECOil4uHSxQRE6XrKvZqQh/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrsZwmT2zXMYJvTmlxYeHx3ukAcJp2Dzcn31i3V+jQ/DnaXqjg
	EB9IhdpW0jyyA8bjaJz7JxZG5gRWS71iObv6Np2I7hmZT0RfH0zNup50
X-Gm-Gg: AZFdTZeakcOKQ8vo06+PJ86y1YW4lns9fVnrZOU5oUFdxYgBzVYnPjD1EY18XtnOz1a
	eXtOiZFy2neTtolV9XnrFt+GHTlPkucYBgIqaHiSFQzfqqX0y0miduc7jbdfGJvrM5chX8ed8Mn
	FuXYxA6qzkvkCrhOYCca4siJ8tP1FknpgKt1JQBF9UZJmkAgzxf4YYOGhZQinrLDw/cCVX0CMx7
	/FfT/UkDyaWW1hlOXXCsPcCSwcvAyfxywGBALZ1268Cy3KDNSHqI5DlNFva+GZ7Ax9XY7JDd8Br
	snBFIY8uuis8c2KlRwNPhO4rs+8GbOVQ5PgEp0McA8/nQHLaxL1sKf1Pjv2KHToCs7ozAqYjjo3
	DZy/hjrUuCJxIR3Bg4MRy6TFGW89fN+RStbr6yP2XwiNsGzTIqdysarDvWm7FtpYPVgP7POQoYS
	GttU/WNyVrGmymE3Jd1ht7iH/Xq6wiQxDOD6AgGjq4h4Xa3D0HKbLdEfIltvfnLLg7Lap4ii4dG
	NqWQ785w+3xqLWoO4hvITR5i01eI0sS+ykFhHIsuM9Nmjn+whm8Cu9v91fEWnQ9dlXnodQ3v2d2
	W4fTSGruwSsPNs09TNVel0nLs9IEbWzuV8w+5arJDT5qiviZIIG38IPlweTzI5xfS0vCXxtauJo
	ocEp9oYvhyF37Ga2dVFSka4g4PBznF1yXvHMA/s5e+lHmjrKfpmdYeeJKdLOcMg==
X-Received: by 2002:a05:7300:7fac:b0:38a:43eb:5cfd with SMTP id 5a478bee46e88-38a72598f19mr5244462eec.10.1797556547140;
        Thu, 17 Dec 2026 17:15:47 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm25979987eec.22.2026.12.17.17.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:15:46 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: tiwai@suse.com
Cc: ivan.orlov0322@gmail.com,
	perex@perex.cz,
	broonie@kernel.org,
	shuah@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	vincent@cloutier.co,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 1/2] ALSA: pcmtest: Support mmap access
Date: Fri, 18 Dec 2026 10:15:14 +0900
Message-ID: <20261218011515.3088155-2-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218011515.3088155-1-sammiee5311@gmail.com>
References: <20261218011515.3088155-1-sammiee5311@gmail.com>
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

The pcmtest driver allocates its buffer with the managed buffer
helpers, which the PCM core can map, and its prepare callback already
handles SNDRV_PCM_ACCESS_MMAP_NONINTERLEAVED. But it doesn't set
SNDRV_PCM_INFO_MMAP, so the mmap access types are never offered and
tests on this driver can't reach the PCM core paths for mapped
buffers. Sound servers such as PulseAudio use these access types.

Set SNDRV_PCM_INFO_MMAP so that the interleaved and non-interleaved
mmap access types are available, and update the documentation.

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 Documentation/sound/cards/pcmtest.rst | 2 +-
 sound/drivers/pcmtest.c               | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/sound/cards/pcmtest.rst b/Documentation/sound/cards/pcmtest.rst
index 351f1123b8e71..a31e7b08a92e7 100644
--- a/Documentation/sound/cards/pcmtest.rst
+++ b/Documentation/sound/cards/pcmtest.rst
@@ -20,7 +20,7 @@ At this moment the driver can do the following things:
 	* Report wrong change results from a mixer control
 
 It supports up to 8 substreams and 4 channels. Also it supports both interleaved and
-non-interleaved access modes.
+non-interleaved access modes, with read/write and with mmap.
 
 Also, this driver can check the playback stream for containing the predefined pattern,
 which is used in the corresponding selftest (alsa/test-pcmtest-driver.c) to check the PCM
diff --git a/sound/drivers/pcmtest.c b/sound/drivers/pcmtest.c
index 98685e6158cc0..75f03d71f8866 100644
--- a/sound/drivers/pcmtest.c
+++ b/sound/drivers/pcmtest.c
@@ -14,7 +14,7 @@
  *	- Inject delays into the playback and capturing processes. See 'inject_delay' parameter.
  *	- Inject errors during the PCM callbacks.
  *	- Register custom RESET ioctl and notify when it is called through the debugfs entry
- *	- Work in interleaved and non-interleaved modes
+ *	- Work in interleaved and non-interleaved modes, with read/write and mmap access
  *	- Support up to 8 substreams
  *	- Support up to 4 channels
  *	- Support framerates from 8 kHz to 48 kHz
@@ -147,6 +147,7 @@ static struct snd_pcm_hardware snd_pcmtst_hw __ro_after_init = {
 	.info = (SNDRV_PCM_INFO_INTERLEAVED |
 		 SNDRV_PCM_INFO_BLOCK_TRANSFER |
 		 SNDRV_PCM_INFO_NONINTERLEAVED |
+		 SNDRV_PCM_INFO_MMAP |
 		 SNDRV_PCM_INFO_MMAP_VALID |
 		 SNDRV_PCM_INFO_PAUSE),
 	.formats =		SNDRV_PCM_FMTBIT_U8 | SNDRV_PCM_FMTBIT_S16_LE,
-- 
2.43.0

