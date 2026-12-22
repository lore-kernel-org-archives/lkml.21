Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797909848;
	b=iVO8JXvrkAkP8YKDSyxtpVVx0J7JUb3/8vIdHqRJ01ukLmo+ZHhysYK6GrKx+86Sq2Vj
	 siRJsxEBHb8O1JNhr4V5UeZiZxdr0TzcTCXkhPZgdl4xDOCsCMLduG2nxB1DO4B0We7m7
	 PxtF0p5j6c8xAnCyhGNLdZXJwbDIQqoO5USpT6iEqTGFeeXTv04e27BGANG3TlOv7Ja9q
	 tW5kAf/5h4kqg02QHoM0KnTYgXqkbKkTlFhky8bQ8HMCLpbnx1jOfxHbLyuTCApEimkQc
	 fSzkgZ09O/0qTyp8ko4zStQNUs4mZ7zwVXHVYJRjhB4StvEyB/uQKMwydxBFV8LqNUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nCAYxEHzfoHsoMkjndQhrPk1qWFlILjgafoMB6xjSco=;
	b=x0VBs7VXYpP2S1/7xmkETDKBCpq2HhuXQg8+xsM9GDRW87NY3xxhEqVYv5eZik1Jhqvz
	 0iVUClsOR7HfXiBh64lXHwQWb10EI4+sqBrOOVbvoPVAb1WwubmdzHmIk/PYkt6wzLCio
	 Tq7SBdtWMaQbhqKffUy1bA70GbJCkvUlCldQsDYBZTGW7r/pAgnMDbo7LedCaNlpFoXOT
	 f0qJIzvE6e4MURz4LTq+4PYd0G/K+7yZcBD95twbtkgdyjnsuAL/PR63DkYn4YvOC9FfR
	 PH1DkIPob+MuXUZDOvJywqG53JQLLFno1fS+AQptc7fVn2RQlxh+ai/8TCaaiesdFag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="saU9D/C8";
	arc=fail smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643EB606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saU9D/C8
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-6820c83584cso391766d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:24:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797909847; cv=none;
        d=google.com; s=arc-20260327;
        b=IhhIMcCpqRpT3xleqet+o0JPmE8kPjB/0F0ysxjCGaNjwq+1GZwJaW/0C/F9kMEdAy
         IPWcXXw4Vjc6LLIcyjlu4rTZ4VJ809qxIiNy8Hx6YhjxF6036hkX/ZW0fHSSulZlL/jk
         4xKlC6/dryXgRXH1sxhbcxcPMG+AmbL3a6koPlCoITyBiU9rDyHv2gaBLucEanxIYOgd
         dvN4QNA8Jq+h/wSig1WTmOo7xI7Rhca4GCRS/tAg2h78qQPbxtO421Ji0G/IBjDVP/VX
         fjqLhtrQv8n5MN6w93S/W1Drsd7UB9UHtHgBnnPjbwyM0GY/VTjgV+JZT6WAwTgoU9GJ
         vu3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nCAYxEHzfoHsoMkjndQhrPk1qWFlILjgafoMB6xjSco=;
        fh=B3ITPB5ijwb8rCVVgJlPOiQPJGRIykjoFIA+euEQkIw=;
        b=rv+HYwrXoUlQPz+AvIYnUSanNrzAv4X/sukQnxTH8QGMrQnY5XDCD+m/qeKBQuJJ3P
         ndPCrtisThtHVPwZPQm5BBHDfqgr7LTkLPvaiyJa4NzrlJf2F3mHsUB7z/0fBDqMQNqF
         h8E1c8pEpDHCGNBHx0iKcpisk62UVcc0HdcGLg096ArXDsYOjvuBMkGY6+9qDRRTyLUP
         YW5FYclxrOfNGZI2tgxtCNhr0nnpBWjb2sVK/21+8pthQ91ghMCmgGHwsjSXNpp2Zi39
         fJAGub1MiiOAdqIR5/GMPua8K2Jz9CGHV12qsZsyQWtI4zcD0eq+29XtrQLtlFOKWwLx
         Oozw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797909847; x=1798514647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nCAYxEHzfoHsoMkjndQhrPk1qWFlILjgafoMB6xjSco=;
        b=saU9D/C8EINlOZC1zCstqHPlGRgD5MfHsv7VLF8ZHBNJagznzF60trqJ9BHK0LNgvb
         aNFGR71VbRwlNoyz+szhluIJ/U711AAS06PM7NFXHVh0tHeIYF+PqZNkDbzCxiQEvH+q
         h99e0qbDDARYEsR5/CCGc1YTG59t/CEDIM/3cYhAktpTxAEl4au0MGcwqQ5TvmJxw0q+
         tinqIYQ0ctiMMH2guD1OXLH5WHj891JHewD50uGQxaXGbTBz93Xgqxs9BTQIu1tP4DOK
         0vIP9XwqvqyuXOCUCkhuOnoR25a4ScmC8PtLA2R+sk81Ru6wiwTRyHpB7NnEO8Wopmpa
         NdLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797909847; x=1798514647;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nCAYxEHzfoHsoMkjndQhrPk1qWFlILjgafoMB6xjSco=;
        b=2vZT68f5KfYn2uWVg94tiJ+JwHml8npPvVMxmWGMxuaR019knQkcI9SJhVQQ1W3H6E
         QP2Oe7eOej52tzAV4Ly952yKi4kYgUDy/N1+CZdJRluYzKIjjzL3kd29Ji1Nh/hXT2b4
         ELbgcw0AbxEgbJ1pAhNxNJNTdzUU2X/bmaUJQcBK0KkyeFppDhbzVS2YNUAtlKVJ1D9C
         ub7IXpedaPGmn4Mm0MRzjmRHuf4w9ZNwXu+hhZgsVQ9gH681Rp4ZLWE6qHXC8qRI2ruV
         AJ/XvgBaXciGgiqZ2Y6c0AGE7yjavC+F8brVQ4i3CvLL6+EkBh8nZLcfAM8v7GVTSPEE
         Jo7g==
X-Forwarded-Encrypted: i=1; AL+hErE+bmg9TJxmyUBgvSQjr6IGPXlMDGD4SSIn6Ev3UI39J+aCbuBomjUStQdU7e263hxWBPh+//rY5MWEy/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo7Vok8MAcZ20Pync0ldipo8N2FMtB0uoRz9IVYr1PK/4UIIkX
	0GsLGChO5TpxNtKiFmmZKJHnpg+ANQRGOqgxa4Bi4qGPkCZx9QN1An0mFW8IeV/X8OK4+KDvp43
	Tnww83YEn7Czy/s+zXbIiPNY5AlVyF5Y=
X-Gm-Gg: AZFdTZfTOFqTLwS90sKrUNn1wXH2edDGd2VATEtLxzdUE2r9a1Hj4V8e64x0AUtqzwn
	oPFjpZWaIgbHIo/qFXEA+oLpqWF5cQqFY8uvWQf6EJxZZyxCuEXR4ZinYBmsn1RJvzhQJpfNJNJ
	3OdtDyIxwPkn5p+ZP3ORIKjxKL5S7Yu0ge9KvNElRlpewZCv12uQs0PJBIl/s+hPGw3VCN4Urp7
	paQcMaZYmDJ7CmOsDQxwDUNS6qEY1Z/a8OW1liOd2WTvxn0yCE3WzHnLNKiljQHjTSMZ3EtQWP3
	lLatFhNxoiMaK6bccHHFnMLZvtpZDCu4ssRQigCiK0iYor318SciEs8RDgW2LR4CL28xYVPqVBo
	FRZc9CObhGpKrMfVH257xJBCJEep8M4o6hK+Wztif1P5M/ecJoWm4j8DTS+aBwZqfL8soHIj0Nk
	41cE19wiC2olUGhMTxAv96T3ZhB7KrZ6czFY5bk4Y5QbESfB5N
X-Received: by 2002:a53:bf12:0:b0:67d:c305:ca24 with SMTP id
 956f58d0204a3-6820eb774bemr130311d50.110.1797909847313; Mon, 21 Dec 2026
 19:24:07 -0800 (PST)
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
 <20261206235153.6fa0be86@jic23-hlaptop> <CAFkCdFz6-X9zJdpj0KtjbDL0HBDkx2A13iOy7-m3ZfB4eynYFw@mail.gmail.com>
 <20261220124342.1c1c4287@jic23-hlaptop> <20261220134334.678aa51e@jic23-hlaptop>
In-Reply-To: <20261220134334.678aa51e@jic23-hlaptop>
From: Viral Patel <viral8854@gmail.com>
Date: Tue, 22 Dec 2026 08:53:55 +0530
X-Gm-Features: Aa3M54rSWpojZSU-n3dCMAxtGF-FoNqtl1suNLpColhpM_cgUd0ia_W4v5G8pPQ
Message-ID: <CAFkCdFw+n8gzK-qnixCxd4QacvHRU+tKRmqVK4YSU=dkbs3Ymg@mail.gmail.com>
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

  On Sun, 20 Dec 2026 13:43:34 +0000
  Jonathan Cameron <jic23@kernel.org> wrote:

  > > > 1. [High] The broadcast reset in probe resets sibling sensors.
  > >
  > > I'd be tempted to not cover this one unless we have real platforms.
  > > It might be possible to check for sibling sensors and just skip the r=
eset
  > > with a suitable warning message if that occurs. Maybe even add
some tracking
  > > to the driver so it resets only once for each bus.

  Agreed. I'll leave it until someone has a board with more than one
  sensor on a bus.

  > > > 3. [Medium] A torn read is possible with clock stretching disabled.
  > >
  > > If you aren't seeing this in practice with some long runs of data cap=
ture
  > > (24 ours or so) then maybe just treat it as a corner case that
should never
  > > happen?

  Makes sense. Once I have the board back I'll run a 24 hour capture
  with the magnet held still, watching for outliers and parity errors,
  and only come back to it if I see a bad sample.

  > > > 4. [Medium] No power-up delay after enabling vdd.
  >
  > I'm not sure if leaving this one for now is a good idea.
  > However, I did a little datasheet diving. Looks like there is a constra=
int
  > on the power up ramp, of 10usecs, but nothing to say when the device be=
comes
  > active after voltage is reached. The ramp is the regulator drivers prob=
lem
  > not the consumers. If you managed to find a time until device is powere=
d up
  > post rails reaching desired voltage, then point me to it!

  The closest figure I found is in the same table as the ramp time.
  Table 6, "VDD power up and power-cycle", on page 10 of the datasheet
  (v1.2, 2019-04-09) lists:

    tAPC Availability power cycle typ 150 us, max 400 us

  with a footnote that it is verified by design and not production tested.
  The datasheet doesn't describe it further, so I read it as the time until
  the sensor is available after power is applied. If that reading is right,
  waiting 400 us after enabling vdd covers it.

  I'll send a small patch on top of testing that adds fsleep(400) after
  devm_regulator_get_enable(), with a comment pointing at tAPC. If you'd
  rather fold it into the driver commit while it's still in testing, I can
  post just the diff here instead.

  Thanks,
  Viral

On Sun, Dec 20, 2026 at 7:13=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 20 Dec 2026 12:43:42 +0000
> Jonathan Cameron <jic23@kernel.org> wrote:
>
> > On Sun, 20 Dec 2026 10:20:28 +0530
> > Viral Patel <viral8854@gmail.com> wrote:
> >
> > > On Sun, 6 Dec 2026 23:51:53 +0000, Jonathan Cameron wrote:
> > > > Please take a look and reply here with a brief answer to each one s=
o that
> > > > we have it for the record.
> > >
> > > Thanks Jonathan. Brief answers to the four Sashiko points:
> > >
> > > 1. [High] The broadcast reset in probe resets sibling sensors.
> > >    Valid. The user manual (section on reset) recommends the reset
> > >    sequence after each power-up before configuring the sensor, as spi=
kes
> > >    during power-up can leave it in a wrong state, so probe sends it.
> > >    But the 0xff/0x00 frames are not addressed, so with more than one
> > >    TLE493D on a bus (up to four with the A0-A3 variants) probing one
> > >    puts the others back to their reset configuration. A single sensor
> > >    per bus is not affected, and that is the only setup I can test. I
> > >    plan to handle it in a follow-up together with power-loss recovery=
:
> > >    when a measurement times out, re-init the sensor instead of failin=
g
> > >    until a rebind, which also covers a sibling that was reset.
> >
> > I'd be tempted to not cover this one unless we have real platforms.
> > It might be possible to check for sibling sensors and just skip the res=
et
> > with a suitable warning message if that occurs. Maybe even add some tra=
cking
> > to the driver so it resets only once for each bus.
> >
> > >
> > > 2. [Medium] No I2C bus lock across the reset frames.
> > >    Valid. Fixed in v4: the four frames are sent with __i2c_smbus_xfer=
()
> > >    while holding the I2C_LOCK_SEGMENT lock.
> > >
> > > 3. [Medium] A torn read is possible with clock stretching disabled.
> > >    Valid in principle. The driver waits out the typical conversion ti=
me
> > >    and then polls Diag, but a conversion that finishes during the 7-b=
yte
> > >    read can mix old and new bytes, and the single parity bit only
> > >    catches some of them. The fix is to read the data once more after
> > >    Diag shows the new frame. I would like to do that as a follow-up o=
nce
> > >    I can test on hardware again, unless you would prefer it in this
> > >    series.
> >
> > If you aren't seeing this in practice with some long runs of data captu=
re
> > (24 ours or so) then maybe just treat it as a corner case that should n=
ever
> > happen?
> >
> > >
> > > 4. [Medium] No power-up delay after enabling vdd.
> > >    Valid. On my board vdd is always on, so I did not hit it. I will a=
dd
> > >    a delay based on the datasheet's power-up time in the same follow-=
up.
>
> I'm not sure if leaving this one for now is a good idea.
> However, I did a little datasheet diving.  Looks like there is a constrai=
nt
> on the power up ramp, of 10usecs, but nothing to say when the device beco=
mes
> active after voltage is reached. The ramp is the regulator drivers proble=
m
> not the consumers.  If you managed to find a time until device is powered=
 up
> post rails reaching desired voltage, then point me to it!
>
> Jonathan
>
>
> >
> > Thanks,
> >
> > Jonathan
> >
> > >
> > > v4 has Andy's changes and the fix for point 2.
> > >
> > > Thanks,
> > > Viral
> > >
> > > On Mon, Dec 7, 2026 at 5:21=E2=80=AFAM Jonathan Cameron <jic23@kernel=
.org> wrote:
> > > >
> > > > On Sat, 05 Dec 2026 12:51:25 +0530
> > > > Viral Patel <viral8854@gmail.com> wrote:
> > > >
> > > > > Add a driver for a 3-axis Hall effect magnetometer with 12-bit
> > > > > resolution and a built-in temperature sensor. Communication is vi=
a I2C.
> > > > >
> > > > > The driver runs the sensor in master-controlled mode. As /INT is
> > > > > combined with the SCL pin, the interrupt and clock stretching are
> > > > > turned off.
> > > > >
> > > > > Communication uses raw I2C transfers rather than regmap. Once the=
 PR
> > > > > bit has been set, a plain read always begins at register 0x00, an=
d the
> > > > > register address byte of a write also carries trigger bits.
> > > > >
> > > > > Channel data can be read through sysfs and through a triggered bu=
ffer.
> > > > >
> > > > > Datasheet: https://www.infineon.com/assets/row/public/documents/3=
0/49/infineon-tle493d-w2b6-datasheet-en.pdf
> > > > > Datasheet: https://www.infineon.com/gated/infineon-tle493d-w2b6-u=
sermanual-en_dc6d4e62-cde1-4d4b-87bb-c3368e25e35c
> > > > > Signed-off-by: Viral Patel <viral8854@gmail.com>
> > > >
> > > > https://sashiko.dev/#/patchset/20261205-tle493d-v3-0-19fc44f81339%4=
0gmail.com
> > > >
> > > > Some interesting comments.  Not sure there is much we can do about =
all of them
> > > > though given the unusual nature of this device!
> > > >
> > > > Please take a look and reply here with a brief answer to each one s=
o that
> > > > we have it for the record.
> > > >
> > > > Looked good to me btw, so with those minor tweaks Andy asked for v4=
 should
> > > > be ready to merge.
> > > >
> > > > Thanks,
> > > >
> > > > Jonathan
> > >
> > >
> > >
> >
> >
>


--
