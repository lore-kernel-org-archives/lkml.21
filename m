Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637389;
	b=ECplzlhhc1zhG8zMO9TS6ipprOIJllmADPmgleb3aM24BChy2Q0qi01i9NtfUtk0jEOs
	 CHjqNlKk3PtGbez7useuQ7oOQ1OkZ2cubf/mxo8K81EUBH2sNGkvFwzGUkA7IRn9zp0rT
	 aZ33dZnvg3ASAXtk3JJ4qIDOZqxEFYWPj9spHwePTbIE8+8Z8JsgCQcVzFqmeDS4+dSvH
	 ZU/g6ZyaDwVHSJ8Bh8vvSlBkxUV06vIvdzVoF5mMvZz429ezkR29vAD+UtZITcni5R3Oi
	 J7i9QLqLJhMeFe+2em4rMgWxtdAvspR9l7aTbKtilkg+fUiUYymvTfdIwctMRjzywmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6caIUrXGmBd0S+qqxxX2oGXHRmpkSCRQH4F31I/WiNE=;
	b=Y+FVLk0faeEtV5TFjlxZrhFKETS7AdCH+QrXq8Y71yxBCkGqILpXqPTmUE4j2CUZOk0c
	 dCnMNkvfTpsVHYepEmjrGJlCZTAFw/p0ZlGBp5+Q7ywz8BR3MF+kzCP0+LItttWzS13Ud
	 GIfJb93oJYGU4csYRykfDM2FO/HBSN23Tu3vFAzkwKWfcN0PO39IJWcAH4D5q8O8IsL60
	 Y6+NTK1+tzJVW/2ycKdbUuUL/CGnga0dTJmciE6zyX3IkLREyzKHU4EfR5MK7yHUt76zh
	 KATnQbECqZInqf8PQS2w1nic9PbJkorDVtnc1J1NPt8cWHlx3ARJurYabab0t3pqUUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbOEnnMd;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FF6606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbOEnnMd
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so321103b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637388; x=1797242188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6caIUrXGmBd0S+qqxxX2oGXHRmpkSCRQH4F31I/WiNE=;
        b=JbOEnnMdETQFqkyNRRUHGjKTDKfe2IErWyxi+k2usOHNowgUMYXorj9WvyiwCmeAF7
         WIWFUJjx6R2ATcx7fmctyDHuQnonXRxCZZdvurvNgvqwk9bb+c4vO6ID7oKqNwWgkfbw
         JVIl4acX6rk10MgGVkrAiZPVZK/ccG1SrpEpJeH/Ww9ttuVk88fT+3UmCPlS3l5xD6SX
         8MQ3RHTjP805DTUvTAWD0LXQHkvyxySI2/kOAt+CPgsDXssYpmH/GhPwBykLtcImwTG8
         Zn15CIlfXfcsc4g9uIIGx2xzUwmB9lKPfweyGhN0NTvEYdnFWbkfJPN5W1v4ENB37Mfi
         lsaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637388; x=1797242188;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6caIUrXGmBd0S+qqxxX2oGXHRmpkSCRQH4F31I/WiNE=;
        b=SU327ruyqGZqMPJQiqjv410o3BE0YBF3Ba26UaEh1+6Q+phW2qOVRANIIuvkluhmQj
         /tENKKdCJ4NU7HF69qZceFCAJlR6YGH7W6Tep2xsKQD5BVQuDcb7TzAaoEQDa9zgIr9V
         ti7Hajs/NzPFfGNmTlSwYM9QHtqowMN+SidobLtoSHIaUER3dh7ChVIYvy92Pdf9zudK
         Qvl4LBXrzJ3ys8vPgkHUXNSEJ+cwu7JI4gYfz7wTte93PODf9uXWpCQfzynb22w9msoT
         vqTkNqLlRqTI4xoOZQbd+lKA7X0zFr0fI563YmqGtjxi3BeR5Bxfva64hh38Iz8bHQJQ
         /A6w==
X-Forwarded-Encrypted: i=1; AL+hErEExGsqoWD8W2FzxnlV3fNUcZVgAQQhVqbI1DxPbqKdPZ006nfSi4sB7PO4Nb3X26+9moLDTSzQZOiMZ5E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JVTrJpW5BRsj+zIiC9wy1GyprpAPZTNARDUlOPrgw2sj/UUGA
	mUrKZ/v/xQ4dghv37FMvEXMHvQp7XbtZSewaSlafyV/jC/Vbpe6tNZmKwMCiLQ==
X-Gm-Gg: AZFdTZcBFSBqeFvX25+2skHYRt784VYwHReENphGFva3GQlHVZEP7NbPzLGr85ezupL
	SnDXWdPC7WeF/d39cVsKXrn7hFWGEc08TgRrDRuLrZZfIyRJBjri+NkUq0YKrOU7K7UV7sdSDZS
	aWpVl674nvLOlRVngn18Zfi7kL79k9jAyQLFa4o0z7+5jA1Tl6rRS93qlecrgObwiXW37OK6Mkf
	6vN4ZpoJlpYV9564nI3HpapNNThISxFfTMYPBMwbJkADcIV/hPCuMvLAPZhmH84QZ73ZJb9Au3G
	l/or8pvYBy54SHqsuaZZv8ao+RELwGiVAXB3Exa8CbqAlBegCkKIsHj+hggsAoBpX/EEzBoT93n
	Rg8PE6YJs1dGwjjtrukT+HXNRs/i4UEFUvCy53HZSaPdJplslT3C1MI9xMhlkIxQQh5Ps/Eiaax
	nOe3I0m0DRpmVLh6ePRFepJSWovgAg1JViy/s5GsX4DQtbxylmYT54PPUJCtVCpI4jOLrDwsrqK
	atRXQsHKsVBlAgcVVSTFQ1veg5CTRzKEZdEyj7qcMFNEh2WNTk8NZMnGVbvVYt5q8ewdKLR+Xyg
	hzEj7IZ24pUwnXUsFJHJW7xoKks8QublQ1PUZNMO9A9r
X-Received: by 2002:a05:6a00:aa08:b0:8e1:40a4:f0f6 with SMTP id d2e1a72fcca58-8e140a517c1mr3190549b3a.31.1796637388192;
        Mon, 07 Dec 2026 01:56:28 -0800 (PST)
Received: from spi_pic32_v3_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13391da3sm5610896b3a.43.2026.12.07.01.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:56:27 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] spi: pic32-sqi: guard against empty BD list in pic32_sqi_one_message()
Date: Mon, 07 Dec 2026 17:56:21 +0800
Message-ID: <179663738118.15136.12114142617536965279@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

pic32_sqi_one_message() calls list_last_entry() and list_first_entry()
on sqi->bd_list_used. These return a wild pointer instead of NULL when
the list is empty.

The SPI core accepts a transfer that has neither tx_buf nor rx_buf.
Such transfers queue no buffer descriptor, leaving the BD list empty,
so the wild pointer is dereferenced. Bail out with -EINVAL when the
list is empty, setting msg->status like the timeout path below does.

This issue was found by static analysis. It has not been triggered at
runtime.

Fixes: 3270ac230f660 ("spi: pic32-sqi: add SPI driver for PIC32 SQI controller.")
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
Signed-off-by: Li Ximo <lixicaicai@gmail.com>
---
v1: https://lore.kernel.org/r/20261026115219.3528114-1-lixicaicai@gmail.com
v2: set msg->status on the error path as the timeout path does, and
correct the description of how the empty list is reached (the core
rejects transfer-less messages but accepts buffer-less transfers), per
Mark Brown's review.
v3: add the submitter's Signed-off-by, as Mark Brown requested.

 drivers/spi/spi-pic32-sqi.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/spi/spi-pic32-sqi.c b/drivers/spi/spi-pic32-sqi.c
index 35f0c60a31d6..33cd0ab63181 100644
--- a/drivers/spi/spi-pic32-sqi.c
+++ b/drivers/spi/spi-pic32-sqi.c
@@ -392,6 +392,17 @@ static int pic32_sqi_one_message(struct spi_controller *host,
 		}
 	}
 
+	/*
+	 * A message whose transfers all have neither tx_buf nor rx_buf
+	 * leaves the BD list empty. Fail the message like the timeout
+	 * path does, before chaining the BDs.
+	 */
+	if (list_empty(&sqi->bd_list_used)) {
+		ret = -EINVAL;
+		msg->status = ret;
+		goto xfer_out;
+	}
+
 	/* BDs are prepared and chained. Now mark LAST_BD, CS_DEASSERT at last
 	 * element of the list.
 	 */
