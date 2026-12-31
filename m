Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733562;
	b=GVeKM6UMN85ubFOj89tNtWLlwqaybiiqs0lEdmwd/0i1O+4NlNqdRdpf03oQALocaC7y
	 5XaHI2kPQ88EwaHNZn2pIcEmoaDozTyZVj2egnpPQZ1tmEYTDvLMMkEw+Z5o7S9UeuveJ
	 2fMOAozqrRld+sqXtkKVEDIf6ALn18iraBEYv/evfyg7FUHflKzD9n1t7gKFAnhoFd6W8
	 5KdLFCQpYKpMvyjYYVcXSN8YLGeLL6Lv/BzTYora2Y30mEjmmzz6QnG1Ca/TOp8qxFEni
	 TMfV8HBy1HBVutg2MAKlQ0rfp5W6QRFrebZa5qnPS2n+lvbnMt7bC4jNy/edyFPP3RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
	b=WBKfDAWK+UOfISh0lTU5K7nsM7CC1j7F47YhC9K9zDR0el6V1IgWvITfwsHnwf3Dn465
	 hsLRiUFWJwkKaiPSIVeEBclvvXViYPqXsUDpwxdeOoWkWk5DnVROe3N+YR9fPvt7nd7lV
	 AerDYFuvK0y5v9AVaTSwFo2WN2i0r/JUofPXuwv41C8kKYRngpslIt6hcB9Sjfgd8zTcM
	 CzJlg6kknS1Cb9xWmmCsO0dC+Wt10e3lc3ig5gRX4UFKTIzLXeRlQ1WWiMPiDM5/iQ6K/
	 kuRjVqzdFpZovy37pITyWclfOzq6lmedJJ6lunwdruoi+EixDlCxcs7i12MPg6QQpzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1ENqXNr;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2D9606A696
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2D9606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1ENqXNr
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-6df5e315bd1so9731702eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733561; x=1799338361; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=I1ENqXNr94i5urozNQC9k7PoEnuXvUL/oX9CAjCw6jguQuEH0VRyG3GfhxKUUNVjjq
         R/1LqzeD4RgmhObE3gl4wEbneprbs2iyd55b7DbVtbqkFm1XEfJzsOh2E43I+bfOT/EM
         qWm+F1ftb4TKzwZhEuPLnzCp9vp0nWpzTZdF+tAZKLnDuMVgUH66u3ZmS+8O794d/MOz
         dNSL3+xsvMAQNXi9bMWUH/U+LyLL4de2/y9oPTIOEKMPyuHAPOgsFXMAXaFFd7125/lM
         MkT4iQ3vfMxvyHTquqSvYS5PB41C55onYWYw7dd57VgD6MIFCb+ZQiMzrBFlhMAocKxM
         oYJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733561; x=1799338361;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=SsluZUq8cG7GW17NgNWLFsOqFxnQMNcOQ8Xk78dofJz/Yirx9Xvu1S/krj45pvdlQ6
         lkn3oFmTW3c0Oc2kEQ+lnJkLunqhRrdrN1yTHpq7Bxvulwai+7sKNHnu43/4ohClbUAw
         FFqXsB+FsL9BdBZ73xaFYLv0vm3SYgUkDWgoSdW/NTYvVZZrJBpb7+ZcupN8jxu2e41H
         ORXF1VIDZiy+DtALHZADS61d8sOF+nfQ/XaiPsDB90tocklBrn0v0JJhFwJTuDF0nppW
         QehvzTTSzH80IfuIQ53KpH+SczxD5W0mpXogUM7A6VonnvWjNbMcggFyuxW3XxEl4Z1e
         c1qQ==
X-Forwarded-Encrypted: i=1; AL+hErHf6+mp53Co/SwY0goxhn3UEGRXlsIGpDiDPVAHbf70Ggm7+WtTRl1NgT25TOXgIjBZIEjpnEuHDD2kTuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHKXvXOghPkAuX7UGDXpMBEPpk7zKh/fTkhaRdfFqhSFQs0hPd
	sZAb85KH5BgMbU7CsYMw8cKLD4KiOvBsOKT8g+A/mUYdB3S0kDyHOCZN
X-Gm-Gg: AZFdTZf3R7Dcshxo3RxwjFz54OIUlrHLvX/9aeLSt5MWHiVjVaSG8qvvW33dS6gi7xc
	FIQwJSX3HmCzGgAUEE4D3S+k9sMdEGUcjhbw84JBfEGp2vkrfhJwfK9NLCsrfHFXCZG0jiFhCXV
	EEJRRcOweRoRnhtvc8a1gF5IWze19NGUJRIld/dLB2EexvWgeskNJWtv+76aXbScrH4cv7KIBkw
	XCwwflc4rzQiC+kug6uiHSVdGpM448679GvfH79ZvYXlaQhDeT206F07c/mf4f9ozDXBJWo+eZL
	+2ZVVxj/l4u8YMelNb0TVpqVVldfMw5zRJKwszeUAEv0eS5c4bBpXsyQDMvpe3OfO54zA5CrhWM
	ud/cLWVarpield61jZOmd/Kh+Dzrli/GDHz0U7bOsRfflNAyYH6WQsx4dUfZYLf8hTvavXaIq3s
	M4v3tgw6c+h+vDdZcOhs0+HnNjaDsX11mrIhBJ9kXhLcN4TifClOp63FDioFZxaQCv41S3lq2Rb
	xaPZ5XIz9pESiTC2w/JnTAevRJjGQhfjBORD4niovaZbFaXg3f89hu8c8zMOubMKqOA5uwv5oq6
	06LqRLUn8Ubvgt8v60pFeIEvM6j5Q1ngqTvil2orWc3BJoQga2CI2c4Vr9i4Yo0yDtkrpZ5OwxC
	hFAgw4Uukr8IxQJ8nErFomr5L+biDIFtl8xDUfziMrWgp5TnXCErlUud33MTXCBF0qO43I8KxMC
	62OSAmVRg1GXNt3QBcXb7smPAUF0qKgtLr3n6lvWqU6TCuUwH0tJAXYRIBYA5/Gu2i2nb57iNYP
	QwY
X-Received: by 2002:a05:6820:c83:b0:725:34f5:39bb with SMTP id 006d021491bc7-73ac695fcd0mr24853368eaf.55.1798733561331;
        Thu, 31 Dec 2026 08:12:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:31 -0700
Subject: [PATCH v7 2/8] dmaengine: sun4i: mark lockless accesses to the
 physical channel owner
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-2-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a physical channel is released or reassigned, the interrupt
handler can read its owner concurrently with the update. Writers hold
the device lock, but the handler reads the pointer without that lock.
The compiler could reload a different pointer after the NULL check.

Use READ_ONCE() to take a single snapshot in the handler and pair it
with WRITE_ONCE() in the allocation and release paths. The snapshot
identifies a candidate owner; it does not pin the channel assignment.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index c877defeddfe..776b3951ea1c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -322,7 +322,7 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 	spin_lock_irqsave(&priv->lock, flags);
 	for_each_clear_bit_from(i, priv->pchans_used, max) {
 		pchan = &pchans[i];
-		pchan->vchan = vchan;
+		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
 		break;
 	}
@@ -339,7 +339,7 @@ static void release_pchan(struct sun4i_dma_dev *priv,
 
 	spin_lock_irqsave(&priv->lock, flags);
 
-	pchan->vchan = NULL;
+	WRITE_ONCE(pchan->vchan, NULL);
 	clear_bit(nr, priv->pchans_used);
 
 	spin_unlock_irqrestore(&priv->lock, flags);
@@ -1128,7 +1128,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	for_each_set_bit(bit, &pendirq, 32) {
 		pchan = &pchans[bit >> 1];
-		vchan = pchan->vchan;
+		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
 		contract = vchan->contract;

-- 
2.53.0

