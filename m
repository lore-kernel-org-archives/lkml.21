Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683370;
	b=l/abb3SNHwFgEvx6x5387wdOdEC/JXI/FGbnZS2nc78w33VJQm+Zr/Pd8j1iu8VpZcn6
	 akjNEl2Z6JjfgqwihENcb0OcitCoVbh5kFE9QpAU+zL633x0TTqASsKXfnoIGn6rgRZpt
	 2my+FJwL8rMwzjOYxYGoZdWuNAf0cPMi+K4tyont29PpD7vVMHHkr/+d8pjBnV8VS69OM
	 hNhXBRsYgogMtxfyWXBKR4BTbEo5UfL/67vC2+Ifpy7i9OR++XC1g3kNCoEXBxA2R3XtB
	 Dwknh1zGPmCggHmhRT8cm1bXhkZJaUFmEwO0XIt/g99sQqK2Ukb2GRuWmtwo3Aq+cIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3IS3yVGDP+wU/4jOIn188MWfKupyw0jSqxoZYiEW6QM=;
	b=ynE9dChQzYYx0fydaD5dRTl7Mep4blf2PHkKGGDgeHl89h1q58VORQwpbwilMPqSr6oz
	 DyoLb+/wpx4qCabRbyGwuS8bGxw8FRJkvStGyqaA5j+PHSVxrhf13WXKDgMPYaz+HQQW1
	 j6z+1riZEuFXUNpN7J2Ga5zIfwKxvBV5o/flI3HVx82ez/9SAxI4Z57mEMuZtialCwwke
	 eL6nQdeMqwjGJ+TP3/ZzrU8d1u4dQdV8Zr3kgA/KgNkQTLq9YgsgCko64nJu89NsMrVjy
	 Vbw4xR1nIJU7qsIj/C1vZ2MBb1OaELYPB8XJ0z7pmqCNkaIbgZw7DrI22udKuHw4YpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEtRr+qs;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4A3606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC4A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEtRr+qs
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so4530599eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683369; x=1797288169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3IS3yVGDP+wU/4jOIn188MWfKupyw0jSqxoZYiEW6QM=;
        b=zEtRr+qssgdTkwLwZzO1KDcRdOzUUcsdAySHBKiVf7srdzU3c4RPBhTfEL5Apnm8cO
         WBP4IPA2UL3EzW3i4DiB55d4N/NBgcxNXsC9bqdWr2cnaye2MoLvUbMyUmgZRsmXFRMJ
         Jx+5JUIonMZetQAdD8Avya+BKzbLYNiMke8NYiTygeaZZHnxIn/4IazMZriJhKjBdQNf
         52asDEnWB2Mt8ZDlVWwPVO89aFGUCUXdLJID5kQy8kFGiVMTq5OK4dywzMCQQsLXIssd
         voMp1fCos52wYBs6fOSlaLanMpIMf3ctytrHvTGAlrvZNQizRdOcJ9/t+zghkQoycrKb
         gr9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683369; x=1797288169;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IS3yVGDP+wU/4jOIn188MWfKupyw0jSqxoZYiEW6QM=;
        b=ZgCG5ka/m+tbR2L8pv7fYuzMVuG7JOy70EhpPEbxwYqdpG/5Oo29t1zOY4OITYAd04
         qBNmx00vMiGP367jORYh1BZjRyASN1VwP4Kt3RcD58l4teL2hiVM9QISlxAvgw93Dh3x
         /cmcya/OFZkXqq62cZj9C/1i4YKJGTQLCk03pkGT3HF6LTItnStlapODlGxB//Z2iZDI
         4dSPrbsTNmG9jWUXN2EDKR1y2wbZHUPe3Lt0Qnyb9NvvqHFdrE7XDt4B1oXJL9WeEeka
         KqGZgn4a8msdytnhrzP3RX2JGVnO+DSoFK5TdHAUCR/VQ/Wo93r81lUp7wHVTHOB/3WC
         ahxQ==
X-Forwarded-Encrypted: i=1; AL+hErFJCqA7osdI1nVxKSF23D61XO4FvvZYcpigsiy/M9bJIy+SAFhRCU2RO7stJieMlNgxA3unGnRQiPgubSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXjhqlJEdodxpv/LeFKPRGNdkSGv0z/RXJZGvZcBlgCD+HBOny
	4PGpN0T8yc1tmLmSSrwIdl5Rc5nQ/3PDoCSJl2YQFvvSexXDU1rHJFWB
X-Gm-Gg: AZFdTZeDtXhfNVRms7yP9uNFHSRRjVmhqJ/lki/fu+UUGeOFtQ2FgIoEISBnHPE3eoG
	e1DfMY3/O6A0SWXK8w9bMYemq2ZXoTMG2EhOS1Le18XMjN/p8PEAjUY0mlZ1wKPW42DGKwtpHiy
	+H5CMF/njda4OQWhM3kriZEErl71lYnsTr3WLVCbsiOyV3JafCh0qWfnZ9W87WhfWHNXKhwMmvR
	Uz7z4aUld2Ssog9jMvgS5Pm/58toE27scAV2bv5akZcHT4h4Dn+IGtxjwTX7cicQ4vFykaGYPFv
	R2uJLtXITeXNvnTSWEyTc0uIyj0d6SxmJtwz7tvBGHP/WwMiNMKadX9+8wwrpEqaZ10SbF3zOGc
	RsE6zj818lLCfQEC20fz2/7UzQIatDBVFCVNv+fxlPhpwYHwnbN/UGfZVcoKRAEgXV4XiBXAVfz
	4dmp8FtBm7igli1YmnIEuBvu2nQjAyQLHdSc20Bg78yx/C8KmIrgYuf90f2XbHnZuJOOrbfLhb+
	TPHSY2DnWxNZ0kuurt7UeCv3XUlRL/NDLvbB1b3OU2GGjLffD9+R5xYpXMXZZkkW+y9AIkLSFoM
	5Pri8OGlpKgRP/sA5T7odGh4qBTuZ8h3uil3P7Y0zxnxKXKToDQopXkcSCS9L7Ae3ji3gHj3K4M
	TQtN0mBXZLck7YGsbr6eLDUz9N4Zq6cfxZ6JTURFvzjL+eNtDUtDguELvunyLCB6ZEGbU/yMyN/
	bH8tsBjhdFvA58Sqm6lBXMVXZoQmyEMftxJRGDk48tYw==
X-Received: by 2002:a05:693c:894d:20b0:387:6059:8c31 with SMTP id 5a478bee46e88-3876059b51fmr10108440eec.21.1796683368983;
        Mon, 07 Dec 2026 14:42:48 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm46467614eec.5.2026.12.07.14.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:42:48 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH] iio: adc: ad7779: write the fractional decimation rate to SRC_IF
Date: Tue,  8 Dec 2026 04:12:39 +0530
Message-ID: <20261207224240.391130-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ad7779_set_sampling_frequency() writes the integer part of the
decimation rate to SRC_N_MSB/LSB, and then writes the fractional part
(or zero, for an integer rate) to SRC_N_MSB/LSB again instead of to
SRC_IF_MSB/LSB. So every sampling frequency change loads N = 0 for an
integer rate, such as the 8 kHz default (2048 / 8 = 256), or N = the
fractional part otherwise, and SRC_IF is never written.

Write the fractional part to SRC_IF_MSB/LSB, as ADI's no-OS driver
does in ad7779_set_dec_rate().

Fixes: c9a3f8c7bfcb ("drivers: iio: adc: add support for ad777x family")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
Compile-tested only (W=1, checkpatch --strict clean); I don't have
AD7779 hardware. The register names (SRC_N = integer part, SRC_IF =
fractional part) and ADI's no-OS driver agree, but Nuno or Michael,
could you confirm against the datasheet? I first raised this in review:
https://lore.kernel.org/all/20261205091856.59696-1-kapoorarnav43@gmail.com/

 drivers/iio/adc/ad7779.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/adc/ad7779.c b/drivers/iio/adc/ad7779.c
index 53e4a9a19b60..579bc703e36c 100644
--- a/drivers/iio/adc/ad7779.c
+++ b/drivers/iio/adc/ad7779.c
@@ -301,20 +301,20 @@ static int ad7779_set_sampling_frequency(struct ad7779_state *st,
 		 */
 		decimal = ((mult_frac(div, KILO, freq_khz) - dec * KILO) << 16)
 			  / KILO;
-		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_MSB,
+		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_MSB,
 				       FIELD_GET(AD7779_FREQ_MSB_MSK, decimal));
 		if (ret)
 			return ret;
-		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_LSB,
+		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_LSB,
 				       FIELD_GET(AD7779_FREQ_LSB_MSK, decimal));
 		if (ret)
 			return ret;
 	} else {
-		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_MSB,
+		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_MSB,
 				       FIELD_GET(AD7779_FREQ_MSB_MSK, 0x0));
 		if (ret)
 			return ret;
-		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_LSB,
+		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_LSB,
 				       FIELD_GET(AD7779_FREQ_LSB_MSK, 0x0));
 		if (ret)
 			return ret;

base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.53.0

