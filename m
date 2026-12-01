Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148175;
	b=0qQRYS5KNUXZ7CPt02Pa/IvmdLdBhZtki6yG4+nuX3b+0rkoSOAxzTHvuZSsgQ9+UL3b
	 mprnPWvruR3ZG8iFE5JKJx9yHEAiVgz/YDz9uT41B2dWjA4xD5bOPlIvYGMdNls1seEDz
	 8yY5wvPGrV4ud2gr1kDd9f0+nbv6e/sHLSUutKE03zEDLwJEpdnpkz/nLnrUkDTZYNMWT
	 Ddc0ez0uOX8kCY0TwQ9226bRdgnvdpX23Fl1AbWuPDZIdurTkyPAUmfyAZczzL6Hxznb1
	 WzwRGJYc8zjGYdKUAHAvVSLsEiNiz02K4uUFwUV3W0qGcSxanwe+y3SOrkYwVqO9oRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9fY6RIcr/203G+SG0My8HukC3pxPZ29sxLdM45Eqh6o=;
	b=xzNgjhhtTvwEHXUj6JgeBE8qteUBZviFJibkef2G+K1jnbm0NB/EGei0fHlRkd4uSkHc
	 JpCMjV9FR7Xlr6L4/qYn+0qBTfatfMbBwYwjtnhrxyUgKxSZgL6RMq4muOxrKJjkhdMQs
	 1cyq7aT35fVkwLvpfsDyAIeFFgAfkdk/7iSqdcUB3c4pRDwfC6ZiigUBBOIfYNSxh3hI1
	 RwjRt4SADEDJzDUM/nYk811G3PPOTIwzNCmnLfWxyjhmZnjtk8WAA0doklRRwBb9Yc9UF
	 KucUVwINh5cvSiZhZydRXjdbvhlJPo+TmdLZQhBWaXzsO9/0GqmbO0JzYW9eAk9jn3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aPOe68Qe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8731606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8731606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aPOe68Qe
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55c7445cf85so2722931cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:02:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796148174; cv=none;
        d=google.com; s=arc-20260327;
        b=AlnLJMwpBAqQXBxyDLBMoShH6g9JPJVCY0vJVHDpu7FwNh8Ey2nqGDMbZdJN7pU2Od
         rmSxq37YnQVJzy8Wwu3HhQzhO6kh1OWv0zl5g/9oyF4NJlFJFWfAXo/IdECLvJXSymJd
         w4mbpdujAIuuHxArgdP/ylB9WLaP5+Zo4YU0qkcGlGyd4zVaaGd4fbsNRv8PN+jzZsk2
         Qq6q66y4Q26IOdoTrXXpn01VwNxBjFxjK4D11GtOzJq43o6SNcvPWpKi7v/5QEIfwSrz
         +3JifUNB8dYLGav2P//7/iW2jW14ji88Xjl8SOjvTXetURIal2JoFdTLZa9p4P2e6Ota
         3yXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9fY6RIcr/203G+SG0My8HukC3pxPZ29sxLdM45Eqh6o=;
        fh=yYi9LtqtchpMksAul7zqQZSaUsA29wiouf+ytqqDxzg=;
        b=rfha8a6M/8ZlAmJpdFDV7S57d8V0bbEOU2OOfMf4Ehrv/SXqVG1LmfWBh5ahV6duCF
         X5o7881Fg76oiEWWYF6PRCpY4uKNUTqJL02+OVg5VzJV09tMFLFXF8gbsxPcFZCYJByn
         NPKHRj4BW2xIPA3RburdtGvhpOD+PjPK9CULPtUim/x303aeIhrvKQZGRh74DF4XvgY/
         ZtzJaalHnOiFJn1HrRtufMPAhDUj8j5POhRIs/Di7Mnok8MkXx/tUau0J+wtfHKXtI9r
         xOfvZG8o60Gpv9PJXUlIz2ImcOcK+DXAL+Okg7fkaNWU5xvXnNQ2e1qwsXA2fpg2j3mK
         7uiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796148174; x=1796752974; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9fY6RIcr/203G+SG0My8HukC3pxPZ29sxLdM45Eqh6o=;
        b=aPOe68Qe8YoJ1J/LkbzETQktpFjiilu0qNKGNoLobSAe11XglK7P+9IS61ynDrZCCJ
         IUmkSIvTj4H+eect6fnOyy6WQp4uvTU7/JKyjbTmss0GMuOw7OE1p4bJ5VJFLhVCx+wR
         zVXT0LKoECw8h1k1q1vpidnhm+z0zO7epK0Jqn/8MagXdKNXda3G8W2DQj+Al6wML5la
         XTRdHUOxJnpfXRTW5w2UzSwtlhvOtZL258KBo+TbQhq9dUxzVhGefGhIt20J9uU+qoyL
         ZFoeWoW+A+Xvluwr4qRX6I+ci4eTYjoZG5nPWFT3WY3eL4tTdv6RpTwEHUVQaxGUGnz8
         R7yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148174; x=1796752974;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9fY6RIcr/203G+SG0My8HukC3pxPZ29sxLdM45Eqh6o=;
        b=02s99gB6xlP7foJrFsK3Q4cAoqmsNcPdVlUTtbzbV0LfJds1kPKa43B9dp8VtsRd8i
         ZMbHRzMBNzB1Y4oOB2gWY4yVHvgInrbJV5VqS1Jsszot5+TpQnJ31wXVkMXQM50epWW3
         H1qZjJShWokFRX2mk3+x3DFTTSDUeQfjlhSR2aKSBo2KPhG/K22CmINnntjbUNYak7Kk
         jwUSqVilz45nl+fBSa8I5Oxs+o77eLJ2/FaOfQ4QPDvuSGMi5CQrlI91OU9H8B4qaSJq
         EzRta1tMosOx58Hvd4saKIfFEvxs5Wm1ezaEpvvqA9w3rjA4WLBYyQNhr4yMwyNxcZXk
         qAbw==
X-Forwarded-Encrypted: i=1; AL+hErEYxhzwbWhZNVDK/HrrNjXz7DWhH4UCw/RFw7anURFr1YY6AOT1SUaBJvOK863QoBGjgwQe3ex/NFG/RZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+znad1sYyMTDr9Zf3YOMIc7lZ//gA/jI3MTs+gKDNgA9lYdUJL
	UZsObVPQuXDTF/urjRHu6VEBk8AV5zp/wlNjPFSTfhw9/YKr1RzMQYuH+CqU1Cvgs4qGAOg88Jk
	Z7d/1Qi78lrwX1Obeu8TAaXAajAi1BefPjum425lyXLjFdbQoDM/jSeb5
X-Gm-Gg: AZFdTZcna34GypntUTAsTsGI92toY5Jd4u75Rs8b5PTzPLEXTEbvuoXnJTbD+LthHhy
	0z40+7ubPRcSs1WNdFjaFpFFeZ/UCINtrqmLpjUhOYCMZtlK3G0LTne0z3erknALvQDhD3M51dA
	1Fu/QjCXqa06+FuTmP/lHApXh7/mptzcFsisb08Q6nNN0GCqpv0QIP9U7pRX7LRAXXU3Tyl3QVh
	RaUmuhG0jqcp1wMhCAU6z4VhQPjblHsivJpECDcHgkkWMBuT9A5vquqWw5C9RltBJwT1ID9DPix
	0bhhxPmyyyPRgiiZOqs2rX0J2Rut46bR/24PJlkdkCJnWlPywKqrcRDtPbV1aQyE1lU26oGjtSv
	SWkhqmt1TD7DisxgVZVgU2fSuPMvkGUtBzG+tVa1SNOwfADWpHf/3G7Bf8yjwHOklXiU=
X-Received: by 2002:a05:622a:820f:b0:55d:c011:7a75 with SMTP id
 d75a77b69052e-55dc0117cb4mr84295901cf.10.1796148173129; Tue, 01 Dec 2026
 10:02:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130225410.98349-1-irogers@google.com> <20261130225410.98349-3-irogers@google.com>
 <91a23265-b2ae-4ed0-9593-d31d19a62b72@gmail.com> <122533eb-1d79-44d9-85c2-5b7977f02f08@roeck-us.net>
 <CAP-5=fW841OMppUnPFhQHruMJdgJvKQtbCN9SPCp_kDrwu3z5g@mail.gmail.com> <58ddcba6-d1be-4c4c-987d-eb7170dc716b@gmail.com>
In-Reply-To: <58ddcba6-d1be-4c4c-987d-eb7170dc716b@gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 10:02:41 -0800
X-Gm-Features: Aa3M54q53tYlyygF6z7nMX5KgDrNj-mveL37Uw3ablZQj7Ir9xEUlhT_EOf5le4
Message-ID: <CAP-5=fX4D3__103FD=LFoUF1khdGEWthehyUi-GvS-=AbtYtyA@mail.gmail.com>
Subject: Re: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>, Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:43=E2=80=AFAM Matti Vaittinen <mazziesaccount@gmai=
l.com> wrote:
>
> On 01/12/2026 19:19, Ian Rogers wrote:
> > On Tue, Dec 1, 2026 at 8:19=E2=80=AFAM Guenter Roeck <linux@roeck-us.ne=
t> wrote:
> >>
> >> On 12/1/26 00:03, Matti Vaittinen wrote:
> >>> On 01/12/2026 00:54, Ian Rogers wrote:
> >>>> watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
> >>>> watchdog driver module from being unloaded while /dev/watchdog is op=
en,
> >>>> and watchdog_release() calls module_put(wdd->ops->owner). Because
> >>>> try_module_get(NULL) succeeds without incrementing any module refere=
nce
> >>>> count, omitting .owner =3D THIS_MODULE allows the module to be unloa=
ded
> >>>> while the watchdog character device is open.
> >>>>
> >>>> Set .owner =3D THIS_MODULE in bd96801_wdt_ops, found with Clang's
> >>>> require_explicit_initialization attribute.
> >>>>
> >>>> Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
> >>>> Signed-off-by: Ian Rogers <irogers@google.com>
> >>>
> >>> Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
> >>>
> >>> Thanks a lot!
> >>>
> >>> This made me wonder, would it be possible to do some macro-magic so t=
he .owner was automatically set upon driver registration to wdg-core, when =
driver is built as a module?
> >>>
> >>
> >> Possibly, either by defining a macro such as DEFINE_WATCHDOG_OPS,
> >> or by moving ownership out of watchdog_ops (no idea though if/how
> >> that might work, and it sounds complicated).
>
> I was thinking something like renaming
> devm_watchdog_register_device() to
> __devm_watchdog_register_device()
>
> and adding a macro
> #define devm_watchdog_register_device(...)
>
> which fills the .owner with THIS_MODULE and calls the
> __devm_watchdog_register_device().
>
> Not sure how big of a hassle that would be though.
>
> >>
> >> It might be simpler to just add a check into the watchdog core
> >> and ensure that the owner is set when a watchdog is registered.
>
> I was considering this but if I understand it right, omitting setting
> the .owner is legitimate when driver is built-in. I couldn't figure out
> how the core could check if driver doing the registration was built as a
> module.
>
> >
> > Hi Matti, Guenter,
> >
> > Thanks for the review and for applying the series (and fixing up the
> > extra Fixes tag on patch 1)!
> >
> > For preventing missing .owner in struct watchdog_ops going forward:
> > __must_init (wrapping Clang's require_explicit_initialization attribute=
)
> > just landed in driver-core-next / linux-next for v7.5:
> > https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.co=
m/
> >
> > Once that reaches v7.5-rc1, adding __must_init to
> > struct watchdog_ops::owner will catch any driver that omits .owner at
> > compile time on Clang 20+, including built-in or unprobed drivers where
> > a runtime check on registration wouldn't catch a NULL owner. I can send
> > that one-line follow-up patch once the macro is in mainline.
>
> Does this work if there are drivers which can't be build as modules, and
> which are omitting the initialization (assuming that's allowed)? If yes,
> I am all for it. Do you know if there is a gcc equivalent?

Sadly there isn't a gcc equivalent yet. With __must_init you can't
omit the initialization but you can initialize to NULL, which at least
requires a conscious decision that you want to omit the
initialization. You can use __must_init on structs in kernel and
module code.

Thanks,
Ian

> Yours,
>         -- Matti
>
> --
> Matti Vaittinen
> Linux kernel developer at ROHM Semiconductor
> Oulu Finland
>
> ~~ When things go utterly wrong vim users can always type :help! ~~
