Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702649;
	b=m7CwuDLIM9pKithgw0MHNlWt2VHOkMZGN5URRpSjEyMHYhjtQ/6Wuf03GvmjwBozgzB+
	 lfjlDCvHZrxdbxB8sv2mmgmJ/qppzyNPWndOVKLugg4fzrd28cyzXHSe2ckghUNUmqjG8
	 B3FVYE6Fg8RTkRb1cuNhrsaPtaLyKslQFrlrmchrO/ZFnyK3ofA9SZIiJXI+NnFfI24Tj
	 mkYqDaVTtz/OYwc99eGKQX5Ji+WkIz5uh62GbK0A46MRz1WOteFQ5KcoojB2PLPBmlpj7
	 LQn3bn+bXEPN0p/6b8u/uj34UiAXpkszYnktyn3lblreY3NPtzmHqqo7DmP0gimudvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I6RkjOFz7MPunz0eWxPn8i9yjZuly6Xy4Qh6TEdoyeg=;
	b=wDH0maE8BXSOfFFuaoqNGKslyrpmd+cKKqBjYCO6cWGTXuupQXYHS22xgvVEzaH93Haj
	 /W0Ucc1vDPXitbbn1lKWie5laaB5AJh3Lkqfrib7Yf+qK2H3hOybMnCuZr2wTRWHqGlqo
	 CJxzGc+H7/W3h6Hfq93V6DzCEIQjURKHYqvceLCr7yrB4ljEAGdYsWFG5l9IUzfggCp92
	 x/S1c5zI9+Z1mAmRBFn2qHkP/r/OV+WYqBarDCsXe1g285NVD7v6H+/WoVgovUOBdK/C7
	 Uyu4ii++Vs6C0j0qAq6KSoBsTBi/Org5HFPuUXgi5HhZygVH5vr35IeMJXokD/o2ZUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DcF+MN+9;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A4F606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A4F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DcF+MN+9
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so2165027a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702648; x=1799307448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I6RkjOFz7MPunz0eWxPn8i9yjZuly6Xy4Qh6TEdoyeg=;
        b=DcF+MN+9vVK8jAfLvI0G0NfReEQOgNMS7DVscJ8IVCUCVp/YEZtknXZO6AumDjhgP0
         HS1oT+1vPlKrsp43kgjUfY+VLQOk7J6GNlGdgEFtBkIchP4rB+A6iZcZ4/dApLzNJMM0
         4I1LJYFVCOey1w7my/cBS+Pan3jLF6iLknY2aua3HN+FXZb+kQMOVprY1xMR0/+LQs2b
         eXA0r4R0uQCUQoYdHTZUncWzvz80axCCZoCix3D4J73OOikYmOG4c4B5RALcOmSTDm6H
         BFU9c7xNQ27IXFffQa/V3JgL22FXqwyMakNf05v/HubtEI2xK7/3KwIeV+HndG/FzLNQ
         rXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702648; x=1799307448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I6RkjOFz7MPunz0eWxPn8i9yjZuly6Xy4Qh6TEdoyeg=;
        b=MBFSpRYx983PvEFw2Ong0BASMKU+70LoIF4sAX+4nyLCYEQ/9U/djxn8eSK4TJr5+M
         zXkmnWs1bMIfJrNL7ez9qOR+nbJC2PlcBbglKcTyAVZXxJWJs6Wupb8WW9G6rCcdr05p
         vt8q0sG5VdGL8QVc9R3PoJCeVzlPSoDDvWR/eKfBHkVflpaPX/w7VfXlITWc2VGjXMc7
         AOecpXwSLNLAwoA7mHgChgVNDp3RF6D3S8aTSNYFGXr54em/gI38gsdszXfkl1p5etGP
         ayIoP+S9pfmu7TzWnsB4PM+LGRoXW5P1Pk/5uFoRENyNTV1vgA3FpMdbkQyOqjudSUsF
         22og==
X-Forwarded-Encrypted: i=1; AL+hErFMeOvva9zFFxSwmrife0qAXpDK3wYUlguwdx3vmvxvemB/EuLCvba833CG01wVlIFqwpd3rqVjreW2gds=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFpnyf3x57IBqbBBps8wjKFtH79XagmJvKmYLm0MiO9QG2WIKr
	b3UBZnMbKD1RIfIGKJDyQDc3V/YvsKdHOG9g76BRJe9pOWFmgzRyusEi
X-Gm-Gg: AZFdTZeAWboumAJejioIZ7+AYc/t7TgLHkcm3/ejdvPEb8mhw/Jt5e1NXJyMqE7ly51
	QZEUhaALdDJFKPnqxvdihn+6lfpLITa/iaX005Bl2vKDvCrf1xt1wu/ALrKuCJo0FUM9Cw5AqtV
	tjK4LYEPAdDp9wL7zIug5aBH2UAZetAcHuDvKey6izIx7KtPPwEPkH4aS91K/5+X8VLHX+JjwAL
	A7UNpNCWIxENW5VvnpruOIP3bKaolPG65CKYTsoI7xMT/6hDI/v5AlXCv+hr98FhR3x9yK4RrPg
	Ka6+LKKYX/SkfoNbeAyFAYJxug8YECADTulT4U3QZjh/rpH9jUioswQUj5MolVR72xdaEcFZLr+
	rMXTbwj2+OywSaMLLe9Hvb47x+51hOM+jCxz0lS1uaBPjVkJiookZfNp9mYEM0GpQSnVe+oI8iS
	FABvowVw25B726tOKCE+mevOoV1vmSWz7WdD1tP0v/ZGYJOw6jFzM7ar+GUjqpFivRb8VHryLRZ
	fFdgAQ4BakFrkUTnGiBftIs/c60tZnY8cGYgDtCMLC1/kncVFPzmcTt/JyjHpplGsE7Tp10Vds3
	DTzXSFx5cRir0u+71OLkdf6BURsws1ZejkU=
X-Received: by 2002:a17:90b:528e:b0:3bb:fb50:21d6 with SMTP id 98e67ed59e1d1-3bbfb5028d7mr16903697a91.27.1798702648112;
        Wed, 30 Dec 2026 23:37:28 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm26555585b3a.22.2026.12.30.23.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:37:27 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Finn Thain <fthain@linux-m68k.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	netdev@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: macmace: free IRQs and DMA rings in mace_close()
Date: Thu, 31 Dec 2026 15:37:21 +0800
Message-ID: <20261231073721.2236379-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a365e915-a94c-bc1b-ce3d-bb627713b25d@linux-m68k.org>
References: <20261230071235.1412991-1-0xbeac@gmail.com> <a365e915-a94c-bc1b-ce3d-bb627713b25d@linux-m68k.org>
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

On Thu, 31 Dec 2026 12:00:38 +1100, Finn Thain wrote:
> On Wed, 30 Dec 2026, Yuansheng Yang wrote:
> > This issue was discovered by static analysis and verified by manual code
> > inspection; it was not dynamically triggered. The fix was compile-tested
> > with m68k-linux-gnu-gcc 15.2.0 using mac_defconfig with CONFIG_MACMACE=y
> > (`make ARCH=m68k W=1 drivers/net/ethernet/apple/macmace.o`, 0 warnings),
> > and was not tested on physical Macintosh hardware.
> >
>
> I can test patches for this driver on the relevant hardware. But I have a
> couple of questions.

Thank you, hardware testing on an AV Mac would be very helpful.

> > Fixes: 8b6aaab8c8bd ("m68k: macmace fixes")
> > Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> > ---
> > v2:
> >   - Add m68k maintainers (Finn Thain, Geert Uytterhoeven) and linux-m68k
> >     to recipients.
> >   - Disable PSC DMA before request_irq() in mace_open() and again after
> >     free_irq() in mace_close() so mace_dma_intr() cannot leave DMA active
> >     on freed rings (Sashiko).
>
> This patch adds a redundant call to mace_dma_off() in mace_close().
> Also, the existing driver does so in mace_open(), so I'm not sure what
> you're trying to say here. I can't find a review from sashiko-bot.

Good catch, calling mace_dma_off() twice in mace_close() is redundant.

What I was trying to avoid is mace_dma_intr() firing before
free_irq(mp->dma_intr, dev) finishes and re-enabling RX DMA (via
mace_rxdma_reset() or PSC_ENETRD_CMD) after mace_dma_off() has already
run, right before dma_free_coherent(). Instead of calling mace_dma_off()
twice, moving the single existing mace_dma_off(dev) call to after both
free_irq() calls in mace_close() should handle that cleanly.

For mace_open(), the changelog phrasing was unclear -- I only meant
moving the existing mace_dma_off(dev) call (together with the ring
allocations) ahead of request_irq(), rather than adding a new one.

As for Sashiko, that comment came from the sashiko.dev web review of v1
which wasn't emailed to the list. Sorry for the confusing attribution.

> >   - Allocate tx_ring and rx_ring before request_irq() in mace_open() and
> >     clear *_ring_phys on teardown so an early DMA IRQ cannot see stale or
> >     NULL rings, and unwind in reverse order on failure.
>
> The physical addresses are used by the chip not the interrupt handlers.
> How does clearing *_ring_phys help when there is no NULL check? I don't
> get it.

You're right, clearing *_ring_phys (and *_ring) doesn't add any
protection since nothing checks them and mac_mace_device_remove() no
longer touches them; the open/close ordering is what actually prevents
an ISR from seeing unallocated or freed rings.

I'll send a v3 that keeps a single mace_dma_off() after free_irq() in
mace_close() and drops clearing *_ring / *_ring_phys.

Thanks,
Yuansheng
