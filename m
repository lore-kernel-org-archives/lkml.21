Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798724326;
	b=gVqfXnqWZBWq43RsVQftHI08coVyn1bZTQ0JGuH5A//xqnDFGC/w7Ax37YbMQny+DMcX
	 pCjE+uwYKsXQZNxAGI8s1jvp69nxF0Na6YRKKZbQPDaWbtokxTdAWyxaupGChqQAEp/if
	 1LlKxaHgUxghrBFqJgimLdVxMrRWgUGQsJyJJ+QSN8dbO1lX/Qbi1gvQymC3OPs4pSi0X
	 y+NSw165PqIZJeIOQFVngfut+JdjuIjzGebfJc8ayPEu3mHJkrl60py86s1whsPGxNJJy
	 mJiNwWtxkPWf0PkFnCffFtumhH6AGB41+xGFiKlF2UDBi97BtyOJgQwumS89Zavldjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AdndTM68ob6rJi2mz8yABKRLylZgjdHzJwF9AdkfCng=;
	b=qWqz7enQq59INOCEJQ9gAoDnaszhwUBPdp7CrqAjMT5K0ap0s+Taqs3dqLMuMuQWZ45M
	 WRAMHenPGx4wTOKVH3mYCtqLg4VVNuOzcV8NC/9ZvcTp4JRslqp12PrkBdZKONMUDO06C
	 pAgIVMiLyUu46iL2VbXk69I21hgwDyY7jon98hVxZvV9VzhtjaK+jilf2m6P5KQyXWWmz
	 ei/rCq/r0r68mArUu4W2akPKG/Wf1sSatyqbxqKlST3XmnYLCcWPBLmH7aU+b1XzoCEym
	 AxGZAjIhP/Tt9g3O2T53fvtA5Gu/FgYQPwFZl0C+tbO+BKYObc7n98JNOt6DmIrrr0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VnVv54Wh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB9B606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB9B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VnVv54Wh
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b91030a189so67530277b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:38:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798724325; cv=none;
        d=google.com; s=arc-20260327;
        b=WJ3CbuGJatPfydC5HaNSUOcXzxCsl/7l+z0N4I+q7SRyPF2Iz2Lq6hk0E+t264msPd
         C0IfbDgv4aKM6fHEA6fxrgr0Kjr9PuVs1WK6EHEpGLKAzKRZx1J4jxOCArA5WdiT/3Pp
         EcSZfvtthPbEKHIdeTpJw8VgWNUBUHdV/V+85vlQDJDv41RfEE1lMofVtUTsmoWVi6oB
         vOv/wd+k+SEQEfA/ZHYw8VRFF9bsGT8q1z61tL/UbmAau6iCmRT2Lv5dwpbE1fXtUI0l
         1ZDmDDdWi+80MQ5uV3CMdAMJuhLJbk8PNPmVyZv80CCLvN+hje4FKmxQ2g6AkIq+0L/m
         JtGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AdndTM68ob6rJi2mz8yABKRLylZgjdHzJwF9AdkfCng=;
        fh=mQw9iyRv50Erl2yZ2q9ExWiKArrGSm91IJQT+zEc4JY=;
        b=GujwcFgwvasQ88tD8z5NQD3Zbc97MLwiblgXhwrVIkLzkfGWQ0trXTOjhMNTk68iuu
         fkwP1Fohc2AtkaXqdi2V0RmCA8xs2mTRY0tvlJzu4hHis5gRZJOVvNLSU2ko//TXpa5w
         jWTo4PRdeunltNtvdbpfBmnQE0e+rDlgR3Ysbrx/4tgh0s3YqcA2zF9S+SIsEaS2/zaq
         APMJ2O72BkeMrAfnqNoaayVhjWetvzm+HjZ9mTcRZFlM7UMJFbc8rKig3vXIP6unF3pY
         ZAxUp6tWaib8IvRuCqrQqKP98XC1xaK//rkC3tIDx/Zm1mRxsJL4ozUrj6az8dKdI50T
         Ik6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798724325; x=1799329125; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AdndTM68ob6rJi2mz8yABKRLylZgjdHzJwF9AdkfCng=;
        b=VnVv54Wh7EiE+dZVFiR8Fc+mPx4RXGjegVs/CrEIjWnF69jSTitK7JPyY80SNDhdc7
         ualX3eMQC/sG4TuaYM6XSS9oQDXlChfHmPwuIEoWQ8x/B1Wa/RY9GldbikGCNdCDtMIa
         PDL09SDX35uoSsWbULH1QjspA7ht5R/hhHeHiuOjexb9Rdslm2ZO+ZNFCB3nkg0uhY4L
         H8Lm36Cwd4qUQ/Ka7oqtT//ig/ZxBYj3+4mKZ+UuXhr4mjRy/PSXrfTuRO1KPHDKW62c
         DilcUkSn7KuJf7rXE4hxJ1lL3qSHR0DKdXIYtyIibLsTdtTWyt26Utz6EA6oKqQQAs/c
         OSBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798724325; x=1799329125;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AdndTM68ob6rJi2mz8yABKRLylZgjdHzJwF9AdkfCng=;
        b=OhZFGgxTvJUvIXCKKP9sOw+ZMIta62ld5YyLqmAmQuSTg1b4plhwJ5pQwIKCyRWUjM
         CuhM+BaEGE1mFWXPfcIZVbnHmkgWQMCIIxhQ6xnaaRAP0uyV34U3GLTFJGOEO62/1yC0
         srTEHJziwqTyfyC6opU0sp/jlYkWkwb7NeT/TSKrOSgo8fnbm68FfD6H/dtvdfNOmqlq
         wdhi17alD4puQylTd3qjf6LXPhNxym/5sw3X3g6QegDzJbE/ClTIadCOhvgn46YYX9nm
         1tvRL3FTW9zEWafMEMidWXYS3N3ksgW43bUuxmcnMK6MnOeRB7maLU6feiixMnH+1n1G
         tG1w==
X-Forwarded-Encrypted: i=1; AL+hErFcF6/mWrkV/PQ/rNskUnxRjAM5Q4BSPibzQbicqXpQ1GdA/ddJavKALeo3dgPUL0yYFMCVIN2zdqnO6dk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrM+WOmzkgyt+ehdSS1xo1yAwn1fsQ2wnQe0M+9TF74BAFyl87
	5wrwmBdtzE+UHn3a5bhWOuV3yQuNub4leRr94/YqbCe7dU7wtbJOb2YMHoQQWO3fiFYBA8rXkqj
	+wKMBxPxXWnCGnLMaBAjT8ALzL6a/SKqAg8h3+in4QBQq7KijRkGAj8g=
X-Gm-Gg: AZFdTZc6YACYxu+Kc75XmeglzIJSlSRlsWgrReWXgWVwC+4YRFWPSBmdrLKfF1GYlUF
	l+PP8e9Lrq3i7rEmik+6dXDOyNV0qd5Ip40Ov4cu2C2D5bblC5YGrdQqf2IeelzrYTjYoaaFeFh
	+HuhK6YRZEB51nygxbR/yu+onIMn12CW7dMBydjIJsEPkAa2bsolEVQY81k3tvaA4PWlIBrzpVZ
	OTRtBwk7rKL/fcE/whUrrbyaIcd1byIhDeZbct2n7u9Fet9UK5MzU8x1hdz6N7Kvt3RjKMevv/A
	nDK+AZi32g7oi91UKjWipDBrLQNl+T/NbEUXO5TzRDarqKEIcuupfVBD/md87uY49xp9/4pP3Tv
	hebI7W/jcTnZ6iUMNYAgJulWUZ3gDEg4fo+0DWPbuz5oZTdslI/EVbbAiXS+a27Ybfbd/2DwEt8
	cLJZQJJZw/Ht/N3fA=
X-Received: by 2002:a05:690c:e3c5:b0:8b8:db6a:33a7 with SMTP id
 00721157ae682-8b919297edcmr88970547b3.42.1798724324502; Thu, 31 Dec 2026
 05:38:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225174039.3339366-1-luciano@lucianonery.dev> <07faa14c-02cf-43e3-a08b-db380a2ab73b@kernel.org>
In-Reply-To: <07faa14c-02cf-43e3-a08b-db380a2ab73b@kernel.org>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Thu, 31 Dec 2026 07:38:33 -0600
X-Gm-Features: Aa3M54oyjwe6T9ITmV73DV-TnedtrJ0epploDJ6WN1NzRFRBuFZ4EfdtSofUMWk
Message-ID: <CANLsYkyJbkcuRimHJZTcdTZ5Lu91wGtUynBzSsoVkGPFE73=Hw@mail.gmail.com>
Subject: Re: [PATCH] rpmsg: char: Allow binding through driver_override
To: Danilo Krummrich <dakr@kernel.org>
Cc: Luciano Nery <luciano@lucianonery.dev>, andersson@kernel.org, 
	u.kleine-koenig@baylibre.com, arnaud.pouliquen@foss.st.com, 
	linux-remoteproc@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 12:32, Danilo Krummrich <dakr@kernel.org> wrote:
>
> On 12/25/26 6:40 PM, Luciano Nery wrote:
> > Since commit 9472d33e3998 ("driver core: Disable driver overriding by
> > default") a driver has to set .support_driver_override to be matched
> > through the driver_override attribute. rpmsg_ctrl and rpmsg_ns do that,
> > because the kernel itself binds them that way, but rpmsg_chrdev does not.
> >
> > rpmsg_chrdev is bound that way from userspace. Its ID table only has the
> > names "rpmsg-raw" and "rpmsg_chrdev", so a channel with any other name
> > gets a /dev/rpmsgN by writing "rpmsg_chrdev" to driver_override and
> > binding the driver. Commit 39e47767ec9b ("rpmsg: Add driver_override
> > device attribute for rpmsg_device") names this as an important use case
> > of the attribute. The demos in OpenAMP's openamp-system-reference bind
> > their channel like this first, and exit when the bind fails [1]. It fails
> > now:
> >
> >   # echo rpmsg_chrdev > /sys/bus/rpmsg/devices/$dev/driver_override
> >   # echo $dev > /sys/bus/rpmsg/drivers/rpmsg_chrdev/bind
> >   bash: echo: write error: No such device
> >   # dmesg | tail -n 1
> >   rpmsg $dev: Denied matching to rpmsg_chrdev via driver override.
> >
> > The driver does not depend on the channel name, so allow it.
> >
> > The bug was found with the help of an AI coding assistant, which also
> > helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> > Sonnet 5.6 subagents.
> >
> > Tested in QEMU with a module that registers a fake rpmsg channel: the
> > commands above fail without this change, and create /dev/rpmsg0 with it.
> > Not tested with a real remote processor.
>
> Those two paragraphs should go below the '---' separator and not be part of the
> commit message. Otherwise this looks good to me.
>
> > Link: https://github.com/OpenAMP/openamp-system-reference/blob/4cec7f818eb2077ad46851c2a909eaba750f8b92/examples/linux/common/common.c#L66-L138 [1]
> > Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> > Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
> > ---
> > This is the same kind of fix as the opt-ins in "[PATCH 00/10] driver core:
> > Follow-up fixes for driver_override", for a driver which that series does
> > not cover. As the commit in Fixes went through driver-core, I suggest the
> > same tree for this one, with an ack from the rpmsg maintainers.
> > https://lore.kernel.org/r/20261220231616.2142382-1-dakr@kernel.org/
>
> Bjorn, Mathieu, please let me know if you want me to pick this up via the
> driver-core tree together with my other fixes.
>

Please do.

> Thanks,
> Danilo
