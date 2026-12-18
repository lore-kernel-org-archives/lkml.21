Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632869;
	b=B5WT3SL5V6I9eDlqhjosZUE1HETvC1W4Yfp7ixWegU9U8Jmo3XGnzzDj/8oGEG8SCYQs
	 TRRYhs143NYHjEE9mO9GvFToEB8itQtHhb83Jnx94BgOvljT/kLcXBrV9sABg9/XmfpAg
	 EK26nCKP5HhE2uFTL7hwDIvKrslsYhbGCjrFtK3s0iOKgAeVFUWiwX19AMXsymOdx06d1
	 8UkfgFT0LmusOyW3VsiA85bjBtSMMdlxTC2zizon1FlM3CQVNf0WuCMi9i+/MIMOE7ZMK
	 4PQObRfv/N4V5rJNwpiDpjEJWa8dxT5Y3vXAlkygUVXp+SPZp6Gqkw2NRew6dldbCrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CZUw8vX9CSlMEYgNzkcy9EDyCY3ptoBmWkIdHjGka50=;
	b=F/Y/i7lRP++6e9cYMDpOIbA6PDCFR1ZBZH18V/90c3RdrasLqhE3C5IJmKt01gcjT1P6
	 L/Liqw3urrcr2DPobsF9nwb1xx5kIU6VJon8RcnOhneEz/eMdzipmKVsAxvwUyX1DCj2J
	 vxMkOSLzeeC1HB8WSDrZbnxPkahur0W0GEfs8Ev5AGVMj5cFvybgicUFellxIxNIAPVHs
	 dvDpRPBfMVPZClw2OjlxX9IphRU+AXiwqqRjG7+eGxeeM7E4+bd8xvJuwBHyPVO7EbXQ6
	 RPf7zmHbIT7IquRDZhFDj6eDA0uAF5+mNu63BVyKili8eUdb7XwAjlv9glTPVnIuCgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFWE7iDd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A72606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A72606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFWE7iDd
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-48f1c6a7779so1599058fac.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:27:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632867; cv=none;
        d=google.com; s=arc-20260327;
        b=po5vrJBjtiT6zOqgWvPyVKvJs/fY9sVJ88bu5vw8YrUyRdm47/Nw9ZpvAiONaLxd6p
         pHa45Bj8uw+egy5+FKPgmhyYjPmEUkL4HRuJDTMYj0VW/IMeN//vOaUxdW118n34U5Mt
         re0ad5+82u7K3GkhEmuOHMjEsUyerevGChkkv5lGSZArMkU5cDgAdQa2WBsB97AI9uMk
         XG0vVOtloaJchPoT0OeEwP5wUBQiP+Sz89NzwZUr9Ul8JXA5h+1JR1nWcVOhxAA4OXd9
         Kk3B5b61AR3IzjKIiiKRupyiRpYhi5HnuS/1coyamZxQtl0SDqUs3ImlYhYg6UsC6SlE
         usJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CZUw8vX9CSlMEYgNzkcy9EDyCY3ptoBmWkIdHjGka50=;
        fh=EsIZo8SaOqq6K1QPOyubwKH3WG8Fr3mRoOwrVh2kJrI=;
        b=ojNeVTUETv6PxNFvDakqNqrpCcyWTLrFz8/wcGT6Z5YHHwNQ+QIs3PFdBGSZV0M3No
         cBYH5tvMXhCNIMX5dvqRHT/Fm7W8/ACdDGhcctnifOg5zLwx3d6O4LWU+Toi5Q5L9Sa8
         F8jGwhNaFPf7R6/MejYtsSgttSC7iPCGcXURWV96EafoyiHuudZk95gY5qjHLOuHHFdA
         twG3a/6b0CMMpwKC3vaP0TYMN+m8jt90qHibpYkpZy/U7rQHVT218Ym5QgNxDl7fw31w
         s8XfDAwqblxYLbSTwW6erV6CydMYqM89nDh39GXAuorKvxqTrVIYDmxg5PWXcAxLtpkT
         IQsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632867; x=1798237667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CZUw8vX9CSlMEYgNzkcy9EDyCY3ptoBmWkIdHjGka50=;
        b=UFWE7iDdZ0we509VCy9rSdl7PLIgG6CKqAH3nIC+qVnfp2fMSz45a+3BGLHRNQbMYc
         hFodpoNTcmtiJtRI5gWcu3b6kADLnWCOuCewTAIy5mmifh6ODSTjF1xcNmUmIKclpEhD
         VDtjQaTZ4zxwbTgmJJowMxWIG+YpgGhvYOn8b38COEOOoPe5P9+u+dB81y7X2OQBfYlY
         sCEtcOT0bnqhF0HmkjQR7Csb7asjFYyR/BjYc107jvuMqC4DWWIBgNKsv3LiWgUH+BTJ
         wpyFkM8UcQGZrTdJq69/v80W26lTBdPLOZJu42xV0N7JQY780rNlsAsn1t+pwcSg6l6F
         okhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632867; x=1798237667;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CZUw8vX9CSlMEYgNzkcy9EDyCY3ptoBmWkIdHjGka50=;
        b=DdYqRYi7QHYDGNLxJ5mWebfmgiG2eQ01uluRJTYLoIGHGXfOzIzEnj35NvzdxPY69r
         Q7M3s2bxvu1erhCeIXxtxJLc+UoUqdVq4X5AoYnnnWzReOXRFlut90a2WtHl1IKxYumH
         JpxTNSSlWbrswX9jSPsy+Do9BO6k2yqueolUFik3uwat8Nxn5y5rrsl8eEJuWGTzGbsn
         47lIS3iDsHqg2mgS0SUEyh5WiqwXPDSVJP/GDoWjk4Ggc/SrcypNGnfQVBZbUTvY6VIL
         l6kAAdVLcZEswNf/MtIMRjUADVMtv9k2IjLH0Oyk93yKfsqi7gfdcxJ3085p51Wdnkff
         dHRg==
X-Forwarded-Encrypted: i=1; AL+hErEtg+eaSF82I8TiD6cHWF2YB0V+EYqWtJ5HEEGhD2aVRDWEK9rfPByoZNJdTnFajHoeGrVArM8xqCVPU6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpzIbkPPKNMwZll31AlGRmgf01thnJf4ic12airtqObOgmACnm
	rgqlyWPb0ObC6rIRY08a4d9wPsGQS1ChTTqJX0zluNqkPajgNhqyPaqEL3DqMnNvd09HxQmbKO6
	/WQyH/a6Hx592wr7YBAQO9my6xvqp0Lg=
X-Gm-Gg: AZFdTZf06UhQ29ojAA4tCKTgGlnI4K75BNIKfWz8L30jcPhzFz2g4mIFStuL6k6e1nX
	jm2yEXJyCY0+AMcsOM2Q3ZZQUzejjAec+NtprxuZIGyJett6CdarxSvG6Zus95axsefKjkePW4O
	Awm/RsbhIRHZAJ/sGNIiQV8+96/wa3za1ADNe/zbNG7wbjPc4DwvNMW8wVsRu6qbDtG9P9fCYMH
	2XLEf55re4iCUp0CyT9pbHK5wR/3SmALqwWZaVOUVe4ikP5LxVCeG/EvHiSpESNP7I9J8zBbuiO
	djGjIfiM3Z7Bn0yWHMWrKsVtkq0gzwUyV1hnnLPIUGs05csrS08qewcbyRo5Bi66KHQPbD79c1y
	mAlDjEcq/y5UoYzLWtFMLPUzsQB3fmXHBdODDOffkiPtKKJklW1xjC6knGDxGJjDx4m3F5LWIWy
	QjEJqLl20iNS0IkEYhRyoPiBVMtHZeTBKsMnK9b+RHe1TYeDzhK2dup0WImOEdTpDqjJIyEpUhP
	xw=
X-Received: by 2002:a05:6808:4f69:b0:580:426a:63e3 with SMTP id
 5614622812f47-585428f71efmr107118b6e.51.1797632867487; Fri, 18 Dec 2026
 14:27:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-timekeeping-aux-inject-offset-v1-1-4dcfd1140947@linutronix.de>
In-Reply-To: <20261218-timekeeping-aux-inject-offset-v1-1-4dcfd1140947@linutronix.de>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 14:27:35 -0800
X-Gm-Features: Aa3M54og_15OUlFeKvbRZO5YvlgNY-urV1T7CRXLJEFbzogBnXnIfGIO_RugEdQ
Message-ID: <CAGEkeHdc-qioqd1QKKQ4ny-j-GOPCsv-tru8oASgDwTBpN=3xA@mail.gmail.com>
Subject: Re: [PATCH] timekeeping: Validate the offset for auxiliary clocks as timespec64
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
Cc: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Avi Weiss <thnkslprpt@gmail.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:38=E2=80=AFAM Thomas Wei=C3=9Fschuh
<thomas.weissschuh@linutronix.de> wrote:
>
> The injected offset comes from userspace as 'struct timespec64'.
> ktime_t can not represent all values that 'struct timespec64' can,
> so timespec64_to_ktime() may produce bogus values for corner cases.
>
> Instead of validating the argument as ktime_t, do the full validation
> on the 'struct timespec64' directly and convert to ktime_t afterwards.
> Use the same logic as the non-auxiliary path.
>
> Fixes: 2c8aea59c206 ("timekeeping: Add auxiliary clock support to __timek=
eeping_inject_offset()")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/lkml/20261209222638.86697-1-dennylin0707@gm=
ail.com/
> Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
> ---
> With this the commit c1b96ba87e3c ("timekeeping: Refresh auxiliary base b=
efore
> offset validation") could be dropped from tip/timers/urgent.
>
> Also supersedes https://lore.kernel.org/lkml/20261209222638.86697-1-denny=
lin0707@gmail.com/
> ---
>  kernel/time/timekeeping.c | 21 +++++++++++----------
>  1 file changed, 11 insertions(+), 10 deletions(-)
>
> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index ad8bae9f1dfb..c41b0530c644 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -1775,21 +1775,22 @@ static int __timekeeping_inject_offset(struct tk_=
data *tkd, const struct timespe
>                 tk_xtime_add(tks, ts);
>                 tk_set_wall_to_mono(tks, timespec64_sub(tks->wall_to_mono=
tonic, *ts));
>         } else {
> -               struct tk_read_base *tkr_mono =3D &tks->tkr_mono;
> -               ktime_t now, offs;
> +               struct timespec64 aux_to_monotonic;
>
> -               tk_update_ktime_data(tks);
> -               /* Get the current time */
> -               now =3D ktime_add_ns(tkr_mono->base, timekeeping_get_ns(t=
kr_mono));
> -               /* Add the relative offset change */
> -               offs =3D ktime_add(tks->offs_aux, timespec64_to_ktime(*ts=
));
> +               /* Make sure the proposed value is valid */
> +               aux_to_monotonic =3D tks->monotonic_to_aux;
> +               aux_to_monotonic.tv_sec *=3D -1;
> +               tmp =3D timespec64_add(tk_xtime(tks), tks->monotonic_to_a=
ux);
> +               tmp =3D timespec64_add(tmp, *ts);
>
> -               /* Prevent that the resulting time becomes negative */
> -               if (ktime_add(now, offs) < 0) {
> +               if (timespec64_compare(&aux_to_monotonic, ts) > 0 ||
> +                   !timespec64_valid_settod(&tmp)) {
>                         timekeeping_restore_shadow(tkd);
>                         return -EINVAL;
>                 }
> -               tk_update_aux_offs(tks, offs);
> +
> +               /* Add the relative offset change */
> +               tk_update_aux_offs(tks, ktime_add(tks->offs_aux, timespec=
64_to_ktime(*ts)));
>         }
>
>         timekeeping_update_from_shadow(tkd, TK_UPDATE_ALL);
>
> ---
> base-commit: c1b96ba87e3caaa701d6dba254e58db7cc3c99be
> change-id: 20261218-timekeeping-aux-inject-offset-a12c2dd182bc
>
> Best regards,
> --
> Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
>
