Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797742241;
	b=ppTRotZ3LOWK96idiZNwEzqmwk2ZKKBP4uZ0q80cm09e3RmbBWnJLqCFbXqQw9yFzg2e
	 HQIe63CCVZ6ZI5Z58Zf1rFMqp+O2B/qjC3dI/BI8tBBN0q5CiAmPLlThc1kac7QmAC/qm
	 T9LCJf9pCk7MgpW72MRyR3mlJysM9xSU2MXzB9GUG7P2hzsoUa429Qvasnv6EPQ1xU9Ru
	 Jg8GICK2hss8WM36KrTQHeg0YHKtkHshb22g5YMimHrTV3i/GVhfmboiQtA9yygee5Tt5
	 Q+zqU4YHSPKiWnosjphvKf+gDYLW7m4MA2U4wtjS2FQDnHO87mFlC/Wb4fD/98d0Alw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sPJgnHNdVG9Up6/efCheUnIbGX+e7ACNVljMVEIsNLo=;
	b=nuGrTsDHPhWr5XsPgR1kGLVmBd5u8Q1KBaiJ8xgWu9PyuuFUyCbmLb0GJnRlNuWZ8AWg
	 Z8DoX638LXuiVVQBUObTLOXd4JauviEtPdVhQNW/xLPuH/tH15kISig0eO/QA7XuobVWK
	 PYvvDyL0WJYAsQttsmOJX8PMK6AX9S66siXP7xognPsm0OFIV7dlH3UbLYQ2K1XWmqQ68
	 6Une027HJ4DhPucJY5yPNmvTQfi9jWVBx5pkA31qh/tGn/klpn+kR8BBR5vWKiy3G2Ni/
	 lsAN+E9Z+KaBlYctxAkxyJzUvYrQMHxj89CbuNc+co6ar2PjEGfTdPIlO784s9ENmJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6sQ4hUS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FF2606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98FF2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6sQ4hUS
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67da62357acso2924290d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:50:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797742239; cv=none;
        d=google.com; s=arc-20260327;
        b=hVdTloz2/EGGaX8J8lnwApI16xSIHDpTL+bpX4Q4G6BuIrBAw1JKlR37vd1YXfFgxH
         BObhMeI11LrmEKC/1HoRpK5ookXWtVPYBKi86PJGeniqMVjirWWiblIa+QMqh6HptpWN
         MKNvgY3IbEjd7OmHZzCzblzCJMgie5phQA+TPfS7MEvemdkMLdAPTSMDRX0c7dSNxv/W
         oEiQ6qU/AjeG7qJL7JgVFCro4Jw961xt5jDXHSpxaQDglvNry8ZI51tS0gCo5Xt+WiFL
         1YDvmepagAetlZ2xMM8VRsmZJDbMv6eExkK1r7rkxy8O1seR0Jj5+qeLlBEiVkWjiBGw
         W7pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sPJgnHNdVG9Up6/efCheUnIbGX+e7ACNVljMVEIsNLo=;
        fh=2SDe35v2rx2jpbwuazLYzLyjludcqmpccYbtFFygN0w=;
        b=GlUCrYFO9X3hUjdXow8QBVv5WC7M5TyfQhNZl7jfGtak8PRJFTzRd+yures3d7ZT87
         IksPeOnWrdGNATSyPASe1+zBmnqfzMeJs44i/oUIDOGbVFk/xvpeEtJWuAtXn3xw4Rlg
         IKUS0B5P/CsEOPqtgvQ8hDi/5LUTVPNUkzH21RcKb4+2R79/zeSMIKf0jZci9BZ2Kvtz
         IJuXaxySoPYRX9CwvImC+kj7n8GEz/aK/lVAaZvxdbHrH4SlQ0drP5EWOLvADvmyGDFV
         PNGhZMYv6NZlkVNPd+XsCm9rUba685vLQ7YaM/PYglw0qDObd8QOxv937+0M2rgL7bM3
         3siQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797742239; x=1798347039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sPJgnHNdVG9Up6/efCheUnIbGX+e7ACNVljMVEIsNLo=;
        b=Z6sQ4hUSKzsX0abbJoG6Q8jH7585RyJf8UDEJHo3rDdhnCfMxWCcDwhl6Meoae5bE6
         S8sek3WGCsQJaNmcbxCv8MGhHjlbJ9auvDlsAz3cXIqhBciTp4Ux0FAjOaNRGFJWLtRx
         LgZ2BuLnHsFZ0U2W1yGUp0k/SUHgUbDVkZVsZYauk1LbsZYtpTszHT/VV45Nmuxpyhlr
         /sSEg4E6cJR2hqIhUnK/1fwDE1S+Myn2SwYcg+UCA7AdQPDCj+t4MU1C+9MkqAZa3Qhz
         RQT6mKpYFq1IBcUVv+W/qD6bFIWpCJF8vRK/cQkmCYu9tC44uZw92400/uAljnomTttm
         tnPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797742239; x=1798347039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPJgnHNdVG9Up6/efCheUnIbGX+e7ACNVljMVEIsNLo=;
        b=AXtEYFGjIlPlPX0zR//+A837HkacUfKJDitLbtg2UiR7E5kTD3+YA7lcH5ow86ZRjS
         lswiuG0sryWRNqQCHibdg3ApeN8M+UIqLfDFtNTFsMM0wF1mx0JZpIkteEUJ8IpthOAu
         2MkLDVYlbmginwTpkyaN12ITp+0RDo0/JxLFAMlXD4fmwUPfr826gT/cjER5E9SlIuvR
         DkzUMyx4f7eVWWLcL4X807PHEcLY5NhkKkfOGcx5gFh/RNYyeNDJmbpcdbHmuWuzvCkN
         LiYKkMk0E9WLie6iSACrZTd0QEyLxH5O+s7C+7DiMe/IxFbvaUAGg0GNoTjwSdBWqSy0
         wuug==
X-Forwarded-Encrypted: i=1; AL+hErE5LBYGtEby06kwNahM4Fj6P9XtlnuUzj5meuXeMk1bq5gsAkFeoQ3qW3sOr2av/uXJvk/bA+9/CHEMoSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0sHlQP5dnlJLQ8Gk3noKfe820L2ta0ce9EsGtYTLwxkvtccje
	YziaNUiUddGuuofHSTfeKqiWrkOQEOvPHxMU+UMoTMNwzw0JWYghj31iMGdrcihPQahEHfagxJW
	m1x6sX5kzFZFsRiyXazd2d470xNtuJrM=
X-Gm-Gg: AZFdTZcBv9GVDNYlAIRI0MYGUWdVWnV8xATFAdrVL4y3nnhbAyVF7+25Yg9n/+/vyJv
	y+gQFtm2ytuUhVa/md1nbLDw41OoZhXtRVtlRO+NnyFe3rcCh3Xv1o4ckEnMR/atMCraI2pabhE
	5AqihGj+wZCa76G7lLAKP65/xMddOKxTb/KjVATPMiwzRXAmt5xB8lmG6FGsrXnvkUZcVCoeH59
	izihzI8s/oK/I5shgB+YIyA6JkJmRhcQ/43fPMTHoBQmq1clI1k2NL8bA/SK5FJ4mD7wwfaLotX
	TFjaB/JArxtSBCdFNrav9jGGHwx2yGPouVMh6SB4gZcQXl05YYIfdoI0yWPp6Fz3+KW/ISitlyJ
	cGYuQ1R5I+3NgcS3fsZpHMAH8lkKJaTQuaNWr6SZC4p67uf65W+nuLYk9B2emz9rXdH2QOsO6YH
	c20chg+T3Vpu59t4D4AN37vb8Im8mTeiEhXh27YCrXcXeDXKSmO4s=
X-Received: by 2002:a05:690e:814:20b0:679:ab08:5285 with SMTP id
 956f58d0204a3-681da904a03mr734010d50.82.1797742239540; Sat, 19 Dec 2026
 20:50:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-tle493d-v3-0-19fc44f81339@gmail.com> <20261205-tle493d-v3-2-19fc44f81339@gmail.com>
 <20261206235153.6fa0be86@jic23-hlaptop>
In-Reply-To: <20261206235153.6fa0be86@jic23-hlaptop>
From: Viral Patel <viral8854@gmail.com>
Date: Sun, 20 Dec 2026 10:20:28 +0530
X-Gm-Features: Aa3M54pUbzZWZftG68OwBfQUPwBMD3g-6ouowq4Kvrk_xKZuZr5vLaDUfoDNhDw
Message-ID: <CAFkCdFz6-X9zJdpj0KtjbDL0HBDkx2A13iOy7-m3ZfB4eynYFw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] iio: magnetometer: add Infineon TLE493D-W2B6 driver
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dixit Parmar <dixitparmar19@gmail.com>, 
	Victor Chernyakin <chernyakin.victor.j@outlook.com>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 6 Dec 2026 23:51:53 +0000, Jonathan Cameron wrote:
> Please take a look and reply here with a brief answer to each one so that
> we have it for the record.

Thanks Jonathan. Brief answers to the four Sashiko points:

1. [High] The broadcast reset in probe resets sibling sensors.
   Valid. The user manual (section on reset) recommends the reset
   sequence after each power-up before configuring the sensor, as spikes
   during power-up can leave it in a wrong state, so probe sends it.
   But the 0xff/0x00 frames are not addressed, so with more than one
   TLE493D on a bus (up to four with the A0-A3 variants) probing one
   puts the others back to their reset configuration. A single sensor
   per bus is not affected, and that is the only setup I can test. I
   plan to handle it in a follow-up together with power-loss recovery:
   when a measurement times out, re-init the sensor instead of failing
   until a rebind, which also covers a sibling that was reset.

2. [Medium] No I2C bus lock across the reset frames.
   Valid. Fixed in v4: the four frames are sent with __i2c_smbus_xfer()
   while holding the I2C_LOCK_SEGMENT lock.

3. [Medium] A torn read is possible with clock stretching disabled.
   Valid in principle. The driver waits out the typical conversion time
   and then polls Diag, but a conversion that finishes during the 7-byte
   read can mix old and new bytes, and the single parity bit only
   catches some of them. The fix is to read the data once more after
   Diag shows the new frame. I would like to do that as a follow-up once
   I can test on hardware again, unless you would prefer it in this
   series.

4. [Medium] No power-up delay after enabling vdd.
   Valid. On my board vdd is always on, so I did not hit it. I will add
   a delay based on the datasheet's power-up time in the same follow-up.

v4 has Andy's changes and the fix for point 2.

Thanks,
Viral

On Mon, Dec 7, 2026 at 5:21=E2=80=AFAM Jonathan Cameron <jic23@kernel.org> =
wrote:
>
> On Sat, 05 Dec 2026 12:51:25 +0530
> Viral Patel <viral8854@gmail.com> wrote:
>
> > Add a driver for a 3-axis Hall effect magnetometer with 12-bit
> > resolution and a built-in temperature sensor. Communication is via I2C.
> >
> > The driver runs the sensor in master-controlled mode. As /INT is
> > combined with the SCL pin, the interrupt and clock stretching are
> > turned off.
> >
> > Communication uses raw I2C transfers rather than regmap. Once the PR
> > bit has been set, a plain read always begins at register 0x00, and the
> > register address byte of a write also carries trigger bits.
> >
> > Channel data can be read through sysfs and through a triggered buffer.
> >
> > Datasheet: https://www.infineon.com/assets/row/public/documents/30/49/i=
nfineon-tle493d-w2b6-datasheet-en.pdf
> > Datasheet: https://www.infineon.com/gated/infineon-tle493d-w2b6-userman=
ual-en_dc6d4e62-cde1-4d4b-87bb-c3368e25e35c
> > Signed-off-by: Viral Patel <viral8854@gmail.com>
>
> https://sashiko.dev/#/patchset/20261205-tle493d-v3-0-19fc44f81339%40gmail=
.com
>
> Some interesting comments.  Not sure there is much we can do about all of=
 them
> though given the unusual nature of this device!
>
> Please take a look and reply here with a brief answer to each one so that
> we have it for the record.
>
> Looked good to me btw, so with those minor tweaks Andy asked for v4 shoul=
d
> be ready to merge.
>
> Thanks,
>
> Jonathan



--=20
Best Regards,
Viral Patel
Cell :+917359748089
Email : viral8854@gmail.com
