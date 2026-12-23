Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798025038;
	b=TJ45DTKknEmxPInxji24gb1ZSkJOOaVk3l6qcZXwikIdDQ3kRytGuEBPRS1B9Uo93bA5
	 M0a2++0yhR06520qlSi813BlIF84k5jQykpZ0s5LNGTq6vZIgeljd17+NPo8AeqDbmtlD
	 K4R5UI/F2VIKtnSbAoKTDnJmTn+cwIlvCT6dJnQJaTlp0+teCVG2wM1fZzs966zb7J/bF
	 5kHegH/Pmk0yUJFf2vp6xBTnUmtKLJBNwy0hRAh3FoZgBeCEwNt/jl8pj9lKkAXVamd0e
	 PwNtm9sYlQKyzurXn9Ixr8g9FuPAfOvAv8WMOYOKWxbWtTHywdV/uc9FWae4sXJ9v6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rmLlNrsvQpm+oNMQ3/ZFMjPJxsj7OFZTmbsScEOQfL8=;
	b=YU9/jpZTpomrMxj+TYY9b77leNeLN3A8QPj9arHp5guCXq+V2phAI96LXd7n/Nzi/16/
	 ZY+rX4jkT2oElINQme9iva87X7+oSVfl+VhPn/4eca0CWfCcWLP0ij3GCO+0dWAxYMOZQ
	 0ySR/2XLxI451c8rugNFjr84Thz5cRqfMmAaoebSjzA1bPrOlvBG49Zh5jYL56TQSi7C2
	 el6RJ+7U6Amk182LXP+UoTU04FX6KJmiNx7j93bHpcaHo90nu20aH3nE83Kea8xQAFBj/
	 q6kA8nHhL0MfhnF2tqsJkTxXQ+EpRHpQCzC/gjkSKWkL0/p9p9L1sDytBhRIDXm9Agw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEUtMtu5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEEE606A681
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FEEE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEUtMtu5
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681edb86d64so1405272d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:23:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798025037; cv=none;
        d=google.com; s=arc-20260327;
        b=i6JxJPfNhdMMDxng9SpSVWkbd2McjAwntevmiKIt/wulKi1gLqH/aGZ/6s+S39gS8o
         x8063OYZrIYbqzcAS3lyWfKfOhzHS8pcgDRCuinBlPbU4NGMBG4hpuGZa75+EHaJTV1A
         BPwVeTcyjjKjM8CtVHJJGGZ3iBqxiAAk3V5ldANhxef3WfV9SSgWYKh/MOZ3xQaJTwRo
         FP33p1R3+ygRyOOU+7UAYTlnmu4cziPlxWP5co5jFktNuRozOWmQdDWalUtwnYp1rZUY
         whBqiygQxTm3KOB/kByvxL5N/P5r1qNg6buujhBATk7Jfm3Cgmh5oEOKCKS4CE/PWhbK
         xcTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rmLlNrsvQpm+oNMQ3/ZFMjPJxsj7OFZTmbsScEOQfL8=;
        fh=fkIfy8xSrUVkk0wniu2hBLJ+iYcU4qOZTynOj30Wtl4=;
        b=SIEPzHbvMqtjef5kR5RtYAqotGdHFVupsbwalYhjUrsIOvxqU3OlZ/t8JU8ZUfQeic
         q6+JBjB4JVrVyqqA4zhqI0L7gdk/j9yrZcJgD6t6dHy+2cTix9hsh6h0dI7TiSt7+NzV
         4B6QwJADG853Ty6/Vo/JlrudCQEsbYmc3nt2fn6Lww1JZ+zkX5Eo25+CpLi9WjMYX3T4
         LSEgV/tcBaDXCIB50rXIg5rZ5zQH27twG9Afz8DvouWbgSmzMsrjMpCKttYsvYu3Zry7
         V7OGP5ljjU8SVpYCgr+6nu1qpKADbSuujamPPhwUlJEjrx5ooenum5B1T/kVAB98v79H
         +EhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798025037; x=1798629837; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmLlNrsvQpm+oNMQ3/ZFMjPJxsj7OFZTmbsScEOQfL8=;
        b=OEUtMtu5zoFWM88TjWEZk9Q8lyvPm3rQt2s8Vl+CtfpRhWPhcAEFWwMOK0Ck+hPHws
         KW6GD+2wX+zCOMPdDI3iz39fnDCk2J+4X2+XMUQcArlDHK6hKRL8qpP0VV+aL1Trngn8
         HTkuVB1Hvy6uVRjkfchjfBcgEJ51TJwGddOon6H0rT8ngHyqA4B0RGzppXq/6FN0LK2+
         oT1BlwRjOe+tg2PUwttNaBlTB9aV5kL3n+cqfGesw1QK9676JErrl833MoL21OfOrCVa
         aKEfHbGoptD5VW1tfaljVa6zYIyilywpQ32uppgEX3ya4f+O0EgPtIyvLw/s3MQJHaxD
         zmuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025037; x=1798629837;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rmLlNrsvQpm+oNMQ3/ZFMjPJxsj7OFZTmbsScEOQfL8=;
        b=ni6jljaVuuOJSo1FUuFORcu/Ml055JZ5yQA+w1+kmKRGxATQ2iUo38g0jQBf8LdjoD
         UkBi8ATSXxx3kyREVHT8uUWucVyeQHggv3hO7Tyrp0o1WeGyjsOiolv3xJuf1b63Epv2
         Nast+hT29FDUsdu4sYAdSEXbgIiZgY7WojmsAug9wkwnJ3wmgrvAiSj11PVc0+a2vxn/
         yv/0AzIr7jOhBnwxRk19fw9bkUX6gcPtkBWWSe4RIy7C4jljk2JZ52xMwilwy+ULmEk0
         GZWD8C1PcA2E8eGXKW+dR60YrFKUftQfGWHxkYNX89Ckon3P6q/o4vKz0Wboj1Nx5r1b
         kJ+Q==
X-Forwarded-Encrypted: i=1; AL+hErG1ErJlHJEBiMVHCttP6+++l7E7n8W17IuRaB8Jswx+v31oOK77oKQmNgVWfIwXFfuZJFZETU2BxN6dNNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsJ2sqXwOlDAnyl8KFwkxGKljebFzvMz+Q0ez9mqjM3X2nMOIP
	JK4S+pBHXipQQr6HoGniKaj1HER4nyWpR38aKhkHhjfno6WZxfxJm+T/XFkRhfsYkUbYYgVQP9x
	d4l6vyOh2wHGsO2qZgUJ7tJKG2E8CkrgFytIkKzE=
X-Gm-Gg: AZFdTZcXse18nC8ns1AGEvMZ2QMWV5eMpk534TdZ+U0dG5pTqmYc34W76Oxkr5hXlcw
	+X+AtGicrsQQXkln/n7hmL8J3QQ8UVG2harmq/eUsqcnTOH+/iRN3FZimQWPnc+Rfy3Nf0Ao8RH
	Ra/gJyTtWvCTycCcCUgl6UOwd7f/lUi4k+4P4rw9HgkMR+OcvM6IyQ4BZm1vAKK4WZhyM5P0SXO
	RmIu6JP190VTMTPv9X4pHRKvSXXFmgEaZHTWODeEbazwqczr3JcXMF7/dq80tztxRIftfcmBKIL
	t56TE+Fs/9m2+Ntikbkll0bAahfU9TpCI9siXtGYPS/pPXc5wjYmn1bhE5g4hmcQ66DRDvoslrJ
	ZPkM0tmPgwxF9cUqyiQ2hjbYNglcEUJ1f5MFrQISdXrOqTALZHAP0mnyH68BRtTADCj6BMDErxF
	oyod/1mbv3tzZBMToTEzP9sCCviFkbqC6cnq6nNVV0Wl974ATVuWqApaqqL5bUn1zK
X-Received: by 2002:a05:690e:1407:b0:682:242b:afe1 with SMTP id
 956f58d0204a3-682242bb101mr367669d50.5.1798025037646; Wed, 23 Dec 2026
 03:23:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222190603.2223-1-veghag@gmail.com> <9ad39d69-5e3e-40af-bd47-3173dd44a993@bmak.me>
In-Reply-To: <9ad39d69-5e3e-40af-bd47-3173dd44a993@bmak.me>
From: Vegard Hagen <veghag@gmail.com>
Date: Wed, 23 Dec 2026 12:23:46 +0100
X-Gm-Features: Aa3M54oFTzfd3zyU-qm0bifcSm9u4V1nziXyfjupzFnFfBDIpXEgZFsH1ZKAkrI
Message-ID: <CAP-OWdpoN9yaCEfjpBfOZ-FNRQw1YC03bHeKcU62btA4zF0U1A@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
To: Brian Mak <brian@bmak.me>
Cc: linux@roeck-us.net, jdelvare@suse.com, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, yahoo@perenite.com, jerome.tollet@gmail.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> I don't think this is quite correct. Coreboot's superiotool says that
> for this chip (according to the non-public spec), the bank selection
> mask should only be for bits 5-6 [1] (0x60). If that works for you, I
> would change to that.

Thanks, you are right. I don't have the datasheet, so I took bits 7:5
from the out-of-tree driver.

I tested 0x60 here and it works, so I will use it in v2.

Vegard
