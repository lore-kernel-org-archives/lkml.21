Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797454663;
	b=WfNIaA+z5stcGUXMWxjuwFYJdR9Av3ZtoQbSic+ksjplejnjGyNChPt7d2kc9857o5YK
	 AQ6tHEz73jnnsOE4IiY1SM+aUzsUlV4bigXvUo6zn6borYdTwUEmxAFy6d6c35BJPwXLa
	 8bw+3hxKVw3EB736epJYkBm/Rs7na0cEXh5DQyZHzSuK1vuXXqlMDjyV9BaHU0Dt2qZHg
	 N1OLctDyodiMvgbn7/kOt37jCCxLQYT1ia3YDQBLAMsghoNlp1eZVMYY3gdRTryDd6Vzk
	 3eaEh6Qc1BnQwZGTW4811ZjQdp51jC6PmaGoLZwskBO7+mOKEtJR8htf1+ff3rePgVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+75ci1aANvO2do3cNYeZRmb6SNAI942BwTVDYg0tpGA=;
	b=PYsmU08HgDd599cPp0mNyTZJzIB52+Xz6Q6+ZEAyVO++lBT7dQ88nuopbFjhjZxZ74j/
	 xOSLfVu3VNJ8UuzoFJicVowSVlravCKy2kCh5oi3BWjnAWn8cFXX9WAxShwnbM9XysBy/
	 8/WEdIXU1VXS3vbEzBkoN/RtDbVYnQj8YlHPIJpWjzYIirVtXPyP+zPuefwbmJyl3cNFi
	 8rgkNRrNEik+pQXBj1gQwkXp95bU2T7EWZZQZx94QdY7EVno+YYPjY7loJanx52tfxOgM
	 KEZVkQait8bFW9BBis8WDbOZwlRpudJsGL/QRFFIbrW/Ah+C4IYcbAvygvQWqgieR6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+ZqjofD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A18606A68C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A18606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+ZqjofD
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db35e7953so24951d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797454662; cv=none;
        d=google.com; s=arc-20260327;
        b=bhSKI3QRr6VtNL0FHwOAGgxZCI9+Y2mdGaJAURKbVweOjnGtIrd5a/aC+ucXcMEIW/
         hWwhjeZLHtq4vMG/wY/kYXWQgG7VQBo0BX7iIRKw0AiPFsek8hKFPV42EAXFMOKqyk90
         5bCfpBTarZkplVaIb0nUlJnte9+aeum8MF3foycB7Al95HcQhvqATwvdd3VFnulU5nxu
         w/+GcOxnkJgygt8+YVr+kLE30ICMN2j5d3oGUEdPlPFH6NcJ1TcSM81rhuDtqwDhqmpO
         p3ehxaQZEri2qkhPUs7hr7I/mqw40qxGphtCWbHvB3ZD3K27KPgFp/qohvKrk1w48LT6
         BUoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+75ci1aANvO2do3cNYeZRmb6SNAI942BwTVDYg0tpGA=;
        fh=Ua/uigB5Ryt6MYXKG7+yKBnQzjIEnoWb1xfve1f7rbU=;
        b=e3qJ60mjN2N0Z1U78ExdwzzYAClBfwQVzg0jX6yFW35polF9I0EqfIq8Hp3rdTfhUx
         nlaYVN5hxjZaEsb5yBnyfvap0HvCjyNUPZmjCdzWD5HgUXp7brDX0gMTnS9wZ7kcOT8y
         +Wrf/wds90PG2V2g60v3Wxb7thOpng6o9rz5tR4hWyOLI3b5cnJVnbesvfIccyMnVQ27
         fL52qfzVh839P7ECPIOS4EE+vjI2c9DsbJ/BiQjET84hjGcXqumqBt9PNNqNPKktB256
         JZGc5cylNPupTw1CualeKy6yAQupJ/pZCVR7BSKAwL0AUcs51pBw50A0h+YGRPjkcSXp
         rDYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797454662; x=1798059462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+75ci1aANvO2do3cNYeZRmb6SNAI942BwTVDYg0tpGA=;
        b=E+ZqjofDlIdP4NE0V/lg6gTCQKmUdRLZmyra/2cTS8+VUo5YGtcv1qphf4w8maWUdZ
         GixNOF5hh67SvVHctxJYXE1deGOIYsHz4AJFqBgX1EPKjvl6JRhOKG/2fwYjpE9Ngh/B
         maukroUNhgpubaZ1kdgYIg5w3COOT3U1aDnAh1LgRKU/XGGMUu9Jh6+ZlPWcMzT/JOi6
         qgeNrg+Oivmqal+4QKLHBVCIUoVhPlAhXX3zJOuIEdebxtW8E+q8q5w5TJSJ0+ERqmid
         kE/5r/+xnQ22Pf7Y5CKFgb3ROf6IkWhHifvTtxXto10zPSGNtC8URkEhUnatADWRdvxr
         u29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454662; x=1798059462;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+75ci1aANvO2do3cNYeZRmb6SNAI942BwTVDYg0tpGA=;
        b=YRSTyfGbN0+YpWB4/OpdVPdoN26qtKv2lTRtTJ1SXW/hCr9VVauE4Ru3VqhYcqGVpI
         ffK634fds9oGeb3OEWkHfXxyVLIIDawWkGfNBAO+WNhiuVH+gk7ZFz2sqaaKG6opUIOz
         2Zn1f8k9L8pP+yInW5Oi5FhbR0MB+Bx4NxkMoZTsas++JoZpVrjdWZ4BRoD8ZDVu6UF5
         HEYXsiRoI/ZLPoCOYkrjuI3G/ghS+SmawXxeUTh5+ApY01SJOnsjRVRT8hpU4YeOCcuo
         E4ZJBGOoRH5Unxyt5lhcTyEX3BGH/BZv1SAJacyreHjbNiFKddp5bm7Ej6L6l4CHDzDo
         JRLw==
X-Forwarded-Encrypted: i=1; AL+hErHhJg3R1HDpsV7cfXoaNeyHr6JIUV6s6UmvZYnDFPlhL/HdlYek6gxsRfcULcfQCwYHZX36J4rTt4DtLBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGUEP9Ij4DTJPuXk5m+F+cxHXnXiwPEzuRyoz19o73IKQcm1NJ
	reR4vsDbPDZj2VtSgjGcUR06Apq9YMuTiBQl+yOXuUehvbcEA7Ruov1AAzpT0Ptdz53ZveFf4Ue
	bAmXzjPxV9wCRXHKiu4WMX9VQdyFwgwI=
X-Gm-Gg: AZFdTZfD5+nPRlLRcf/vk8hMw/TRTAYzX6knc6lNbhavZTJRmrtxtlAk2dxsCd9rndI
	oodbEEgUs1Iq5yfzBuWUjEdJrZW/9+XC0xDe0lSCm4+aGUUC/esVc67T9cOFh4aU3bYBUtVVDgi
	x/If8qhTouDPPSFL9OpK006uPI8/PGB+kaV/HNbWf1HSYJZOKwROP+b0B1yEB+OEh7jnB9BJHCB
	m1O20QqyQPIZrusOxDsiE2dzRTnZ29Zxg54ujGP5LrxQaAKPvP/K1FDbzfOtdygxWDO5UvXdr6N
	NGBdMGPV2q16DqEkzI/7uWgu79yYiZpIzt7mAlu50AoLiSALnoizcEvZRr3ypYH65AC69nsEIjX
	nJocnM/h9jdj85EJPrBR5c4SCVGF72nMphQaxnVE3ACFC8Ng1kg5WZay2kjspy9CYA6ZD5mLKSJ
	E+nZciZv1x+enHq41+EkAcSw6ywYBJOF6i/Hzfbw==
X-Received: by 2002:a05:690e:47c8:10b0:680:4750:926 with SMTP id
 956f58d0204a3-680a59ff641mr1039220d50.18.1797454661944; Wed, 16 Dec 2026
 12:57:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-vmlinux-lds-v2-0-6f608abfa042@gmail.com> <27fccf72-7642-4a16-83fc-fff7309b6fe9@app.fastmail.com>
In-Reply-To: <27fccf72-7642-4a16-83fc-fff7309b6fe9@app.fastmail.com>
From: jim.cromie@gmail.com
Date: Wed, 16 Dec 2026 13:57:15 -0700
X-Gm-Features: Aa3M54oKSI9p51r4C7GFjQBqpA1LAyqjTwqgzjr_pyWzw1dGeYoZAaLvO4GOy20
Message-ID: <CAJfuBxxihhbnwsSqu3oKX=k5sM-R_hu5bofcs5e-kOr0843xFQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/6] dyndbg,vmlinux.lds.h: fix i386 section alignment
 in BOUNDED_SECTION macros
To: Arnd Bergmann <arnd@arndb.de>
Cc: Jason Baron <jbaron@akamai.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-modules@vger.kernel.org, 
	Louis Chauvet <louis.chauvet@bootlin.com>, Joe Perches <joe@perches.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 3:35=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Tue, Nov 24, 2026, at 02:30, Jim Cromie via B4 Relay wrote:
> > This series fixes a latent i386 section-alignment bug by adding
> > explicit alignments to the BOUNDED_SECTION_* linker script macros.
> > On i386, struct _ddebug_classmap is 28 bytes, so without an explicit
> > ALIGN(8) in the macro, a following __dyndbg section inherits 4-byte
> > alignment instead of 8-byte alignment, causing a NULL pointer
> > dereference in dynamic_debug_init().
...
> > Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
>
> Acked-by: Arnd Bergmann <arnd@arndb.de>
>
> for merging the include/asm-generic changes through some other tree,
> not sure who would best pick up the patches.
>
> I can merge it through the asm-generic tree as well, but in that
> case I'd like someone else to properly review the linker script
> changes.
>
>       Arnd

FYI,

this passed lkp-robot's many-target build test.
Im unsure whether that includes a boot test for them.

the report never hit a public list, so I cannot share a link.
but heres the top of it...

[jimc:vmlinux-lds] BUILD SUCCESS 01f970f1c2fd25fbf8763e57b4976d82a690422e

kernel test robot
Tue, Dec 15, 8:24=E2=80=AFPM (17 hours ago)
to me, "=C5=81ukasz

tree/branch: https://github.com/jimc/linux.git vmlinux-lds
branch HEAD: 01f970f1c2fd25fbf8763e57b4976d82a690422e  checkpatch:
generalize linker script macro exceptions

elapsed time: 3081m
