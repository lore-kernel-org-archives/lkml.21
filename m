Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905559;
	b=lmY3WwZ6igixSX72xF24/GDrpUM6khQA2BdCrhLA0ZmLpo2vwLBeMO+iAvXwJRH2HB1R
	 DNvg8pM6A3yp2NQj54amTD6t5Xc4Dc6BnXhOSslY4Tmjo5qC7OoN1fe5d5YYNkMmv7RpB
	 3kOnyKrC/BJxabgqJ/jquxRjFm11a+WxMuXM3DUwnpNc3mPcYF1n5wglyU/vSi4gv93BG
	 2Uz9KKVVBpC0iGsEHPDT3G7rcLvRsy51nUvPCtEovd2/eDGswcqCsyFXF+swBIc0+Y+3Y
	 XnQimLRl99S6ZqR1ui1pSPnPywpvIWJ+gKhOQAFXHao5WLi7mVHNed3L2MwlKGEL/eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905559;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bcNt3BEvdk5Z/iDj0N3wjkle41mezT3jTeGEAFjuy6Q=;
	b=yfTObyVGmDmFPwyxHxtEtd/yJCG4QAaxbqKleLzchQ9hrlq8F6sCdAfnUez2eL0IrWbd
	 A2RF/BjjBjIjWBmxS752T3vYnKtm0ITXB7lMoGjujV8GmDx9wFOKHW6fbDOVXz3XR5679
	 dFzPkAwkcU79DX/RSs6v/PnztFEmIfEbvWEsptAEVsBP2Sj5MKHxLUm8PaNrsYF/CeZoo
	 +CRg5kpQwfzGiVwG/9za5Wq3t54QSs+gkSero7brWDClDHMAbhseEXC9zv3dh+cf+9ajr
	 5VrgIl6Ea7uNLhP0f0GjJHgjcaUit959ZS47NgoHmMORJS+Sj9c4+S2lRmHIVDxLYNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0mNX8T8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AA1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0mNX8T8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01C7A1F00A15
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905559;
	bh=bcNt3BEvdk5Z/iDj0N3wjkle41mezT3jTeGEAFjuy6Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=E0mNX8T8vcTXATlIkBz3rkr2RIBzpPbf+n4l10S+lB2Say2vJ34qxxRHFvpWQXnLr
	 xtoTR8qQu64fEdSBX6msJ0pMIfW3GFykiujWjSKG5ZuYg1qojSxi3mFR7NdhF/vdku
	 aTo8evoYz1Wu7gQCuCvAbBaBRp49xpb+wmXp6Zv7BPboCYPJ51jsuTv/bWzu9jHs2s
	 GQxVbDccgNH/cCL3dSY9uiE34+FEQy62zzO8BzD1ezuwlo5OHOoajrkHq32pwDbwI9
	 2nx5+vqdIdHi0dlDs4TWZJe2Mgg7zsvhpWdcupUzldwe7kpAIIdZuRQE+6F42t4KNI
	 m/ebBQqMtgswg==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso2164571e87.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:25:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHZJB7DIQSB0P+2lLGx3mvaR0uuVxQOo4NMEQA3L/016fRtzD88oZsOLJA8SamqbP+b0BAljREy7NYariI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFontZbzx9xNKoGEEOGpWVjTIoWwKHe7WB5JceeMbEZKIYdfwhG
	QXvB9ETmw6gc7yidMLB6KELzn/ldS8XPy5vVDTTEo+7ryawqZdJdZC4EgKTAoUlLztlvEDtxnHN
	6YXcG7lNAu4qmwaPTC3mgdFlrSp8eC3g=
X-Received: by 2002:a05:6512:32ce:b0:5bf:b144:fcbd with SMTP id
 2adb3069b0e04-5c3b4bc4852mr1692231e87.42.1796905557737; Thu, 10 Dec 2026
 04:25:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210071014.3929190-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261210071014.3929190-1-yuanfuxie@stu.pku.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:25:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLn-ZouN2vDX4w2Ac-m1fMbSy=byeTNg_PDMm0ueratoqQ@mail.gmail.com>
X-Gm-Features: Aa3M54poRGZY64n7xdn4EBZURqHG-2pKt1NrW1SG233bhAMYQqLMwHZnZzXpvvA
Message-ID: <CAD++jLn-ZouN2vDX4w2Ac-m1fMbSy=byeTNg_PDMm0ueratoqQ@mail.gmail.com>
Subject: Re: [PATCH] leds: rt8515: unregister the LED before destroying its lock
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Kees Cook <kees+treewide@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
	Takashi Sakamoto <o-takashi@sakamocchi.jp>, Bjorn Helgaas <bhelgaas@google.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:10=E2=80=AFAM Yuanfu Xie <yuanfuxie@stu.pku.edu.c=
n> wrote:

> rt8515_remove() deletes the powerdown timer and destroys rt->lock, but
> the LED class device stays registered until the devres list of the probe
> is released after remove() has returned.  Unregistering it switches the
> LED off, which runs rt8515_led_brightness_set() on the LEDs workqueue;
> that takes rt->lock after mutex_destroy().  With CONFIG_DEBUG_MUTEXES=3Dy
> every unbind prints
>
>   DEBUG_LOCKS_WARN_ON(lock->magic !=3D lock)
>   WARNING: kernel/locking/mutex.c:625 at __mutex_lock
>    rt8515_led_brightness_set+0x25/0xd0 [leds_rt8515]
>    set_brightness_delayed_set_brightness+0x4b/0xa0
>
> Without CONFIG_DEBUG_MUTEXES no warning is printed for it.
>
> Until the class device is unregistered its sysfs attributes are still
> there as well; a strobe write in that time arms the powerdown timer
> again, and the structure holding the timer is freed shortly after.  The
> ordering was already pointed out in the review of the single-GPIO
> series for this driver.
>
> Unregister the LED class device first, which also drops its devres
> entry, and shut the timer down instead of only deleting it so that it
> cannot be armed again.
>
> Fixes: e1c6edcbea13 ("leds: rt8515: Add Richtek RT8515 LED driver")
> Link: https://lore.kernel.org/r/20260913025029.34B121F000FF@smtp.kernel.o=
rg
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Looks right to me:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
