Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319225;
	b=In9bL1xcqcNe/lvrKp4eGSaWrg6xYRz/SfRA00uedln7QSsrL6lm8IeKTJ3CIWyocr/Y
	 hzfVQZsGvQVevijC3oPr+LMVhX04uc8sIfXf9kqGBM+xC2IxTAs1NSg5DKtHJOEf0LMGv
	 nXHqvwt1H+FWcavXrOsJLRnfqKkhtkQpgRz1jjiFYVED8rdipWEZaw5lBxDqXHk2irGEY
	 gtTy0DksLlhGwBFNFdazZSP/4nEj3A5DeSFxGadn7dG4gCsZuh2fA8JfTu3DRoGxkcQAz
	 1BE1FI6dKxfz6ncnfWuS9lcJPjlbqGi9Ui2lKvkKq+RWOLQ1PXrGP/nDaF/PzzdkacA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1cezUNlD1VoaZGmbzVMYFkd4P1TMbV8l09Ls6DJumjE=;
	b=OTUWYPfSgwC44kTuWMSxYKbekgg3f90VelgX3Ap2rV5SRRKnBomqdwHq/gApt5bW2xnK
	 FqPgZQSdnjuAS+EDuo7eX/LSOKE+3nvJj9I+fAt7DC/4sCOVVvZ/kSo6OQKU+hqbNzCUt
	 mxNUmwgYQcPHuwirgQnp5WVy9PEd4qdcB8rsK9p8EwHEKRI11YyLKkRTZJm/cvRJLMl54
	 EggNy58RoAAmXylRSlMrJ4O7iMWO3B30W/S8gc/h9K0ANSRS6OCYBb1Xf42NOqPp+E6RW
	 ffRBgEs6a3MY4acZYgLUc1vB8P2XKBOH6fC1NxmCub5VblCGqLy8XYZn/lmqrrOoBSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2anqHpg;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072B8606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 072B8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2anqHpg
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so217255e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319223; x=1796924023; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cezUNlD1VoaZGmbzVMYFkd4P1TMbV8l09Ls6DJumjE=;
        b=L2anqHpgGqKrA3tjoZ5gLzRvPsgSJIMe2DY8I3J7ce9/kMoKevGbyKPAqwXBCTRQtC
         c8bX60+vcqMlQ/wus/dUGscOKGV6ikfF/8UWCxjKaJkPBmpiAQYOzm5efDFe2J/y4mNr
         nXAgYDFF45FrtLRfnVbGp2KcbIvS8a1lpmAchiQAWJ0P//jNi2Y2zSAQuT+Izoqr5Tnj
         WGz8ZladzO3gYMkR8Xn0juHS251HIp0qO9S1OU7wGK4dVooDroJeWtVobrEY3qPW96Tg
         cfStHL5vgpuhZ7CNeKWhkrcdTlRlLT0hQ7Qw+2IgHQLFS8VnMEKqngB5kV2lyZySNJCi
         9wpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319223; x=1796924023;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cezUNlD1VoaZGmbzVMYFkd4P1TMbV8l09Ls6DJumjE=;
        b=zku7hx4H6nAQ8xaPwqrL8A7tX7NoMk1LE9HSnyK80n/7B4+UK5fdy2AhpQ/+K3cNg2
         Klk9YFBznrbvEjTkTBrREVJu34Jf9vpGHZLXf5dJRCVJsj8QUZteUSSK1tIy5q/awE5E
         rVucEwV+22faKEZn145aSbzJDtwGXditEy47KLDLaiAXCyNv/DAIBTkqO2Hz5OI8ONrs
         0V/d5N/ZSn8FREAUqhGjrbkrjKlMpQ5I46xWINA3A5TgE1AbvmLq3OPaoVrhzvOz1wmR
         vFamAQbfgxjKFHZPhdewMU5xlL8Rs5ji4Gca843fUaYyU32SsM242DcBX509gIca7BFR
         AYew==
X-Forwarded-Encrypted: i=1; AL+hErFdhq0ddU8MAtUf4qhZJ5cQWRhTJHDpAEFevdxF0W9TjYEyD3YP5sZ4NrtcklUsKkO00dG2XNKx5g5HRuM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JrDuXGuWLRVxQcYCtkt/HPvT0BzW3M19mH8nFEf20LRB3LxwH
	B376P7T5Prw/rJC4WVjzNyMoVX8zpo3NTqLOinGliYnq+7ZSuDiTzrKX
X-Gm-Gg: AZFdTZeyatjlv/TK2lLeZ48nPvQH0qaDhs5ZNfe9KJ0ofIpnIbRdmj8VjLUyM3rAzUc
	mcxf20GeygSalCFzjHA6ZENXGgXuH34oPyA7XdIuOvfF8i1L4lDuKKmAgnFpL5EvnGlVQzUemgK
	uAAGnXwr8fedFp1Hy1r5OvsP5geJCtD3UDAjQCub0BWbsHrVvyDgN8wfkcVFwvagB/4TxANfPd9
	tIXhyNPWF/zXh9NUqeLxp3wnU92foz69oo2vBMXrs+75AtzBb3mKAil3sG2H+oHOo/mngIVYfsg
	bp8EvLzyujYsTUYMYEoeperrjnPv1kf0MF41FKLtV0ncKBbC3cTjOmg1dHY3tBfcdO0h08LGU5L
	6XYJzrOUASoJhCJ8KkX4UVI0DSh25fL+ah6BnEPUSWtRJHr9k/xetSUVC0zyS1VP7pPXdO/MjXV
	hr01RUOADMIEjmCYKPtF5gJZxN0cx+qXPrl0bbXjLIfZKreQ6zk+QyZ0UwSquMlZL9+0gKytqwq
	Sq0ZnKVlqY3KL0BWet3GpPu4uCxQVk38bWiFPE7aVncao1AhDD4G2k9q6/WJcf9k+gwVOLPU5yX
	vkvfrMeYtw+TjXVy373kfz+WCyYWdgQycLScY9poa64joAi7J6Uz+Q==
X-Received: by 2002:a05:600c:8287:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bb887e064dmr873316145e9.1.1796319223571;
        Thu, 03 Dec 2026 09:33:43 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:43 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:11 +0200
Subject: [PATCH v6 7/8] iio: adc: at91_adc: use HZ_PER_KHZ instead of raw
 1000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
In-Reply-To: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Maxime Ripard <mripard@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, 
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=1030;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=oG8qkwxCI4wQrAsfDPnGNwoMGnfQxVgh/w+625MjTuI=;
 b=HU7NX60CHzTNx+TOrpRwWr1JM2d5AN/sVaDN03VXeTK4H3NbIn2m7APvtwqU2E1TwbtxXIKlq
 sGU//86LxRHAg0c4VvcZvOXxsqH56w1M6jJYTzjiqgR9VZ6STsklevt
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Convert adc_clk to kHz with HZ_PER_KHZ instead of the open-coded
divisor in at91_adc_probe().

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index ca998dc91af4..ed3431b17ad8 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -20,6 +20,7 @@
 #include <linux/property.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
+#include <linux/units.h>
 #include <linux/wait.h>
 
 #include <linux/iio/iio.h>
@@ -1113,7 +1114,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	 */
 	mstrclk = clk_get_rate(st->clk);
 	adc_clk = clk_get_rate(st->adc_clk);
-	adc_clk_khz = adc_clk / 1000;
+	adc_clk_khz = adc_clk / HZ_PER_KHZ;
 
 	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
 		mstrclk, adc_clk);

-- 
2.56.0

