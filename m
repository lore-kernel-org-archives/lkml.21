Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410179;
	b=qH5lXYOcHrv9LhcZ/bg3zq2cztWtp969kjHrp8OnRFbhhPuWBRt3RzvyXKIAuxXsoi5f
	 iiBBGukDjSFbrFiy0vItytvL1Xll2QnteOiTWkKACT8NsCzHmg7Swuw4Eb2vVSQmA6OUE
	 tQ5KKZm5yqlv6xW1EvH/G/X2EVjUvGwL9QbEMmAeJYa2XGoRqX4QhDe14CFRhwczoVvhP
	 ovdc5YW/1xMq20eVNC4087dYa0x9MDCB7Rou9sL5JEpoDcABNepo20Ql8VaWUSfOMv/vm
	 swyMXJ4XMhLtGrdhIgC660PM3IZQrT69E8PNMsIBVXNrtEELcHAxqc2tV2EJ4jelLmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2TQ3A7gZGE+suKYfWWJlYdI1kzthJEDm9zaWk7h8ytk=;
	b=MCA12MvCXV3uZMHHsVz/J89Owg2FEMsWj8Sk6K4joBzur4dKFDJjaQRrRm4257gAzZfN
	 kOFtSQTh7iAJZ4kM0LR8YKRo0Oy4DG4H5o18ADficzP1StByXB9IRBcN2O00jnzUKyf1g
	 T6z+iEVDC6QaaJ3NjeK37i2NAauWCzyOzlF74dl7kgnx/BW4vX/vi75sG2LMyVFZFp10O
	 PXTFj+qLfx8U9Ww4GioUY/NxWdbaZLtdP1ChUHR2j7/B4DoQSeE8WF7WdmobLkjsmyWz7
	 VeTL0k8FqO4cNHarl9Szx3dxSjGpqBJ8UiPUpoce7WyRgcwtKfQkUTkEULzT2DNX66g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="TIkuG//Y";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93022606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93022606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=TIkuG//Y
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c52640e8b95so147877266b.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796410177; x=1797014977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2TQ3A7gZGE+suKYfWWJlYdI1kzthJEDm9zaWk7h8ytk=;
        b=TIkuG//YG+2FUGsWvdgDmHxsCf2ecWmWKpDZd1lbpcrb4JwyuMoDNSGfUjDSPbev0E
         jX1MQH64lXpxC9U7MLTZK80Uf/8cjPQ0WtY3BCBOqhCW8ANBZ5tatg9YuMl5yOQbjTmd
         o8DIB1wx83MbdDPTz7zZRnWjTmknSU6CSdY9s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410177; x=1797014977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2TQ3A7gZGE+suKYfWWJlYdI1kzthJEDm9zaWk7h8ytk=;
        b=c5PNbFc+nwwDgRl67MaiScR84Q6m2/5f4+nclCs0mtY4fnUdIUFi94oZoC10QUhHVL
         rQDvA5jaZyj9YzojMvVCdD+drgoXX5dkXknpV8nsROxl8ojlVzBB6jB3FfjQvEYNjj2y
         5WGgUIXHC9zUnYlu7HfuMFWz5VDVLKTtT4upaAya6fwdYAJSPsCknzqXtr0jfOFLgdhP
         HdwUCE6imxwHj7xAImA7pZ1QLvcidYQDBlS5ZdaRA2IHJmBbWgx4/2SKLvuKG8z65khl
         q95ad45091GPEWuK/00idcHql54hiDP7AvCYueT0FTc+VdqNCFxSH50WSDLVh2bX5L/n
         +LEw==
X-Forwarded-Encrypted: i=1; AL+hErEINVbAR5KQcZMTNihGAmbuP+c9wNZtlwQ6r4vzDG1nvCrtnVEJFDhaT2lEUUYX/oXOLwvSObfBm8FUQag=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sW6Fto8pmc4QuVUuXjflvJpN/GxZ02g/JXZ5qBurhons2wUHb
	rMRU79BfULpucx/2MGYSP1sBnY3zCfnoRk254up/3EfxFaO/eiG3NqSx8SD4JfhZFoYc1n7HTA+
	fF7OOUb8=
X-Gm-Gg: AZFdTZeX9+rK/qI09F+P4G5yIorLHiwyD8ww4Ue1cVbSkshh3cq1spZ1NWRRg800/8J
	RhfnspMHdnLUtTqYbWkyO3m6EjSg3MnkwRFC6OV3fwAuU7KGKWWjkqP3oJayFH/LUo87unYKFiQ
	Uu/nsX4uMoa0cp8+Bkl7/GBgE7r3mtlCWSlHO0rpPxX2lbwXALgUlCs2mJa+y0zVQzIemRhqNRW
	VzOZtn2WlxCcBk7pkEbY7i7Ob/6T1o9jeF7CPbTUEw0e9+8keuIFWMy1C3EddUzc5VRXRiN2SFD
	8w+gX5Z+ujM7t05b6R+rX9UFpDou9q2syuIDZmXS1crvwrMr6xN/GuobpjMoObeG6MwxozIjH9X
	T7HGhc3SeapwwboYUmRlfbtVVbcWEsMK+JocvRwemP3ArX/PvKhj9Ep1BNww3PiTevZq26G03Fv
	1D+NpvG0tYinhJIYarQgDbyiVWsl7uP27bR5+7FtSclZerQx10p4T+B1ufrHyVAanGsv8PBBICQ
	IA1l7r9hVuplZVR68nI/fKf8ZGijPLlt7Dc/cCn4z0Cxw49/x3Sw7lCRdDifRgqwWewEfglOUcE
	snLRS1nVob2hN/E1MbtaXCvEEQ7Y1DyRWzbt7pC2PZ72kFtSNNvhVI9j1bKMhMFjEjycCRtB4iL
	cMw==
X-Received: by 2002:a17:906:c14f:b0:c52:74a5:f1c8 with SMTP id a640c23a62f3a-c5274a5f771mr111756666b.40.1796410177004;
        Fri, 04 Dec 2026 10:49:37 -0800 (PST)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com. [209.85.208.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64a0d6sm153980266b.74.2026.12.04.10.49.36
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:49:36 -0800 (PST)
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so1631942a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:49:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF7L9QeFfgbRQgMEK4RksssVudsqLG+oxZUBY4nsMQI4TFs3bd0Ph/ZijBcqbRn92XwPIl0is8dgoTADi0=@vger.kernel.org
X-Received: by 2002:a05:6402:1d4d:b0:6bb:7b26:d01a with SMTP id
 4fb4d7f45d1cf-6bcc0c58c2emr1838002a12.11.1796410176063; Fri, 04 Dec 2026
 10:49:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203192223.1259240-1-mic@digikod.net> <CAHk-=wg23T4sgfm0EjH=TKBmfjJfJ-pLp6-fySwFRxNmPzZNhA@mail.gmail.com>
 <20261204.phoo5Ehaicoh@digikod.net>
In-Reply-To: <20261204.phoo5Ehaicoh@digikod.net>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 4 Dec 2026 10:49:19 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg2jo+Wvs407PPHTF_RuLh8_z8JhShT-fk33qDmCJ3GWQ@mail.gmail.com>
X-Gm-Features: Aa3M54quV5mo_XOv2vIFDpkf5BuAVm8PvW2JNmjo7sMNsEdzkStfg8FwERV9KSs
Message-ID: <CAHk-=wg2jo+Wvs407PPHTF_RuLh8_z8JhShT-fk33qDmCJ3GWQ@mail.gmail.com>
Subject: Re: [GIT PULL] Landlock fixes for v7.4-rc6
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: Christian Brauner <brauner@kernel.org>, =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 4 Dec 2026 at 03:20, Micka=C3=ABl Sala=C3=BCn <mic@digikod.net> wro=
te:
>
> Landlock needs to serialize TSYNC callers in each thread group without
> holding exec_update_lock across an unbounded wait [1].

Oh, I agree that exec_update_lock is a horrible lock to hold.

What I do *not* agree with is adding random LANDLOCK bits into the
core signal handler flags, naming them for some incomprehensible
landlock-only reason ("TSYNC"? WTF?) and updating them inside the
landlock code.

That's a disaster in so many ways, and I will *not* be taking code like tha=
t.

Your other patch at least looks like it has an explanation for it, and
uses names that make more sense. But I still feel like it should
actually be shown to be a generic thing. I don't see that approach
working for other users as-is, since there is no way to wait for it.
You rely on system call restart and if I read it right it seems to
busy-loop in user space.

Which is not acceptable *either* - now you're potentially just having
livelocks with user space in any realtime scheduling situation.

So I still think this whole approach is entirely broken.

I *do* agree that using exec_update_lock is *also* entirely broken,
but two brokens do not make a whole.

                    Linus
