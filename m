Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349880;
	b=SCILTQ5x3bPQOIax9vkfDQkd9bWVk41q2gl74R2OHeosHkzFpJN/vnr3tiPQ98X7Tkv8
	 rIbn1wN9XJXMusGqlHrjkVsyc3i25RewAldCSjkACPXb5zUHEnALi+FrGunddP7qVnt66
	 978dxjmiQ+z5wDh3+GdRxUemtadYmXEEqn1WqyLuC3D0E/VqJs8vyNS7V9wamZ5u9rXSR
	 PcgMfEtGMCV0ov13Fa66WXSXwKtucjHB3QyRC7p0EaWdKz9b9YWstQeWOFk93Kxzi+v43
	 WLR6a/9L9Z6HjOj23T/jKhaEglLF5xrV85U8/hqtZtARQaO4kp5O2iKibGwRVcip+Dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
	b=wtQ8oNQQcd9/IPoNofaqRTq16IM1BLwVwMlaxScpTyUbk1DpPCoLrGuN90dpYOClHYhl
	 a5vgmPj4XQuTHPJzD1nrLfx4K/QvDYRplT1h1FFJfDLstEZhIx2lwtvWm36FZFB27T7lt
	 kj0Go/5qmf+D2+8P40alMJqxDaqlHhda8oAUM3XEG8FQUUfs1VpbKQtFGysDJRqwtCwmA
	 EOVZS5O90bMQzGOqxevA9Ab+E01aFbPaEFa35cVFAuSNsWOtjtiVMJ4FS8R/6epE5Xk2I
	 CvsfAmaYlNSEBlhMwLUXHB1WYTvnc1QfszU188ZdyuPxSy+ewKaL4WQi2nVOhGIdQOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dke+lFBp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC10606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC10606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dke+lFBp
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so321183b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:04:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796349879; cv=none;
        d=google.com; s=arc-20260327;
        b=hLZNvScY5k3GFBqNyKKkYeInjKqhdEezaJyrJ8WHfqLJrmFyboN/onLrKbeuYTPd+d
         G6ztdflvGcDiwq/OMx0bSWTa1xo39gfjBrET4ifvQnqK0mAuMNBMDE4vWN+Qk8prhvhR
         p9XPEy0Z1HScva9sRRas176YiPVB7S0F3ohBFvEs8yObHSnKsdaROlmmOC8Du0hYabZx
         jbbd2JbRjKaTguVjm2Y1FZCAsJA5OKSb1+/jXQZrKRKVwV4rYPGOXgdVQCcPdcR98LoO
         H/n/lt/W/EIvfKz7ZwjxdjbARSN9GnKakfWqMy1kuodN/0e5+2DhbYj6dFze4h5XWgdn
         RWSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
        fh=poKPHsk5+vk387YTthhfAVunPrcEzn6MToEYRDDw6FM=;
        b=O/FYcPm0iv0RPYA0sMYrVWzHJSxIrNpIwPaxmQg8VZls1jz2hBMyuTqqhany+8cMKX
         39AnUyzCTd2VutrbXA9O+GY3L3XIMY/b+UEIND8waLqkT5jco8G7u3fTZQ0JrLvgS8pf
         YZiaPcEdXOQEB+jgQ0vw4hHMUgteP/e7PN2ZJoBxpSdKVzRtzgE6caU1OOCHL0ULwoDZ
         uryvnrgO1J4sn6w44wYSRnB1/VRx3WgRCbFY+UlKyL8R4F0KZ1WKaHYoTWy5mQX4qMzI
         BEDpLa0M5bMyNXdcz3xteSy0mzatej0YJMFvbg+5kSywoxqGJK60L6UbaCwlb7uimeTs
         kGZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796349879; x=1796954679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
        b=Dke+lFBpJqQn8Y+lfn+qyTWcI63WHTtCnFrHN4jgrPOPQvn+kxClgIzd9deeUTCBCO
         AY8bYh/mjSB3KG8Vg5M0uxHt512mC5nhDEIVBk88hOqPynwr6/Qk4uqINaorxXxWzTjO
         95g+fBgYPaMN/iY8249/1BzY+PI7AwEFgQQBJxsKY1MVtVLAnSUC1f+Q12ioZf+TP6SK
         wvuMKQrMGdEx+OyVnZKghan4jr3jx1bvyfl0mPnppTt5ugfddI8/cKSzWwZhEON4cZOy
         eOVjFAy2RSDsWk7NdaoExjG2uUdTaTRne34+R7zxZG/edfV6JncBv5BFT9rIv9+iN670
         AzRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349879; x=1796954679;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
        b=nx6UGDHPaFUVghYLBJ6STsBAsiqReyQyA2SSQ4y103KpmaoIGMav9LSPgwjKFcDbVm
         finsFGvf0CJoRzm9YwqUPZXgnWOvDknJnGNRyNBnRd0adosXu+Us4hskv3GWMoMzEdKA
         Fox7MSYFuxldoZNPaEzB6nmMdiK2nihz2uaUHpSwXP5pxwu9RBXraAqLZ0ci3TPmKbyB
         0No8YazGIocyRyBlmJ4kR/l+2Zjrim3PauOTbdPA+gniQZ36ezC9aqKK0ll87HzphZWS
         dFUJyufOUFpfN4DkiTxLqD642QSaTt6zmDWZ2sDnsTSbF9LKmtWegKXqkPz0rhTpVUPO
         /wBA==
X-Forwarded-Encrypted: i=1; AL+hErFkSEglBHfytCBQuMaHUVNMV+6GYB4Ynp15+eeaHjzAdym0Qfla5IjVYt3c8CsxUHqwep4WjPrmVfzWKj0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kr8LnYokULoPLmllIjjbgWDJpHRvIg0injppgeqQQgANsyRli
	gJzyIMhdFNLcFZhK8dK0yebdDaCWYwQqU5YU2dGApUx3KA0iM6QjIDzi+9oz1WUng8IiLdJmoCm
	5pCAQveCm58pdA4mZyKjatbqIuC9iQBI=
X-Gm-Gg: AZFdTZf3VmmWMjc9KgXhk8oqgFPVXgEuVGnbRsSsMSkUQf6YFA1MAjgpOfUm5rTvqSO
	b2uTzQl9efa/VO0jwbx7mW5yAYvp36W9FX9HTZ8nsMJ+iKkL8HZk1/ZVVVTzP4fqzIRaES7GAZb
	ybkcfY9pM8E6Zv9zpL/AXRUNeB0Al9U20gvWx1I3awK6+xRjUec+sHRQLVeezZ4RLqeHmKfMjAl
	7zWa/Qyf9gKQlhR6FO+IfjpafrCzCfKCcpDnt8IqgSYC1LnjTTRzL9TIMjWwC05lbLWg3x2Igrp
	1VkfTbm0mvx6tlsSff2OCmI9d0NzO1eS8VaHdGsgdzWDYTh9u3/zTSf+dP5b7yyBzoEXimkNTNG
	4D1rs/wU7wlUPgHP1dEw5A9cgoi3eHRsFrIgAugc=
X-Received: by 2002:a05:6a00:950c:b0:8a0:1c79:b442 with SMTP id
 d2e1a72fcca58-8de2752b9dbmr763325b3a.0.1796349879389; Thu, 03 Dec 2026
 18:04:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20250511204427.327558-1-lkml@antheas.dev> <20260803221614.59324-1-derekjohn.clark@gmail.com>
 <20260803221614.59324-2-derekjohn.clark@gmail.com> <f8b2c85a-2800-c9a3-4e56-7af4c53823e5@linux.intel.com>
 <58a9c644-98c2-47ee-b083-0d5b19fa5053@roeck-us.net> <CAGwozwGdwhE6Sm6oa2uxx_sHfFNQ6fHYnAhYHkEPQcp_Yb=Z6w@mail.gmail.com>
 <CAGwozwFUTagam+dr0SXyziAMz1MJKcYMYUgrogFcmvEaE1X0UQ@mail.gmail.com>
 <CAFqHKTmQ2R-UAP9rAZzoxe=p-T1_JKPU1NaQ2ijrVg0RXZEHUA@mail.gmail.com>
 <CAGwozwGUAEb4Q9pfd_+aXMw2P3qY376F+usPHdUFO5Q6mV_ATQ@mail.gmail.com>
 <baf91d42-13dd-41eb-88d7-d6311ee0d9f9@amd.com> <CAGwozwF00=zMvJKrjMG7mO18zRqSVF_Pz4DDf+og0giC5oSRcA@mail.gmail.com>
In-Reply-To: <CAGwozwF00=zMvJKrjMG7mO18zRqSVF_Pz4DDf+og0giC5oSRcA@mail.gmail.com>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Thu, 3 Dec 2026 18:04:28 -0800
X-Gm-Features: Aa3M54rrUfoMDhMgP04cVSa7uZfNTtVUeHwTlWjiOnGXbmFw4DATopiU7gsPmUM
Message-ID: <CAFqHKTm=iJrLzHVUma1djb2W6AUF+B_1oNK16GdmM5nJN4-haw@mail.gmail.com>
Subject: Re: [PATCH 1/6] platform/x86: msi-wmi-platform: Move guard out of
 switch in platform_write()
To: Antheas Kapenekakis <lkml@antheas.dev>
Cc: Mario Limonciello <mario.limonciello@amd.com>, Guenter Roeck <linux@roeck-us.net>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	W_Armin@gmx.de, corbet@lwn.net, jdelvare@suse.com, kuurtb@gmail.com, 
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 9:44=E2=80=AFAM Antheas Kapenekakis <lkml@antheas.d=
ev> wrote:
>
> <snip>
> > > SimpleDeckyTDP uses a combination of RyzenAdj for AMD and RAPL for
> > > Intel. When set to 7W, users report 25W power consumption when using
> > > the kernel driver and 15W when using simpledeckytdp on A8. 15W is the
> > > correct value for a 7W envelope on an X840u APU.
> > >
> > > STAPM should not be required to use or deviate from STT. Both of them
> > > should have equivalent behavior and match ryzenadj as the underlying
> > > DPTC hooks are the same, ryzenadj just accesses the mailbox directly.
> > > Using STAPM is a workaround for buggy vendor firmware that does not
> > > control boost values correctly (SPPT/FPPT) and is what the first
> > > generation Lenovo Legion Go did as well before they fixed it.
> > >
> > > STAPM as a workaround works because it uses timers to control boost
> > > values, so they decay after 2-3 minutes to the steady state TDP set b=
y
> > > the firmware. STT boosts for as long as the device thermal envelope
> > > allows. STAPM is deprecated by AMD, only STT should be used going
> > > forward. +CC Mario
> >
> > It's up to the OEM to decide whether they have programmed their firmwar=
e
> > to to use STT or STAPM.  They should not be used at the same time.
>
> On BIOS configuration, not on runtime! The patches here based on RE
> configure STAPM on custom mode on demand. I did not even know this was
> possible.

Antheas,

The DLL is a bit opaque, but from my reading of it the expectation for
1T8K is that STAPM (They call it AMDSTAMP) will be off for all custom
writing. That is what my A8 patch reflects in this sub-series. When
setPowerLimitAMD is called it checks Should_ResetAMDSTAMP, and if true
it sets Is_On to false and clears the bool. This is human readable in
ILSpy on the API_UserScenario DLL that comes with m center if you want
to check my understanding. Another read on it would be good to clear
this up.

Thanks,
Derek

> The purpose is to make the "custom slider" behave. Lenovo did the same
> thing on the original Legion Go because they were not setting boost
> values, and STAPM decays to the correct value eventually. Should we
> bake this in the driver?
>
> > If their BIOS/EC is using one and reverse engineered software is using
> > the other, you will expect problems.
>
> Correctly implemented ACPI should 1-1 match both modes, so we do not
> care what the manufacturer did. Caring means their boost values are
> not being properly set.
>
> Antheas
>
> > >
> > > This points to a BIOS firmware issue. You should consider getting in
> > > touch with your MSI contact for feedback and to plan a fix. I do not
> > > have an MSI contact. And yes, I am not happy my users have to rely on
> > > third party unvetted plugins for basic power controls.
> > >
>
