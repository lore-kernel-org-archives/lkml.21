Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331498;
	b=K/KfixwOgHc1vosE1GDdWs81ypLHODn1mbN7hFCvMd3HJqO/2oR6cZ3pBNi4YInxPOOx
	 PDNFTzv2f2PLBOwGHI0UcQS2dBnu/bwvGins7ctnp2yBM6JunbcqN0CxYwX0W4YkNefpY
	 yjpurVo5DO+dLhU8YK0FEZ5eLemu895WjG4LDcjWltauTW7UyPGcYmLbKXdYXCtUIGXLF
	 u3vNYIhHwKrRJ9C5No1gl+CTYA6I+6L0H7eU6JEfY5X1LmY/Bw3pdCcujBmay+omcmTFJ
	 tNLgUfoo2s0JOVuXWViSZdFVuizkL5wecE4P1B+DSp6TknblSNhZJIUUK0ik+2Tjqiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E2e/zkTZDtFaOMjTtXL5rrvdHwP7XjmQ7aJuNFfs388=;
	b=grMsqPxTkaZ2bGCwBfKG0oSSPAUTgQIB92btfw+j/hmLYedXdpTJfTp8YeK3NgoHuu0f
	 vzokWvkXe0a3D1/dwPSfXRVCuX6j3+/1AD5uzTudZL9KE5dd7wsrqHYrFJ6Ti909mDNBC
	 Ctb4uOLw0MI4A2L/DeJOUcPFEjSKiQYRyT5FxVFGCEhCKKirU7xm7azf9q/1smDBcxM8i
	 2i7yR/kywif+CZFwpYcFZiTewoeVoyi4nWhepItI9maqP69d2UaNB9qNTCDFqai+xyhIi
	 cNgbKWgLS/9t3szvkPRmqvUIOcCipkWnxwG7lZXbx+vlSwEnrY7cJrd4xYsc6kdlJ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWvzO9sG;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCFD606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FCFD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWvzO9sG
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so389880f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331496; x=1797936296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E2e/zkTZDtFaOMjTtXL5rrvdHwP7XjmQ7aJuNFfs388=;
        b=jWvzO9sGyn7pMAEbbGP/3QSgNJjvjQfAvTH/P9OSMIe89Au1ze+avqkiUP9ezy/tix
         n0eBo+BrIKFId5kdeVZHug+HNdw/tbmB/JBBEA90F7uXQ3ZgYZj3I4poO2fTkJ2gdFeV
         bKcnG+gCg2wEUsPKwkWcWR8i34gHSNkTpoBQe/EXScCzMHbjiqyRcjYsQ5OrsBBzYQgO
         pKuw8uUPhQDkVhaL/5BUkKwsx1ssdL8ENqNa39D0fz8CPqMIxVTkFb0MZ6ozRLuAj3g6
         jznGL29DZ6RHFFatLTXTXqQgjvO53A7AgZchirb9YNHTeaYfk1kYRo3eXP1+eJlTl/gW
         Bucg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331496; x=1797936296;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E2e/zkTZDtFaOMjTtXL5rrvdHwP7XjmQ7aJuNFfs388=;
        b=nDEfXkR+3srykgHRcpqN42OA+Ro22Ofp8jeNiMyzcjlvyy1Tk10IEKnbnQJeIasmtR
         NGhNIHbdNbiIFFod+qvS5vecWO3eVOJ/hnnfoDDaNqRM7FUY5pBbyzCQzAdog1omdZ7C
         yv+x3MSh+euD0f3NkmE68pyejGqzQu8/DhgTlN3PN9U1EE6zmZbslACYKiErwrCGKjQt
         JiZTuXfFmVLneXGa1dApzcSbVDmNaInKdGnPdtfw9yVW2QhBGjzK2OfZK0jIiy0F0dKp
         2vc5FOPTj/nAdMaXuKpG7KkuukRNCRnzRctrNHr7S8Op8a8KACoRwjv6/7ix7dQ4R552
         NA5w==
X-Forwarded-Encrypted: i=1; AL+hErGfT+8xTre+eFAiZ0pVkrTDQkdZ1Rby3BOR2k1GY0coXyLmb9ZxGXFBqp0SyAxMlcKGA9NJnq6F0uNkjl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5U5B2S9S8vOYHdduRTYb6OXtdhYd7gKW6lGrkHu9VUPj4h2zX
	KSo2H+W/a3iFkQ6XNbk24H3QA52b3HowvIr78ISeBM4xmwjpKlp5Rgc=
X-Gm-Gg: AZFdTZc7GPaJHIDBIt6+EjVM7oZL+0F6GIMjShA/eV47yMA/wMLORihWIvy9QiUNcYP
	tB272/WrF5vACaE+eTakXRNRnUsAawFH4y8hy+ogtZsErSJ/hiT7VzDeS7/H3awMrbn7A1APo/Q
	2hI38bp2arbbDe7nJ3869ogFJZNRIeHOy8UaqyrRefTxm5zHjqGKkz213yOr2lnz8uHqSeqxugV
	VfArwiFm69HOd6IypDxd2s6faDSZfe4P+lRNmecorkwSog7YmcLRgxC1vECWnZUq2r6pV2cG6z8
	sxWu207P52xl/kdsfOxNJ3h/BBHYyGBNB1al4qvP6eXP8ftlATxHaol1PufDz9VKkzkW8l0z00p
	2p65VgFLrfs6cShwYUO/4hASVshioGpwQr/8xt0v3iFWkG0lQRWIeWV4oifjsT0FLQ73ynUzUWg
	Swmb4a8z3ddrb5F5KyQQFtiG3PISQ3p0MIlN7EAAO/L2d6wxuUyZAfzA+XpRE5Xpgr6PbzE/Ddx
	Soc7udZhoVTFkuZT4QzNUZpUTSBv2A5CH9sE6zET+5E2/lY2q+jA9rjLlA7DXZwdHuhPErRUylp
	+3jFmKsxlE1a2SCcuYUcZVZ8rf9RpmoN+TO/jbZhqfT2ehXE+cxPicthx+g1HX1m3cnPNzMynum
	P/JkkkZLUmeu9ZmiZ1rucmqARArWOdzNNIiVwL/Ow
X-Received: by 2002:adf:e18b:0:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4e9259c7b94mr2753526f8f.57.1797331496139;
        Tue, 15 Dec 2026 02:44:56 -0800 (PST)
Received: from gm-5411 (host-94-89-17-99.business.telecomitalia.it. [94.89.17.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc687bsm2566626f8f.33.2026.12.15.02.44.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:44:55 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: lee@kernel.org,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: andi.shyti@kernel.org,
	niklas.soderlund+renesas@ragnatech.se,
	linux-i2c@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: Re: [PATCH v2 3/9] i2c: sh_mobile: Terminate DMA before freeing bounce buffer in sh_mobile_xfer()
Date: Tue, 15 Dec 2026 11:44:51 +0100
Message-ID: <20261215104452.11273-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209170434.GU12361@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org> <20261208163248.1658285-4-lee@kernel.org> <axmF0oMsCPJ5B_12@shikoro> <20261209170434.GU12361@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Lee, Wolfram,

On Wed, Dec 09, 2026 at 05:46:15PM +0100, Wolfram Sang wrote:
> > @@ -682,15 +687,15 @@ static int sh_mobile_xfer(struct sh_mobile_i2c_data *pd,
> >  					pd->sr & (ICSR_TACK | SW_DONE),
> >  					pd->adap.timeout);
> >
> > +			if (pd->dma_buf && (!time_left || (pd->sr & ICSR_TACK)))
> > +				sh_mobile_i2c_cleanup_dma(pd, true);
> > +
>
> Hmm, instead of handling all these corner cases when to do cleanup, why
> not move i2c_put_dma_safe_msg_buf() to a later point when we know that
> the cleanup has definitely been done?

I was looking at this same bug recently and Andi pointed me to this
thread.

+1 to Wolfram's suggestion to move the cleanup and
i2c_put_dma_safe_msg_buf() after poll_busy()/poll_dte(). If
wait_event_timeout() returns early on ICSR_TACK with time_left > 0 (and
SW_DONE not set), calling sh_mobile_i2c_cleanup_dma(pd, true) before
poll_busy()/poll_dte() terminates DMA and resets pd->dma_direction to
DMA_NONE while ICCR_ICE and ICIC interrupts are still enabled during the
poll loop. Any WAIT interrupt firing during that window sees
pd->dma_direction == DMA_NONE in sh_mobile_i2c_isr() and falls back into
the PIO handlers on pd->msg->buf (or if ICIC_TDMAE/ICIC_RDMAE stays set
and masks WAIT interrupts, OP_TX_STOP/OP_RX_STOP is never issued and
poll_busy() spins until -ETIMEDOUT instead of returning -ENXIO).

One thing to watch out for when moving i2c_put_dma_safe_msg_buf() after
poll_busy()/poll_dte() is that sh_mobile_i2c_cleanup_dma(pd, true) also
has to run there, not just under !time_left. Otherwise an early
ICSR_TACK wakeup with time_left > 0 skips !time_left, fails in
poll_busy() with -ENXIO, and still frees pd->dma_buf without terminating
or unmapping DMA.

Also, if we drop sh_mobile_i2c_cleanup_dma(pd, false) from
sh_mobile_i2c_dma_callback() and always unmap in sh_mobile_xfer()
(checking !pd->stop_after_dma under pd->lock before calling
dmaengine_terminate_sync()), only the transfer thread ever touches
pd->dma_direction. That avoids the callback race on pd->dma_direction
altogether without adding dmaengine_terminate_sync() overhead to normal
transfers, e.g.:

		if (!time_left)
			err = -ETIMEDOUT;
		else if (pd->send_stop)
			err = poll_busy(pd);
		else
			err = poll_dte(pd);

		if (!pd->atomic_xfer) {
			if (pd->dma_direction != DMA_NONE)
				sh_mobile_i2c_cleanup_dma(pd, true);

			/* 'stop_after_dma' tells if DMA xfer was complete */
			i2c_put_dma_safe_msg_buf(pd->dma_buf, pd->msg,
						 pd->stop_after_dma && !err);
		}

		if (err < 0)
			break;

Thanks,
Gianfranco
