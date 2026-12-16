Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398760;
	b=YxJp6jtjt/jR1K+9yamrHyAImRtUFQYbKp2lAs4x6t1gSOQbvnKX5COm/6RNJE2XW3nO
	 t88b2d4e8zABdBMIcEpaif/QEIVGp5HXfGpFFMLdK90bHKBrsEF+b4O3Pa7X5U0ET03X7
	 w4S3dq1nzx8vt4tZdQuZX9VzyGPouvaOa0J3FoqwU6MIBbDcKOgIuN9OidFvhRdz/rczn
	 4QqBrwSe0hJ9d3uOiD2ZW5os/NpNvKwOLg7cY3PJ7+iuOOW+kp2aOhjfZhqFGag44kvWy
	 VX+UeD/OTR4EkepAVqJwoeAAmT3aF6UWsXhZ+Fl2o5taViu+lfQYo2ihSpY6MWij2Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1Cks3Ah9Uf45rHKMQsKzOuxXYQtnqySM8Or/zxOLunw=;
	b=d3Vo9LX9ncQIgIFEh/IoNq7dlCpCoPAvhIZbdmuNcsM22jNIzFnUflQYERKb/iZqP++7
	 aPLTUH4qtnZyhSCLXsiyjh2JN1IDD9S3M8Ld4A91+OaDzBdrtM1CRPSp3eEtRNqovH5oZ
	 5sZ7nSD7Wg0KWn4+/mwknPuEcwL0KpNUhvsMcfokk9NWnIzuRFMb6TVUZUJQtFm4EtOfl
	 Ix8Q+J1bw+IYmE7B8vSNavAyFg4q8MCNePkzFlI4Ng9RjBNEd6C9dFzHVwj+boOLr099l
	 U1ZPjmGTbin82ISXwmraS7ykMJf/ijSk4M2knbHocjTBYTtxqN3OREE2aWnkclka7aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSdlPON6;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0851606A6B1
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0851606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSdlPON6
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71d96a19c28so701644eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398759; x=1798003559; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Cks3Ah9Uf45rHKMQsKzOuxXYQtnqySM8Or/zxOLunw=;
        b=NSdlPON6v5OK42pnjx+33PdnWnmFfx46DAlXKWEBqd9rtOsqr2Rm0cIX0Gt2feEhNn
         oayOYIu0A/e9r+xT/CULBSlQm9WpmOhgq8IqV9nrsTpndATSoq42uzh6hlRXXtx9BvM/
         YqFy90HKo8G6oKQaThlwA6kbH0Wez6bRxz2K+4WWBPNuLbwnmg8hOC5XG2z+MfLTyj65
         FHYdcyf34Pmn55jNCaO/lWgaK6G2jzW4UWNWLNTN0UcGG2gV7N8UgZqq+myXXp/LHf6M
         YHQ5Dugda3kthowmbcmIGm3UwaUqWFtxQqW58wYcYANY4/2/9ZHBVZGi8Z+qc2fB6I04
         1H9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398759; x=1798003559;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Cks3Ah9Uf45rHKMQsKzOuxXYQtnqySM8Or/zxOLunw=;
        b=U+76/v1tGBJOpvI8df87tvBm8aTOX2i1SggKrnE/dcUE8HoIJmUfvTQqWKCp/Pe65D
         0f4/sCLPbPoy1B9G7aI7AgjhHedkzyw1K8Pkvf3CdjlM+vON0DLXToTVQ0xSxpTxSbpD
         EY+mYuUA2aqpps0BtNKpcAbe77XNg1bgncJN2+MCcBz+DAcsVrcRJkmpY6MFoEeIHvvl
         zv0/XUzzz6uoPYnJYzANiUGwTvqHdsR3+A0413zHZZnNij3jnGZCN5jvamHM924cW1zg
         KkV+y27XJwwKx7nqAlIAnOZXOJJJzhayZdRv2gur6T2VWw7wFqy6AsYlluwpb40f0eGL
         WjAg==
X-Forwarded-Encrypted: i=1; AL+hErEqJUNutsipBNIc4MMTldKMk9rtPa8eljtZV3sc7Uwppopj+Cxb3ivd2D90L5BAOC7ZLj7wC9eo/7Vz7x8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK/FK2nW210LOW8FusEWsS1yTX78FRk2nY0ckBg6t3RmTtHGuG
	KOzjM2lvZ09DpRAD1vumgLqS5rweKVeOZZv8tnhrwRlcu0KA6PQWHwRe
X-Gm-Gg: AZFdTZfQd1DbtmXRSctRA8FNvyHgwJH56dY2gwOAD3UIe2yEMnMMdQ4rFw52lQdZQCO
	wofbE8f0uNdSNa9oTpDrpUH4zgdVElbvt0vZidr4ZElVGbdrHh/WU0mBcMCBELxROGZqiWOFGOH
	xOCk4adO19w2+zo8pHKlO3H0jROyHRZW3fOtUZJI2qTQ6bQ+wS52ckY246+qIiCz+Fmp5Gk+CCn
	tKCV/+npiylNIBOnzpr3sTIfKiRBNDuNG5rnYU1HX5sbUF9e8dYgFtIzoqyaD75xIcEeJcVC2P6
	f3JR49ev0ZO49b9ahV/z3MX65hefREDOKFJurEtqyd47fTNUe6mWGTIa+1jS7sUwA/LXGjWL4Ax
	kN1aG83HHPkT8J+sllkYpsIPgobkRS+ifAkAwLiCnc34g1bWx2Kij8XdTtircEyDFWPKON2MWMk
	qyBezWJQoychXCQYfYLV/AycP8/ddVt9tfkHfdbAWLF1AI7iQjGoPfjznNVHMRCYIRN0nvOvndj
	H+gVY6owE6R1X2UmlhZ2Z1DpA8Sbk8lU5AN7NuWxif4+WSRnnWY7yi1FFqx1zbeQQBDxdBdOL2Z
	kilufRKzDQm0mkkVL5OE+7cgZ/yHQPMDO46wezLkGqzEyynvmvsffCIDDcbjFtcdsKs7BscMFiL
	3CORWrpXwHXHYKZLAascSqNE9dtonuBFPbXlzZcdcVktdYpT/bzJrb5N4InBeJoqCWtqDFPlMCI
	GM0j0ofjRa+rRgYs+VuydJLAJUuaAY5Qa3EZZ7Wb7YPLjY5jXURpccsvl4ptfLrgBeAMk/vPBGY
	TJe
X-Received: by 2002:a05:6820:740e:b0:71a:de33:9236 with SMTP id 006d021491bc7-71f6da41e73mr1011723eaf.87.1797398758943;
        Tue, 15 Dec 2026 21:25:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:25:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:56 -0700
Subject: [PATCH v10 4/9] dmaengine: dw-axi-dmac: use atomic polling for
 suspend acknowledgment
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-4-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The pause loop delays after its final status read, so an acknowledgment
that arrives during that delay is cleared without being observed and
the caller receives -EAGAIN.

Use read_poll_timeout_atomic() to check the status after the final delay.
Keep the two-microsecond polling interval, 40-microsecond timeout and
-EAGAIN return value when suspension is not acknowledged.

Fixes: 1fe20f1b8454 ("dmaengine: Introduce DW AXI DMAC driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 19c19fb34927..5b9c20e78751 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1219,7 +1219,8 @@ static int dma_chan_pause(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
 	unsigned long flags;
-	unsigned int timeout = 20; /* timeout iterations */
+	u32 status;
+	int ret;
 	u64 val;
 
 	spin_lock_irqsave(&chan->vc.lock, flags);
@@ -1250,12 +1251,9 @@ static int dma_chan_pause(struct dma_chan *dchan)
 		}
 	}
 
-	do  {
-		if (axi_chan_irq_read(chan) & DWAXIDMAC_IRQ_SUSPENDED)
-			break;
-
-		udelay(2);
-	} while (--timeout);
+	ret = read_poll_timeout_atomic(axi_chan_irq_read, status,
+				       status & DWAXIDMAC_IRQ_SUSPENDED,
+				       2, 40, false, chan);
 
 	axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
 
@@ -1263,7 +1261,7 @@ static int dma_chan_pause(struct dma_chan *dchan)
 
 	spin_unlock_irqrestore(&chan->vc.lock, flags);
 
-	return timeout ? 0 : -EAGAIN;
+	return ret ? -EAGAIN : 0;
 }
 
 /* Called in chan locked context */

-- 
2.53.0

