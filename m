Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330910;
	b=SflYwPZnfNLwO04KSraqWhuc9ujzdFZdElOYf+cfb1374zoQG2aHDol6pNRxZwILMOaO
	 ifdEUEA+SGBiDeYVB/GBFuv6LrMuk7zhI9ic9tNA1uGaUAdm79mq2zss/e1+gtgXM+m+G
	 FSaZELkD+C7E5vk738s+Zttn0kPwucW6qP990mNnkP/oMBr1HATEsrF34/DThv8Qjd/Hy
	 VjtdhNK6/mwAbp1FKYYVPJ0OkO73nLW3liKyeqvnIv0aTboo4tspb6VL5TKdlmAMzIvcw
	 ISJo1zf95UbA7KEK8HVlaUjiF7qCThGWYnufRnUvKQhdnpIny2vT63zBcU7ujw/IWTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FQCVlgt/G34jJwgBskVbirhldNIs6m/vCD1Xn8qqGPA=;
	b=4LiqXmb/KIS25EIMcdEIeRlqy0L+n9jyrvJv8DOVA7k4MdOEDtOqeYFPJ8TmB2iGjWuF
	 UH6Jpzd9qr+I7ki8CFu0QPL2CKPD90huVX8WZ+S0f+pcjCH9kASbuen3fwqqIEumiS3hU
	 0hw/7M8sMiXKX9P8rpK13IV46tjKICs+d4RLu/BIqOvUn8QSMNyXgEPIqfndpgO9axuKu
	 nQmiEeqEIq7MonqTYAyGynOkGdxYp/UqsszDALXTu1AQiXxm7bnQO2m7tYJt5D1DETV9q
	 C9N+DC8AintPWv4BgpzbPVcfp4rYZGIrXD1kfK37iqYoNG3ReIGJ0rJNm4Pv7v8/Fcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIAY7HFF;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EE1606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22EE1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIAY7HFF
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd81927addso5316395e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797330908; x=1797935708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FQCVlgt/G34jJwgBskVbirhldNIs6m/vCD1Xn8qqGPA=;
        b=WIAY7HFFg6Wr5eKqJ0i1VbzBFWHom02RgndcZ4qbp5ziCl2GyX3+mXPC59CuSnYG6N
         rYUmUXyeUAE6lHGWh4XgtoWKgLe35Q413fFl+DjjoiIXMYbBmuirEgzgcD2L4jlKOv5Q
         ywzbJB/CM3W7f5hUxehIxWIFMDQ54i88d3hONkg1/t6xZjTbCqoKc380/7MvH+5Im7p+
         bKLoTow7lR/1a+mHtCLxizxACQrObbajD/0QLc++ORoWCD6A6E5Dh78P4TgPi5cDZ/g/
         y22Xl8Yph+WsxvgBXJPhlbZ74XfkQgZDWxTvjH0OQDJHa+bnxg7BW/wrVRNc7KYWca8L
         zZyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330908; x=1797935708;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQCVlgt/G34jJwgBskVbirhldNIs6m/vCD1Xn8qqGPA=;
        b=OSwYh9F6ag2Hts73G+1SpDYitw0yO4LpSODfmDB8UKWCpGoCBgBn5Zdqo681u3sF89
         cSf3M9MzSAVAHKZPyGqwQppPSvfpwDauB5diQwk9RJD0CLS8TMJKK8bPMLHeVay7k5Cp
         nd1fRC7EUVtwSdYQhyVjJWvIyOVs4thm570PTxo9otHi4uiaM2nig8oTX2saJCJxj+Lh
         PAtUwgaxaXVlTGby7SyPjlav4/5FmSX3K7Ytczm3SYLJuX2XnJgL7v60aStH057LpBYW
         6xB+6mOz4wdQPaDSRNI9BaUbhG2SpISfqtsDdXvq4tdzbQppC8Ut9HM6piTH5kswO7x9
         xKkw==
X-Forwarded-Encrypted: i=1; AL+hErEfSuf+v7NFaDoQsodE7XfrVt4Ih260/FDeODMd8Mol7pCVD8oH8Rzwx4Xib7V0iEQSMUu4JszYKEtemAY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hpt6IM6V3bps99VnF/OccrAo/CwO7PhIwITe5qU0EzSqlfnyo
	hxA395fjve3IFOFXVzAdNiIwoFZill4t4R2e1wrwCJXcPix4hyDcw+c=
X-Gm-Gg: AZFdTZebKPqskoNMgt3rNqbOIHEqKtWkeqJC+T7+t86xSQPp6wMrWTsa4uZEooh934M
	wYa28wa7KbuQlNiQH5NanErlVFfnVhxR7V4/SYjNLcUu2YB3VKJWP863KPNQPmscOCyigUlqkGO
	Wm7TxiuPmDtfn32jS9zMi7aiVNiYjF0anfSeipCOT/6BR33XJ189VK38GpxtV3WpBrcthG8Pj3K
	MHGl7BpWbvj+90f1dLkglX0plU77F1ktWRp368e9enZwfbzgSQKqEqpwpFYIb3J2ZFW73RoWO8/
	YwZbJ9EaR5Qqw6zLEvxVLAfp15lZNbf86L1vo8E5UZtAA7qHqxIXkNZWCdGk8Q8QnBUA2XbYHw4
	OdwO+LYZMshqqiEd9vGbHubdJine53Os9CtlLoMmia1F2upjlnWy7guiVV24lNvap8dw2FHOQPF
	HfoZSCQhsXvuLKYPcrmFEDcUoITY187d/Nv130ivsJ+kDx6zzmcYIC2JS4yyJgd48QeLvDoO310
	WFybfAb5ZayNalLSoGuoN+8EjqChVQhaRoSIE2utwUPuNxxYoZMN+4/ZRfqmDsGN352Ed29GG+j
	35dvCRFbVRSHiCCngGRP9z52gyekhiqn9e+umI/O086j3wFEv6iQkTJnYebuAwul7USqQyuBghg
	7GwZL+NssstvOr/9gV82uFPlG+bnjVp1LRWXzq1JI
X-Received: by 2002:a05:600c:1d1e:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bd8c4ee649mr28520235e9.26.1797330908353;
        Tue, 15 Dec 2026 02:35:08 -0800 (PST)
Received: from gm-5411 (host-94-89-17-99.business.telecomitalia.it. [94.89.17.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edca3b5sm2726550f8f.44.2026.12.15.02.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:35:07 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: francesco@dolcini.it
Cc: andy.shevchenko@gmail.com,
	brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 1/5] gpio: fxl6408: Fix reserved register access and disable burst transfers
Date: Tue, 15 Dec 2026 11:35:03 +0100
Message-ID: <20261215103503.10580-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215060043.GA6383@francesco-nb>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-2-gianfranco.mariotti94@gmail.com> <CAHp75VffHUre=AeXp3f5Xb9mVTH7=sKBW5+fuv+WWY-w+dviyA@mail.gmail.com> <20261214203913.140479-1-gianfranco.mariotti94@gmail.com> <20261215060043.GA6383@francesco-nb>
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

Hi Francesco,

On Tue, Dec 15, 2026 at 07:00:43AM +0100, Francesco Dolcini wrote:
> On Mon, Dec 14, 2026 at 09:39:13PM +0100, Gianfranco Mariotti wrote:
> > Yes, multi-byte writes actually fail on the hardware with -EIO because
> > the chip NACKs after the first data byte:
> > 
> >   # i2ctransfer -f -y 6 w4@0x43 0x03 0x08 0x00 0x08
> >   Error: Sending messages failed: Input/output error
> >   # i2cget -f -y 6 0x43 0x03
> >   0x08
> >   # i2cget -f -y 6 0x43 0x05
> >   0x00
> > 
> > So when regcache_sync() tries to sync 0x03..0x05 as a block on resume,
> > only 0x03 is written and regcache_sync() aborts with -EIO before
> > restoring 0x05.
> > 
> > I will include this in the commit message for v3 so the actual failure
> > is clear.
> 
> For what is worth the original FXL6408 chip this driver was written for
> just works. It seems something specific of the new (not-so)-compatible
> chip you are working on.

I tried the same command on another board we have with an actual FXL6408
at 1-0044 and got the exact same result:

  # i2cget -f -y 1 0x44 0x03
  0x1b
  # i2cget -f -y 1 0x44 0x05
  0x1a
  # i2ctransfer -f -y 1 w4@0x44 0x03 0x08 0x00 0x08
  Error: Sending messages failed: No such device or address
  # i2cget -f -y 1 0x44 0x03
  0x08
  # i2cget -f -y 1 0x44 0x05
  0x1a

The FXL6408 datasheet also says under "Register Write / Read" that the
chip does not support burst read or write modes.

With the driver as it is today you do not hit this because normal GPIO
accesses are single-byte, and on resume regcache_mark_dirty() skips
0x04 since its value still matches the initial num_reg_defaults_raw
read, which splits 0x03 and 0x05 into two single-byte writes. Once we
drop num_reg_defaults_raw so pre-configured pins are not mistaken for
reset defaults and skipped on resume, regcache_sync() tries to write
0x03..0x05 in one transfer and fails on both chips.

Best regards,
Gianfranco
