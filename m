Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319213;
	b=1+R0RcJWUwl6KrJTZfLNuY+iR5O8Q3uCWxAMqaGF//NjX73NOfFPwphM3S0TvUY+V8Bg
	 VMJguhrII2PXQ1gGGealg298G8VhJHj8hgpyWozgG49NU6xkfTMoJBlhQuUmWMupYV90g
	 z8EAf2nZ85ZyzZDJL4W6oRxbt3iQNRIXYKCbddcLSf2kikOcTDdFm9zJOszZZDsgIAJyW
	 cBbVTMTHT1sZxMZQY/tjGTjD8bytLs5tPIBNVFPVzQm2BFb9JYdmNj5a4MTAHMrbdWiKj
	 9+3vZO9jguhWiOI+o83rC8ZXqaPCaMvlKq+0aAP4Oh8cWnTdXcVKa0RBWWSAJLh3v6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wNqCrKfDeVMf2KvCc+Tm/YEBZdLYDpw6QNo54GsfyCI=;
	b=18PsJYDkLXryUJmCC434z58FslOjSGtBhqFv79kti6aHp/Ag+CwvY7F45u1Y2X0Y6S8j
	 Bw8a/yNLF+zd98Ln1mLHrigaMMQbkn9w8oauGmq0KQ3WlZ3yt+mYeZ0F7F5M++aKfaFtk
	 waqWv4QVEHAnEAJXB1ZJFYR/QYTvZqgs+4DEs7n183N4IUtkt2SZKrD2FDVX2RxWfp1is
	 5EhjpUxRvpjWHXlkxSCPune+q9tVqtMOc435TTHvL9CLfuje4kJt9gka4o8xAt2f/SbvN
	 LeXCi5Lea9N7lgzL4bpYpAuC4FRGsTa0rc2Fz6wsgi6/m8EXQL202soh//RiOx6/RDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLr3KgjF;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA71606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA71606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLr3KgjF
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so78085265e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319211; x=1796924011; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNqCrKfDeVMf2KvCc+Tm/YEBZdLYDpw6QNo54GsfyCI=;
        b=QLr3KgjFQXWzu8+BuyDxMSWl+mMZPlJENAZ+7AaT1Xz5Mnyji7uXmWv68ufgTlfnCe
         a7s3o/3svvAIhLV0UbhrsVQHF0rwDW+zkkTBDAs7paIB/J3z+Vxo+4JzWQeUoBfEnxC5
         xMbP1+cJqsXXTWFb7x9Y5LtwW00wps7sfIxUqam3VEZXoTYmdzawBCzhXouBcy97ufgk
         1qAzXjCFXgyLFCxG4DEkP3yPun1IXpn6Ng5jgxfD1vkuKhZdjtvNG6f9FQVReL5k1ymr
         QeTFcNJ6L3PqnDrk+//hutU60kt6ZG1zeHqBOZTAbZyn9ZqSA/IB/6DxL0v89kjHBsAk
         xMxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319211; x=1796924011;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wNqCrKfDeVMf2KvCc+Tm/YEBZdLYDpw6QNo54GsfyCI=;
        b=rW6653ApzbH9hqO4ixfz+CFDu5m78yXFaqGrxzTmDyaiPWdShRRZ9T7LVr6VLAgDjK
         UA0SvzyTyFuIfeVw6WRBrRoWAl72TYxX08HuB3mVfbafMt7w1X0BGZHOmgKlv+goGm/9
         jpY7mhhZzkCGz1t1Xw3u2p8pJOLqH40fYwFS4UFC/TT7568hZ8gGNqszo6k+LVkysM2a
         EpPI7pIDhv4s5nO0dhuL7swmjKGdV1Qvt49bHydu/85Kaeshv0A4zEvfMgFI89U1u6Jc
         LoPIjH92EYCNBjhV/VcxEf2uTsYcTcq7aml9grWVLaZfwUuJBuT2wV810L31Uds1yTRz
         4awQ==
X-Forwarded-Encrypted: i=1; AL+hErHddGdIFuXd9IkwpcGXuZiQ7bxYi77QMpV9YHsPbCqmcdLKNuvlf4JaMvJwn4Cu0M0SF2uzAh6lmf90CjE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qeGnEPx7UKhHaSeM4+R5HsQEhL6mPHSLHhCKqjWiJQ5pVaMqU
	NkqtvswfQbkoFGAVxNbNFJz9xXKDu5riZrNQ+DrhLlpw/qXHKVZ0ykZm
X-Gm-Gg: AZFdTZf2hjFz4LO+9VASJQF0921XM+v1DKVLcR9RHUdXrGm9q6zyVuMKY8eucZ9f6H+
	3BFLTnlCWcCxS5W0yfwiI58LFqrvxf/Vtd1Ky3u454oIvWLXugPUZZp37lKt4v1HPJANJSr3tud
	5vQWXmW/L8YggNCCxuPUBHfVESoi600hP5gmqIDldjZXgLsNmG1FGRjjAY00abfQHiLCr+5WL8Q
	GMF2PudJGoNnNup5a/2hZ6OGPBqPwZhmBpWePMBRy9xEXbTq1GjPiJMR8Sa8xr1zVcrHIR1b319
	GnQlms8IlGTsl4/9TqfpCBsLPGo3ut0Nuiaxxqc1nab8UJTHkkXXC5yq9adI4rFipYCSQPDbSLf
	UXEbctRJb5pWj7vD9dqBDlVlKFf4AgJYocCjqCRLDpt3FFk3KhsgFxgQVMYNsWA/w+pDXlCeivQ
	AM46K+K0/MOipxKgrh9T8wcIX/mp+RvywMzCP74SML0POYfEVJmqFSqykQH+6nE/7ku197iz7WQ
	61QJbgX6YkVccaoI7+GhDIKcHtU+t4vd7L3ZadUpw66xKGXiIOTSKcMRMc0AbamsY4YBICBfmVS
	po6J+cAD/FY0UN9Ml3BpXMmM8Zj8SjkX7O8Uocuw/3rUBhwHdfHc
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr837953805e9.16.1796319211177;
        Thu, 03 Dec 2026 09:33:31 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:30 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:06 +0200
Subject: [PATCH v6 2/8] iio: adc: at91_adc: drop duplicate IRQ allocation
 error message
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
Message-Id: <20261203-at91-adc-v6-v6-2-bfa754299f54@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=885;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=qIxLqYRFTRYM/ARBWUaRKzBxu3BiTfpKDSf6JwjT9KQ=;
 b=1j4sVTq1r5VEHb2qBH4mhts6PpFQ+SNlxvD14zrFJXoJ/gNkIhG0FeXIIlOokBEgzEUZGrD+a
 u2eEFrG09L8CH9RhCiFJL0ed2ytovS9PUPh0Wa/zEQsXA20VRc8Cav5
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Return the devm_request_irq() error directly from at91_adc_probe()
instead of reporting it again with dev_err_probe().

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index a4b1d08e8081..9e7fa4adfc40 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -1082,8 +1082,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 				       at91_adc_rl_interrupt, 0,
 				       pdev->dev.driver->name, idev);
 	if (ret)
-		return dev_err_probe(&pdev->dev, ret,
-				     "Failed to allocate IRQ.\n");
+		return ret;
 
 	st->clk = devm_clk_get_enabled(&pdev->dev, "adc_clk");
 	if (IS_ERR(st->clk))

-- 
2.56.0

