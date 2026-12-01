Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145581;
	b=rQHSf/I8kaY399moSy5A7CnbraHP9ciWHWKRYTnRSDmnmcBQ0Jv4UErKEoVrxpQ4Ylxl
	 aiZu0maizFyhXbgWMJdDyYde/MEnaLQyE2dv+m9PKe4FCWBXj94+Lbrw3XqV9c1ioPCk/
	 jD2pISiqSkBJejdMf5W4EiQimPU0ewCWTuVc1Rypjyp3AJzq4kmzmHPyTmYo48GZMVwMI
	 Gey0i5asqOgbb2DjEIt+ewaUwfJhexEjorCHHcecYKlaJTJk8FhxbqmEdDiTER1HN3Y2o
	 Dro2EQxwrwFbZdRG7dDjmuRWGYB9cv2OsbHITXiOnF79rF0IuPYRHWCgH0FIptetsXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aYEEZWKWWsI7b/6Uxc3sdJVqARJ4vsE/vuqIJ16bOeQ=;
	b=ju9h9kuTvtxVtSIGP3KgaNppnhXKKm8ed5G4mCitDYNBlBpp8+2SG45T7xaWpEPNWx+o
	 jtUiCl76Rj14goQGv4EB9MT/PFlM4FroVZM6K0M1/KMoofNFFGkEamNZGjmDNSA0BUtv0
	 7NsATXEGCVo+3Joiyr3GTrJCQpRlJpfGHHlKgsqSHAjNP7Zy8kJHYHbnpphBMW+UOMcz1
	 rb+8JQTZ7Q2yBR7i2wMgkEHFOzM5gkBgxk0xb/qPWS1HtQN8IGYQM7gLxxXWhVnyt+uBb
	 uNEFMeQxYLaN4Qpt10WTywIPm74leqMI56YvBSQHPxbxE8VS80js2NTvRBeL8yEhZLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tw6BFTlf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F91A606A332
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F91A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tw6BFTlf
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-54492d8a988so3025261cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:19:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145580; cv=none;
        d=google.com; s=arc-20260327;
        b=pJH9qFe4o6yspnFEP+iu+yOq2UxEO4hHl6cof16S6mDYL6Sd97B1C4xsnjaX+SAbeT
         XSzGRxS2FpwoFEQmLRI8RnpeNs0G9zeN9W84o0A1bxRrPCaiMLx54VdhFn3Zs+jracrU
         n5LtZep+BwgPqblyKG3ov+MhOZeQC7qIOfPDSj/nNLFJcS3m8a08O7GoOJ3OXxKlwE0U
         gUm3i1bt26akx3tNHdCdxOYZS/C8XTo5or0aj4nwPvWR58hmhmozyO6VSWfHUUcZFgjo
         5Nzkijuf3QMhU3cIWwyhw3MvBgLxniSlQlRIrq6XtRdnLTxJwXC7iVd9pgOTRhJy2YVs
         IW1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aYEEZWKWWsI7b/6Uxc3sdJVqARJ4vsE/vuqIJ16bOeQ=;
        fh=v0DYoMtiA1DCbg9PYxsIDWmX74s7EpArUT50IBJ8IOs=;
        b=AuUNVGO0Z3nqsdgTtXzBqdrcgUzc2LdoddEZ6e2ovhWhaRI/LbNpXj1G9e6h00NrVM
         N7q9eMaqmGTX9aWeZIzVBK4EwttoDKBN4aumdbz7En/ORkibsiSvJmd2Np7tTmk9xghR
         w4lxn5Fvb20PVFgvfcXwCtAEdufaYdVVaG2bLqtto4MCHkOJNd6A2yiji/5WlmfT+MZd
         UewmeO61wo1jxGvI5D1axkqSKor/Gm2FVIWkpgVIpZNPZm6u7fvA83UBl5yplZ3YNaBn
         LYAq7/YYpC8OYtjaCrmX+qFqBEpE6TkwG1iccuNIQvTxlPTXY5zgjNv1gJ3U/SjiUlQw
         ob/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145580; x=1796750380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aYEEZWKWWsI7b/6Uxc3sdJVqARJ4vsE/vuqIJ16bOeQ=;
        b=Tw6BFTlfrJUbEagccpLsFGi9gMlJl6kcRnC5XqxTWwfFv3E3KD/OBGNia+5d2F0GuB
         tk19vH9+q1SNqBD1clCGPzBoZOGtamrdTckRdnuX4z/kN2fCzefHDth7kcEty0TexjUc
         y+Qz5uwp3r2oMN3qGQLXCVeFjVQrRnwAld7ZJer608CPhcxG+scZ/cxWVgZD6Rv/4/We
         vVipQvZU1lPqmKt+FEi/FLBoNjqWo9yjNdSy8lMBV/FC31MowLO83tOe2jM69UPjTKgh
         GZFrS7t8OK8bHwm0t5HovP+8YloHGFPp7RmmVRoAV9mMTaBhlpKytokVIKaLDyAt07eN
         u5aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145580; x=1796750380;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aYEEZWKWWsI7b/6Uxc3sdJVqARJ4vsE/vuqIJ16bOeQ=;
        b=Q5sU5G4VxWmkUBJJE2dsnchsNrAmyArB8MBwFd/vW89Q4fnM4bj6Xdc6fws1Ibv8bt
         U5l+KNtHHmqyzkHulopQU/WmQsivcOSqs/T+HVFUFEa8GEpIE0cVHtVdHA7gwU2uI68O
         IeakXgG/A3kj/vTfEd79AnaK73otuGJIwEN+uk9y0lgQUPvzpNKlGmjKt60d2hFieJCw
         M/mSwTF/+rwwDtR28/osWOPx7aX8E0p+bsJIjaHsy6beBvoVgk3rgmdljNbukePFL26v
         /gUcslgYpvK/4pzIunk3ulscb1/CughHn8B5K3DtPQOK07S7pAgDKlTW8+EQqWYHA18g
         EF/g==
X-Forwarded-Encrypted: i=1; AL+hErEDBkW7XN/eRyvJdTtUdHu/h8lCFldKt6wCKi+DM0xz6oXDmeZDiBqK87FqLE04Yxc8U3GQgr3j4lWAp+w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fW3+iaRt7j0msZzvSCk+OqygY18KSDhPed0t5uvQSU2UnxjC2
	N+uOLmUczSFGJyITEVaFBzXZiTSYTi6hAwA3IOMiN9WVqDLLj36XKqsTPAt8lKk8dlsxAgU1Xig
	WAARjDkwqQmbarEoCHOYTW+BDB+sAvHIx9PzEI86TocXv6ft5FihwlKE7DRY=
X-Gm-Gg: AZFdTZdX0m+D0YAW6eIRH06lPlLPync40cykp22cb7LZsL3CXanZOVs4YI9nhce4f/N
	ysfNHW5kRKcZsOHlsfHVcvn9WU3coBCV9C0/rawrrea2o3SfJSm7qyYMxT55Qkz3W3bO9ApbfnO
	g+1pZ8BsDj5biBg36pRenYBOXre8WZl0mR+zdt2D80jimHfL9owCeBtdig9LsgEPTz0S5actc1p
	FAyxbzMb7aYJYjDxC/MFwCbL4LOhidWKoMTgDWHSjw68hGG9o5qc5WY+C5rtiQRGk1r+9cZUCaS
	NpKpdDMb9HZKOIhCkiYwlHO5pKLFuasBliKtzaSmeVU/BMHwzSlksxYyzrbg/KvoZ4vDxxRqY4B
	sH6YW4idSQlUdS0GTZvpac/Oh5CYTrMH9wuMPNdg6zKdTfxZbFGto5VYva3+gWgs0cU8=
X-Received: by 2002:a05:622a:4010:b0:532:9220:a9ae with SMTP id
 d75a77b69052e-55d8818abdbmr175650201cf.6.1796145579573; Tue, 01 Dec 2026
 09:19:39 -0800 (PST)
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
In-Reply-To: <122533eb-1d79-44d9-85c2-5b7977f02f08@roeck-us.net>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 09:19:27 -0800
X-Gm-Features: Aa3M54qQuW7fPW-XSLnyrQfpjO10sirIHFlO-PEK6CGIINy1zzqcAtZYE7uG7mA
Message-ID: <CAP-5=fW841OMppUnPFhQHruMJdgJvKQtbCN9SPCp_kDrwu3z5g@mail.gmail.com>
Subject: Re: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
To: Guenter Roeck <linux@roeck-us.net>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:19=E2=80=AFAM Guenter Roeck <linux@roeck-us.net> w=
rote:
>
> On 12/1/26 00:03, Matti Vaittinen wrote:
> > On 01/12/2026 00:54, Ian Rogers wrote:
> >> watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
> >> watchdog driver module from being unloaded while /dev/watchdog is open=
,
> >> and watchdog_release() calls module_put(wdd->ops->owner). Because
> >> try_module_get(NULL) succeeds without incrementing any module referenc=
e
> >> count, omitting .owner =3D THIS_MODULE allows the module to be unloade=
d
> >> while the watchdog character device is open.
> >>
> >> Set .owner =3D THIS_MODULE in bd96801_wdt_ops, found with Clang's
> >> require_explicit_initialization attribute.
> >>
> >> Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
> >> Signed-off-by: Ian Rogers <irogers@google.com>
> >
> > Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
> >
> > Thanks a lot!
> >
> > This made me wonder, would it be possible to do some macro-magic so the=
 .owner was automatically set upon driver registration to wdg-core, when dr=
iver is built as a module?
> >
>
> Possibly, either by defining a macro such as DEFINE_WATCHDOG_OPS,
> or by moving ownership out of watchdog_ops (no idea though if/how
> that might work, and it sounds complicated).
>
> It might be simpler to just add a check into the watchdog core
> and ensure that the owner is set when a watchdog is registered.

Hi Matti, Guenter,

Thanks for the review and for applying the series (and fixing up the
extra Fixes tag on patch 1)!

For preventing missing .owner in struct watchdog_ops going forward:
__must_init (wrapping Clang's require_explicit_initialization attribute)
just landed in driver-core-next / linux-next for v7.5:
https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.com/

Once that reaches v7.5-rc1, adding __must_init to
struct watchdog_ops::owner will catch any driver that omits .owner at
compile time on Clang 20+, including built-in or unprobed drivers where
a runtime check on registration wouldn't catch a NULL owner. I can send
that one-line follow-up patch once the macro is in mainline.

Thanks,
Ian


> Thanks,
> Guenter
>
