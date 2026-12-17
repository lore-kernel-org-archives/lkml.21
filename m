Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530279;
	b=oXT8nLX0zZ0y1GH40s6tigfo+qe8e85ByPF5tnszJeUbNo3X1JTnvxt+Opee1hMrWspl
	 wOOaCODmqQBM8AQPzoGvDnQQfCtadAh7gxpsHrEga6lBcCMwMn7DKOKST1xJzcSgHSmYX
	 F/sGWCBA7NSvA9AYR1eKALDGXpX5D+mWooK+EkWeuwiDg0YCQ/xAuotO1yltut2LQjfzx
	 sGrigN8dxtPSiLnpo1K4GTe5sjd3VoFeUhIleBckHhvAAXYE0/Guhj2LV2GDa2UmcBKAR
	 I4GXWd666H8MZPmIsqGd3Sfdr3zOCJFpPfOJQS9p1Rh6bAEqbhRAk0LUXRHw8YSPUKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
	b=whN9UEHEurZ+B8YH+OD4bJXVf62DAZ3uY++dLrKpUzKNzvJe4cOBm6jAUmTxXWS/dSYy
	 cXEMqiyaf4llnA6GqAxVhZvI05xM9GyTph5nPfYYQlEfhARTqDYymv20crIWpF5lFSTQp
	 w47Lcgz3Ugg7CH9KvvdhmBAdof+5Qi8V8ojFROUQbsTR4AYfTKzgElYOU/4gdSgz2nBhI
	 oqSrLlCXZYAdrA4Qv9y1OdoWDEZjIKdbJ1eoQXBa+wSkq8PZ6dMQcvzfLhVjoZ6/cB28C
	 Wasd8BW2pxeALqxZ2tLIx1tQsFKCEmCjmWCRSvfQNkzH2A7SuONVq2Eszk1SIExwo3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SI5Rc/WI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89CC606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89CC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SI5Rc/WI
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f17c2d9918so1194051e0c.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:57:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530278; cv=none;
        d=google.com; s=arc-20260327;
        b=p/3eBI0SKzUp6vARHGczP1Rs0N6+JT4jzcPwh/wPP4OJb/VXSAnrK5t5uAR81gpaOA
         E/GPncoHlP2vrsh1+Mol0A+E/AK1bVt6Ln1OUxX8wikp3naWH6L1eR/mqaY/YkF//nW/
         b58mz06qWBtklpQoJPsLco3Lx+RVqIeqZG9vxcMGmngZ1ygx/EmgagCIzWtpRjmh4QIa
         GASDWkSCftWOBubbUgpRjFKS6xwmV8ebQgRDg+cGwxaSoV91zJs7A62zcLK8hqQ0Ac8p
         f54nlcrtV+zmLyrlUb76KA7ekeBTOmK5AyqQletgYBZwFfBK7mvonh1vL6oe1VxYFiOk
         g3Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        fh=jeXIXMi5dRs8++YOlklNPLDNpZ9CiVPIcPYXIhv7VzI=;
        b=pjYnmRCTNhLrQVtA5uk81wcplA+ijgkvtRHYB67uPEx4fKL62inunmCirB8Xz4bjCp
         yp5GrBrmLKMXpK1DvCr7v6gjfvpR/PkAOLPQWOl7SGeU3O0Wb0xzDZF9wulDheusMUVl
         VkCuntRgX3/+ac9lfh/Fl2JlhxMe9qtujYvZqR+XV3q+H3BvfolbrUAucWb5pYhJt44k
         LCspG5HMP70sTAfchrDwh/kryeLforOLLX1GBgqIjBfyKor90jId1DadmRY7Tfo9e0MU
         8AEgTGNd/o2JHc0cnbpcWCpxvpkDVSr4KKvmc2W9UIIQWp7tL8bIW/cJyS+CzAWSW+v9
         0vUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530278; x=1798135078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        b=SI5Rc/WI+bc7SHTudCaGXmdIT/xfllxK+89AEPs+NkZpvnst7jCuv4BnIivRhJXHdV
         Qku84cKkOYIIOOPQ+TdwyqO3YhYF2+fziNXgiOVaLuSSCep8ExGvhXtmwRrUxsUMGOIG
         ItPXwrJZqimCv4QTA9/sfvmeWI2rfnFG5KTVSbHJiTp1u7iBHiWUNx/mAI/7TP4d9HGx
         CTK1fKiyH36lBrojcnCpCVJoFnP1l0IjIp12JaIeLi+wBFrVhLW5c8u9xYnJphkX8XbS
         Tr/46I4CQDHcSdzzzKj+OwhcJldv70GNdU4pZxt5aXL4PXVSPEjmJwkh2nk1T+Fk0YLl
         Vm6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530278; x=1798135078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        b=J11frAzcnm/CtIWUy9Bb9RMZfu7a77yMxGua3QPZkoHaUBnCF28FlFAuE2J/jaNnJF
         ltMasvhisqweTxxkH6r1AK+GKFgR0P7yHoQpSdkZc8sWrLYhVPDWtqsZIoOFKlBwEW7I
         r/jSufsc0vpTSrlAJEXtevizUcFPb8vCe3sDZ1JqitCaQW6N1DD0MxDpdbBiMNe+MYI4
         13lHFN+xGT/bQZt3Yod1diuq+4rPKG3NRvJr45LdLrjvCdG/rYDfDLjQzZNMGlSK2GV2
         biEmiLzegY5N2tIhLvE0HRwgKO0Co79y44jO9wg3na4fjr+NjachO1VWlK4rZ8xuKqOZ
         iLrg==
X-Forwarded-Encrypted: i=1; AL+hErHpY5PRGtvYmJBZzZDCsZDHKkeQ1aNt1avG1QBiAkFvNBDgBynvQv0RSBkaFJQUCpKFAonpt7YgQtwtPq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLQionJ7BywCqIzFDH9FHOji8RJ7l4vWOqRO3Ec/HUr3P3QwTu
	R2c9arELSMgdNp3uUcMszFmBSUvKl6Z3TFIZY4cTeTidWq3y9udmPjg5QSAvjdEg1cTseMLrlEu
	r4R1IkNTnEb8aTC3fdJBPIhuhiQrZygM=
X-Gm-Gg: AZFdTZf8ymcxIhBXVa++GIFgw9dOm5KDhqiHuTSvA34xpyiAp6LUOAav/uS2l4Z9EWi
	e8xyUWCYbCzVS4mB4Cz6v+/DdbkULHLaqoxPQBrGcjB6RzEif/0mJqLfeMNVDqanLVn4VCJUhl3
	1Dc2mxTfAHPBXRz5J4pXyaSFmvKIZy6Uv1EOZvtl9P+2RIMbTAFJyKOzLaE9Gr8Kz+Ouqyxzsl8
	0QcFxVNdw4MaOGyrMyLlHbTQ23rZFheBI+jGdaNAHQwXm18Wl14U927woMwf3hur/hmYCalvAc+
	XZO9PYv0SeHbJJy7xA3Qr7R/D3LWufI+viEa6fJaF61CMBJvNnRGFrsq0cBWYZAvCq0omudQ/rR
	CTNJdR3FSYFk/HeDBMCAUXwXH4sEKFlx7pgyBt+wJ6r0+Gko2RhKCEUmDSEna9yCMx8OPM2/QFd
	sWnerNl23e8Nds/bFM2GNu+NlGbRIDOUbJAr/Jlso1SL1BK4QTUAjfdXm38LZX1R/nr8Hjj8j78
	UGMmPimaRFO4HJxSPUFe9kt51nOwuB/WWch6IWSENE2B5b6TDd9CZZh5fPFZiKvdZnkKg7psw==
X-Received: by 2002:ac5:c910:0:b0:5f1:c7d9:b2ed with SMTP id
 71dfb90a1353d-5f1c7d9b422mr426801e0c.2.1797530277751; Thu, 17 Dec 2026
 09:57:57 -0800 (PST)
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
Date: Thu, 17 Dec 2026 10:57:46 -0700
X-Gm-Features: Aa3M54pSiIgMnWS20eapquljBlhshlGv0ltwlN65erVv2cF4kdDarTkZdlouGNM
Message-ID: <CADvTj4p9_wJG9N3x6sJ0MAcPawo76uZMtXu-XYMimEbHvxW=FQ@mail.gmail.com>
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

I can add it to my series.
