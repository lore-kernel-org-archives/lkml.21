Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798207386;
	b=xQfcMDsD320V2gO3crjADcdB19a6X/u04NnBzTVX/CStBcglrb34qU0KV/6S8hbP+P3d
	 Hb9iorJrax1AiQfUGpikoxXyuEZSvtEbPeUTEP3H4KKmKg4Q/a0uwaa5I+gDwaP/ShNJ7
	 14eH0dnpMhoBwyFd1DEnIhVSXKzbeJpEfnlDkzjyFxqlGZg5Ob0sLhZFNefj6LmmevqzF
	 EGSv2rYjhNPD9+grMblMjpnCT5X0R47rRBtlVRAfA1+m/wIcR+j20Umfbo4vdELMA2n15
	 Wj0ZvR2Xd7I9TVTO1RP7+wUC5aeHO7xHcCiYUKViuccMXWZPDOhQLWOluZCND/N9yCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gJd3PpRAa7ZuYgsAEOy622kDvA3hEYk5T90xW3F9UCE=;
	b=eJ46WjuzbZkuT+rhSaoAHcr1T/xFQ3zUTkdS5ks0UC8M+aZ/lc+mt8exX29u7KYS4Hjs
	 QOObdXQp0Y+BHBv4fa9mcFu1hyjHODAEgCSR7no8AvVgOHoRZQaXk3xVr4n83hc8htY8H
	 iCKu5ROOYSTxnpxGz9dkWifg7hWN+xn+otNbtsqZJ5IukI7iv/bYKGo5FzpvXMNCmvxJF
	 Hvr4Y0xeJmdc9AAce0OT3QvwNeOf4/qDdWgmowjAXGxf6m2r1F5/F0f41ADfZpaXaG0/b
	 C6syCHycpW10MnywiF3BF/U8dLLsPrHA5fVQEzGQS4We/beOvsO5/LLD4prhIyPbdaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJbdeSPU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDFE606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJbdeSPU
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so4493020a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:03:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798207385; cv=none;
        d=google.com; s=arc-20260327;
        b=TyrPUSa3ikrv0NnPRGV9JW99k7kISKn/Ei7MB/7GEHI+pXjrCAwhumbGKCW0Q2xThn
         stPkvOkwaxY/1aq2dLEjVn5SRJ/DelD0jNuhlFTI0s0jLy68QIGXbcel8JyStcMdMb5m
         CM0YtiW38x2L/4JmsGhoeUMGJTrp6P4LZR2QKg0V+dyikdzYMyi4ymiOGhLVKyRDv6xN
         c3opkEtZd0QkRZWzdTmBY0OwEV/sfZcD7FzeXIOserI2fNGKJtno7JgqfJKOPvGqM5Cl
         AJRqagQW1MoA02xrO/plhQSUXbmTBW+1yJBt4ecnn0T58nSAma68hRqALMHKwYhyCMk2
         ik4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gJd3PpRAa7ZuYgsAEOy622kDvA3hEYk5T90xW3F9UCE=;
        fh=QWqRLIoIqc4AzcoDgqzAwKLW+WxUBmSj0FnWRU5HqrA=;
        b=RHVi5MhA5bbUjndRiSKF8UCbkLQtPv3xbP/MXDEEh2Y1Mi2LpNTsXD613gPZ/aMEXd
         SMPpJnv5wHMgQkF1oETxAEz/ezHNGXxV0LXpUVWuQA/Ti3YGC2v3pyedoc7UbnFgU4pj
         zx17lX29jhT0DTS0329PItlSb25B/o3ISwdJptT4S7HY+qXzoeIe8CO21Eg7hmupSJCq
         uDT3+WEIy9YN0fvsoQH13ZqL7H0jNOXYxUaITgTjZhW3HezU9lWJUsZeop9GXo7tcWw3
         eYrpZf6sdXFNB0eR5C6scQiv19io7X1UUUjWwxNNnCTRwRPhczma7DW6chd2wBhUr8PZ
         jfTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207385; x=1798812185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gJd3PpRAa7ZuYgsAEOy622kDvA3hEYk5T90xW3F9UCE=;
        b=hJbdeSPUG1Io7lfYEr6aSHnZHTCv/CGgmsbWdfqXde4f+6ANrKbDj4594pOpt9UgvR
         BTNzgcSVJXODP1r00KiG4YgDS0pblw6YXmQEJzz2Pamf5NjGgq2JjKqHERF+WwIfLjXq
         rP3rWJ4yyHl37SiUZ3HXmVqp/szZvd9UueQ8RGu9XILDOKSpxLsB4R1S7RgrFpE/yTCo
         Bl45qiUUQipw6RfWkft1SDZLsxVAxwcrUG1T0LeJNSXYoH9L0s4v8jPOhZQ6cl34PNTK
         UzXWf4r3jXVixZchXwGaSd58MPqfR1czmbeIWPvwKixF/09DgKNS7uzWJLWissvirCRW
         RNzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207385; x=1798812185;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gJd3PpRAa7ZuYgsAEOy622kDvA3hEYk5T90xW3F9UCE=;
        b=sECA280Ftqg/BO+UM5ELHi26s1bxI3g4S4OwNxrPGuB2i4ki7jxNb+zyvhI4mWzpDe
         nPGITzJ50QqhueXV829svFiLZ6T2WFJqjk1f7q0DWWXvvnizrECO9Coq9X646s13pZz5
         ma7wdX+kNexvI8uj4B4T2HlckKY3wLL5C3WQZXHo8aw/OUMAgp0rEV9ljwX8WHXkfyQ5
         Nuk7aiRmILi1J3CwBT+HR67OU8cfYL0+7NR/Y1fCWiXF/uhOCu6X8mLl1Cz2nzfWc+gR
         EDmWWulAPmGlq4Cjts8JMKU8pRPn9aIjbl1C5OysaVq0fRnOxq+MjsZAmtqvzc2C/eF2
         u6fA==
X-Forwarded-Encrypted: i=1; AL+hErEJvnWCgaS8diodFZMRnHS5HKcWRULeUiIXF2UA0caiVXuv/eZAsIQmMuu9yI1PWqZbYuMqKT1DzT8GNtg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5WBGqzTglBvH5YaGrmhrLXKNthfgxW4DoD7pPu8RHlJndG/6A
	9nJRXE+lsjFgJWK+TH+AabJA5t6Ab0jkVg1cOkJE+KXji5lHSTIslBnt2373TlPVE65qBlA9UOL
	2rRfzIZDQJqjmadHBnS99L6iUDmI1wuA=
X-Gm-Gg: AZFdTZd1j9mos/KqOF3aNpqi2ZlB2pOHheG9UlrbmTC8/invhKAVFlr2ZySVY0dgq+U
	fMCPeMZhJCStXJZmbwcwgHQceiQKYkPE5sEPgOlcyZVjfIdhYugTQLe42drU8iS72THnH+ZwnUa
	1vWVygMY7tQodmKJB8w0OsmWYfMRZBKwzSl840mV7Xk1KUDwIHSL0n4xUSKX1TVCmSnhm7om1Lx
	qIRb+JiAgUAD6toGJ9u8YnuJGazA/DYpJoQTWw8nQZ7BhEcjsmQAkFq/99bBbE/R/+F6sgHu+l1
	THrVnlwcsvbbfIYd681QiId7E02j459Ii/IfEZZqIMy87G7wyLWyFzi5ZPfp+Ioq27oWDWDdI9r
	rvngKVB3BKqslDCmyZJ4G1OgNsFih2hELmVisPLrFaiSOLVPdYAk5jScM8wJie18S2st5Y5LeOk
	gQP7cioMbgPt9T+rZt
X-Received: by 2002:a05:6402:28c9:b0:6d7:ea4:ae62 with SMTP id
 4fb4d7f45d1cf-6d70ea4b0e7mr1568634a12.41.1798207384547; Fri, 25 Dec 2026
 06:03:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225023726.105514-2-eraykrdg1@gmail.com> <DNTRTNI4VCVK.WZ6O03KDBTRK@schn.dev>
In-Reply-To: <DNTRTNI4VCVK.WZ6O03KDBTRK@schn.dev>
From: Ahmet Eray Karadag <eraykrdg1@gmail.com>
Date: Fri, 25 Dec 2026 17:02:28 +0300
X-Gm-Features: Aa3M54rD9mU8_dmGeRsDri4tK6wAoIdwIfmFFm0XemHGPMwpmmPBjCMlZDLOjFg
Message-ID: <CAHxJ8O9=Aiap7tGk_+iowNPwRYZzxD4v0Jxtvegk1Q1JaSTkow@mail.gmail.com>
Subject: Re: [PATCH] HID: hp: Report mic mute button on HyperX Cloud III Wireless
To: Sofia Schneider <sofia@schn.dev>
Cc: jikos@kernel.org, bentiss@kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Brian Mak <brian@bmak.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sofia,

Thanks for explaining this, I had missed the ALSA path completely.

On Fri, Dec 25, 2026 at 2:18=E2=80=AFPM Sofia Schneider <sofia@schn.dev> wr=
ote:
>
> On Thu Dec 24, 2026 at 11:37 PM -03, Ahmet Eray Karadag wrote:
> > The mic mute button on the HyperX Cloud III Wireless mutes the micropho=
ne
> > in hardware. The headset reports the new state in a vendor defined repo=
rt,
> > which the driver ignores, so userspace never learns that the microphone=
 is
> > muted.
> >
> > Handle this report and emit KEY_MICMUTE. Userspace treats the key as a
> > toggle, so only send it when the reported state changes. The headset
> > unmutes when it is powered off and the dongle reports that as well, so
> > the state stays in sync across power cycles. This follows what hid-hype=
rx
> > does for the QuadCast 2.
>
> Hi Ahmet,
>
> I previously tried to implement mute button reporting in the exact same
> way, emitting KEY_MICMUTE, but soon discovered it was not feasible.
>
> The HyperX Cloud III Wireless exposes a hardware ALSA "Mic Capture
> Switch" via snd-usb-audio. When the microphone is muted via ALSA (for
> example, from GNOME or with `amixer -c Wireless sset Mic nocap`), the
> headset syncs its internal state with the incoming request, but also
> echoes it over HID through the HYPERX_RESP_MUTE event. This causes the
> driver to emit KEY_MICMUTE, which makes userspace (such as GNOME) toggle
> the mic back to unmuted via snd-usb-audio, triggering another HID echo
> and an infinite loop.
>
> Since we can't differentiate between that HID echo and an actual button
> press, there is no way to reliably implement this feature as far as I
> know. As Brian's reply showed, it is also debatable whether this
> behavior is even wanted by all users.

I can confirm this: the button and "amixer sset Mic nocap/cap" produce
identical reports. KEY_MICMUTE does not work here, so please drop this
patch.

I looked at the ALSA side a bit more. Muting from the host reaches the
headset, but the button does not reach ALSA: the switch does not change,
"alsactl monitor" stays silent, and GNOME still shows the microphone as
active. Reading the mute control over USB does not help either, it only
returns the last value set by the host. So the HID report is the only
place with the real state.

Maybe the button should update the ALSA switch instead of sending a key.
hid-hp could report SW_MUTE_DEVICE, and a snd-usb-audio quirk could listen
for it, update "Mic Capture Switch" and notify userspace. mixer_quirks.c
already has both parts: snd_dualsense_ih_event() listens for switch events
from a HID driver, and snd_usb_soundblaster_remote_complete() notifies the
mute control when the button on the remote is pressed.

An echo would then only repeat the current state, so it should not loop.
Setting the switch from the host still works after the button was used,
and PipeWire follows changes to it. Only the headset's own microphone
would be affected, not all of them as Brian described.

I have not implemented this yet. Does it sound reasonable to you, or do
you see a problem with it?

Thanks,
Eray

>
> If you find a way around this limitation, please let me know so we can
> discuss this further.
>
> Best regards,
> Sofia
