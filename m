Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319210;
	b=sJ9ggbryMWnnR5mXDuGy3ev4UkWls1Q/3hcWaWpwr3e5R9U1nC3BVw3Qp7WrgYOo9IAr
	 e3S4I7U6dkIVMhYyohwW/zg4OYJ/ztmXtnbXllP2f2ylWuDz7uUC96MpdYHAgk7yLQ1us
	 KEQhm0EzMblq0K6loilX+IduzFuPyTTqQQlu5vKHZoZKx4LwqOlf2IC7Rjn4vy4lDkpzA
	 FeekHvjpD0NNJXzDM+xQueKksuT3jjVNEOIkYV/JRMwSowLnLUX25jRXdFAJdyNg68k0x
	 w7IyvlrUKbwTqMeM+tuTpbRGAc32psbm/hwneOI6yrdKloTzxf4vxlOc2vW6MmsvFDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=e10Z48WF9KtvvbzwEP/96ZpzF1ZC1E7izlS/X2LPvKI=;
	b=1ppnIzqr7NA9a3ozqDoNxJeJgbpz5toUwc6NuMlQsCIPKYOnGeSXsGwxbNV5R6+AMYOk
	 H/EoQ5SeZQBFClZgme7Djxjc2EW2Y/16ugwg+MJoWswsqRpTo9AWNs26ckAOhqX4VgkTs
	 saMhN4uPu4q70vLrTalHZLj5D0AAsivZKd+gAEbFDsBE98xmPp6VnBlyW5p6QLGPVh5V4
	 4SEXZsx1DJCb6u7a2zxOTn8iNqfTHI24NqV8aM2Uu9MvKJocFInx5UC8BD38b5Rm/R3b/
	 KCI8TpK65VPYRbUVjwUsLlJ0yL5LyTKX75LBLeQ1tTXqQbnuYUxxOBQ8IjungvJu50w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qLG137DS;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58127606A33E
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58127606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qLG137DS
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso71614f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319209; x=1796924009; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e10Z48WF9KtvvbzwEP/96ZpzF1ZC1E7izlS/X2LPvKI=;
        b=qLG137DSfTq0JCqQpHyryb5zqpthYHyWPrsEFUYf5mCC2FZer5IJ7dc1l0Rw15LzaL
         vR8VRwVWNxipPrzHMFqwrsCubM8C5S7sYXXf2KY0I4RvZkFkTsJc4gJSbCsY7D+kqLzU
         WnKp1sxYw/iyPu+g+WKCAswP0a1w5wlRYX0j7x02UgCXk/QkwuUfnYpZnF4T6yniDdQC
         2Ff0Ct1VnyhXFX4Ozf9mVM9IvPx/uGdvMV3QDv3SIFwwlgBqBO7srACTNfxLq60sJyUQ
         HY/7vZfn6qbFBAFJ8Cra6tZBGtEMzX+Y1ZVvF0Of/vn4KksBxQ9oDPR9xq1ByM6sVivU
         bshg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319209; x=1796924009;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e10Z48WF9KtvvbzwEP/96ZpzF1ZC1E7izlS/X2LPvKI=;
        b=y/J/sGPlOcolKLqgR1rO/aky4PcGE943UgHGQ7XTE3C5T2lBDDRlkJ74jnxIUow0r5
         Po8NwIPOcdW9dMt5tgM9nkto8q0Asd8JBfhfAkN74XN4R7J/e6mH/NnVoiKrJmeYDZ+K
         v3/hYtT/z3I9AdH95kKMBT5rl9cVkZbBraOqaefHvg81cjkG4ixvI91E8IH+tCfRUkvV
         0YZR6KyZESyyrWkYP7jLLr4EXUN6znfuQvoZMjV6E1o151YCKZTPe/xnL0hchU7H/4Eo
         EUViD8OLy1myMFyny+IcirVOebLqU6kM6vfSsexnOrmdkClrEhlt9a98P77aeNtuVCsY
         6vwA==
X-Forwarded-Encrypted: i=1; AL+hErGAY9hIq5O4Jnr6wMIGEUC0Vcsnm41yzCp0hMImuUp2KHK8boTcHGo5qKsYaKvmDq/jsLZn0Bp/oyMcxp8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EBlF8c8eGnIl5a+tBMqI+krKfzxNZo5GvN86AyFXijL5UbOWQ
	tKaB+keCBXSKV3n1hZyhI+4G4Ql9GHu/XS+mKG8ygZkV0tVbkFMWRoNs
X-Gm-Gg: AZFdTZfGyk2HflyzrtmO6zvHkOzLG2x2+WD7DudyFOg/PKzcLKo0GcmtCDZaAVH1RDm
	ZxN+imLFKZ2VVMR9eMQI/d08CLVQrNaqJQATTc/+0jUiWXdIetZneG/fHiF04fL5hIsS0tHGpvH
	lBAvUPPPID9FEyq76iVdF29YgldfTkrrVAvuyDBI1wI4B/hNTxKS/dh6YmvX8SWbBLOkQAttD0q
	doPohLWmOOFtAUUXFC/QeY59iFyQSaxM8RV8a5pZC5Qdp+Mnbls4RxxGYqe62r85Nc1e887rM0N
	5Pj5JoPW23Z+fARqrZbjr3QRsIbxM3ttOg13KcK2pGRYwhphl/XxjCQ5rQ+K90xoE9a7Mvto6Y8
	wFvltU98PPTSguBcwY2iTZNBMlmsNQlmADXd1N2TzEldWlxOW3Xr9CSsPB2KirxLEJCkjI/WOGe
	xQUp07cHCgPhChOVGzPRsSm2yDiTaRr9Nmiv8xMqjCLrme3OeT1b6/kndXEchrzT9h70zZbFaif
	TbAWV0gqYnRGxOFFu6/1weNJ87wckH6swGWzRSCNyBgbyBd/Dse1QlD/1WWJP2bva1XzeoIwksk
	nzuxm9Jyf+SOUtXzr+HpLYreFKZMPcompHCJAO8Pg5r02iARQaFmwbk1oMHXKtLeeO3iB8aHdw=
	=
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr1041516295e9.12.1796319208829;
        Thu, 03 Dec 2026 09:33:28 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:28 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:05 +0200
Subject: [PATCH v6 1/8] iio: adc: at91_adc: skip unpopulated triggers on
 teardown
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
Message-Id: <20261203-at91-adc-v6-v6-1-bfa754299f54@gmail.com>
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
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=1574;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=BS0VtuiFpj1Uwdgp+X3wlICtTcH2yRDZh9XZislx2/w=;
 b=bfnvOOlfluHW7A05d0sU1MKI+oMaa7K/2LxTaaSCyEcTo3U0a7hr3pqOA985lWzytfAMt/rEM
 QOosYT9mSZcAuFF+qgL236++2trk4LphzJYhW/BoHCHyGXTP5BSiAR7
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

at91_adc_trigger_init() and at91_adc_trigger_remove() iterate over all
st->trig entries.  External trigger slots remain NULL when
"atmel,adc-use-external-triggers" is absent, so skip them in both
teardown loops.

Keep this as a minimal stable-backportable fix; the devm conversion later
in the series removes this teardown code.

Fixes: 0e589d5fb317 ("ARM: AT91: IIO: Add AT91 ADC driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 0ac74ad92fca..a4b1d08e8081 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -660,6 +660,13 @@ static int at91_adc_trigger_init(struct iio_dev *idev)
 
 error_trigger:
 	for (i--; i >= 0; i--) {
+		/*
+		 * iio_trigger_unregister() is intentionally not NULL-aware so
+		 * unregistering an unallocated trigger fails loudly.
+		 */
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}
@@ -673,6 +680,13 @@ static void at91_adc_trigger_remove(struct iio_dev *idev)
 	int i;
 
 	for (i = 0; i < st->caps->trigger_number; i++) {
+		/*
+		 * iio_trigger_unregister() is intentionally not NULL-aware so
+		 * unregistering an unallocated trigger fails loudly.
+		 */
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}

-- 
2.56.0

