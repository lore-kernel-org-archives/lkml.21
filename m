Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615332;
	b=OLAKftq260LPREKXgNJwBKDnG8LnJqtRJ9f4hAExK4x3J6JvKZ/Pz4ZPxu6TCfIJFT0p
	 OlATK1FWPJC/0yNyT/QAcICCCy7xD57L7CV2e8KXKYt63d1rSpFFcRsfcIU3ZBUNQSxaw
	 e2VCuDrsVTH0y7Dor9ftTOysEIR+uAYn5VQ5jDAIHhA6UXcJxIzf63QK1cYpROtOd7DxQ
	 i3zepi5ddHYgaC7STc5m8CpmI2H7C0174BZtkSv1GGhwrOv45GRIpPXUO60RHZrIPIwZ+
	 lSjKNwOA8W+zdBHA8Uj9k0Qf4HKlzufvJDvAEGJZci3c/spUyiHHrsI+TzJtNjiGkIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=SeR7cAVFEU+mE2sh+a7rC/+gpbvA1CbCjUF4B9asV78=;
	b=rtRk/ZUbspbtSStMe1W3ftMjB+9Y0jhigiRRtM8UPEnCIG7CvzgWr89fKgvICAprAFpL
	 BQ6nRCf9+mhiExBMrHgWp3zhPe5WLySEhtPwPX48oRoXY+xnsOKrM7sZEcw2pHIRq8lNC
	 iOzyb1Nor1Ji+v5nC5lTcWCpeZlugcps/xP+cfEKGzFyRCkPqT9KC4hvCWJt3dDi3CR26
	 HeYjXCkKCR4moQYzWDcm/nLt/syJQuS7taqvFNypeAdUPSr0sp9/nrxDWV2GgQWRrAxdI
	 3CawQ3qtGNO0ckZP+zwM1Noa6qdk0uZHzphbir7IYsD4o7Xxmo7bKTjNe5JU4ik3QaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DLH+fgaS;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9394E606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9394E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DLH+fgaS
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921e1950a0dso57783726d6.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796615330; x=1797220130; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SeR7cAVFEU+mE2sh+a7rC/+gpbvA1CbCjUF4B9asV78=;
        b=DLH+fgaSbpV16yqBAQYF96numGj24JUVgW+Em6Ke+dUr+/V6z2Tdoa88zzC0fESo+E
         Z/lqqSgNwskxO+LYitZEGX91i8/0W3Fw3aZuSoOLxQq5dPKDKbGBk3FAXo7+IRDwscfP
         lhm8GromHayUpHL+mEl8KG3r9gMnntsL6HQLm7Z0H0+yizBHuFGtrkZmonN7W2IUobrh
         4gldkQxCJtiPw12gUmGdFQip3Fn/8LGd0+c9lVSSzdodWsHt6ZDh6n3f44U8IEul1qn2
         fQwD+IiExLIjPys8n4W0rePpOlRWLxPdQy122kAwRVwIkXqDpoJlsnm6+Q/BG4ygtPDV
         V5lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615330; x=1797220130;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SeR7cAVFEU+mE2sh+a7rC/+gpbvA1CbCjUF4B9asV78=;
        b=OMfHwseGGr+D1AQIBl1p3CaFOsgHjB19/DPOKOl4P5Fw5f2ZJFCoojOq7ckdS2sBAe
         xq8tmeODPe6myLG6V43+czOC/hmXjiKjVXcxssWWZl+DIcvy7M++DT4NgZa7ewtnUNn4
         Ovvf6DZQRGZBpUFx60Qreb3nPEt3/E1G3FFSzYjHZ1ZAH2ItKzu+q5lDOO1GpWNwbl85
         Tl+fcAV3GEmDoCd3Q6Gl9NGA4o1NdjeNOsuZgB71Q7PrfVefRqsNN/QfadZ+lBP8iQ7q
         bFKq6qjZKTYqApQrlC9tab4PCmZ4IKGd75kG7nWImyqtiLQ88aU4uqIHw3XQEHbLNzua
         5Fxg==
X-Forwarded-Encrypted: i=1; AL+hErGR3oUDa33HhxyaJkvsK/zFdbeH7QRX3tBRhfOfTs1I7PNrVUoqrIKE82dhGRQC4/0V2H8tlgpnU1bNG3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKRM8f5jXrbGRT3kPuc7+P2Fkzpli9wGdoG0/5/KwMsFGa5QCp
	ufgE0raxFQzxXeck3uFW5CSD0IJ0wENlI0bc7RMsbQdE6K+z140SKygqZu0+bAFDK+qMB5SSttC
	hZcAc7Q6iuw==
X-Received: from qvblg22.prod.google.com ([2002:a05:6214:5496:b0:921:2999:723d])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:1d09:b0:921:da51:8a7b
 with SMTP id 6a1803df08f44-921e244fca6mr145354216d6.17.1796615330428; Sun, 06
 Dec 2026 19:48:50 -0800 (PST)
Date: Sun, 06 Dec 2026 22:48:49 -0500
In-Reply-To: <CAODTFJS7tA6YM-Kz1hnT-KJzUp5JGSgXZsApM2emATFPzE9WRw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129134257.2722047-1-montrealtango@gmail.com>
 <179604633086.3146.5693012654455711524@kernel.org> <CAODTFJS7tA6YM-Kz1hnT-KJzUp5JGSgXZsApM2emATFPzE9WRw@mail.gmail.com>
Message-ID: <willemb.25e7fa69a35a@google.com>
Subject: Re: [PATCH net v2] r8169: recheck the TX descriptor after a
 vector-map interrupt
From: willemb@google.com
To: Vlad Banea <montrealtango@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, hkallweit1@gmail.com, javen_xu@realsil.com.cn, 
	nic_swsd@realtek.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Vlad Banea wrote:
> > - [Medium] The fix may not close the TX stall it targets.

> You're right that the read is not guaranteed by PCIe ordering alone, and
> I cheecked: with the burst test that shows the stall (19 TX timeouts
> in 31 bursts without the fix):

>    register read (IMR_CLEAR, ISR_VEC_MAP_REG or ChipCmd): 0 in 217 bursts
>    udelay(5) instead of the read:                         1 in 155 bursts

> So the effect is probably timing, and the read has not failed in testing,
> but the numbers do not actually prove that it orders the write-back.

> A fallback that keeps NAPI polling while the descriptor looks owned does
> not work well: at line rate the second look finds a descriptor still in
> flight in most TX polls, so it would busy-poll under load.

> The robust fix is to stop relying on the write-back. The RTL8125 has a
> "TX no-close" mode (TxConfig bit 6) in which the chip reports completion
> through a hardware pointer register (HW_CLO_PTR0, 0x2802) and the driver
> never checks DescOwn. An experimental patch for the RTL8125B gave 0 TX
> timeouts in 93 bursts and passes my other tests. Since vector-map mode is
> only enabled on the RTL8125B by my RSS series, I would propose no-close
> for net-next together with it, and keep this patch as the minimal fix
> for net.

> Javen, does the RTL8127A support the same mode in vector-map operation,
> and would Realtek prefer it there too? I have no RTL8127A to test.

> Vlad

The reply concurs that a single ISR_VEC_MAP_REG read does not guarantee
TX descriptor write-back ordering under PCIe (0/217 vs 1/155 with
udelay(5) does not distinguish ordering from timing, nor does it separate
the un-flushed posted ISR_VEC_MAP_REG clear in rtl8169_interrupt_msix()).

Because rtl8169_interrupt_msix() clears the ISR bit up front and
rtl8169_poll_msix_tx() re-arms without fallback if the second read still
sees DescOwn, the stall remains open if a write-back is issued later.

The commit message and comment still claim the read guarantees
visibility, and recheck triggers on any in-flight descriptor rather than
only dirty_tx == tp->dirty_tx (and is untested on RTL8127A, the only
upstream user of vector-map mode). Please confirm the hardware contract
with Realtek (whether TX no-close mode or a flush after
rtl8169_clear_hw_isr() is the proper fix), fold the sinfo
testing/discovery details into the commit message, and send v3.

pw-bot: cr
