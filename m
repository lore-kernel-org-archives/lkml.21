Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946659;
	b=QijW+6TILu7R4hKlo104QxaeSpwr0ny2H91e1pTexVPP82jQtwGl5lxj1ZEZPp1bF+o1
	 0Oh6H7h2z9zYfyCypnsgRAYPFSC5mXcNGeLOXoKbGOUi/uuVipOVIbTh5BSBr1QOQFbYl
	 jtFscUCtIQeXCogH3AVdktEZrLRUEoUIyKorNiWPZrkWuHPbWARD4JbczZBLsQJt7lhU8
	 2vC7CBGgJ6pEKJN7/WIgSyR6ub50dTDR2NjdFzChsI97vNMZ8iMmocZD5pAYXxX+TmjOQ
	 gsC0gf9pKI/b/c7Wqm86sY7TiTSY7yOhElcL99eeraAYnv4LcsLBAOxMhu6uAieLi6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946659;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LZrP2vGGw/9DEnj3SW9/C9t1GZOn1XGqYUidxUbVzGM=;
	b=QymyfgNB7eXM5CpROuomZKbIClKhtsWZQDYIdh7wSvee9gV6qT+2xyKJ8gmz5L3RmPEC
	 kqK9GEDQkyJDUVHqTddBhD1yP8wnYDS/xupXvB3IfZL/Zs0P6lhm+mn9SHMjIdl/hDvy3
	 qgsu001JdBK9RT3lIay7egv5hHYHWSBj1lcd58O8mO8rPJBWVYXbT5yIrkoUQYBHGIJ7k
	 bnxXTfPamDvdbQLAUweUT4FeXOmxlzCQwCs1RdrRw4poRFlnr4rj2QuAN9CzwNHm7ZREf
	 wQ2m+HZYbFnwCgi7V8i5qpglHn9epZtPpyAxOUWZru5Kijo0zkzBys5dpnii9I+IJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D1D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso80087fac.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:50:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946658; x=1797551458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LZrP2vGGw/9DEnj3SW9/C9t1GZOn1XGqYUidxUbVzGM=;
        b=hDcjPzqDFHe4U1V4romsrwTbNWnwKE/oNkS5pbHrO2yP+PqY7QasSbNefujuPq5Db6
         l2vszs2krckG4QkkTQMwtXHUMDb+qBXQ2UvHfgxBRrZHyt555Jn7HyrtaIvQIEcyAUjp
         0LvsyJtCMMia8xKJA2VlLluTrznzW5JXX3QLdDk7cQLbOr6Q85TRRV8rW63rrEQd6awI
         QR4pVugh1SSmY+L147lSx/+7wdkRbM2x/k7wswV3+jBctWAC5HIf4OKIwXCPVcB/6wtN
         ZEacmlzXkj2kZHgF9zH2X+pdUhjyhAI5glTyxejNZG8ADgX/mD5pZaFeMGzNibVfUgNG
         g1Hg==
X-Forwarded-Encrypted: i=1; AL+hErG2RKDvIUnP4X3KTBPwZXNI4gAPmxSuerhMaL4j5vvmC8VcKgEn+9HwAO0JvuBFg+4g7AhZrA7XSYdfsgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBVMm6+12owaz3l5g5WdQKCO9wBxL+0WyyfjMiGkm6ItOkFwbE
	DvyNV5aY1JooL57wlVOj7DnGRbihzRoI2ExCDJJ28LotquAfJgG8bIqtJznYOgoW7A==
X-Gm-Gg: AZFdTZerkkzXqsiZWS9B9FdlJNHgf5wUadbulag5hHdLJeo8LY2vUOOW3E1vbBnM4co
	dj6wduQWKiZeegZoaAFeNcN62/bwAU6tJpHJQD2Aqj9o+1MKSDi9ZDIpRKx/MXxENL9WrZXYg9p
	Ju8iQXOrqQnEay0+5g53sH2lQtwaVZB0zBDMLIANqOvKuWRolImeb0HDvPFzFrO460DPk7jsz57
	iSdmnp/kZOKowS1ORgMpIOFg5xm1gRPcl5PQtZLmAiNmzwAvxSVFAaaR/24eV8NIfAoWJi6HgP0
	+NxM5t/JxYx4/nF+mhwZ42SIpaktYwUL43KnMRgkOrZ+B1u7prmcT+bneWMClyUAGdQC4AV6w09
	uQx5YqLie8WvBODOazqx4gXSplr7U+gX7DEFAjoVUDjkKRyHGqi/gGrmP4E5PzrLmu+DuQ6w0HI
	/X8ejJBgSypuYrkDVvUp90Omk0CIsnDo45oNPl7HJos/08zloEpR6Eet98H+yOlqAlgUxfJ0+3/
	uLz30KMptVjI+ZKxhH/LqNVuCOPTKAwlWaHXv+Si9MFR0OzuPQRY6GSXfkObON9KA7RkfMFNsiG
	TzhErir5svF+UIZ5kHR/DjHpbqOaVBN5cUje72bVUzP2/+pS92nCY4pjvXEcsgOKZGojW6U48Ue
	JyEbuiOpKrGm9QdqSUwF49Dpt
X-Received: by 2002:a05:6871:739d:b0:48f:e0f6:bd64 with SMTP id 586e51a60fabf-4fac610a599mr712834fac.53.1796946657843;
        Thu, 10 Dec 2026 15:50:57 -0800 (PST)
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com. [209.85.210.54])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fade79b7f6sm489874fac.11.2026.12.10.15.50.57
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:50:57 -0800 (PST)
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-843b6f8e2c7so456383a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:50:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErETe74Fs6Ek2hko9dJY6RIF8zkpSlchUO2pnmeDqSNXoyIh4w5NzmWiDnidHdxU0x8qpOLTnBVz8BW7iIg=@vger.kernel.org
X-Received: by 2002:a05:6830:348a:b0:864:3d56:9f46 with SMTP id
 46e09a7af769-8645be14866mr1363562a34.3.1796946656894; Thu, 10 Dec 2026
 15:50:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210153108.27122-1-fourdollars@debian.org> <axrJ5V4zJWyArDjZ@ashevche-desk.local>
In-Reply-To: <axrJ5V4zJWyArDjZ@ashevche-desk.local>
From: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Date: Fri, 11 Dec 2026 07:50:42 +0800
X-Gmail-Original-Message-ID: <CAAT15mMFVDsEQfk2ZTrqMgHxj4QVgFvzjO42Ngzr1xRs4E=jJQ@mail.gmail.com>
X-Gm-Features: Aa3M54owrsYEOEogm9Qa4ZwVksTB35RWxlLxdydSKrYeNnlWg-c_M03Qzgi3AyE
Message-ID: <CAAT15mMFVDsEQfk2ZTrqMgHxj4QVgFvzjO42Ngzr1xRs4E=jJQ@mail.gmail.com>
Subject: Re: [PATCH] spi: pxa2xx: rename local status variable to ret
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>, 
	Haojian Zhuang <haojian.zhuang@gmail.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:49=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Thu, Dec 10, 2026 at 11:31:08PM +0800, Shih-Yuan Lee wrote:
> > Rename the return value variable from 'status' to 'ret' in
> > pxa2xx_spi_probe(), pxa2xx_spi_suspend(), and pxa2xx_spi_resume() to
> > conform to standard Linux kernel coding conventions. While touching
> > those lines, join the wrapped request_irq() call onto a single line and
> > simplify the gpiod_ready error check with PTR_ERR_OR_ZERO().
> >
> > Signed-off-by: Shih-Yuan Lee <fourdollars@debian.org>
> > ---
> > Split out from [PATCH v18 1/6] ("spi: pxa2xx: PM fixes, teardown
> > overhaul, and LPSS restore for MacBook8,1") and rebased onto
> > spi/for-next so this standalone cleanup can be applied independently.
>
> This confuses me. Mark can apply the first patch in that series
> separately. Do you have any changelog from that and this one?

Sorry for the confusion and the duplicate submission. There are no code
changes compared to [PATCH v18 1/6] -- the diff is identical.

After sending v18, I noticed a few PM/IRQ issues in patches 2, 3, and 5
that need reworking, so I mistakenly thought splitting out patch 1 first
would reduce churn. Please ignore this standalone copy.

>
> Note, it's assumed that your series (or individual patch) are made agains=
t
> spi/for-next to begin with.

Understood, thanks for the reminder. I will base future SPI submissions
directly on spi/for-next.

Best regards,
Shih-Yuan Lee
