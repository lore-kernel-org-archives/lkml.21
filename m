Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573255;
	b=HUIydIJ5oIIzlPTsDYz/UlmG6V4IUJ8aJQHoYZxw6nrFB48zU3SXIJck3l3oXpXOfXnz
	 ZQ4LWy9XrQUPeENnA0xbQhTGmwqGoi7SPrk8b+c/gDEAOm5r63qI05kEgkbbE/ZFXepBn
	 dqpNQ+bpkdVBh2VkymrsS3YjdnCDtjXMaYSr11gOiWf8FQ1iaaMyGomt7kWjlLnp+CKym
	 JY8PeGk2AQ3TcgtpcnyKj/xnGEnhLOGN0F7mY+xYRIGhUp18SUp895k0saSpsxaqs7hAY
	 EuBZt6zmmTPwfHnOaQTArQet2zIDfhn6P9baqNWW2opBJOIedNZXvqxAxAaAR0Ash2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SErsDr7R1+nwJaJZBGTL9FA9NF/cL2Lva3G7Uz9ygCY=;
	b=isd3T/XONE1/q5w82nbhnR55VgGHYwlYfqF7hCYA9SWlcME05/BsNbzY4R+J6iJ2xVej
	 Bv/hCKGqqvkxgtlT1NfGpLJ0x1kQOyXVphGs42GlLvSZvZqvvVGSbgmkskYDEWbt9eOH2
	 LvMQAma6IBPBjKQ4Vgof4PeSkfYSvSTlnAe0NWFwGAviOXhpZeWr8273ljt6b+KZ94Icf
	 T7xYyVvlKv82y/+U7S7cE9A6YxTj2cEPL4aY2wrx89FEIXeoWcsV/sS9R1nDU6l7lSaPC
	 XgKHwn/Z10uEpDS8xKwUsbDdCZghO6MK6AiQ8QDTBabbDe1p9AiSTJoHMJ0MJShpWIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tf41A8IN;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2C1606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC2C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tf41A8IN
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-170135e43c7so6528932c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573254; x=1797178054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SErsDr7R1+nwJaJZBGTL9FA9NF/cL2Lva3G7Uz9ygCY=;
        b=tf41A8IN0m3aWjzFC63AgM0j7eMFHhlcKGi6lnfl9xewU4pqABiqc+Ia7EaKEHcZMG
         z4ewc+gGVy3fautjy0IRaJpxlEJ1qWf5JzPDzP7XS5r/XgyxtP05633F8xmJJsXYRMK5
         edy1a+zMA1rlVT5WQ124GtIL0dK8PXTTa3uPN9lzYj8PETq+FrQkrun4N8R5Z841bd+t
         WG1cN2CjAsY/xWNUT1bp39evKYeI+Fhub3IVCxpUSlUhBW7JoEIjnvmDsDOxDofA/Bqa
         okgLNV2906c/dkMDK5OSuCxOlfg8J/OoPqIRWBZ020VomSid45fTxzh0a9Z8jO6xHFFP
         NoAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573254; x=1797178054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SErsDr7R1+nwJaJZBGTL9FA9NF/cL2Lva3G7Uz9ygCY=;
        b=B1jbWxxr1ESjunTtsNmDWDV6BozHd7NSUqxO5ZxHq34zKaRcLaktx2P8T+hzY+pj9p
         EUGBxTwaORHiNbk/z2P0wu5f9/4edkASUW0nE+zTwuoKrVwe5qWzHSPaNghkUVa9DdP6
         ZZlP9oFaDghaN/gn6z5fczhluqBsBKypHEjJGKxssL9gf2RNE00AIhKtF086rMCV/aKB
         3UojCbnFiNQWV4hZhvNI+oNIT2ap/pxN6q4SzqjXp47ycxmHbPVlvBhRXLBjXHKZ3v4s
         jPfk/m/WambjLiCEGUKxXONqc7Dq1nosPaMe4HKSV6cgVgIqcgffw7TVX/Hs0i3nw5mM
         yemw==
X-Forwarded-Encrypted: i=1; AL+hErGNWXWfR8WWD0v0GmPT0b52zncm8llCWejvZosUSNBTawXTM4JkNSceJ6oOHkc3D/GGRxrtSTohrDoi6Hs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ij3OYGwyJ7zL7/KgRB5JMmEsnQW4lAzQINqcOSu1WNITaQy/n
	nCk+6KIek03WUyhH0z9deEl2QQYgfKgCP5kZSkUVqPwu6Gf48zJwwMeu
X-Gm-Gg: AZFdTZcDyZ+MXVdc9SSXLJ9BxzJBu4YmwL/nBs711Kaco8fWP6eZQOXmJJ2YeEU1RBK
	gvN9HrRZ3C297+lezztD5Kw4DsMJ9K8O6vzkneLgpeCYzYRHAm/Prs2ShVlGw/RJmHQZsVFsVaT
	hnovrQwUX0LNZDnVOHM7xuv2Oz/6X3ZzrVD35/Czzb9z7Z/ngD1vZS3mgSvMZD9aCO/AaUcZuLl
	nEGSGYuL9U+RXBf+1qyopKLbrPwNVt4lEraq20qKLD0vb8bbdVZhv2em9EaTg/VI2EsbWic82H9
	qJSEgGoLGw+VZ+B4zpkgfNgP/YQvXK0gyQJojUo0KM4YKseXT2MtiD/1bV/3TKvOgve7d68peQg
	Sc+KvTKv0yQSGuBmrLQvM+Glk7sinrc2Lr6JQ8y88mu4lcRonUmxwP4Kr/pgCHvJH5CbVru11t7
	OcLebT/puN6B39+D3bTKIylQOYRV+q8XMx1d1cWLVoJ3nm4bqoOB91kAT4Zf2WmNtydCWH7nRr1
	cNcgvG28TtbLVUIoJ1fbwSwpF9pLuKEhRq2Woyr1sBqZSD/aDIr9+gYar1ETlqDzdSZxwNWQoYw
	LaX7qJWhWkEzg5JT5XJNMjbChFUEVsHfjsMott7Il6dbIA64iMxVV/4VnJnqtSv9oMbIsLehTIr
	Ak85S0Ki4Eo3L2iINrXJO2jJV30ebPLbiym0YA8oJLWo96t/tqoDLUhQl38lZq2R77scjjBlzRq
	GABMmviiQvM6x/cHhhnlelpS1bxxWYD5vYrsVXm8P6AY4=
X-Received: by 2002:a05:7022:282:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1b5d70f1982mr7677526c88.19.1796573253066;
        Sun, 06 Dec 2026 08:07:33 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm30491798c88.8.2026.12.06.08.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:07:32 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] iio: proximity: sx9324: reject fractional event values
Date: Sun,  6 Dec 2026 21:37:17 +0530
Message-ID: <20261206160718.219937-3-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206160718.219937-1-kapoorarnav43@gmail.com>
References: <20261206160718.219937-1-kapoorarnav43@gmail.com>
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

sx9324_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -ERANGE when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: 4c18a890dff8 ("iio:proximity:sx9324: Add SX9324 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9324.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9324.c b/drivers/iio/proximity/sx9324.c
index 762c327063f9..d1de7902597a 100644
--- a/drivers/iio/proximity/sx9324.c
+++ b/drivers/iio/proximity/sx9324.c
@@ -712,6 +712,10 @@ static int sx9324_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2 != 0)
+		return -ERANGE;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9324_write_thresh(data, chan, val);
-- 
2.53.0

