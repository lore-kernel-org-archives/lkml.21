Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797687484;
	b=evlR3s9BJJKU3mBG5f0xujteK29QQstVSR9fwsp1jdCfuIBQ3ZnKN7QDnEJIzv9PTAQD
	 JV16o4NoWaqZwHTWXtQrzfYBMLo5eYoYvaOKNqqqHrNeGy3K7Bwmx9CDffL63ch65CglJ
	 jMofXtB/jvhdz8fGrjq5DDYWYueGWZutnmscmoCmjArQP/SMqZS63c9njDgwJnP77a1Zi
	 lSy7E2m7PThAuWS167KV/S9M2kVFPOC+tXMIuTcTt1QJgcfiY5l8KrvAyH2cw+hI0MwiN
	 6Uq/S5WlJaEhQ9G7AZHptpmXe7Tl19OLxzD3+af0//uMCW3kzomWkSvAYgcC6pwWbVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PfSAm/uQf2lHf57eIdKHrr3i7lrAqcF8NrsqctJgvQM=;
	b=Iodi6BKpHQ555VgwOTceRxZwfcVHsm91PIIM8bqMkxnXeH2dUfXGw5Ehwfxuwo5s+432
	 enW1UTSAIsxlm6fIhT1q2JXg67Io4pdFQxma/3QGt8CnX1nWqbGcHgf0EjlKdXcc/1tvL
	 2rwGt1HBZ0dTRSiVeGHwLlpY7E2cAnkX3TQISYUVHuOKO2FgDfOicvVUCLwXfMJJqR4/c
	 rjT7lZQXHcXl52c2XF8XTu/yColnsesvkDeKnf765/lzVPsGDlb9z/TkJwwoVztNDzDaD
	 gwbgDSr1v67AWxHuBEI8GUjRNf5SAeCN2dKzinhSWhuVZJWYfauPerVYCI+NLUSJlrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=k1Xyx4st;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C254B606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C254B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=k1Xyx4st
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f1cbd04987so435535e0c.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:38:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797687483; cv=none;
        d=google.com; s=arc-20260327;
        b=MjzNbaHj96/YuK/XcVRNgXbDRF1VhsBcX3FavW2jhx3Kl7NFOUpwtxmz0/SdcvEAT8
         dT5dsYqo9E7b39zZ3MfXQyM0hn/suv05rSkvoRmPQPyVaC1IS7lVUQP7l9qdIS63Ogvr
         IsixElQv5Vl1qzkj8lLIbMLAVMYUvnPxWryj1RE/tWuwk+aw2ypw2xy7mQxOi5MqrkG4
         cjDShTC77g1PCHI8fx6lnDexn/QmC2yNfAfwUP0pqYzLvR6rmRlVCKOwv+IWl+u7WAjT
         kkzoGDNJmMAyLR7MYcRTS1qVpnzIrYhgQ68FjTtWM5JMb5bVjzrO4b1TrGxGk6n6vCM0
         l6rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PfSAm/uQf2lHf57eIdKHrr3i7lrAqcF8NrsqctJgvQM=;
        fh=PKhQ51LG45EmgG5+4s7LIfvK4OYmw34Y0HWwqi18+5E=;
        b=N3V/zBExn3yZHThH2aC+Zi+3PDZx+IcA6Hn65QvTz8GFl2iPenTWgUsIpR9AZr3Lpv
         L16RHdsYMk4EecjdqgOKZFQu//kYzjme9ZgOsylV1xq5ml3Q5xCgnOdzolhYjj5Ut8kI
         QqzTwk89xLJ4wiA1eG5FLIWnWmyarMfdeMeDyccXssUTpyvY/O8u8lv3U5NS/sk4VRI7
         QSwqJ9y/J6L3U6oes6v9SzSHRB3P3NoMSSShmGFWB1o2umbOGdQrL5mTldxtt2ZfRcb+
         bI5f4fvSImfzVDAjcIQDb1ppBVeIt1/efFgQ9NrlxebKxC8nXVsgnru7zl2I1H1DwI79
         WAjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797687483; x=1798292283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PfSAm/uQf2lHf57eIdKHrr3i7lrAqcF8NrsqctJgvQM=;
        b=k1Xyx4stmoRSGFf/bTzFi9fuvbDGMQwSCv8JAHt1JeNd03qh6fHC4MUhVVHyjozIDt
         4MbGxeAq798XAEz3TbZVG653zia3LMVozKNq410Tc/Dim6QSVzeGDlsN1WDmfM8oEJNX
         VFf77jL60xRm7/1yaqhyH5xMIbeHMjJynddDs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687483; x=1798292283;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PfSAm/uQf2lHf57eIdKHrr3i7lrAqcF8NrsqctJgvQM=;
        b=BRmYaVebX9ltHMjVM7h6g5c9lHnDQFIOX06GyQXL+DfG6Llfsu8DDNybeoAtWPZcH4
         OnfmO6OvzBM8+jjisdxhAl15nayw22hi2wTrqMUqZzmyRPairrgiMtqJUr5xyHts/Um/
         DO1ewyEUBPYzcUCBXJ1cBz/pn30EdiKDQjSPpGL8Ebqscdtr6GeOFBfJ5oRH/dIHz45t
         LZaYpZuceKjQT0D8NaO+h0gpAK2LJOhLXUCLVLfczDyhMy4XqMF0bPs3aJgyWXKDm/06
         T6GiHryte/ZcMT3jDZf7foDEzyo8TA0Hw+Cp/u1VzaB5Hk36oOHmoEfbWLWwo4NS2S4w
         TfNg==
X-Forwarded-Encrypted: i=1; AL+hErHYyVcEqujHHNOSRO1W88cli9nm2DiMTWWmEMSPzAz5xL0FHVRFi89wOCthL8hP0LgNQfIyLz0IAC3eR9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uERUKNaRMKk2yAAXCQ6L2m0oy8Fs6mlSPVrX6Jjkxmqdo35XKnt
	IT1YOJ65svU6gJmT+KR8Z/FgYadBS2uC3JeEHq0+Vexj5638T/2cJ9oFNLpdXCEGkwWktCzgsjY
	QMmp9GQAiEuVif+btHIBecxF25T5+tiAquK1VZAGz
X-Gm-Gg: AZFdTZevF7h7T6FB93KV4OhtTfVzcA6oHPqTf7S3I3J0+rzSmyWChC0AHtYxHG/nUS1
	2qZx+YzvTUFukN3G3mkZIYQRgX53e5JTtVHYKlDiT9oPgQtxWHdp78p+mtt3xd+1NxWQ5EPsWcV
	zQceVWPm06ugZCX7bPGECfk+UqP2VUPJULjuRrkmHZ1cZeHw2drCkml3cliEkG+zeZWDCONbT4B
	6nGUEqLK8iZQOscJrGTG8Z+b7nvMLw0iggU4O9i9iNMls30v6JjIgNKHKiy8KzgofZU0UBJ1woY
	HjNNnYesApw0DufGp3eKxSNpkiu/IivC8DXzWIBfC9Y4YmQCIKm87AR6s3y8e28sBvW/u/28ett
	6Gzi0zfMnSvcdOLQGIaWzpevSB5mxzabV6Qdos/VXjMFvnD46QkhDeu95P+/I3HCv5TiXApa/RA
	xl9vqbvdaoa3lLd1M=
X-Received: by 2002:a05:6102:3ca6:b0:7db:2e75:9da2 with SMTP id
 ada2fe7eead31-7dd908eac94mr396995137.26.1797687482709; Sat, 19 Dec 2026
 05:38:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218110615.3324913-1-shivakumarmar@chromium.org> <2026121817-scooter-unworn-7e06@gregkh>
In-Reply-To: <2026121817-scooter-unworn-7e06@gregkh>
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Date: Sat, 19 Dec 2026 19:07:50 +0530
X-Gm-Features: Aa3M54oIWvn13zGTsLZ709-kePY1y39kgMPMjsKer38Uz960piQiLg9HxTXG4cA
Message-ID: <CAJnA-v4PmK0PqDYXjpjgmntNHpdhR9EPod5sMAcUXnLFhT2_6w@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] usb: core: sysfs: return -ERESTARTSYS when device
 lock is interrupted
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

> This change doesn't actually do anything, are you sure you tested it?

Sorry for the noise -- v1 accidentally exported only a follow-up formatting
commit. The full diff is in v2, and I build/boot-tested it on a ChromeOS
6.6 device.

Best regards,
Shiva

On Fri, Dec 18, 2026 at 5:02=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Fri, Dec 18, 2026 at 11:06:15AM +0000, Shiva kumar Martalu Gachanti wr=
ote:
> > USB sysfs attribute callbacks that acquire the device lock via
> > usb_lock_device_interruptible() or device_lock_interruptible()
> > currently return -EINTR when interrupted.
> >
> > When a userspace process (such as usbguard-daemon) is blocked waiting
> > for the device lock while another thread (such as hub_event()) holds
> > it, entering suspend freezes userspace and interrupts
> > mutex_lock_interruptible(). Returning -EINTR prevents the kernel from
> > restarting the syscall after resume, causing userspace to fail with
> > EINTR instead of transparently retrying on thaw.
> >
> > Return -ERESTARTSYS so interrupted sysfs reads and writes can be
> > restarted automatically on resume (or converted to -EINTR on syscall
> > exit if an un-restarted user signal is pending).
> >
> > Fixes: 7dd9cba5bb90f ("usb: sysfs: make locking interruptible")
> > Fixes: 4e0197fbb0ee ("usb: core: sysfs: add lock to bos_descriptors_rea=
d()")
> > Cc: stable@vger.kernel.org
> >
> > Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org=
>
>
> Again no blank line please.
>
> > ---
> >  drivers/usb/core/sysfs.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/usb/core/sysfs.c b/drivers/usb/core/sysfs.c
> > index cf4ef7fccbe18..9afea42726fe0 100644
> > --- a/drivers/usb/core/sysfs.c
> > +++ b/drivers/usb/core/sysfs.c
> > @@ -33,7 +33,7 @@ static ssize_t field##_show(struct device *dev,      =
                       \
> >       udev =3D to_usb_device(dev);                                     =
 \
> >       rc =3D usb_lock_device_interruptible(udev);                      =
 \
> >       if (rc < 0)                                                     \
> > -             return -ERESTARTSYS;                                     =
       \
> > +             return -ERESTARTSYS;                                    \
> >       actconfig =3D udev->actconfig;                                   =
 \
> >       if (actconfig)                                                  \
> >               rc =3D sysfs_emit(buf, format_string,                    =
 \
> > @@ -131,7 +131,7 @@ static ssize_t  name##_show(struct device *dev,    =
                       \
> >       udev =3D to_usb_device(dev);                                     =
 \
> >       retval =3D usb_lock_device_interruptible(udev);                  =
 \
> >       if (retval < 0)                                                 \
> > -             return -ERESTARTSYS;                                     =
       \
> > +             return -ERESTARTSYS;                                    \
>
> This change doesn't actually do anything, are you sure you tested it?
>
> thanks,
>
> greg k-h
