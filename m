Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026440;
	b=k68AizjFpRvRCgMGOqWt/pqPTNt4mlS74ZybMKLFLgHNV7H3aXWU67dC5HvxtEPKOKEj
	 TrwDu5DoFYlFp0NQftyLjDFgiwOUMRKpIhFaj7lNefywPl1MZSK2/gxOseB/ZjI19F2R/
	 NmkSodDpk9UKUn09FhKWulikX4bYQyWoN+omVH4rQq1Fy+GxfZJN2fqWL5qMnYnLmd2AV
	 TZjiT7+33/i83YPyr6KpycvZFhsF5Ms5IQEjoiUVitOHn1KLy+ZbzkDD6WXuavr0j2uFk
	 z3+kRuZd1Ktja7lz6ihUZjxLdog0k+vTTpPhPENbjx2//MXrxa/p117wrydbvbmvfGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026440;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=GI67NFo4gGvPtJJ63a155tiuImqQ5CGlBasl2fA6Bxg=;
	b=pyZTo5V1BAEAhnmY93GX/2OYj86Olx25NfGZAu6HPYzAfRmttpKMBQhXnOGxoznajVnh
	 dfViD19uygMZ3Pff1xFbL+krC+6Do7GD31CUd/FQ7FGheUQeA7XTUz+lQ32Z2QeBpQgVF
	 jyEW2Tl0OX8rQr3KiUHIK5KT/csGriw6tNUt7F5Al7gfMpFULIFHtOCVYmC+i3R+g84aj
	 jQFsfdJayfrBKrDqy426wXmmn41N+v1RLYwXGt2LhdfeufQFxbYHvCBtEQk5sSjB7zDYi
	 iSTQuiaCq6BihtY7PYM2IK0IWhBNazV4kOrcLuONRdttRr7yq6/XwWed+kP6fLs4SLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MH6LEeJP;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="PYQT99x/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51355606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51355606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MH6LEeJP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PYQT99x/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796026438;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=GI67NFo4gGvPtJJ63a155tiuImqQ5CGlBasl2fA6Bxg=;
	b=MH6LEeJPtJqACNHC4q/fxEdfAyqiLhT60S4Q8OUsX0yUw5thiv6FdSFNJzkntCX1oh26qe
	LsL1nW2f/sa5QcGVvAROq9qcPN1fqfnxurXHY8cswYqsA8qxDpYjkcVhCLHFMTMWyJCVLb
	M5a+LbVlfGssmFLRLNOszvyZXD5oO5M=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-438-tSXZtJ6jOlqnmpqe10f2nw-1; Mon, 30 Nov 2026 08:13:56 +0000
X-MC-Unique: tSXZtJ6jOlqnmpqe10f2nw-1
X-Mimecast-MFC-AGG-ID: tSXZtJ6jOlqnmpqe10f2nw_1796026435
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ad3d35e899so82833425e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796026435; x=1796631235; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GI67NFo4gGvPtJJ63a155tiuImqQ5CGlBasl2fA6Bxg=;
        b=PYQT99x/1x7B/kd8VvRH9APKwhRcib73R57RF5E/BwGI0LO6TafzCa0Gpj6w3z/wjf
         +xna4x1XmRIkUVRD/hYX+61/5CE55bSb8/E5dYL8ZXLwPhojGItJaVNJMEXYH8uupUkX
         Fc1E0PucYUK/EP8ccSJU6m+R05lnJlNcWw8LgR3qeGKPi+N5vYBkEPtG68i9OXlWp8TS
         PdIxhHcj2kJajjrkSW5ffhtKLO5NcPK7KXM/gZxuaa2yrdLfC7g0ppWaobtgZyIYb/ls
         yqY5UghH9HhJRbzEMXW9fYaIbB920SVpyT4PPre2JYne9RvzJr72tWQt4slsGOLBPaWn
         nMAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026435; x=1796631235;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GI67NFo4gGvPtJJ63a155tiuImqQ5CGlBasl2fA6Bxg=;
        b=X6Q0LnuXbdJodkmyjPIPJGPhPB5m9fIVg4PC1taw4lLwj5LRJzCQn9FzgVV1M3ohD8
         1cC8ma8M6+yJwKFSXRCIEYrn1zuf+H5re4ginSPwzaXFX27R6zxYMMefTFjP08kxgj8Z
         U2N/8S4k0FGwf5uBPXBgvAkZWPo+uNmaquGMRjaCHSYhvNtzzopQ9AfQbRdg3nIxHgZF
         TPybvv4JHjtVP/d/6DuQ/H3svut5Ph2VEcDeRu1VZFpjSoddJ6/WZlIsrIJmNflUrJM3
         n573njXLgAX5h5Cdr/ypg19Ft83Jwm9o6Mpn1Ky/KiahrkDkZxFDZmaaKK3pfAQDm/QN
         57xA==
X-Forwarded-Encrypted: i=1; AL+hErH6sxzw4NeqwnHO/mGdSicvvFvtBrKPR5qBcfJTeS1hFzzSHbhpXDRh5fupLtXBO74MF1StFTq30WdNGBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZptsJ33xu5si41vXbtGarNOz7IkXeOWZBl260bH6cP2dBjaYy
	GvflF+JpUodgjLn/aJ27Xzh+9wDJkLgVJbQq3JVCmfmlupXbIYz5A1lTa9y2s1BW2uuXy5qT8kc
	rLaZYcqmM3CdKbiIqjvOabsdu5vY3hjuMv2+I2RK1ky1no7TJ1IZUQxK3SdOCIxFAyQ==
X-Gm-Gg: AZFdTZeoO7DO0p1klMe28eDWVAoFZXsLBVkNNzFN4J0NJIXOEsRJFBhfn1RHAnQqU3Q
	j3bacsrcH8+3GT2NT9vS9430UMEJjJgbKfxFE6Br4NY3L8wycT6PgwzgGQMmqZYXEcZrEcujL79
	HouuOs9S4crPm4vO7lY3HgeR6XjJhhpOZkQtNw+KIyFjGMCdCzr8dRsybzUwncikD5snJ92diea
	Qomyne+GTww8pXc9ExtYYiG1rHcbYvfDgC3hTo67bYHjaceZMTS78n+pvrdn88PRhJgxaYwn6hB
	mnNIlvBdQpINQ8sTg6YPzOhHOsgfRdPbuhX7o7qxooom4onY6bhUpKa2DknD55ehyjwWTODroFK
	fb9ZMB/lA23pZb8ROTYMB4oYHrSvHNkKGSUy3pVpoKCngkM3aMfNC88CAvGVQt7gEUvhbhSmDny
	o4Yw==
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr608885915e9.26.1796026434900;
        Mon, 30 Nov 2026 00:13:54 -0800 (PST)
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr608885615e9.26.1796026434571;
        Mon, 30 Nov 2026 00:13:54 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1257726705e9.13.2026.11.30.00.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:13:54 -0800 (PST)
Message-ID: <97835b29ccb9f9d0e504d38e2b10a2a2eb123a30.camel@redhat.com>
Subject: Re: [PATCH] rv: Select RV_LTL_MONITOR for all LTL monitors
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>, Steven Rostedt
	 <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	 <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Date: Mon, 30 Nov 2026 09:13:52 +0100
In-Reply-To: <20261130005328.11709-1-kmehltretter@gmail.com>
References: <20261130005328.11709-1-kmehltretter@gmail.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-11-30 at 01:53 +0100, Karl Mehltretter wrote:
> Enabling the wakeup monitor without the sleep and pagefault monitors
> breaks the build:
>=20
> =C2=A0 kernel/trace/rv/monitors/wakeup/wakeup.h:23:31: error: 'RV_MAX_LTL=
_ATOM'
> undeclared here (not in a function)
>=20
> RV_MAX_LTL_ATOM and the members of struct ltl_monitor are only defined
> with RV_LTL_MONITOR. The sleep and pagefault monitors select it, but the
> wakeup monitor only selects LTL_MON_EVENTS_ID. So do the Kconfig files
> rvgen generates for LTL monitors.
>=20
> Select RV_LTL_MONITOR from LTL_MON_EVENTS_ID, like HA_MON_EVENTS_ID
> selects RV_HA_MONITOR.
>=20
> Fixes: 6fdaab4e1636 ("rv/rtapp: Add wakeup monitor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
> ---

Good catch, thanks!
Technically speaking, the issue was there way before the wakeup monitor, ju=
st
other monitors selected both LTL_MON_EVENTS_ID and RV_LTL_MONITOR so it cou=
ldn't
show up.

From stable's perspective this doesn't make any difference so your Fixes ta=
g
should work just fine.

Acked-by: Gabriele Monaco <gmonaco@redhat.com>

> Assisted by an LLM.
>=20
> Build-tested on x86_64 with GCC 14.2, CONFIG_RV_MON_WAKEUP=3Dy,
> CONFIG_RV_MON_SLEEP=3Dn and CONFIG_RV_MON_PAGEFAULT=3Dn. Without this pat=
ch,
> kernel/trace/rv/ fails to build. With it, the whole kernel builds
> without warnings.
>=20
> =C2=A0kernel/trace/rv/Kconfig | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/kernel/trace/rv/Kconfig b/kernel/trace/rv/Kconfig
> index 9bfd429ff..24a400b83 100644
> --- a/kernel/trace/rv/Kconfig
> +++ b/kernel/trace/rv/Kconfig
> @@ -18,6 +18,7 @@ config DA_MON_EVENTS_ID
> =C2=A0
> =C2=A0config LTL_MON_EVENTS_ID
> =C2=A0=09select RV_MON_EVENTS
> +=09select RV_LTL_MONITOR
> =C2=A0=09bool
> =C2=A0
> =C2=A0config RV_LTL_MONITOR
>=20
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
