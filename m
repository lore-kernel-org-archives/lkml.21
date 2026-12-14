Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797257322;
	b=qDwnfLGh5Y1+xKOR63rErlxkWS63vxvZfWshOH+9vJdSncbUDBNMJMhYK37PvTRysNqt
	 0C63Q3yZf1v9BHj/ytQ3LK+98gK0MCx+MYcG+WB0KV7PpjPwjQw/SD8EOal3H39tfCl0M
	 EftmtVr3Fdn1OMzk5ZWr6eu26fiz6gK86RkyJrtEvhd/t5Z9MRzDPFW7ZgoKfafT0wTqk
	 2ApbVIfzj/DwwfK5VsY4kw209tv32I8ZzSbkOF3h4Njhf//UIyYZXxkpGiMTjIqmVEirU
	 7Wj9YYDLzn0wIxRulPh582T+ocTqinWctfNtg12lC8tAlnB8MPaWEUEtuLxtPMQ8Icw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sWlGkAjOZxgfS6dZ/tq4TaLOW/sJkfz7iHSGYPRZvAs=;
	b=ASXc8Fcp6r+njCaPDedyDBZwIA18AGdz/Xng58rYSSkEjOS8jSDtoyQR/towcvM/3N0l
	 2GlDs7Z5a/UpN5zUG3pRPu9izNhPYloDwXBP4lmhWn8lldEENagYINYybMAMKg6PaHPNE
	 Fc+7ySoqMsujvJ8rYVwrGlZpW7TzSSHG9qirqZ24BVUHNPLofXIHImXqB65PINRPbGFQP
	 Ww3D8DAIPl2357mfc2SQ+e6Ov5px1roD+MmZXUNyhDiMrz5koqqfq2qO71yrqI+hqWkwi
	 facXtF6Suqu2WfbLAa70iFfsgAWCfjk/Skik4L/lLh7ASSvY2B1A/q+WpQ8HnLt1BqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZC2Yiju;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2519606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2519606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZC2Yiju
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b595601695so30310827b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257321; cv=none;
        d=google.com; s=arc-20260327;
        b=n+8RFSlS3gPfwSEN3rXL2ea4sqp946fR67N1ZlwO8pk8jSVe2Xg8SqnR3MTOvOSq1a
         RfjosjiBmPmY4GhQvDtHQP5+wmVegmuituPj77Q70wVkoANi/dkwxlr4/jCZ0iGOuTUA
         GQPbZIZtEQlQFl8TLi7bP7qGnwg/4cV1wNyM4uge5eCsJqUgAUBpImHNCHQ4fYos3cUq
         MvgKyqQnJ42c2e8BGr5voNgEFwWhj4TJOriVv/9smTJwNFc7B3cuClhctTtqURYxn+Mn
         Q3y1dQYGNaPoKdGdlGTngd/Qt8NZKtnkrUHKVzt2YxGzAA+b08yG0V6UjVAiOUvQ0Kt+
         sU3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sWlGkAjOZxgfS6dZ/tq4TaLOW/sJkfz7iHSGYPRZvAs=;
        fh=k3b7Gbs9El7bRJIvAhzP5qX8YhBZUlxLnjGadiSr8AQ=;
        b=fufQ3wNp44xXycfCzDEXR+2ycpqhw76Q5tIdzwMKgvbg2/J5edY9LUTLXDvHCX/4zs
         5RUAr3G8uNq5SNeoxFHl9EDJIQbHjtbkOlT8q9FXFV9VB4pXEst3TNt3RQ18VBVvXeqe
         X6KGwWW87IZidCo6YIO88qW//71RKERjSxyyDWIaYhzRQThsBi+koiXDgDaVUfydZXOB
         eQ7KZ23TwDyB5Qj90h6UTkX6D2kpNCNgpGRPrq+inUpwBmZEoXpDPIaeHFsNLrc2awCe
         IbC0E7a01kEDQNgwIThRcf6dW+vnQ1sDLse3grA3ct+5/WbmJahV4C4yG3DH4mgmc3zK
         tmRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257321; x=1797862121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWlGkAjOZxgfS6dZ/tq4TaLOW/sJkfz7iHSGYPRZvAs=;
        b=NZC2Yijum/SMipPUYtQfAw0q/tTKt3tmDoDQmyvOIDcwrd8c8dANtI3gGFNkir0Rn+
         pMpzdJIywyd0FXuFUzR2HXMoRtWYLy/yA9JLaoyjmcGS9jmyQjxL1PB285YaWkibwfI6
         5SW4MJ5Lu4YURm0iExxmJ1P9CLrRxrb9YTdbr0cCzfRND2zGNdpveVe8iTV4eRGvOPJn
         bgIjXrAGBpS4NZlDPmBh1Xg8IklVMx6k1NnNnEyjdIRxRl+k2wA2APqxz4xsuOomKqvf
         +8c/McgaBhOHsX1da4hpw+hW/+1PFZMB09N8upkE049Wjr1eZJwsYKXKl/TwCwO06U6I
         LYHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257321; x=1797862121;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWlGkAjOZxgfS6dZ/tq4TaLOW/sJkfz7iHSGYPRZvAs=;
        b=zo1hgGNZjYmweHyyZmNHoKvsyR+n7bb6Ba1JjRkTbflfkWgQSIGyAWH/PD0Nah3ca2
         +UHXxbqpaaDtLdoW5Fz5PUhv9wUEwaerrLswkAdCeyFgwAM/hBzx2grM5AzAF8eYKL8o
         /4TUwzApw5zUQ5V9so+ehxP5qojndAHlgu0n/Nno8KNDT9kKm7N0f2NuGpXwkYvkBFqr
         CI+I/J3UOhsxZssKnNcelP4oCoNcb4GHnqV5qOdfYc3NMRhGqKPQUQ5uYd2F6kpOJDsY
         GnY77ZmgLXZfFSbASzn1B9kCZEpCqDwF+I1tI8RYuXoeofa0r/gClv7d2SJo6Bkjzn2r
         ZzZQ==
X-Forwarded-Encrypted: i=1; AL+hErGIWG127t5R8sQKpo96ErxWPjFpjYpiF3ldkxMCKn4GzJV4sPbUj5vzGFVfWs4Vi7hvCVS6HaEaoRFc+uw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4bnsfHUhysHXS8e6bhKQxdFH8KtyWK/dRHJJ88E7XMwmDYbtn
	orpqBNHFIG/gCSuKKXJ9BvRcp5yeFtEbGg58XTl6lxnMylK29byAg6DZUG0WNfi8cF4K3z0dlRr
	Q+zFFLqVQ+1KjZWJK0ik3QBagYBO29Qo=
X-Gm-Gg: AZFdTZcq+WbBILdtipZpT0Wi1TCla3GCtbmha6EkPEf+/a2S5O7V3qg+Vxg/a2Og69h
	lxB54GcaMhzH7NDucUoHBXP/tS3tO/CQbPLeiqnvNVMKQoGgY+setY/uW2Qn0gE9X7RAUoLwS6o
	yMjCA8t5sgEtE7p+yZql5M3KSBu0PapOBVvWPfTpNKiXUubu+92CbXZX/NyqHAxaBSgW8O5ws1P
	7NzlGgJWDw0XU6ARPbE2UiCqlWfgNOLKomVRREzvSIhUHifWe40ZcKQmZyQI4u/p0uMWGGBdSav
	EkyTB3Ch8B4AVF3G3m+vUY1QHb+TGQvTkF2Uzb2kcD0tYdpylmSRhR1zlbayFqOjs71rrGmRi/o
	MO351X0fMxi0Uaawm0/HV95ZGF4EAddY0aaaOQ9NW3vFCpCv9D8R6taRYtA==
X-Received: by 2002:a05:690c:6f88:b0:8b2:9c73:95aa with SMTP id
 00721157ae682-8b7776f53d0mr26447897b3.68.1797257320978; Mon, 14 Dec 2026
 06:08:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com> <ax23xaxI3gyR3EDr@ashevche-desk.local>
In-Reply-To: <ax23xaxI3gyR3EDr@ashevche-desk.local>
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
Date: Mon, 14 Dec 2026 19:38:29 +0530
X-Gm-Features: Aa3M54qYTbK1II7r24Rud-v2S9uzYpc1_S8FH2xSYlwlcM6LMINWYw52Qjl2IOI
Message-ID: <CAPDQrT_L4ipO14A5G1W+t1tqmdC0xd23YhOZzV4hDL7etmiJjw@mail.gmail.com>
Subject: Re: [PATCH] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack
 buffers in SPI transfers
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026, Andy Shevchenko wrote:
> But is it just about memory? The new call is asynchronous, right? It does=
n't
> fill the buffer while sending data.

Both spi_write() and spi_write_then_read() are synchronous: spi_write() cal=
ls
spi_sync_transfer(), and spi_write_then_read() copies txbuf into its intern=
al
DMA-safe local_buf via memcpy() and then calls spi_sync() before returning.

> Alternatively we can guarantee the buffer to be from a heap, then no prob=
lem
> with spi_write(), right?

Yes, using a heap-allocated (or DMA-aligned) buffer with spi_write() would =
also
be DMA-safe. I used spi_write_then_read(..., NULL, 0) because
adt7316_spi_multi_read() already uses spi_write_then_read(), and it avoids
extra kmalloc/kfree boilerplate for small transfers (<=3D SPI_BUFSIZ).

If you and Jonathan prefer switching to a heap-allocated buffer for spi_wri=
te()
instead, I am happy to send a v2.

regards,
Ashmit


On Sun, Dec 13, 2026 at 2:38=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Sat, Dec 12, 2026 at 12:01:43PM +0000, Ashmit Kumar wrote:
> > In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-alloca=
ted
> > buffers (cmd and buf) are passed directly to spi_write(). Because SPI
> > controllers may perform DMA directly on spi_write() buffers, passing st=
ack
> > memory is not DMA-safe and can trigger DMA-API warnings or corrupt memo=
ry
> > when CONFIG_VMAP_STACK is enabled.
> >
> > Replace both spi_write() calls with spi_write_then_read(), which uses a=
n
> > internal DMA-safe bounce buffer.
>
> But is it just about memory? The new call is asynchronous, right? It does=
n't
> fill the buffer while sending data.
>
> Alternatively we can guarantee the buffer to be from a heap, then no prob=
lem
> with spi_write(), right?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
