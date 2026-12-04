Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796342750;
	b=WuDM7v+pbYJOkXuUiUG+qCAFdNO+LInEGTdBPMGiXVLCAQBSXbD1tl2iNdmFpG8uDx/q
	 YzuEz+/PufSNpDmiYxdIBCLeHH+8rkvCleamSi3GW1uxwO6HwRyuPwHzMUa+rnoaIrJOB
	 GT+t5uDFXv9gUQbHj3MFe3f8ZPNpqciykPtIgguyGlkGbGPtsjgGLodnxVH4wQniFDClm
	 dYTfNh2zRR2IxJPrzmhlw4a+U+4Uw6qMg4Iodzx0bjbynxn7uQN1byp+EHng7HC0/vFZD
	 OoGuB6lEySqpexZcxxJPV4CDeYzTy0R2U2++kDhqbz4WcFHL/VA/9npfZLg8ARjp44w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Yswm+8W7QELR4IglEzADmmMmuJzL5g9IRSkILsE/Oik=;
	b=J4B5AzsY/qvAnf95K/QPCmqoRr9MD7mkRcR/okZSbELE3I6fhdoxlmGBkCWbd/0YG+qr
	 NA7jJA01sSal5GaO7UqTy4PFjS2UYXo1Tl/PH1y9VLBJ2FfPaura++gQ85crsDoOyNjZM
	 ftfrTDwRjn4TRARCGZep4rlnmKXnbuWvRjr/j7Eokexn+M44LXuFlbGWjZ6cJsCC+TZ+k
	 MMDh534SP6/Gc5mCvroKYmfeGKtBvwDrG5q5H4SfOGqlfwK7ebUGxHu8uDA+6yW4URkbT
	 msn6ICRed7ezuB19nmp8l8+0QyCAujT6laTETISXVEvpo/yIp0jvrLTcnZ0blBu8J8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijGYVMj2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33A8606A33B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33A8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijGYVMj2
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so470064a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:05:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796342748; cv=none;
        d=google.com; s=arc-20260327;
        b=JctG4B+pT/rYDa3Y4O3L9gVLYzl83LELG+ByEYnyfq792wgxz1EToIseJMrVYbud5T
         rRJ5id3jsxoslvJmvz88Z22YkX2pS12VbpOTEJyiSFJ/ADQsboi/LviTaV59zA1vVufP
         KSP6EqXSYTEnAipd4FN+HpaDsC28Px/zcY20J9mHgWF20REFdtmqANIWvPjphEJ3oFtH
         EGJAi+YOUsaeR8Jp1VyTzRdp5DbdUV/+4nFXrmL+IlBoC8AiMjK47YLNELqKKFcTL16M
         T/WD/7sccmGBWZ0lhVppaXvrBU7L/6b1OoiKamw3Nb1BXK01OuwmuSvXU6FAzhOef0KM
         B7ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yswm+8W7QELR4IglEzADmmMmuJzL5g9IRSkILsE/Oik=;
        fh=tLDtv6XAcz8v2bxmIV135TJ23rvPCqBYQjfeEVOxQo4=;
        b=qG7UE0p5ggqW6HQMoI66tzewb72q9LxN8GI4eNqAf8luhx+8JQVN5bGE/KfSay3p4t
         N3cJAPpzVJ60na3DPkwnW3Lj3kHuQdLhiJksflVkipJTkhERgcMECGQqK+LrJw1ZfEtV
         skD/juz1yqi5blQsSpmlYrk3k/CR41Nf6ycfAIEFjkbeZKSKqdrABeG1e7lfBQ3wRigr
         tM7OMcVgq31CIWHA3WxmcZpOh4ot+wBVFwjFln67G8x39gvnKfuu7zk2piNMKWVzMXVk
         MNEvKHlWfrQkvFpZxy1rjrMXNaUnbmpD5lAwBUKRyYkXdu6lGx6wV82BeQdG+rzpLhFh
         t5QA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342748; x=1796947548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yswm+8W7QELR4IglEzADmmMmuJzL5g9IRSkILsE/Oik=;
        b=ijGYVMj20D4GVMpNdwlXZSzoZ/00R/qYvC6xce2xrHPz1+C3qP3B0/2XRsnvoQSfKl
         nUDaxRvXlInWbFfhRfIdmbRKn1nlMI6YA4zlfYSh5hoihhEL0ETkC5tAs8SYKsWtg3I/
         rr77cIaHTvozFRUzXDBKEauUHo3AMg5/04pXEUL13XajRJ9yHLE3ujTwcmnWSCJW10C4
         qO5w9y4fn7LNyTjyDPaUoAqXgsePgef/LqadG6lUKUggnz/tPH5eAeIRCGHl9sjAmV31
         qNv+lw38m362+M1xMGkLFeoL9coR4C0jCObEZaOoL1FNLEY0EmQys3EHvBQ9sMew1B1v
         oINg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342748; x=1796947548;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yswm+8W7QELR4IglEzADmmMmuJzL5g9IRSkILsE/Oik=;
        b=u7kZGDM4jyQ8mTWJdejtdL/+0kui0coX6dKWbcIGl3GDr37GdXu3h2+AiAJU4w9znh
         G6EPfK/81n8mgJfwYO12rDXphVUmjjF23b4GKGflrdXqIKfabmNQu0blCAIGGu8IIEcC
         OCSRUqdI4pKwEHAessA6mXU/j4izclfvokj+4YlfttE6LSFj2ri/ErQ9RT/Xjo2uEbA5
         7qOqR7irS68DPjH9Q/Y25j3PnUFs2p4dV/2twE9XHRn4GNDE5t3qgQI9C/p870jtHTSS
         NZQGVByAlDNLAhVmaLqIStlG2+l5WcaU1z8hQr8Syl2GJtbbBFax0ZkwZYHN8SM2pSxM
         F+lg==
X-Forwarded-Encrypted: i=1; AL+hErGKwKFk32xJAtWz9a3SfcOwSiQBUtJybNYtZeGfhihv2KExGHJUatohPoneIbP2hkG0tIBoUV/idgR3KVQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nYD+HCiJKEJy65kfGBBr+U9Lm/FHt2q/DkEG8hYub02LS4LHm
	IuhC3kYyycLcMvU3DxlRPCxsJ/pdY93TJU6XlmUMddNSTx3HI7ylukohxLhNk9yY6sRX3EjSArl
	1HziaSFTqKrqoQP+Vud921gJ+gdONT3M=
X-Gm-Gg: AZFdTZdEGNa82CbaFRZWcjipmbm0MX3o5mM3OHJJADqVzEhDZLgF2K5AV6JM5/l6Cor
	XVCeNoQaGiyTliRXxiytmF5/9sacl9NBXEEJ3ZzHch2x7bH4A5gwm8u5FWd1fDmjx1bu3XnNO/O
	YHdMLxewusRdpHlVWbc9w6xeRtd+v7dViEm7jk506aeqSP96BYQuCX41jEbp1L5ZZ76AOjL2BcL
	88GRb7CP9I01ZZwnFJpXL18IOaIJ8lxLZ7u4bx6iLuzD/v9hicdDdnxvjbh6f9+M6rLlKZNA1XS
	uzOmsam8QVni6yzoPv3iGHMG7MMsdjLzYHCbzsaVcWnMopC2i6vp+8WHXry1beMBkTCL+YoO0iV
	LDajd5up/Kh3rXqrHmT2U9kTuMl3tB8SksSldgsWHvLV7n+MD4C4jVI/wKgqOXH1Po+e/Fl7Yfd
	qCP7fQU5zu9Hq9n18C3xDPnuUJpsPE4PINiwMHdzUCJT0jUgaxxYI3J0CDX6o+A+NWDfh4MLON5
	8Lb3XpN9V/Un9hfR34OSUEHK7uk2KxocKRu3ZMMsy5oDz8AJw==
X-Received: by 2002:a05:6402:c9c4:b0:6ac:c1fc:8a98 with SMTP id
 4fb4d7f45d1cf-6bcc225a1demr232302a12.42.1796342747686; Thu, 03 Dec 2026
 16:05:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203205606.3905705-1-lee@kernel.org> <20261203205606.3905705-4-lee@kernel.org>
 <8d62ea51-d733-4720-b6ef-96ce81a3cbd6@lunn.ch>
In-Reply-To: <8d62ea51-d733-4720-b6ef-96ce81a3cbd6@lunn.ch>
From: Rosen Penev <rosenp@gmail.com>
Date: Thu, 3 Dec 2026 16:05:36 -0800
X-Gm-Features: Aa3M54qqN0EKqUBZxlTbDLNiyMKkHFN3UDjNS6qar1JZdxrVLNmNK3vFAquXYvg
Message-ID: <CAKxU2N8KdVR34K7nM68D8m5UMHkE4bpsW4OkCfYJSAdGO2ns=A@mail.gmail.com>
Subject: Re: [PATCH 03/10] gpio: mvebu: Clear chained IRQ handlers on unbind
To: Andrew Lunn <andrew@lunn.ch>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jason Cooper <jason@lakedaemon.net>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:11=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wrote:
>
> On Thu, Dec 03, 2026 at 08:55:01PM +0000, Lee Jones wrote:
> > mvebu_gpio_probe() installs chained IRQ handlers pointing to the
> > devm-allocated mvchip structure, but neither sets suppress_bind_attrs
> > nor removes the chained handlers on unbind.  Unbinding the device tears
> > down mvchip->domain and frees mvchip while mvebu_gpio_irq_handler()
> > remains registered.
> >
> > Register a devm cleanup action after installing the chained handlers to
> > clear each bank IRQ handler before the IRQ domain, GPIO chip, and
> > mvchip are torn down.
> >
> > Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoC=
s")
>
> Does this bother anybody?
The issue is, Sashiko is enabled in most places. If not merged, it
warns on other unrelated patches, preventing merging for small
obviously correct patches.

It's very annoying yes, but there's also a lot of technical debt.
>
> https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html
>
> This patch is from 2012. If it did bother somebody i would of expected
> it to be fixed by now.
>
> Linus has been pushing back on patches like this, and i don't think
> stable is justified here.
>
>         Andrew
