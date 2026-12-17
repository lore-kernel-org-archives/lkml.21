Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534617;
	b=erCYIWq64Er9kAhxLpCHzKHqX2euMcA40spOXA9FMYwlHxJjtka8kUZUwghcBdjYVqrT
	 bAlJctg/AfOPFgSDjoeinY3DOWDYUKcWWL7wZTqCPPSpPWB24BSZvB9O58R30xI+Dx8jF
	 lSlh9KMMAwYeWv+R0kBKk9aJEDiVb65W5amicQEXmOB7qNgU5iV0b5vOlF0IT8c0FT2E1
	 mqWbQELJ2HgKd84j1BaL5q5JvvZIoorcQqkUzQIeZf/WQjNgykzrOJCbHwcKu5x+UQf95
	 Xx1pZGYwV08ipGCzQAouaVYnGZ6dFFrHMK5H/eU9RzgsYwfa4CrN0bOBgSd4oEcPGeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
	b=hMkdnqxd+PL/S548n2W2XnrQt6Mw3OgGn0lrHTpK5x1a+Ob6Y5X4h9tTAVkcDm1Z3Asn
	 BbbBK86QErlRbaOOiJ2075WxJZv5N2CayIGj9SgMHPwjbpC+q6xAz7vq1O+hJ5ePW76on
	 E6+Me2lQcSIKlHvDDeKHn2lZjim6LpU5inc8xpkm6mgDi/rmws/z4o6l4uKKcuUSaQv9v
	 qyGrq131tlkMtvlu83vtETjSkaYBDOgvYEdYUcT1ebGhuydrPaoU0+dDR3WMTCB6kFNPN
	 4x4ZXsqJhokOB4l138tub+A5Rt+vI/AFeoDTgxT76jcpQ+clWxMcgRlvLowL8fzoJEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNW9lVCk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035AA606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 035AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNW9lVCk
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9a17dd36cc2so325462241.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534616; cv=none;
        d=google.com; s=arc-20260327;
        b=aJVLecd/0TmEnDhGD6SoEH1323Scf6ZYmwEdFyKttHl8ImhzIk3Azo6aIH3e4nJxHT
         k0+Jvqe74t7Abqx6gwNy7j4beodrNHDd4kBBMR16ftfwERL78k7R4HYl9V8Jo4BUSfR4
         P0oq/G0gVuZuL57NTFBm3XRc5ZiR2ai4TJihXAk1RcEicLWfiHXEjbztUD6MWxCzCKom
         kdA0gqxuUxPm9g5egcLZK3cOqBXZnCn+/IdzY9ONcFljJL7no9eODCjOmw04VfXvSiSj
         4Rf5thQRENwiD0zmFbBsU9t+o82BdHqtvVoHZp+AIwRercgt8IwrQIkrh0AyRwt7a981
         H86Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        fh=qbocAGG4ygNEkXgIac2KWH2+AzbHaoQs1eHOzZlWXc8=;
        b=iyGu7S9KZSvsXJwxd9q7aFFJou06lHw/vroT0FIKVB0BDIE15ArHlcJMFkmwDcCI8S
         AMJczxK7Wz93u469oOjbaWYMOkbOsPr5C8jqYAbO1+5EEU2kDS4frtgikBSSLaBd7wzT
         bBweyaymYGMvWhcmD4rDosP+LMtlP+fP//bAwKvZH9ovEaU5/ZMTfLViU5c31gn8vAX6
         YA+wcr0DzVlxsmaCxRj4IZwZopTxlRg/3IdryJ5CgSh/inY9k+yg1dd/xDSKQSiLej5e
         ifKTP/PAfl47tKdOm6F+uJ3RSLZuY5+Z9B1/j5XxW/yUivELdeFbcZG30D4iVqEHkYk7
         VLSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534616; x=1798139416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        b=RNW9lVCki5BxbzrtB63nn3qV6cfvJfiDaiQFbm3lQW3RKNdhGn8LWSa8LUywFLSUKR
         za3f9cqbOcq+XifV912Q5lGKRfumnKCYnpiNEdvMfozXJe6EQy3l317mts++Dia3fbf7
         5U4CLGg2G7xNJywbAQPxefFfc9SZ0TRR+xAur/kjHb6jOVOUDKAs5HC3YaPIjZQgDfFF
         1TAlVlaEg5pYOPEH3BHI0BAjYjuRpmX0oFoZeKPw4Akwi3Xfcv7nA62+1/RQh4tB2q8L
         MGWiX8r5r4TQ9r0WuNI6C0WahgsYILdKjfh1Wo7B0ZXgUsCymV8fEHECWV3EZXKzWsuL
         cTew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534616; x=1798139416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        b=z/j7KHE0hZmke9mLrNmAb+TwEx6uenbkHoljdP5YfJJvKfiOKFBgPk4uAaFEWGVTCj
         zkrazGSSq0ZpPEpPE9dMgBpq2lk+HaAk2g1K2BKW+aL/w4DFctVV1qmEBPdwE8I8+1Dt
         wddQlH+9iaemvr4WG4f9+XbtpvBQh+xrEAXS/9GBif1wWGvaDIrJEYtQYcFxuBtPuaSU
         UQrFZG/DeTNDIwCnRXP/ovst2M//hqvB5cljsSQZmu2aVBWz77yG6/FL3oab1xtc8goe
         ItnlcaR5s+GRy31Z1ZsS92J4aFXyijpD2tk84StkeM+zbIbeg+keg9Br26meJ0XS/fMs
         be+A==
X-Forwarded-Encrypted: i=1; AL+hErGTKLqtEGleCLaxwCI1+Jz6rN6f2AowOMd1ILzxyJrw3FVsUKzAO2j+wm/WaDthy8pMsxP16s8I9pDsS3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAQKtDwI9y3xZPwoUFAMQ/OvW1/eYpR3zP484EBkwvzpkQ0K92
	VmTMKBxnPeW1yc4HbiddEkvvfml7c0OR+ecYPEkLpzpTvEzyB8rb1kFrxAeHsQJPPtN+PuaJM+o
	qdHjs95sY4Ep+9Hb2ngyKf+IWgGCDthk=
X-Gm-Gg: AZFdTZes2gfSGzCPd22KvOCwqMf9QnvN5bA7Dbe1yTItVdV7vWaMXkF6/AIFdSNc1Ac
	TYqbUVNVE3Vi07DFsBKHzyXogQftH9AkcpuzYAmasMyBSPs5andpjSSUma46ViI7keCw0PNG8CI
	SO9G4qEKB+qz3WJPygqKyAAoKxtnymj3zwVpoUNjKGrykoqi7rOvWLagAPIFgGjp3B+UB9U5u3h
	QiuRACTzcpgH6J8MCam4QzUH/YctdDTujIrO1x4ypFzdE9HiS2rT4Do/N7ORv7AfZ77XgM2Ixnm
	E87ebB0Qf9FVkDhNXkxv7W4q60YUv6tXN8Z+w9BQ+yu9nRgpbGpri+7ka3igMBmHGiaT3j2D8Qk
	IB627YLTHQCGqsD5gD+ZBvGS4B+45HvBuv0DCkacjAlKYckkQgmac5LUKJNUe16pe23CU7xGceH
	xEeQ/W7yTzXOoxumvCFMVcFBRfn8yBbTns6wg4SJHY+K9eXlurGgb2NOWVdbQ5yMW3EYn2ytjvU
	rs9PoQtdUhepQ4YzOIy8CSSW3FzHeMQlPwbThb+V9G7XEmx8l5u
X-Received: by 2002:a05:6122:8f0d:b0:5f1:a88d:c159 with SMTP id
 71dfb90a1353d-5f1bfb63fa5mr1845027e0c.5.1797534616012; Thu, 17 Dec 2026
 11:10:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
 <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 12:10:04 -0700
X-Gm-Features: Aa3M54okbulSmajx1LcVjzePrdfM7c7IFXmDtkngKLIJaWsc4r13rAh_PtEDgS4
Message-ID: <CADvTj4pswFZkdpbJdU4gzZdMo_tXAfR5WLuWcgaxYKNb+VDprw@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:25=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> > This seems like it might overlap with what this series of mine does?:
> > https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-52=
36b215cfdb@gmail.com/T/
>
> Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
> H616 patch, but without the RX trigger work.
>
> The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
> reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
> A523 setup as it is, with only a new compatible.
>
> Would you like to add the D1 to your series, or should I send it on top
> of your series?

Added D1 support to my series[0].

[0] https://lore.kernel.org/all/20261217-submit-h616-uart-fifo-v1-v15-0-619=
03c94db4a@gmail.com/T/
