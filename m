Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692850;
	b=I51+4+LkAn4z0FsEwlNKhx86el2zWIC3Uh5CdNVqjaukMEH1NopiqTKhkbk7OhYPsPzv
	 GNC3R1ooQncy6aYLPM91mAbq6J3Jdgu063KPfb34NiP3jqKVPezkE/ND7z91XRbtWNAWf
	 oarJ24HsrOr8v0yxY8z63xBkY0pbQ55Q7KNpEJ+uoGsB11pKfTw1NfMhfJTU9RBMFZXiI
	 +AkPamLnw8calcjgRuNb41Cbl545AOQFoseHaWwJJ85Qw6nKenkRPBrccwBSL1O2XQxQt
	 oR7dNegpj8ocDkKElCNTczqJtHYSXjJ4J/Qe+RvIJR3VvABSd+lD2ufjRkjr8qblMYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ocHNtklOND1oPjQ0LSP/swaL1khDdM/2MIjjRjBD3fY=;
	b=2D4fZyziz7fbBD8ZrsQy3z85wr0eywG2KBBxl5VN8oKM4W9SXqy1Rca+iohT2sM2yOIl
	 kK1iduaqzYUtF2XbWaXTDE4caMjFNY+7fQ/7i205ks249W1O25TFwJtXT40ybFKZ3J44d
	 QJzUjHo0O1G1o+5waFm0ucTTHGo5OysjpQbV8o893nZS29uFCJWGP4A8rhjthd3FTQClD
	 TLV0SHE0Q16nCVAdk26/+80HPdgVjGvOdV1CnTgeNqEPq16ktAbZBigZN2JA0LlD0H3Af
	 +UewLIkqx2SgEum33I7t+A8lq1iCz9FgWoVAPtxPbbz9lGEkCf3Tk68WBVR9C7lmXUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IrxF7Xvj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828F7606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 828F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IrxF7Xvj
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c553fbacdfbso258529566b.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:20:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796692849; cv=none;
        d=google.com; s=arc-20260327;
        b=kZvqNQTF3YUAXxjUSSC9chvGOvg9Vu72zNbuEpBbLpKyunqJ0K1rTqsGpSVOz/GQ0E
         RmulnpaMKkLmwWqbOX7wmyGpYtVLfmQWblITV0wPWS+TizYQYmBKz0kPogLrhMbe34p0
         aVdxLgGkodxbZ1RFeu5mH5ApS4alXN1u3BKH9+1EGbipAHFTzNxLkL8ihrZ3KhvXcp2o
         +7+9/IiVN9k4rAh8oaRWS3FByASZGIUO12IxwVZC/+w5Shfoh2EBhk9taa93K9Kw4VZb
         Kzl9C+K28wvscFniSA2XLYRGgsLE/BvW/4cS+UinDAz0DT/2F88a+bKHp2yWkE/p/xjd
         JP4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ocHNtklOND1oPjQ0LSP/swaL1khDdM/2MIjjRjBD3fY=;
        fh=3QSBaVTXkhr4uo0YSsKDGKP+bey4szNUSIQMoxYZD48=;
        b=lKFHaPJ94xK98eLR00tDhgjH0tIzv7Stse76Oa9GshFDauJSInMZ9HnlLzPTO6NyMk
         uUeKQb59xYk0KzZjSTGGAFRATMeC3g7g2Zr/4nBVs/NYD8Yk6dWj623zy3GjQvL1Y+3q
         E7wnSh07IGNpx2HeLd0mBq5tqABlsJrb2210uPi3uYOlTWBhyZXJ1/GjlEQ2gT9rIROG
         +4VrMGE39Riml5GyHRzfsQs7bkNmsatUtBftmdjxKpBZcwdk6OGU+WepDptFwB6tACFB
         8xv5aBm32wyEM7wy73d1rrJgO43+fFa2eQWkosAISCNwqvRaBK9RivembHfeukUKy7+4
         GDDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796692849; x=1797297649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ocHNtklOND1oPjQ0LSP/swaL1khDdM/2MIjjRjBD3fY=;
        b=IrxF7Xvj13Uu0ahzO1PKxpmWBPdVRK0ICfqbHpfZTwzr5pJsbhOtHOVIEhENNEG7W8
         eF4UXekfWAEVAD4sPmZ68FX2A9Q27FieNyoVwIjPb6/YmM4I/MJHl5zGGMS38O0JZZhV
         4z/o29J6vkvkXjQHYyLbKnf3tpqj+m+eB7pEl/sivjb5OO0ybYXd01nZwKpXIXh+Miod
         VBTFUevoquYRpSx/G3oZBKSKJtBrMMaHQE5NBAnGyI/IJMVgABL7vpuKjknps7HF/4rR
         msWP8x4dH9VmyrUXq0uDZfZ0DtoHiHrsNlIdfw82kpwAD53nvz2bfZeUbsJBnk0AHsx4
         zY1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692849; x=1797297649;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ocHNtklOND1oPjQ0LSP/swaL1khDdM/2MIjjRjBD3fY=;
        b=NPjM7mZQf0O2VGcRdJBi3DPlhohFZVsQNqyxRYZiuGOxy3XrIKl6QHPfLucIYPfGqN
         OQvxj49QP7+wIDXVPLMIMam6AZSJrNH89A0ydI7pU8tgj1cvTAdp0YznsB/BKV0UxbSR
         jfZFQgBOmZf21Mob5w0GEd5JH7I1NsIM2mLuUiI3UtOKxrgXdp0bxg+lqd5DkwpCC3J/
         mQ9qKdw99i7EV/8W4HiHWly9cAlNBKY22HdvWeJOsHfPvZ8Pca60VVSWMZ0ZE1/rircq
         A3h3/uP8CllYguXS+FuTzXQRDKhGqldluFkkyfM2SD55OITZ6pGE/oiTAlsH2AUQz3Bo
         w44w==
X-Forwarded-Encrypted: i=1; AL+hErG32jRzA2tpUjUar78O5AAiCqGGhalUzarinCV55w4Gelq+CGaI0P7+IiHvwVwOs8zGTpesIhDZm64MBPM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UyRtRN6IHhgCtcGJ29lgZLLAMyAVDBiyU9tLNnPJQSCDszwHU
	jFheaeOHKLhCH1+TU/CNAHibt7w00wgnCNhvULusUU4ABh17vKwuEhw88gjYjALHqVYNxn4YizU
	/avHLFUxqB5lxKlvto5BgCU/FDvUcXlgFtTEGT2L1
X-Gm-Gg: AZFdTZcdFs4vYBXUIYM9oDIzmuCSaC2KzxSSwJ+CmuBjNgU79klNCbUcrEoDwJI9sl2
	uiqHcB+exoCuGf6MrLiah9Oh2/9mp8N8RRQXnNTx6SgPHw+Tfcs/iuzral6wRxOmSdbru888zIX
	mEZJvvENwgcY6t9BJpzCHEDz0W7KMtynGtsBZMv4yLlglKuGeq55R++VVhR3oqbICRsTAOu9Dvc
	sV6J5FQlmmGhDNHY+67tbApF/p5jV/iqtio0qQ9cL5tkF4Ro1C57uRk9vqVmxeT/qrIr6CpxjHW
	cQBOvqJgw7AokJYIzmSEXybOV8oTV1GSrDQIbg0r347+bIWdYO38EGUDJg1yQMYEyIeKKsmy1Gc
	HM6zUC5uZi+bFLdZpqR0+FhmVyBBQZqreMxJY4FfHxd9MQ5WxHkFXatsP1HNsTOrnTLhrRwg=
X-Received: by 2002:a17:907:728f:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c55678c5ea5mr222531666b.13.1796692848584; Mon, 07 Dec 2026
 17:20:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com> <87ik16kzg0.ffs@fw13>
 <CAG2Kctrb0jgLONPzxjFtpE0O-dBtLTxh88oj8HXhLFC6gMeKqQ@mail.gmail.com> <87a4mgk6km.ffs@fw13>
In-Reply-To: <87a4mgk6km.ffs@fw13>
From: Samuel Wu <wusamuel@google.com>
Date: Mon, 7 Dec 2026 17:20:37 -0800
X-Gm-Features: Aa3M54raGqk3JXg4X5kwYdPipUC7XnxU6Y5eSteZDOdNfwGCj5BHgpywf1PXAvU
Message-ID: <CAG2KctomkCODFiqH9Q=c=p6Um-4UrHdr9YPkpcPhw-kS9KD5cg@mail.gmail.com>
Subject: Re: [PATCH 0/4] alarmtimer: Reject suspend earlier when alarm is imminent
To: Thomas Gleixner <tglx@kernel.org>
Cc: John Stultz <jstultz@google.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, linux-pm@vger.kernel.org, rafael@kernel.org, 
	kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:35=E2=80=AFPM Thomas Gleixner <tglx@kernel.org> wr=
ote:
>
> On Mon, Dec 07 2026 at 12:10, Samuel Wu wrote:
> > On Sun, Dec 6, 2026 at 10:59=E2=80=AFAM Thomas Gleixner <tglx@kernel.or=
g> wrote:
> >> On Mon, Nov 30 2026 at 22:13, Samuel Wu wrote:
> >> >   alarmtimer: Bound wakeup source timeout on suspend abort
> >> >   alarmtimer: Extract alarmtimer_get_next_delta() helper
> >> >   alarmtimer: Reject imminent-alarm suspend in PM_SUSPEND_PREPARE
> >> >   alarmtimer: Hold wakeup source on resume for imminent alarms
> >>
> >> I've applied the lot on top of other changes which fiddle in the same
> >> area. So I had to adapt them. Can you please double check whether I go=
t
> >> that right?
> >
> > Thanks for rebasing and applying the patchset Thomas!
> >
> > tip/timers/core mostly looks good to me, except for how
> > freezer_expires is cleared in commit 182ec6e98482 ("alarmtimer: Reject
> > imminent-alarm suspend in PM_SUSPEND_PREPARE").
> >
> > The clear moved from alarmtimer_get_next_delta() to
> > alarmtimer_pm_notify().
>
> On purpose. Because otherwise your resume mechanism which evaluates the
> next delta would miss the freezer expiries, unless I'm missing
> something. If so, we can happily keep it in next_delta().

Agree. freezer_expires needs to be reset before the freezer phase sets
freezer_expires, so pm_notify() is the natural place for that.

> > However, I see that alarmtimer_suspend() can also run after
> > PM_HIBERNATION_PREPARE when using the "hybrid" HIBERNATION_SUSPEND
> > option. So alarmtimer_suspend() can see a stale freezer_expire from
> > the prior suspend/hibernate cycle.
>
> What a mess.

It complicates things...

> > Some idea like this in alarmtimer_pm_notify() should do:
> >
> > if (mode =3D=3D PM_SUSPEND_PREPARE || mode =3D=3D PM_HIBERNATION_PREPAR=
E) {
>
> I don't think that works because HIBERNATION_PREPARE runs early before
> hibernation freeze and then suspend_devices_and_enter() comes way after
> the freeze and therefore does not provide a valid

Admittedly, I'm not as familiar with hibernate as suspend, but these
should be the relevant pieces:
1. alarmtimer_pm_notify() =3D=3D> clear freezer_expire
2. freeze_processes() =3D=3D> set freezer_expire
3. hibernation_snapshot() =3D=3D> snapshots & write (takes seconds)
4. suspend_devices_and_enter() =3D=3D> reads freezer_expire

  HIBERNATION_SUSPEND does steps 1, 2, 3, and 4
  SUSPEND             does steps 1, 2, and 4
  HIBERNATE           does steps 1, 2, and 3

Because userspace tasks stay frozen from step 2 onwards and
freezer_expires is an absolute timestamp, I don't think the long gap
in step 3 would invalidate freezer_expires.
