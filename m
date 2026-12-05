Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796459727;
	b=x3vZoei1+365FlSRuWwOFY0lOYBoDtDdWfL6RqWh1L0EWgbG60jYwIXKjQ8fAxWI89Mi
	 5zxSV2FVD4tN34zanEtNITycIVmD0pK6tshh2q/FkO1kIaC7BJqbDzwpb3wiNBw+lk2gO
	 OeheA8PWNBuQ6kAd3SnYFEi4nAl7StOKgzm04YgkQEbDCsDlkOiHtiXu7dnTUy4/Pu1XN
	 K2v3wum3UxIooFKTpQ2cRHqNfiR8w637O/rY7CdazCUgkJ3mNZnGJagANkU4VXQHihx1z
	 wbMNx9aGzqsvnP+P+XbXLLRsEYqkFMNxROFT2aTgKvhJSdpswR16k3Ng6Ztyzfqiy8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796459727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MOFDqfQgJyKFA+ikATXpPt8Zwpw+KZwQ9FduYE26S64=;
	b=n7fqfpkt2f6wQifBp7CzefdA6PmHxWFkbwCC2T44jI6rcD/6ZnbzcSxRrbbOLxlC6rks
	 THOfFgXXPW6/Nf7vompJRJLo7pjcfqdEkJwQ5YZ6pMpIvgrVY76SVEZUhunoZF6hS2NbO
	 Wk+Iw0vWT+fnMWTwQCaHoAEn7Em3RIRnlsv+PfpPnYcQMKKqYPHgPUnOjxzfImuov5Dh2
	 ijSXl508+kdVuQI5ekcMfklYZMEv/WBkVIyLL/xzwJu+/fTQUAZZcfd5EFCAr8t+h9oNK
	 gUrAk7wFTRXUOYjBGQLZgYaRCGNzDymFHbBrgki1sVsKkAtyKu5shShAY+2gBqa92wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+1IjAdP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63F5606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63F5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+1IjAdP
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b3402105b9so11886047b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:35:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796459726; cv=none;
        d=google.com; s=arc-20260327;
        b=VZ4aQYNRzOjBDgqfzN3T59OQJDYf8RTfarGIE9f/CD3SfpDALpFSBfGxDQL8MR1PuQ
         +7Gq0pcdoC3oghjyj4hEKW6K7bRD7xCyQ0eeRRh2gZNEWYvGlWeOcJEYXT0xPfzV/xeM
         3xnx9GJ1yc4hWlW8D/9ZxKMgEwo/C0Eb152Xbc+z4cBkWhthdK5qkAh/2JYAXSjL8ju2
         WW086Rtoap9uk1JGjixe5IGyW5r6iI5L4q3EgfNWvtDW1LUV0s/ymsCMXGdpYwLF+7jY
         ONAD0CxAOItH8SFC7UEwFIsxrTvUSGsjnjKo/c5ob7RSanLfQtwEDH6BGztolYK1VAqt
         gdNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MOFDqfQgJyKFA+ikATXpPt8Zwpw+KZwQ9FduYE26S64=;
        fh=DAhKlvU3aistBAr6ZAELynXZtjAsxUHl7Av9Mzo6ZhU=;
        b=J6/tqausPlm9XTkPKm/1+oIRIXpFUjI5sRV2/1ya68lDHFeTZTi9uZp/PcT2MzomsM
         Ao0NfjevzSvEoa/LVNeh/3tVXwFDR/LlbKhnjbWrBUJT0vGcJtRiC6tvJJ2f/QwinMxd
         y0q3+l/EBlDORbDBb7HgREajvKwG661XHMAvs7tbhdq9np5u9Ds9M+MgGFDBxsJtYOHd
         /2Q4eKAgBdiVzuoDCsr7sUCkJW0ajyhSh172eLw79kwgbzzD0Jobh0NNoQiN/aa8wPUy
         oor4g1EuiAEnRQ0H8M6+CDbd9I8Bjwg8L8vpNr553S89vfHqeCkM4aSa2PnGe3eA0YZt
         SqpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796459725; x=1797064525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MOFDqfQgJyKFA+ikATXpPt8Zwpw+KZwQ9FduYE26S64=;
        b=s+1IjAdPU1kNHyyAu/kT2sz1wwiIv+dRbNqd4kSwemFXRQM8ep0heCU6HqCMaVlnPi
         0/78sPeD0YupuGdbIg7gLf0EDX/NElT3dhTu+z8VntPA0rKCqwMV3Vadr9LR39Q6eITQ
         fV37IxL7ttLFwp+yxLNqkxymi+X/SDM5aRQTgB6qXARGHgFD1WGYL/3W7cE6AyMUs8hJ
         URgrQzwGIbzDnzeQw2AfZSuE3lJeqmCXY25F/UYWXhM/t9Uvr5aadzv2XrST8HudcRXc
         rc/zt8VgNIBMbAMJYeYDBQDrrCxE3uio2MeETxD+7v9LvO8R3YiLCP2nYSkpSsRma0zo
         klRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796459726; x=1797064526;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MOFDqfQgJyKFA+ikATXpPt8Zwpw+KZwQ9FduYE26S64=;
        b=sfJ0O3aBAEjr2zZ7CRDOS2qPoS2h1trW2QEEq9hZ0dAN3qKI+oqq3OIVFt5D7eeQu7
         wkehy/FT+0qO4GWgyT28uSMe3Oor2v38cwtTBFrmoQyPBP5226Cnlu/btqu2ySm11/BP
         otCY1nRnZauz0kAuKYahLPwwRhUKq04Sz07UVncSxB7AITnOwMllM7AMtZIxsObUPRS9
         OMLfotji3WgYhG38NbTAtGLnhWZUFI8fh3Nykgnki2CVFsUQi0pLtD/44G9qzxAgpbfZ
         kssM6fzYcSQcueFBQOapXS7yOZJ9ityimlodlJqUSSujNGYWnMggbFpe40IIiKVvSpB1
         SZqw==
X-Forwarded-Encrypted: i=1; AL+hErGMtYhuvFBzh0X2QhVRSw2qc0wky/OD5zbECO4Uu8UoNsFmZz04f3hbGCTA9mYS6mJHySwdVZe6G5ZXPis=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGKQsqT5h/pnmxsGrjJ3hGhPXnrfv/Xcaz/nD5BzyzIX9POTvy
	kSDrCHDXWJstmLZql6AQUpFi7+5r3H+YoxjWeuj0foZwGmQQGzpzuMPQ0hvdHNZDqgjWSpacaC4
	F7YxgyrEyVstvyxZx9uw8iLaefDJGk4U=
X-Gm-Gg: AZFdTZfZFuRnpoOP6rPMpKhZJjD3/0NuLkBKB7DVjLT5AM0P6MYLcNhVxrxiabfZF5A
	x4IQkwN9Ohym5cP8bt47I9WF/ItONWedutCL6XB4cnLDjkYT1As/60Z+dyZ4ceTwKlX3RE/Cz1C
	PY75I8+5NElDc3qNxd3//KTBpXmZQnyqWXkLm/K2IuzbgwWq3/MXvfRCcZngH59zVE7pvd3H+MT
	Za6JalzE4pM2qw16TIRSv3/Fkebd7RufQlrUzJPAgbuAzH6f4XN5F/LOG5gYiVjdBjsM92TZD0k
	IfwLMWNtuP27wcWCGBPUTi/SmzwdWrQ1MBku30SXBCwfWfkuSc+x8/V4ljbE70jB7fIGKBfpKc9
	TSo28Of8B0W5EAa2xkmyLZt9CQSddfIqMoLcgu+h4FdQpqM2+eW5FgwTptg==
X-Received: by 2002:a05:690c:9c01:b0:8b4:da1a:8f6f with SMTP id
 00721157ae682-8b660d36a0fmr17774117b3.39.1796459725606; Sat, 05 Dec 2026
 00:35:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120181620.12648-1-sumeet4linux@gmail.com>
In-Reply-To: <20261120181620.12648-1-sumeet4linux@gmail.com>
From: Sumeet Pawnikar <sumeet4linux@gmail.com>
Date: Sat, 5 Dec 2026 14:05:13 +0530
X-Gm-Features: Aa3M54p4I6ooEyBh9YsRZf39rGH_rJBCQMD474PiLjgg7YGQtoicEuG4XFPOb_s
Message-ID: <CAJ9orWRRs7DFk7dKkYoJAzGJpoP2S2ofYZedW+XT882N1QKoHg@mail.gmail.com>
Subject: Re: [PATCH] thermal/debugfs: Fix truncated cooling state transitions
To: rafael@kernel.org, daniel.lezcano@kernel.org, rui.zhang@intel.com
Cc: lukasz.luba@arm.com, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Gentle ping for review.


On Fri, Nov 20, 2026 at 11:46=E2=80=AFPM Sumeet Pawnikar <sumeet4linux@gmai=
l.com> wrote:
>
> cdev_tt_seq_show() can truncate cooling device transition labels
> in the trans_table debugfs output. The largest packed label,
> "65535->65535" needs 13 bytes including the terminator. A W=3D1
> build exposes this problem as a format-truncation error.
>
> The buffer was sized for an assumed maximum cooling state of 1024,
> but the transition identifier reserves 16 bits for each state and
> does not enforce that assumption. The signed identifier was also
> shifted directly, which can sign-extend the upper state when bit
> number 31 is set.
>
> Decode the packed identifier through a u32 and size the buffer
> from the largest representable transition string. This prevents
> truncation and prints both state fields as unsigned values.
>
> Issue reproduced and verified with a W=3D1 build.
>
> Fixes: 755113d76786 ("thermal/debugfs: Add thermal cooling device debugfs=
 information")
>
> Signed-off-by: Sumeet Pawnikar <sumeet4linux@gmail.com>
> ---
>  drivers/thermal/thermal_debugfs.c | 11 ++++-------
>  1 file changed, 4 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/thermal/thermal_debugfs.c b/drivers/thermal/thermal_=
debugfs.c
> index da02d8f179b0..107569d12965 100644
> --- a/drivers/thermal/thermal_debugfs.c
> +++ b/drivers/thermal/thermal_debugfs.c
> @@ -322,14 +322,11 @@ static int cdev_tt_seq_show(struct seq_file *s, voi=
d *v)
>                 seq_puts(s, "Transition\tOccurrences\n");
>
>         list_for_each_entry(entry, &transitions[i], node) {
> -               /*
> -                * Assuming maximum cdev states is 1024, the longer
> -                * string for a transition would be "1024->1024\0"
> -                */
> -               char buffer[11];
> +               u32 transition =3D entry->id;
> +               char buffer[sizeof("65535->65535")];
>
> -               snprintf(buffer, ARRAY_SIZE(buffer), "%d->%d",
> -                        entry->id >> 16, entry->id & 0xFFFF);
> +               snprintf(buffer, sizeof(buffer), "%u->%u",
> +                        transition >> 16, transition & 0xffff);
>
>                 seq_printf(s, "%-10s\t%-10llu\n", buffer, entry->count);
>         }
> --
> 2.53.0
>
