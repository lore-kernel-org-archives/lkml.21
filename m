Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797068837;
	b=bUNG53xyl9GPLKObJnbF5BG9xRFVUgFrXWAnhKZMIyYKkD2xc4XvGpOGAjH40kObeCKQ
	 WVe5jcYVwsrCe/AulPczauMScyK6gbeM3+4tBO9Rr7m65VJ+1qKqw78yPzXoS/jB3dhbW
	 /I0IkXpWJb9SeEQjcrCEO5yS1AdgIr9y8jBPNeTRYoss2R2wKT+YX6bAI5Z768UJAWYV2
	 i8m1z8GKvat32ScA/u2f5D0fg9lc2+068KcoHMJzFgr0ttCh6tXXiAhM6yc1Z5tuPDbWi
	 +8yphU3rBZAcLm/yRdyx/GQOEKP1GW947QiGVZCBI8NKXsmSwHxd/4LETuL+U9Cj3mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZJCLVqrb20DxxiUDXsiqRiRPsWH1jcF58J55L4V3HOw=;
	b=zqcxskXa6KMgGRN6maKzES88bB5NR5wfU9Zn6PO+nLXLpXUfltRYCyADdMBSvzzCDJd3
	 x7g1MolTuxD9qftTUdfwltZsCJ3dzdxiYcXFZSDDzzPB0XEuV8KK7uYcZnt9mgpEqX2Cx
	 omCy1xV95JkZjZstysbw8MevOaRoNZspTrNWpQSKS+3BbmSl8JADNVlZm2f7rh3GnK3f+
	 n7CHVsNBgU4c0I9Otg7h3HgUGfDAamdNWmicPQtc17alJZ/Y/OVDJlPPeopxwedGPjBLK
	 JOOdsrARaegh6mLJQc+MXs5jLTWBJ40AMc+ocU0OV2NOf/FIdEpc/bZaagbfG/o0PnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=dionne-riel.com;
	spf=pass smtp.mailfrom=dionne-riel.com;
	dkim=pass header.d=dionne-riel-com.20260707.gappssmtp.com header.i=@dionne-riel-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hc3Shxf0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAF8606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BAF8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dionne-riel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dionne-riel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dionne-riel-com.20260707.gappssmtp.com header.i=@dionne-riel-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hc3Shxf0
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b03815c0f9so15513151fa.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797068834; cv=none;
        d=google.com; s=arc-20260327;
        b=gi0qbcvhFaPe0O+sTwfkON45g6C4hPThR/kQ2TmHhC52ZAfKQCS16aMfm/wuXp948E
         Yz7sHEDyl8AaIhOdp1nHLXqwf/upeGSAV+LHvwfwT+FnSCcn6ZKRowHD5tRt+WuRV2cK
         7n8ZLsoUlXTg64qup5s5m0CYRxDy6B+mlchBz+Xm5DHFIaswyRZVe2gohG0JeFdZnsJl
         jYnawTjxKh76+iPBXc8imIvH6qwkiB6fAuWK9aQW9aNP4/EWGmAGBFe6MN44Z0EvMx8S
         INaNqwanb+yGlVBda4HQg7x9jjszZ5gSWwy+nkE0XYy9VBF4SBC+u8nZDoV2GRVOQkId
         YtXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZJCLVqrb20DxxiUDXsiqRiRPsWH1jcF58J55L4V3HOw=;
        fh=d2tIOypjfRA/3SD2rErqwihXUfowSS2jEkQDhnVVj8U=;
        b=iAgUkgSrbphVYb7kQUtp2Sv09tguQRddoLTctkcgXoLK7NAxs1C7BeUlf8ocGKSmBI
         m+LsgDaPDu6uQZ7hSAV/5DcZEX8bKVzMwGmsmY4zQA0tnXMaewugsHyAoXVQXyEV1c16
         E5W8YJpM+FfQvrfKdFchTm8myV4mnHe65c8yDgqKimBt4cHZdUUYKSfish13YMLcVXjx
         +pYDPSu/a1kNH34BdjmNePRj4Xh9scFnsDiU+H58dpTZAqZUwksWVgcx0q1x9qUg97J9
         m4rnieR5llHKuE/V/kxOF/PyPDtHatP2v5/OcnbxWjrsTJV/0ME9JOPEJWjfcBBeT9DI
         bZhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dionne-riel-com.20260707.gappssmtp.com; s=20260707; t=1797068834; x=1797673634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZJCLVqrb20DxxiUDXsiqRiRPsWH1jcF58J55L4V3HOw=;
        b=hc3Shxf0KOEAqPtM7cyZLX9c7b424MNkCDZsC1+EP8ah9JlJrhHyqEMXKjgYtmtTLP
         tWPrJLFX98Wha5hSpXUd4R1Ez6vZWnXoLNYybfoeNEhhDjaNz7sXfLms69yH+pzjLRT8
         ctnzZYg+cf5/eRfasKD8BZBO9gzKaEKhuJdJrqPGHgXf5vqa8r5h3p/Inp5wekx25h0t
         +byMNymD5zoNXzzxPllT7EnhoyWV8d6JOU3KI+HT/iQyX9yG/I3JtWxIq7eSy4WK8hNW
         pAQiVIyIJHUATS/XShEZBDJe5JXmAV42xqRliXBABS4uoha07qlvC4mKdM5kxjn8HEK7
         DQmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068834; x=1797673634;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJCLVqrb20DxxiUDXsiqRiRPsWH1jcF58J55L4V3HOw=;
        b=jqSkHd4LwVo3FBgI/lCWsorHry1/fiYkQMsvskN3vbdmdasVVnSR2nyc3fyb9veTIQ
         THrwo3l1dDP2lozsvEBSOoQQHQeHDTJAxnxA/R15ViP+FEHmtdsH/v6e2hPMKtOKQtfz
         GLTRyv2ixPXuws7mTjkW2OSftJsbxJQmMxbZvg371MleZX5Ob7i/E0q2ZaH0cLjOs4uE
         YvTv2uQT25CGZyfxG53bLpZKbzY5C0A/5TQmN6WpsQk1GrZ8HXOnRXacHMto2iWj4vxp
         Tfiqq4NUfGM6eHLBoSM+I3z6SWLbO1hLT53c+JVqVNKKYZEj1EpbGQwvsELR7TASnZGW
         rYDg==
X-Forwarded-Encrypted: i=1; AL+hErHZjl9PpgADECkau0TpaBMUaHSgvrtlM4KqciXCr6CbUZijtveO5KUDj89h9j23wTLe8y2gOLSsFLFC5Cs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGig1qKCZDvw0L2/05UHO3nL01Q4Mr1XO6GpVZqra6hfebfH2cw
	jYezKM0nz8G4l2rC6Y7gQfCaAsgpY22J8yPY3f9hP/X2+DXp6JK6ClgIDWvAong16geBeGbh3oa
	O5/vu+LGTkzT5Ujmv+kIENwdMseCssjVbIe9gxS5U
X-Gm-Gg: AZFdTZedB3DD3gX3l4p/W7N7h8lPgjnMJD+jimwIAZkge44ez+0BbLI6FqLZ3mB60Co
	gyxmI6PusqbH8fOxd6aTirg8GVspYCt1rOZIqtAAqzzbssu56RKgBukl2QcGA8PVFhWtZzhSqYk
	YcKKbb0HJZq4+//z5NDh29eXlFoFRVNVvkd4WeB62C76wQCR5sKIKqnMiiZJ2l6uutVzPMRXSg6
	rMQiv8eRDAHAB3xdGAjpQl60/7kzzxM/kDXaZeBQtujRVPM0EPKFgxulOwrD2uVRfTDB6HRYdMg
	M72Pk8byQkeR+vBrIPytMMbRkvPVXuQ8VVIQsboWbVlvKsV2IlLRPKscWRKkluykuDen0vdhIfd
	BRgKXnfByh50XVQOBz7bV+btVK0Qn92q5ptH5ibVKZwEvD4SfdD6NRKEOg52LmiD3aJ9h8A==
X-Received: by 2002:a2e:bd11:0:b0:3b0:4025:bb03 with SMTP id
 38308e7fff4ca-3b45ac201c9mr2656561fa.16.1797068833914; Sat, 12 Dec 2026
 01:47:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260928210648.17166-1-jwuerz@gmail.com> <20260928210648.17166-3-jwuerz@gmail.com>
 <20261019030725.72670a4f@jic23-hlaptop>
In-Reply-To: <20261019030725.72670a4f@jic23-hlaptop>
From: Samuel Dionne-Riel <samuel@dionne-riel.com>
Date: Sat, 12 Dec 2026 10:47:02 +0100
X-Gm-Features: Aa3M54rt2DUsm_h9BuVytHJXjQiFG2MeDJ3uSc-0LyIZxD-P5vqL8PWwX5fUZ2U
Message-ID: <CAN1fySVKOxgjn_rH5MVaFCVd4gjb30fFd-NmwADD+5dFQjADug@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] iio: imu: st_lsm6dsx: Add ACPI ID SMOCF05 for LSM6DS3TR-C
To: Jonathan Cameron <jic23@kernel.org>
Cc: Jared Wuerzburger <jwuerz@gmail.com>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

In the interest of transparency, and for future reference, I, the
author of this trivial change, Samuel Dionne-Riel, was not =E2=80=9Cassiste=
d
by=E2=80=9D an LLM while authoring this patch, now making its way toward th=
e
mainline kernel tree, despite what is claimed in the commit message.

On Mon, Oct 19, 2026 at 4:07=E2=80=AFAM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Mon, 28 Sep 2026 16:06:48 -0500
> Jared Wuerzburger <jwuerz@gmail.com> wrote:
>
> > From: Samuel Dionne-Riel <samuel@dionne-riel.com>
> >
> > The Minisforum V3 and V3 SE tablets declare their ST LSM6DS3TR-C IMU in
> > the DSDT with the hardware ID SMOCF05 instead of SMO8B30, so the driver
> > never binds and the accelerometer and gyroscope are missing. The
> > Windows driver (version 1.0.4.3) binds the LSM6DS3TR-C to both IDs.
> >
> > The device has two I2C resources for the same address; the I2C core
> > uses the first one.
> >
> > The vendor-specific SLA0/SLG0 matrix methods in the DSDT are not parsed=
,
> > because SLA0 is not usable as a mount matrix as it is. Its X and Y sign=
s
> > are right, but it also negates Z. It follows the Windows sensor
> > convention, which reports Z =3D -1g with the screen facing up, while
> > iio-sensor-proxy uses the same X and Y signs but expects Z =3D +1g in t=
hat
> > posture. Applied as a mount matrix, SLA0 gives correct screen rotation,
> > but iio-sensor-proxy reports the tilt inverted. The actual mounting is =
a
> > plain 180 degree rotation about Z (-1 0 0; 0 -1 0; 0 0 1), with which
> > orientation and tilt are both right. As for SMOCF00, the matrix is
> > therefore provided by the systemd hwdb instead.
> >
> > Tested on:
> >  - V3 SE (Ryzen 7 7735U, BIOS 1.03) with this change.
> >  - V3 (Ryzen 7 8840U, BIOS 1.06), kernel 7.2.7, with this change and
> >    the stock firmware tables. The driver binds to i2c-SMOCF05:00, the
> >    WHO_AM_I check passes (0x6a), and both lsm6ds3tr-c_accel and
> >    lsm6ds3tr-c_gyro are registered. Screen auto-rotation and tilt work
> >    with iio-sensor-proxy and the matrix above (checked with the device
> >    renamed to SMO8B30 via a DSDT override, i.e. the same
> >    ST_LSM6DS3TRC_ID driver data).
> >
> > Closes: https://github.com/mudkipme/awesome-minisforum-v3/issues/2
> > Signed-off-by: Samuel Dionne-Riel <samuel@dionne-riel.com>
> > [Jared Wuerzburger: rewrote the changelog with test results and the
> >  mount matrix rationale, converted the entry to C99 initializers,
> >  dropped the mount matrix patch]
> > Assisted-by: LLM
> > Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> > Signed-off-by: Jared Wuerzburger <jwuerz@gmail.com>
> > ---
> >
> > Notes:
> >     Jonathan, the full DSDT excerpt is in the cover letter; a Link: to =
the
> >     series (or b4 shazam -M) would keep it reachable from the commit.
>
> Ah. I was working backwards in time today and applied a patch equivalent
> to your patch 1 from someone else.  So just this one applied on top
> of that.
>
> Sorry about that!  I tend to work backwards when I'm way behind as
> a lot of older threads have already resolved themselves :)
>
> Thanks,
>
> Jonathan
>
> >
> >  drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_i2c.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_i2c.c b/drivers/iio/=
imu/st_lsm6dsx/st_lsm6dsx_i2c.c
> > index c4097ce2bf..11e5ec3798 100644
> > --- a/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_i2c.c
> > +++ b/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_i2c.c
> > @@ -145,6 +145,7 @@ MODULE_DEVICE_TABLE(of, st_lsm6dsx_i2c_of_match);
> >  static const struct acpi_device_id st_lsm6dsx_i2c_acpi_match[] =3D {
> >       { .id =3D "SMO8B30", .driver_data =3D ST_LSM6DS3TRC_ID },
> >       { .id =3D "SMOCF00", .driver_data =3D ST_LSM6DSO_ID },
> > +     { .id =3D "SMOCF05", .driver_data =3D ST_LSM6DS3TRC_ID },
> >       { }
> >  };
> >  MODULE_DEVICE_TABLE(acpi, st_lsm6dsx_i2c_acpi_match);
>


--
=E2=80=94 Samuel Dionne-Riel
