Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043247;
	b=yKO27BpmbFTKY7xJDolEFAM/p6ngkGxNg1uSex/Lp1Xd6eiyAlYMd0cawoN391zVXSXr
	 D4bJVhKU2o7l2s+Xag67o98vBB9lRzWcc6UoQypGR3ixMXQAJ+X1LjfHBNsbQDBPDaGxQ
	 WEM71FxxCrMEh9pyseHbeffOyUeCZyi/5g0DyJXAc6HXtVyfY+gxuFWwP3ucXltLKozxT
	 UolBZDdVnqA7bBaXQcAnzC1qxRmAGcNipmho/IFy6IHnGvW8zRNr6SBwngPsGhxNEw4Fu
	 npSn5KalmmiWXbtdxqEV682beT2yYfYHCyDthNQM3/1ervQTkT0QhoUIimLCwWqbXCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ux7ZukA0HH5t1Ewfzhh5TuzuRpABiodbzpIwF+nFzZc=;
	b=LlmVttasbSPaqLi5GYzwOH61UJkVA2S4qNQ8OC8SlpFzPqhtC3dytjP/WjbnV/5Vvmup
	 FvFT8n0c7VCLE1ZA873kFwpR0dNmiotCmKR7Rw+mUbuZAnRV7VP4/A+hIKCYUgwYYgBoq
	 QpxoT2nlvmTp2WGMrSDGzMxLTqP+EV3gbCFoE0N00kyR9M3dLEznPGUixtp20xjJFc9Ns
	 y3lueTz+1v1gfwsbxqSYvwILGDTmRvIy70FXG31Kpd4Z6H00IhU1mD2Pgd+v860DSNgIJ
	 fwGrQuHgonMAQZ4UNMpzg6KgsiM4MsL9zUT5sm4XZoJcHlywJV347LDo6/kmMk2HZqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NQPuurXz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54677606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54677606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NQPuurXz
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92134c4592dso90868506d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:54:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043246; cv=none;
        d=google.com; s=arc-20260327;
        b=UnjwQRcyMTgDUBeulqIxVKG9snMZL7HhNmIPk6appD+E+3wYMnT1ZfEArk8mrWWHRP
         ToJkUoesKZHOyHMJE/mMamgN/RvFt8DvMXPY7iMBE5UIdd12nFBCmwvAQZNCUoNa05HW
         8Ss0FFfhkvz9kCI/3e39SbsC+DkgVJHB3hwAh6I04nRnY1KjxRFG5qC5AHhnDLmcWq+B
         2CJ1nJpg1QJgtMbUzhIjd1Riz06adyMAMu403dE90dQyiFs1o7/LJziyY7tKdvPaz+eA
         w0TgqiqHN2KjlXZi4ViYV4eer7CVJ2gBH1Sp3NZoJ4RhR3YRSUXbUquqqxZ9z9RoXYjJ
         xnQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ux7ZukA0HH5t1Ewfzhh5TuzuRpABiodbzpIwF+nFzZc=;
        fh=rXHPQ5RMkmGo+MVkHgNtRzEQp14aTkue6eVLuzGXNeg=;
        b=bs0V5K5XjATPNiPKuY0sA+R4rEW9GZtdlD59FR9y9P3+YVASBpGg1qL6qKKHxT8AO2
         +v48t7s2PtBZ8bBwI/r1g/RiA+TrLXpGXrFfRmBFJj7LVnCKJ7kDE7cdrkoTbQCkCfMy
         4bMFP/4wOz8yN7/jFnGlPgF33r61IdFL8ffkuUoRsTFACX+Bl2ce9b/oOJen8htzxQcC
         JfgqF7iB+/01K4LkCTEMZNTw7oYZjaPH6u9x3GCVnHpy+kRyyrXDF4xjQXhDgIvczXHj
         enQ60w2ViPdFoNU39QOiJnPM8Mzi7bd1UNskVqCOxAh5p3m15lZZ7jxqye+Y4/CC4kn+
         I1eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796043246; x=1796648046; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ux7ZukA0HH5t1Ewfzhh5TuzuRpABiodbzpIwF+nFzZc=;
        b=NQPuurXz3mWTd+qGP6RrnUw3V8AdhyyGAYcq0SoLhSxeQBKBz6d7+ezETob9xYEtkL
         J9V03QfYzr6b6HAo7Q29/ZE1hy/Qkt+NbKQwJh/YBk+z4BpB9a03PvbOA1NF81sQzz1z
         7l4TAleIsZ1zHHIJfbHq0KCzGGNC3WYOWQgmd1+hj25960YoD46esMtz6YUBPZeQn6Fj
         yud18dZ7H47fFPaw08v5WI+rzcjlfSH/0b4rQQO2RO+N3mTBrsfAZjB5eMhwO6y0rCFa
         PmDemRhkrMxvvYlYlR5QYHIEks9tdhJX5On1oCy1mhnvyPgLD18iXEoZemBTr4RY9EGF
         uPiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043246; x=1796648046;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ux7ZukA0HH5t1Ewfzhh5TuzuRpABiodbzpIwF+nFzZc=;
        b=onM6UVdtZ3T7dUMaICBuCSBxMz+CbF7Dz7bLEnmwq8Ws5hubMGFItFPDG2niVsyqyx
         UBx1lcNpL3Oxi/5yp/74YWeFkb32NtLyjafBqa3lzQk8mg2txL5mE4UM1BwC5N1yApD6
         yFXRRlnD4CzUXugFkzlN2ZSvQ8sYQRaNY9b4C06Ro8ZxGH7KlNjiDcmJ2845t/TCZk3H
         Ywb4brOJTBzO+fLwW9SfTwLxkx12JzwvOP4zyJo2vDTcjh5to0tT42l6RVrPRYJCqhBf
         1R8LxAgcvOeweeqU6eX03SyDYXnwzI9TTJ5qaeknad/5LNENpv6ynjHOi3lkf3B54mg5
         cs1A==
X-Forwarded-Encrypted: i=1; AL+hErEAwNqvj07bKuQG8rgt/2lbw7g1kozTlrvbAHuQcDcKUDis5IR6BWc8mRLWsMitT5cLrbhSNR3DBnviHXs=@vger.kernel.org
X-Gm-Message-State: APuU4Z83Bqv02qw9n7Zyjf3BCWjO0NOsNUETtuxxkIZvSXt0gPgd661F
	iP3plPMUeQC6NdcttmWInbEjmhnNFscNJQfK/NeG1Q9tOfMhxJ8RQaso2Y3HFGZkwBC5BDtkgAn
	H8YwSVME1m6drYrUrQ27Dh3J5z0+Lq2zggT1QssPI8w==
X-Gm-Gg: AZFdTZekgUSmjbYy/kg01p/PRBUK2qyIGPmiS3mJESHlMlW71FTtgiDQzaZgO1AeLhU
	Ye16VvKopp1tFsX2SuBP+dkHwp0KiMz0S3EUGDGR+h99nyFTVOikwMg4W7wTzuyfrPsxYi7WVk+
	vErTbmA06uHmSUDDsLAKrKdTv3jbvHHX5e3vxhj7g5Gy1W5PvHoNQplBbhjO2ag7aJZL9uGzMof
	wX7Im2sRwkMdfJ049oeAr3PgZy8o6Ty229PqZlD8TFwvOJgRYKCV47QbImU5rocwkMBy4OwkGwr
	UkWDBWtJynfIvFIoRlO6mBnoEYO1O53fyWGHz+7fZDzfqTEZKprX0FaqiZZh2TJdrqo4EKWinBi
	4AscCFjGqi8l08Vn92FYDADFlytYLwPlNKcBPX/0xJufifh6fmljEhU2L7eZS5LzVHQ163qp2Yg
	HWuZ0ei5+OhKX6RXnQ/vHugsGCpbBzjJ0=
X-Received: by 2002:a05:6214:529b:b0:921:6536:79cf with SMTP id
 6a1803df08f44-92165367aadmr390627056d6.5.1796043246072; Mon, 30 Nov 2026
 04:54:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795589119.git.u.kleine-koenig@baylibre.com>
 <CAA6zWZLp998F363tRSwJ1VuS6djfnGqPDDWjXC3o=JvYkCuOAQ@mail.gmail.com> <87ba5a17-5007-4d41-8cea-76328e789537@roeck-us.net>
In-Reply-To: <87ba5a17-5007-4d41-8cea-76328e789537@roeck-us.net>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 30 Nov 2026 12:53:54 +0000
X-Gm-Features: Aa3M54qqzIm437Ta-hKoLXIHNxQtflOma7pcgafka0hawEijxChmaU1yDcfK9mg
Message-ID: <CAA6zWZ+U=PxsttDLjcz3Be8jnzV3MSXgQowUYxsbhvitUjuF0Q@mail.gmail.com>
Subject: Re: [PATCH v1 0/9] HID: Make driver_data in hid_device_id a union
To: Guenter Roeck <linux@roeck-us.net>
Cc: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
	Danilo Krummrich <dakr@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Takashi Sakamoto <o-takashi@sakamocchi.jp>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Aleksa Savic <savicaleksa83@gmail.com>, linux-kernel@vger.kernel.org, 
	Ping Cheng <ping.cheng@wacom.com>, Jason Gerecke <jason.gerecke@wacom.com>, 
	linux-hwmon@vger.kernel.org, "Christian A. Ehrhardt" <lk@c--e.de>
Content-Type: text/plain; charset="UTF-8"

> On as side note, unless I am missing something, it seems to me that
> both series above might miss drivers/hid/hid-steelseries-arctis.c,
> though possibly I misunderstand the code.
I have looked at the dates, so the series were created before this
module existed in its own C file.
