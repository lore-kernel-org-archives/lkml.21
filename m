Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573916;
	b=YVxU87ct9/fGazYUmuvwMWxuqxvXtNEw1BogmD2uqJnqGMuSYb8cS1d+AYo78JQ7oI/a
	 +X4cOntpBDq+siRJ1airvJS0DqWs4yLmX8oiDLE7nnUCXlPaHnN43ficYtmt7zfyTngN6
	 uoYAjEnvZzPLsrqpM9AMWQ3CwG76a8Yy168OsvgOwlnAhFE2HW28dxf066lb7HgQINuR6
	 QpOn2n6AmFN/cfxbVGHDqYFMcHNkETsaOrgDpNnf+gNFYIqC0kEhZm6kPWCMVHmcSHDzu
	 0pfWonRV0KLyafMX/L/uUuO6E33IFGXlnNJxQ4c4nlfRy1r3HB0wVe5EZW+33BhfoYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SErsDr7R1+nwJaJZBGTL9FA9NF/cL2Lva3G7Uz9ygCY=;
	b=HZ379zd6/E3OXzIBjMvnHzKCKc2qdR2F0fxn9dXMfJM6kDhePhlytzLQBzcycNyf/dpV
	 JJo+6JJhmg9/umz4G3Xal1oZR3b2LcwY9IeLStECGRJ4D4QTZ2QoQqLUP7QwkMZ5NjXEt
	 f1UaRdCHNCH2HPTsR/74FvRT5suwab2nhKZCYsA0T4Eubrc/xQVzPpiem+lb97I3S2fE0
	 cc+xIVmNTovC/giGX21wyisfsf2a4JbuX/ezwasCWg5vMKWtRs/VTVFuElEtsG9ZYo6BS
	 /sOTlc5DQYXR1Ul58PycE3+Si/2YqITz1gHj5kF9W/bl2TEeALUPn+lai6YdGHnApfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIWDAj7R;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97079606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97079606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIWDAj7R
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874cf36e63so3806259eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573915; x=1797178715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SErsDr7R1+nwJaJZBGTL9FA9NF/cL2Lva3G7Uz9ygCY=;
        b=QIWDAj7R4tXCyVjtxcp9tSUHX5L9CRBOx59EOCfgNQidC/Y0NGW9U+XH1FJIE5ZsAi
         C2aGZp6o5PrT7MVHGb8WaX8DYtlyaV8fezQGyArX2bx/pbixDmhITYSbfAw8NM/Ws4Zy
         trON89vA9wJmxkbvt+SsaN3hO1nxlAICGBRwdPGF42mOVayXfld1XJe68+7CEUe82gox
         WoRaUkWa5ybC5Wgei7z7Hs6HJq423lzVr68VYNQZVHiJGI4cJVOlGiAhKW9B4xNmJy0e
         /yL6SlB4MbsRsbe3HspkjC7uSRLPgFhfYYrveZyUwte6o4SQPPsMsuvqWxPv4RBxUqTE
         czFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573915; x=1797178715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SErsDr7R1+nwJaJZBGTL9FA9NF/cL2Lva3G7Uz9ygCY=;
        b=Ht0SaXzV37tAW9BIgu3xgFzH9qqQZfmlTwJzoqtCe8+8IsQ5hIjxz8IqW3lmkMZ1Uw
         eEY+endXD+88GBHoucsl0gT+KYAhgmjvzQ0e5PiXSo9CeyKn1B6bxtLZ079NszErcysD
         8jL/TQauS6nQWp5SltecXblp1FxhI4Ip+0R+ifjknZeRpvxPNu5g014jGGRXoa62rTVo
         7GEKi4gd+s1nqt6cezBriDomLnhbVUbh48EaDAy7fE+z16jA4NkuBis+TyQyofVNHNIi
         br8HvJiI49ua3Ql2Tfp80WgxWD0BLzyawT743zB/6WvRi3S8EHngPY+tOgIZp6Bmcvpd
         onKw==
X-Forwarded-Encrypted: i=1; AL+hErGXkIKweOXsI0ZGETc7+ncOiZIOWTHFgkZDXlHUtPIOOC68msp5/QZRSQKTvI2AM4+nyVkde7/IVgShai8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvRghymyDilfFwB1YMOUNpw4fiFo+ktjnNwGmF+4sg3u38fwFV
	VHaQJKhdw/MVAIibqKihhZ1Zw4D+nhuPjjgZlKomoMvsHLP5CFovJ928
X-Gm-Gg: AZFdTZd2MG83vYXlOrutuCBlJ9EdDdFflFIp7JVetOzsgiThR2s6DphfH+IYsfc+hsI
	5pSEjZdGASe9xQdJuefD3M+9whYiC4u9syejg9XLyX2k9E3syx3agw7lcrz05IPx099OlIyGOO4
	vvVAmuEZbtABb7EYJCL3QneWcVaemVofuBgwg2kWaBxN9VgojclCKpiG8x7X+DFBDRYqILZapSi
	WaA+zUUSmrkC+e+qhi25Xj8a78gSSznlz9jCJSveSl/uqdtDmiiJvuJuKDiZ89qshw0dYXZ9zi9
	+eNK4jwPxh3p+r0GIdcQEeS5ntMKqIkyREdLgAR9MORehTOcJ/qMLmEQstm9rE/b30BNNT4Czau
	WEd8zs0HPxbIvf5IX6omVTSOiII0wtuZKTGb59QgRFWqGjNHoRRp6EbwI3ke1nv43X2atiZS8ql
	fah5h6llJnrW+tdzzekHNHun4bU30KtbasUCrUuwAll/NFpYhBuOXTX6Yola2N+aOijhZ8FTlCE
	kyjNHywbEeMooRMZeYSIHRSBPLxwXPQswqzAlffGiD4POK5yfv/gRa2/kL7p+fnhFZtKU5VEopp
	O3dEWX0pH7bYXFpy+ohWV38H9YIvzF/vk1Ffevz11eZzVnL5yY7xxlPcY8bBIoCGS6pQjNI2ACf
	UhWY62Kg4FuPO3LKV+VMRp8bV1O34iKJFOnsrqRysvlGPTOTkVl2NZpHMTe+fYpYg1LbO5Nc6Al
	9HL0A8XgCSbmZkuvWKRhPvZfJMND0HWgmA0uPbPP9Tfw==
X-Received: by 2002:a05:7301:b05:b0:386:3e56:d039 with SMTP id 5a478bee46e88-387520f0939mr8219214eec.9.1796573914630;
        Sun, 06 Dec 2026 08:18:34 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm35902339eec.3.2026.12.06.08.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:18:34 -0800 (PST)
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
Date: Sun,  6 Dec 2026 21:47:49 +0530
Message-ID: <20261206161819.300987-3-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206161819.300987-1-kapoorarnav43@gmail.com>
References: <20261206161819.300987-1-kapoorarnav43@gmail.com>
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

