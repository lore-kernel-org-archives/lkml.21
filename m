Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798149929;
	b=AVeB+mPcWudCWp2/NmAqGDHBKKdvGPYmKIZR7mDOZ6q2dt9wVyS3qVZGcIi6LM62FUMp
	 ze9gPU2X0R0ohy27+z0ZUyj6/kOTfb+7khVFmlrs2HijiH7EITJ7VCVdcngbeNrZr03IG
	 5tb31D3roIx4FxBAP8dDN9/f8GPiqdriRgcErm3VLJi/yJye8b4A+pht1Unjwu7I8xoyZ
	 Os5wLObeZKSVqGkmfHkJfmJtYNKBBgAzG+2UiyU2AROenzoXc3+VODy3X9Mt49a+rUUnT
	 gi9eiyJqKBBN9O02Gn1KjmUkgOpz88hTX0d7SeceHM8qR+jYpKsX8YG9wgTu/Oyuh0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nGU7zbsKh5GytQSRVDWwDPzPgfS6KNntqG2jIe7fm/I=;
	b=VIdS/gSpKdItE1QnWwP6hSbwBRjShBSuVf+bpMJBUi38yVyj1I7tPbmUGr7hxllkPB26
	 GMrOGOXxpm1QeskhVliehEdXNcmgLFBoQFexyRItTzui+RxCSNSj9dRl8OhceWRAygoNL
	 zDxgikU5J5HcXRWMbplLsLyfrP3CgsSjBa4ZioFpuwSTU+vTF1Z/2kWUE33ZiGX73/gun
	 OAskMYvJ0hFfnXnZZBgm6yTqeL23/lA2tWOuVkbeLnzbrkq3Kgb6J4NIvXKzwnJE76LZa
	 n/WeRhfAHKuWPt4PwbzzQs9m9zRiWAIRuY35QTOYN0XnoU6VKspUgL5eQlJG039xs+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmNw0tyk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695C6606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 22:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 695C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmNw0tyk
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566cf8359cso510728966b.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:05:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798149928; cv=none;
        d=google.com; s=arc-20260327;
        b=H+vKiGSWtRpa5LULbzLHt6gm8LRVbBMjF3yT06fs6N2RJbWzhGbjWC1oJ1nzzX4l5b
         MqduEnSb3FwVLE4Rn4Wv1WQC6TCdWrzxfDiBMGof6nDJboEKNBWTF9wUvhAR+mU2Cxk8
         p95polyTAf5pcbTzTW3KFoyrD81i8oeIMm2qp+nj04bJEIAExgSpBzzXZngd+gNy0Hmx
         ZtVrs9KG4TLDg5CuL3EC52Z55zB+31J4pdWW+OwmxE7eA7e+Y5Kld0Uny/VPRLbhkIhU
         Tt92by7EegfxznltTgd7ZNp89DY5g45vq86lh5KIVn/3I1E97QWLhmB4JXijcogUhXI3
         VqhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nGU7zbsKh5GytQSRVDWwDPzPgfS6KNntqG2jIe7fm/I=;
        fh=y8jcNo7Dg6TRTfUTqUg4+koqjuux5tNCXtIvdeci6lM=;
        b=LRQRhqeq3Re2kBUXN78a3l7FWXjZGB8cUIPBcinbk10xNubB7jFlyMul9l877Nw4PN
         OhnU7rUjloNZotGthEBctGaNOPHQu56xBbaGd5tgFxmz1arJYFYkETrvhEP/Kv5o3qD/
         a03A1ufUFfP7DHxMQziGAdOlujcc63m6VwV3yiOjmVze7UV7aUZoaOFPQjbUbGxnQSUh
         XCbYKoiAKOy4NRPyCjR3d1OOPVfbSH8gxw+SgCFMaRCn23McLXJFkeNmmtLDiT52ecYZ
         oLwtKmGMcxjPr4g4UNEZ6Iw5FdzQkITdhtOUMLaaoDifPRm7zEaZhUnUCECWiYzoCZxr
         jsog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149928; x=1798754728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nGU7zbsKh5GytQSRVDWwDPzPgfS6KNntqG2jIe7fm/I=;
        b=FmNw0tykbF+gyHoNLjtAvzIthHUwN7p8xHd+2upOgLjOQTnUrZYakuSbfhFZONzg/G
         NHtysR1TAXt8ZNU+hoUOSymhYJQskNOw6Isau1X8L8fazhkkUIgOBU75Z+BIvbIg9CyO
         TultUbUbNXA6dqRNQs7SrBeCxz3jA6fd173lzoX9k6wx++uzvx1ndyIiSm6+RpJpZGYs
         3B6uVsaAYusUCAWBoMWybX2LvQzWzYFgEWJDU51I1sDYwgn//YMYi2ASCoP8fg/+hY6X
         A8LEaEEO8jByRYeCtHOl7ZGidEA4c+NHvBj8hldDRFAtaG5CjJWZpdEH0IwE7V5iuP+w
         RZ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149928; x=1798754728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nGU7zbsKh5GytQSRVDWwDPzPgfS6KNntqG2jIe7fm/I=;
        b=QU98BhbeKu9TbnLyjDPmYN1GfxlRUYWyBxoH/8iHHT5KmCQ8Ntj/vbRilG9A/rHyJc
         894eoFqEhSSs4DcavcbPcXiSxZgv9fgxqIJwbtCK/Fwsur8U4U/kAEzhpUuGC5JS+Rl4
         XRTgcEFzjVfPe7+DH1n5cLMTtkMfbWT6CI00ErREZwN7qsYL4NH39mBtoVVapUkMyD86
         CgHO7jW45KwZ4fjKsz0UmUo+ybw3vvt6zLGC0MLA8fgn6GgcEBhBUSrM9l9g/VQxIl7b
         3odH2qqqIDAVtvpcVLw7yz5RwExtDbANoV4/HYCmUci8rj5bAge86qXfxESOcD65FD8W
         vjKw==
X-Forwarded-Encrypted: i=1; AL+hErEfia5ltk8D3gVIf1xk7jP/dGJUKlYZE4SBS2D7GLdhFuL0rduLo6k2jk5MKsBH/zdZhDrHhYueykLgFXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxilLAkVT7eHj/2dfydXP7PvhhL2R/FOa3CR9T39JmhU83j7xc
	gxaSDVrH25eFpq+98GksKrl7El+2YHo2Lc6mupdVNhf5uinVxizQCY/PdMNWBSDWQms3qtkLul6
	sxXwlQojejha4Y8DPo3PS+mj2tFuX2fg=
X-Gm-Gg: AZFdTZfv2RibTlzZ2GGfjt9vx57qyM6Rgo79k3xDxUXjPIiBduvJNJxPsYx8TdR/+7u
	PT2B8d9ZzEQCPSzg0cnb2bjtXj2rX3U837vk6flPVukO5UQfEoDtpm8J8sISqBSAiOJ7WOuW9eg
	okhWpdnuNSrlRB05gekkNgHHi8n8Ga+QHAlr3E5Y01yWxyzJ6lxNMdymYRH0mkrsSzTgP/V8KY4
	f4paDPVmuuRz8PXpd46P1LAOxjswsL2rR9hMsvWT1bHSxhyQjINS1qlI6arVbKDBmwwB5V0r+JA
	sjXm5YGrXoxnyDQtJWDo7WRSNvSfLFlKYO1oNJdIIq92SWso1auNcMMRQEMR4tMMBiDGA9amB0v
	QQ3buOUa+oaVFbs5ccXCkf7lvy4t0J1fzAY6WPfyOQjisD2LXgb3S4l+PBa3vAdyW31ZdNhDK92
	gZrTVz81ckwIGo8dA=
X-Received: by 2002:a17:907:928b:b0:c56:2fb7:7d50 with SMTP id
 a640c23a62f3a-c59ea82731amr675918266b.45.1798149927590; Thu, 24 Dec 2026
 14:05:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212211059.95984-1-ramonjesusmiranda@gmail.com> <aykpKweg8E9AuAZw@black.igk.intel.com>
In-Reply-To: <aykpKweg8E9AuAZw@black.igk.intel.com>
From: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRhIEhlcm7DoW5kZXo=?= <ramonjesusmiranda@gmail.com>
Date: Thu, 24 Dec 2026 23:05:16 +0100
X-Gm-Features: Aa3M54qZsFO6draEiZ7K6HqP3ThssAqiSE2kf2flfRHDvQzCxqGXTmZ6Lb52u6k
Message-ID: <CAP08=V01B5fJvKK7w+OO2dF70c1-JD5Rtwu7cJstT9H7hZLmEQ@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: mux: ps883x: Clear the connection status
 after power-up
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>, Josh Pozzolo <sweatshopking@gmail.com>, 
	linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026, Heikki Krogerus wrote:
> I can't apply this. Can you please rebase.

Greg already picked it up on Dec 14, it is in usb-next as

  640d4a56958f ("usb: typec: mux: ps883x: Clear the connection status
after power-up")

so there is nothing left to apply. Thanks for looking at it.

Ramon

El lun, 21 dic 2026 a las 14:27, Heikki Krogerus
(<heikki.krogerus@linux.intel.com>) escribi=C3=B3:
>
> On Sat, Dec 12, 2026 at 09:10:59PM +0000, Ram=C3=B3n Jes=C3=BAs Miranda w=
rote:
> > From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> >
> > Since the retimer is powered off while nothing is connected, it gets it=
s
> > final configuration right after power-up. On a Surface Pro 11, a USB 3
> > device plugged in with the reversed orientation is then not detected at
> > all. The normal orientation works.
> >
> > Write a disconnected state and wait 10 ms before the real configuration=
.
> >
> > sweatshopking reported the problem on the same machine and proposed a
> > similar fix.
> >
> > Written with the help of an AI coding assistant (Claude).
> >
> > Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
> > Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off wh=
en not in use")
> > Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> > Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> > ---
> >
> > Notes:
> >     Applies on top of Jens' "usb: typec: mux: ps883x: add VDDIO
> >     stabilizing delay on power-up". The tests below already had his del=
ay:
> >     it does not fix the reversed case on its own.
> >
> >     Changes in v2:
> >     - Rebased on top of Jens' patch.
> >     - Put the retimer back in reset if clearing fails (sashiko).
> >     - Added Jens' Tested-by.
> >     - v1: https://lore.kernel.org/all/20261212091405.4182165-1-ramonjes=
usmiranda@gmail.com/
> >
> >     Tested on a Surface Pro 11 (X1E80100), 7.3.8 based kernel, USB 3 SS=
D
> >     at 10 Gbps, with the delay as a module parameter:
> >     - reversed, port 1: 0/3 without the change; 5/5 with 100 ms, 1/1 wi=
th
> >       10 ms, 1/1 with 1 ms
> >     - reversed, port 0: 0/1 without, 1/1 with
> >     - normal orientation: works with and without
> >
> >  drivers/usb/typec/mux/ps883x.c | 17 +++++++++++++++++
> >  1 file changed, 17 insertions(+)
>
> I can't apply this. Can you please rebase.
>
> Thanks,
>
> > diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps8=
83x.c
> > index 9c0a78e19546..988c7a6b259e 100644
> > --- a/drivers/usb/typec/mux/ps883x.c
> > +++ b/drivers/usb/typec/mux/ps883x.c
> > @@ -190,6 +190,7 @@ static int ps883x_configure(struct ps883x_retimer *=
retimer, int cfg0,
> >                           int cfg1, int cfg2, bool reset)
> >  {
> >       struct device *dev =3D &retimer->client->dev;
> > +     unsigned int reg;
> >       int ret;
> >
> >       if (reset) {
> > @@ -204,6 +205,22 @@ static int ps883x_configure(struct ps883x_retimer =
*retimer, int cfg0,
> >               ps883x_release_reset(retimer);
> >
> >               retimer->in_reset =3D false;
> > +
> > +             /*
> > +              * Start from a disconnected state. Without it, a USB 3
> > +              * device plugged in with the reversed orientation is not
> > +              * detected.
> > +              */
> > +             for (reg =3D REG_USB_PORT_CONN_STATUS_0; reg <=3D REG_USB=
_PORT_CONN_STATUS_2; reg++) {
> > +                     ret =3D regmap_write(retimer->regmap, reg, 0);
> > +                     if (ret) {
> > +                             dev_err(dev, "failed to clear conn_status=
_%u: %d\n", reg, ret);
> > +                             ps883x_reset(retimer);
> > +                             return ret;
> > +                     }
> > +             }
> > +
> > +             fsleep(10000);
> >       }
> >
> >       ret =3D regmap_write(retimer->regmap, REG_USB_PORT_CONN_STATUS_0,=
 cfg0);
> > --
> > 2.43.0
>
> --
> heikki



--=20
Ram=C3=B3n Jes=C3=BAs Miranda Hern=C3=A1ndez
Nefrolog=C3=ADa
