Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905564;
	b=fy6nX36VgGCRyg3JmUbQm+czi1hYnYRoDxIgyI2b0Y7k+sGGrOPvlObq5NL0DA2r00SB
	 MSZ/cFuBa2iWpNtQhvL9kTmWjD6xoFSxyVvPadwZdqAP23axQHPoO7qAAHyQrYBB79msG
	 l+MpHrZ3BQYfzCRglfSdPGrzIPZrV3MqXKiTGgTbrkpDeMw8NqbmYaDCq1sxJl6DPU4j+
	 ew5HJUtk/VTbL0QqwkM9mTj7AuUQl290qtMi7i6wxirKSendgSBwlyHQqtR9O84YEk3Vc
	 4KNFqd9Sk6Gj18gGZjyuuojRdOKP6HKJSzfrwuoQ2EC1YypBHInaqf3OillFPiz27OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GCO+MznbENnFDNWwk+p/SYqx6jgbsGCR6+fOm1PCNRQ=;
	b=46SIE3J9NCfJIvNKr88er/2QTJs9eGnrWJ7iGE3dD0TtlkY0uWAIQmNHT433E/SgienI
	 wohgu52sWsGrv9pn4pLp+CoLmvuJ/3C90KGm33KsTbAQzpGhCPYOXMxUzpsxRdM910OSe
	 K5RW3RCKIU9gZR4IgNksFVxic3gBzHnwUrwvL4fk9aSold1fddg3GbXgK+IBO5v/ynX/h
	 rNMchzxn4zPIN1xfmWZW1+fBiKk8RkFEzw+7fNWseRrqemDb8kpTYyGSUxXQN3C1xsTwb
	 vDlVXJ6dU1kHg6AVSccJC+r8gD1P73NuWUtwXB8Jfx5SF7J7rj4Hn/PFDrLVd0U27ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvAP2HRK;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A11606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvAP2HRK
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1170951f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905562; x=1797510362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GCO+MznbENnFDNWwk+p/SYqx6jgbsGCR6+fOm1PCNRQ=;
        b=cvAP2HRK/53NHCA3Flx5Ba3X4P1RBVrXwlH7D4/ea+9UQJovS2wKTzXphdax0FeL5b
         8kfbbSse5G5Da/BtDH9mftFEIQCikovzuac+T4tTNm/s+KOXOqmxinJVc2aS/JtgnnAC
         cE3KpboFFr2lkhqmUaZ2q9mseeVKXHkPDqNQFmJA7GR3EF26l8P9zmn/sinU/0wkXUo2
         hsKJ/UOb3h5hcEOjQ7x0a03B4JV4tP9GEeRbzjIip9h7okyTiiTI4nvJKn5mst9D13NN
         kqN1f5S3HQkuzCS/zcIM5uMoqVJU1alTWj+j3TdY8S4a5YvtQSXt1/SMd2SOa1zcD42q
         XgqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905562; x=1797510362;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCO+MznbENnFDNWwk+p/SYqx6jgbsGCR6+fOm1PCNRQ=;
        b=sRzJ0Il0s8m4DoudruDSaI3/5weuNmZxsefi25W3oLMaCojmsn/HLowFzK1vX8bOMh
         kaVg8GVbMccxmwZZBQ2DxpkwE7Nn4qDbFUyyz919Du0bdbE7jIAfqP4K3QCIFQIrBfam
         XKQf6Czz46HzX1LMDTLxQVf8WAz+FrE4oFBn4WbPyzRZyHssRFmBz1XNPOzi4iviQtwO
         +NFR3zZd15j48Z3E210mqEuOx4WZys/YYZPUkC7s52zFsenTuPrTHT0/aKkB9UqMITSd
         Wq5ecsOyfY+PTx9Rx8XaKgUOfVbu+cOqCHn9+EXYosRvAiFRSWruTYYEc2j/RbKBJRze
         XGPw==
X-Forwarded-Encrypted: i=1; AL+hErHRUDtDQiWL4bDf17WMU7CFyD2QMi92G6HXDnzezkm/aG/xHz/OnwQrH81JQPcJVY+tM0YsCbDRTZ+8fGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlnxymvnPOHPwJaUovgAHYHiUpNPu/lz8d9AjcT4GPL209iqvR
	pEtrSg+ohlE+DsF/4u+8kQ2sJDlq4yTYGzpygqG/DVj7ikDQiSNae4af
X-Gm-Gg: AZFdTZc9tw/MR2hWzJaCYPk8kUypWpNsiBmEIb3NuE+ImV4SU4ucActll194eUH8kae
	kdhz1DYrhaWufxXoYWPeRMPF+sVe1rlYlrxniHUtKPU9dgS3XzaX8psDyNtJWcJ4GJwKkYf9nkv
	YnqCwsXIrWGaKPxFGlAv3lY4SAvS+3toIR/9GxrW15XdDqGUHXQS/YjFuX+k1DrD7mLcMP2VOE0
	ZoVX6ckF2lu1haobupavRQC0cFxQwKwn+gCqD11alvEhJ5YGveCgUzXgXOaJT6Vzd8JzycxJou/
	YZUo8r2JObDC0McpBTzX2aGiH8dS+zEHwuz92EWjEhYzRSbL+ou6fcH7XJObJ3YGYhOti93BbSk
	kwRAbqya25uFgmCpUza0jlrQkdMnDZPx/ANI7+X4vA3xGQYHTCjR6v9kU8d0HusCWW9oX7wJRbX
	EXSKcAAwYGd9wqvuHC5wo5b7AbojveOZHMgc9QexzR/SZjDBaDihBUzRO15rebm5lY5WQ/nxn7x
	zuTfu1S3r4gUxsxuaN1/1tIK2L9NiC4HU0mBZN0vMjXVVe+yDukbTV7sjjlhU4qOPOKclC0Owof
	PqUIoRf/VkInhHd2bxvwhGiOc2yJIg6UdE2HDOInktc0uAUrgvZtEMhEMbrW1+OzwBudsf5O1/a
	+trBmVwXrzYU=
X-Received: by 2002:a05:6000:200f:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4e045f4b285mr10145783f8f.29.1796905561808;
        Thu, 10 Dec 2026 04:26:01 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028a4800csm14029098f8f.31.2026.12.10.04.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:26:00 -0800 (PST)
Date: Thu, 10 Dec 2026 12:25:59 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jingyi Sun <1045704958@qq.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Horatiu Vultur
 <horatiu.vultur@microchip.com>, Richard Cochran <richardcochran@gmail.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: micrel: avoid 32-bit truncation in
 lan8841_rxtstamp()
Message-ID: <20261210122559.6b314ad5@pumpkin>
In-Reply-To: <tencent_1ADCB575312AB284DCE0E3D0FC5A624F4309@qq.com>
References: <20261208160845.4ecfb8d9@pumpkin>
	<tencent_1ADCB575312AB284DCE0E3D0FC5A624F4309@qq.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 19:24:16 +0800
Jingyi Sun <1045704958@qq.com> wrote:

> Hi David,
> 
> On Tue, 8 Dec 2026 16:08:45 +0000, David Laight wrote:
> > On Tue,  8 Dec 2026 20:24:43 +0800
> > Jingyi Sun <1045704958@qq.com> wrote:  
> > > Observed on QEMU ARM32 by invoking lan8841_rxtstamp() on a PTPv2 L2
> > > frame: ptp_priv->seconds = 0x100000004 with ts_header >> 30 == 1
> > > produced tv_sec = 5 instead of 4294967301, and ptp_priv->seconds = 0
> > > with ts_header >> 30 == 3 produced tv_sec = 4294967295 instead of -1.  
> >
> > What date had you got the system time set to?
> > I think it has to be some time after 2100 :-)
> >
> > Hopefully no one will be running that code at all well before then.  
> 
> Good catch -- I did not hit this with a real post-2106 wall clock. This
> was found by a research static analysis scan for 32-bit ~(GENMASK(...))
> truncation on 64-bit values, and reproduced in QEMU ARM32 by injecting
> test values into lan8841_rxtstamp().
> 
> That said, the second case does not require a post-2106 date: if the
> hardware LTC is still at 0 seconds (e.g. before userspace sets the PTP
> clock) and a frame arrives with ts_header >> 30 == 3, the wrap-around
> adjustment subtracts 4 to ts.tv_sec == -4, and ~(GENMASK(1, 0)) clears
> the upper 32 bits, turning -1 into 0xffffffff. Switching to
> GENMASK_ULL(1, 0) fixes both with a one-line change.

The code ought to be setting the hardware PTP clock and saving the
associated 'full seconds' value before trying to make sense of a
returned value.

Given some other constants in that code, just using ~3ull might actually
be clearer and safer.
To grok that code you have to mentally convert all the GENMASK values
to their numeric equivalents - which (to me) is a waste of time.

I didn't look at what the code that reads/writes the PTP clock value
actually does, but ioread/write (read in particular) can be horribly
slow on some hardware - and it seemed to be accessing phy registers
which are even worse.

David

> 
> Thanks,
> Jingyi
> 

