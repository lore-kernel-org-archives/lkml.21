Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342963;
	b=lwmJEtC/XE6rvGhzrbBx6Jmew2lc061/M8dSlTITwp7An9kxyM2RU6QybPwbzbGE1/+j
	 f8f2XQIE2uWTT/U6uDTGoe/lQuU8uWrK64y13IOunvqozcgpPXXxY2W0s3OucFzBwM83l
	 zGWnaggtQ9BsFzzPv6Hs2jOTTF5oe+Gd12hgGrUqiLJ5orURg8uRjb1Afnk/3Po47mAiM
	 0b8ecIs4dxlpqUU6Rk3rK/8quFMFwXTeZEqjJL9SHhuT7XQiUmKMgHyLXuwfBME0nb95y
	 PctG9D/2N17rcTuxf7LIVIfFrSNOQUymPsR/FA9+ZtNHS7VrcPJD4YOgN3Tw6bTbP7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Luhy9tfMFtfFgLZ2vHP3OCw+YC86Gu1ry7GVZmQ8WNQ=;
	b=oEuwEmz8lUnxfulJfiMSY+i07m0a6DDU3Zvc76fSFCjH0d/saEz4ihq2bBHOL1VOolSO
	 wKC3DFTDEZJ/JvhsqLXnJ1Go4HoKAUmGZPWRWjOjF2JDQfD3ahgWd1rNlx5ff6tKIV7oy
	 zwrsuXdCFZIWc0FNgRC3O2SLJXEmmPd/DMXToNsjFcZ2HYLHICsXX2Xyxlexpoi6oBXop
	 KIDSu/kPdSHAHqwGUQsa6YMXObRB4tpDyqAGPTtm0ykumCt1pkcBr+34wClHU2oz3sY82
	 B2nZXZJXfn67+YLFoFY2n/Scl7ahYo5A3ljQcNRjczZ4dxn1wMcCof9bQ7F6fdT6Sqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTw80rib;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE8F606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE8F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTw80rib
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso8227957b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797342962; cv=none;
        d=google.com; s=arc-20260327;
        b=ldA6yLrOo+2hk6B4OstduMBAs201ymssC17/PE0FBSndMYbihGjYvWSNjMKvMh9wO1
         LsZMlpz8exZY/AK41Vu0l/d73cfGtGDilIbOfaCJ6jtQYk3MLLe6aX954qAUAedT1KyC
         qbGPqcCcf4zYT8DH/8Og0qAPqH003DkqYvXcY3H2RG306A0FWaIUYZEDrz/2tIM/Z/Au
         KB44R+UjkTGibi1vei3QCC4vUeVyavVkQNYw8g+MwWW0HAJR+fQjtUP2s1TNgaNMx6sf
         ZAOsIGVfmcpdMwSebdpUzCVJcIi2Bu+QeGmP82psDdzTelCpFtMb69ow9eEOGjlHo16W
         Cpog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Luhy9tfMFtfFgLZ2vHP3OCw+YC86Gu1ry7GVZmQ8WNQ=;
        fh=oKS1ZHdlOefFw0MYbEq3BvJnCfh+bALl0W4BuEsVUyw=;
        b=EHQ+QfUL/KcgNa1DuWt2mimVx2QCird/6Jc5UXdO4FUjy0dcFGapbR4bWWgdpIqWsn
         mnxZNiUuLA3yAOIHBOyPGR/A2h8IfJU4gumpUk9YJx++KqY92P0B1TqlRTgp4yDJSC9/
         epwULNO0vdC3lng4pOzDzGN3WP9Zygs3l+DMASylEN25A2DCxuLauTiCqRfZZqH8SV14
         7XMkC8lkUTg7tmNPKUYBWxnJL8S23+x9XS9Kr5kMPqDwKj0R3+WFeDtQsZfW8NDyJyhY
         P6mvDbX+Kt6MazVNUY8PqLEz6y8F3BNocuNePjawilgVbAMwEWiAuGYL5lCpN6h2oZws
         Nxfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342962; x=1797947762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Luhy9tfMFtfFgLZ2vHP3OCw+YC86Gu1ry7GVZmQ8WNQ=;
        b=tTw80ribm3Fp8E4s3uowsFEZX8dTczuv3kHwn1k9uVinTK/yP5jBDnJeQlOS2uNpbs
         PgPfCOe2ioQf4/fuIWLy2NmogfZCRTTaA4PEIAubgI1jSxt79yxYOE6q2Yece7SMulcX
         8YFVAVR4H7IyBQFizIxcgk/dUYG3AcCZgQt6rPQ7u/KPd2laGMVRjmyuQktU5lzcyqfF
         PVUg8oxXi09/bSGn4ob5kAxAh8YjNj+z86U/SNI/8tWPsw1GHYHawySZN9fw/UKq4/Ca
         vk6kUc7cNfyVMGmz8eZnSE3GNCBrMrdKrZQUnJYWEHzxKiwUeVpUX1Vp3t1fWy1A3Z6V
         cwtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342962; x=1797947762;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Luhy9tfMFtfFgLZ2vHP3OCw+YC86Gu1ry7GVZmQ8WNQ=;
        b=YOklbC6bOzG4EdYqRrOmJeNKiYDPXrNKN9KJli6k1+PmJl5qPW6lvSNqmYVJb8Hg0S
         yaMce8kNMtAz+5+zA6cOrn8F1MJSj4BoPPcybqQlk0mbQuV718PXO1EnLovp5OP/lsjt
         eTIQhk2cYBJrJvhxQLmFQluDXHRWJxMsw0kS2OnPByMI0GDQVrNiaahwO83yWDex6PbP
         Po2VdRikvNkVoAwCU0zt9MpSoF5nxs4fpoTv1roWAFFMxAylHGatDB4cO69jj5oKGnHk
         M+nSCYmM4AOdJUdV69EC0PXKcg3XX1LxmjQmvK/r0pFtEcP4hjgTY7tOjvSNOYcRqk4C
         M6Vg==
X-Forwarded-Encrypted: i=1; AL+hErG95Zzsr/WIdJ+aptmGQF/XlwACow4ohCIdY1r6WlshYWhGBkskJJRTGIFIm1Z2yVOkGq4qt2zs51KxDOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc2MLnhJz4lZbVsJCddZa/eKV6gDG4yjW65IocBGrAMl1xDi/N
	8ygX2eLRywQfeN2jjA6bElmJJXRsMi2JqU3XCfjCfW/ekh5rf/7ub7b1SE3k+COW+CJu0jSOy/B
	0X3uiVS/mID6/Zxft9ghLlI5j9OR0UNM=
X-Gm-Gg: AZFdTZeio1H86XNf4SurU8ptBDSS0eap68mOf3ONMyhupHN9vz69bNw5Pb48vyl+bhl
	r7PpbvMV7gBUlLIhpLvis2RVHTHz2RNNc19fPNbjZO+uRRTTUckpStKfK/TsPhjlyWr/k/KFs6Q
	hxRlUUQPC6gIwUjqrFQflsJ4qp/odLwdRk1L4NKh75BvEbhUJP3lLiH/6xErxVTjplLjGyH2FxQ
	+KGa8nAmxBa/4BIkyLKqmjQYcJ+/ze0nvjCM5KEY08o3VQOJf9thBve1xcQBaRMOUSHO4m6KXGd
	VF0h5Icb2nb7Q6rdeCTjwzxMdxHoBHli58Ix+o/XqTOLfoAFpRdG4nPNd1o6C9ER5GuIi9ovZAY
	eZipSWKFoakJ9/keoMFoIi4gHjfJSZZGnxNW0bTTiq/uBKEvgsR24NL/N4g==
X-Received: by 2002:a05:690c:78f:b0:8b3:416:b198 with SMTP id
 00721157ae682-8b7a543a947mr11877347b3.21.1797342961859; Tue, 15 Dec 2026
 05:56:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261215130347.3369-1-work.ashmitkumar@gmail.com> <ayFARL0flO3H7UMH@ashevche-desk.local>
In-Reply-To: <ayFARL0flO3H7UMH@ashevche-desk.local>
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
Date: Tue, 15 Dec 2026 19:25:49 +0530
X-Gm-Features: Aa3M54rRqxrZONtNXzx7ctPoQea7bZIWtyTCsOGJ4ClY49KNdEBREwBBfLC5AMk
Message-ID: <CAPDQrT8aM_coLxodM71pACwcqthjAcnXS+5dQLPyMx-r8iWYag@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe
 SPI transfers
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, Andy Shevchenko <andy@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Dan Carpenter <error27@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

Im sorry about that, I didn't mean to ignore your comment. I rushed v3
instead of replying to your question on v2 first, and I'll stop using
AI to draft responses.

I checked include/linux/iio/imu/adis.h (where tx has
__aligned(IIO_DMA_MINALIGN) and rx right after it does not) and saw
that rx_buf doesn't need its own alignment here either, since tx_buf
already separates the DMA area from spi and lock, and everything is
serialized by st->lock.

I'll drop __aligned(IIO_DMA_MINALIGN) from rx_buf in v4 (unless we go
with the regmap conversion you asked about in the other mail).

regards,
Ashmit

On Tue, Dec 15, 2026 at 6:57=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Tue, Dec 15, 2026 at 01:03:44PM +0000, Ashmit Kumar wrote:
> > This 2-patch v3 series fixes DMA-unsafe stack-allocated SPI buffers in
> > adt7316-spi.c and removes the remaining spi_write_then_read() call in
> > favor of a per-device DMA-safe buffer.
> >
> > Changes in v3:
> > - Split the change into two logically isolated patches:
> >   1. Fix DMA-unsafe stack buffers in spi_write() using a per-device
> >      struct adt7316_spi_state with devm_kzalloc(), IIO_DMA_MINALIGN,
> >      and a per-device mutex (keeping Suggested-by: Andy Shevchenko on
> >      this patch).
> >   2. Replace the remaining spi_write_then_read() call with
> >      spi_sync_transfer() and explain why rx_buf is cacheline-aligned.
> > - Drop the unrelated #include <linux/interrupt.h> reordering.
> > - Add the missing blank line after st->spi =3D spi_dev in probe.
>
> You ignored at least one of my comments. There is nothing in the above
> changelog about that. What's going on?
>
> P.S. I suggest you to limit use of AI.
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
