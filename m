Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230915;
	b=j7AGW7eC4RNZ3qpRL+Y6/mNe/sfv8GL1JV5HTWsNYdXneFBTQSoWV/QqaRJL7R3Z5OUl
	 EJrhcpFlhvWE6imMYM7qiJgM9qNicAVhm/QmkvIYPGFNCvpcaB85oSx+RlejoChTKmU6S
	 ZvV0RMzxjjVj0x0g7dFB6XPnR68j0UouBtlmQ3Gbh72wTI6jTsxV4yaxm2+p0RGEWHUSb
	 jPgZWrgeA3l1yv2UgC2qjt1fXrfZNyAGVmUcHHOlcUB7X4Eu5A/DRVqvAzpaInYzdkT5p
	 H66jd/Ab0WPkEiAsxUYx4jK//nBu1ZAqvwN8DfW7p/QnEw/ga+1YbTOx6XV1WLvtuNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230915;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IxvHZPezavY47lgvEdpX7wqvh0mfOHUD9LtZlSVdKSU=;
	b=ZgmZQKuvT6Wm+J7CJyMtOuUNv0JvOxYZ95iFEdKSzoG/WvJhjl2P00d6BazYpAFGdTB1
	 KWuI/nsmPUN2toLtOebSL/JIs7YKaM3w85sS+ffwyuEBBfGCqUv0HRsN9tMWODxWIOX/n
	 hIMMs+zf+ac6nk7IJxRDmmTnUN2ZyE58j4SAy3g6ypgoanHeVfTJevjXtDOjlKMgkvtVY
	 ry17hzQBleB5XypcR/dUPvhITYXcR+l2IBNv3wDu1a+mFaIJ5OfNIKkWGX3iNCFJGVr5x
	 7rzBrZMYCdKE5PuCdLM6wqroPxnIY8Gs1t7gSGyiM4NpcIyW927LzJdcaRrB0EhTCkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=ZZTStKfq;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDD7606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FDD7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=ZZTStKfq
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id D8D813F57C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797230913;
	bh=IxvHZPezavY47lgvEdpX7wqvh0mfOHUD9LtZlSVdKSU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=ZZTStKfqhnhQ+q6JpZMaTEeyhr2a2Bbm7r6nSuMwN0t/V1DtHCcfyzLgxSoKUa4QO
	 965evjKPBKd2s6T4W+ic3otWcblflLQHkczefu6EvOuqYUgfpvBsO5m0djsZ3H8f4x
	 2R5p/S0Trp2fODAxr4G0DCe1GhHt+ed3Rsjo9SxZPo+MXwJFAcfxKfk05rN4JSJnLv
	 3czYxM9BC3uIRK/m82TCL2bwMPNUqDFsTcERvFtShNQZLRY6r6UeDLzBJ2bMqNsGr6
	 qZbOlbWNRL7u7AOqYVGkwwDh+yMtp4dM1sLdyWtEtQ+FwFS0KKkWlg+pmyc11QrvGb
	 a220rDOqXUhqn94L97Z67TF9fXdbV6C84DmvVpIw5QHzMRVcF2LlM1A6HEK61ub5hR
	 y42L7Sz0GITIR4PsxiwktJ9eDL8R9iw8iydalKb1Ob53UkgPNiPFxNtYZVOQQq5T94
	 z4HqwwuKquVVg5z/wsFoySeeihqZpv2zrWXJNgkwvM+cEwKHR04DVeP7ZAZ/Mdq5BE
	 hMaywXxLbSDys1KsXA/9+XB0awExcJeh0aNiVRoIv1aiaBEXEzMrLlZlVaqKFR15FI
	 LCNznmzCQZpXZxU+kjbaKxaMEtIV4nLrWemxrSqPHqpH07hE9Ek7YyIi/Nig0ZLv6D
	 ep1dMySOWh6TfkKoKx0xZP8o=
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so1855089a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:48:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797230912; x=1797835712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IxvHZPezavY47lgvEdpX7wqvh0mfOHUD9LtZlSVdKSU=;
        b=vN/8HJCBq7b7DnxEtEM9rGnelzwQJ9/YBJcmisH7iFhxn4pihBKS9D6rUlBvZHHhyX
         QMq2gQJWqfqLiouw6wnwf2mfmqsjLsMM7p3qVyi+AEh3cHZ+1aCN+P36bv7DNb2JMsnL
         XhTh19XuudHwjrrN5A/KSF5XcTzzi2KR78YkNhAoeoNON/cPmz8Qw4RdvoBFakr4ELN8
         ZtnMRJQT8RvNzHA0ADJwhlP1vQZ/+8B+QiZmYhd0fIJyk1Tn2WWJRipjSqe3Ch+ViGPB
         eaPpxj6QjLN6KYeg+cw8JybZ7gCZ9hd/W1aDnVA1N2a4CgSCJGnihRO/QwjFX62b9n+m
         hP+Q==
X-Gm-Message-State: AB4q+uEdknwApGTozSmd2GIKQt1TWwBy9fxNcPGl8T6ZHUuVo3AIF/i8
	vBbh6qmRsqOPsrkNcEYvlr827cM5EcCxbAQlHXTUnRtTAHcj9/2PDJJcz/3h4KtYqeIif5OfA84
	sQZAMxcX8r0fCDKGmxlx1Ac4lVNnoYsC0yjIvNvWVuhECehadx910x5U5dIlGzV6ipNOad6RBiY
	YDREsDwimXTFRRJzjm
X-Gm-Gg: AZFdTZeK6WCdfVcSSkZ0wS6IkBo2StcMMyGz5v0TdTVFzFtHm7VkUro0hLFUcqhW3T6
	95eQcPidyBjdL0meZmP61EXW5ZRISTU8kInfwUZwuRz3Y0JsM2K4DhzX+8fpc9BRow7Ia4gYItt
	1Tk3SsRspp4QnEoX8xykTj8wMpp4DAoZ1YOQRibajJf0VHsQMgPHGxGaRzo+eiWGDsq8XBnxZwg
	miHnbzEfb1M3BpRP2lLNv1XPjqvJDSz/wJJHsnAChcxza6tJk5uqNY0+81igQmvWDxmYx7re3+4
	EYOY1wFU/XlD8TlXn49E9xFw82Ibsp864oFuQZp9VZHOe0B8ephqpkGlFkz8IjORJxK18OqJMAz
	mc0/FODM10Cb/2AX85odwYnXg6ZaKO2uHJTXBgaCDV3352nENvDkObeT/iAz2RApX7twRyhYxiH
	jJTBmep9bt4OBe9nOV1E+noH2pK/Nib48yxYJ5XqIcueCISRn461A=
X-Received: by 2002:a17:90b:3905:b0:3b4:1336:4f53 with SMTP id 98e67ed59e1d1-3b8e0402576mr3958615a91.1.1797230912351;
        Sun, 13 Dec 2026 22:48:32 -0800 (PST)
X-Received: by 2002:a17:90b:3905:b0:3b4:1336:4f53 with SMTP id 98e67ed59e1d1-3b8e0402576mr3958597a91.1.1797230911991;
        Sun, 13 Dec 2026 22:48:31 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm16002936a91.9.2026.12.13.22.48.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:48:31 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v3 2/3] ASoC: rt712-sdca: set the GPIO output level before the direction
Date: Mon, 14 Dec 2026 14:46:48 +0800
Message-ID: <20261214064649.3158533-3-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214064649.3158533-1-chris.chiu@canonical.com>
References: <20261214064649.3158533-1-chris.chiu@canonical.com>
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

rt712_sdca_gpio_request() enables the pin and switches it to an output
before the caller has chosen the output level, and
rt712_sdca_gpio_direction_out() does the same before writing the level.
After a reset the level register is 0, so a pin driving an active-low
load is briefly driven low (load on) while it is being set up.

Write the output level first and switch the direction afterwards in
rt712_sdca_gpio_direction_out(), and leave the direction untouched in
rt712_sdca_gpio_request(). gpiolib consumers set the direction with
direction_output() after requesting the line, so nothing else changes
for them.

Signed-off-by: Chris Chiu <chris.chiu@canonical.com>
---
v3:
 - New patch, split out of the LED patch; also stop writing the
   direction in rt712_sdca_gpio_request()

 sound/soc/codecs/rt712-sdca.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index 07da63eeeb6c..9e56adc538a7 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -151,10 +151,6 @@ static int rt712_sdca_gpio_request(struct gpio_chip *chip, unsigned int offset)
 
 	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 		RT712_HDA_GPIO_EN_CTL, (1 << gpio_pin), (1 << gpio_pin));
-	if (ret < 0)
-		goto unlock;
-	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-		RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
 
 unlock:
 	mutex_unlock(&rt712->gc_lock);
@@ -216,11 +212,11 @@ static int rt712_sdca_gpio_direction_out(struct gpio_chip *chip,
 	case 3:
 	case 4:
 		ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-			RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
+			RT712_HDA_GPIO_SET_CTL, (1 << gpio_pin), (!!value << gpio_pin));
 		if (ret < 0)
 			goto unlock;
 		ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-			RT712_HDA_GPIO_SET_CTL, (1 << gpio_pin), (!!value << gpio_pin));
+			RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
 		break;
 	default:
 		ret = -EINVAL;
-- 
2.43.0

