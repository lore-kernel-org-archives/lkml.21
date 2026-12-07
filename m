Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643052;
	b=jGDh/McVyVplECpY/ZkgLOhZIavvYzc7SE55ExubnMWiYSGGDV+iKQohBlIunUbgc9ep
	 ub3zNs6dmhI6jushWM8wDhsTE6Lmsn3xOEHDNGSbwW8TALmt54NEFvl9Y8qGd7ZttEnuo
	 ntsLtzwryAHfTBlSRUsWxqDyJqr+nBXWkPCZkidZ2CVK5SfL6IHlRkb6LZcvssiEvtf39
	 gK6Jw2iPjvvItYwDk+injokrvPNZLIl0H+ZiFbxmh+VEgBfVvKvJXxPMozeS2ZW2wBCqb
	 Cd+y+zARuyfxTL7ZI2pcAZEn3NBBEQPteS5lWfAHNVvFjuHC4ppoTZi7vCOxX6lrVgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643052;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=33aRYA28kzVE2I9UeoseQuuxFsb4ik3R9cq6P8UfRQc=;
	b=t8ruGcao68Z3Kyiinb0q1/ZUuf0ao5k3Ow22/nfrrPlUB+9C3WiY0bh8Xi2lEcYNidTs
	 9QYvHWgfdP89G3mkONiNfY38bp0E7RIb/0DxVdGazoBy+0fDpK6rAAbB5n9BvMHV4oX6x
	 AoAu1t/hSmp4jEBV46nITj12+pF8zFMiQXCd0+9V9Jrt/ffPhcYuI+SL1MvK0Z0l4Y0wq
	 hZLZ7dk4tRFF0JjXu+KgX8qNDEov7ZIUgbfJCmZeUI/Hi/OKgi8mJWBmdRTTlMmT8PjEB
	 UdVuaAHb56nlsURVoOweFbZXbbT+siRb6Z0egCGpIl3ydQwr7An4UWZwCg96nGnY1ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aFMvmUxu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=onvAtdJD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96995606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96995606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aFMvmUxu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=onvAtdJD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796643050;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=33aRYA28kzVE2I9UeoseQuuxFsb4ik3R9cq6P8UfRQc=;
	b=aFMvmUxuxsojhL2a8VOjXvfbIPgCbZbY3lMq/QfZA1hWKDGfsmcAH73UZoIAwuZbM9NZnv
	wsjA4Xk7BUpwf6CR8LunNntUdfaf5merGDx15KtqxQfgjqdqpxbfzN+rK7zpzxMfqzbol/
	WMjqnkeNpF5xBUfq6CeND5Kjsiw/hWw=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-676-pR6B-2KbPWOH_UyghnHDEg-1; Mon, 7 Dec 2026 11:30:48 +0000
X-MC-Unique: pR6B-2KbPWOH_UyghnHDEg-1
X-Mimecast-MFC-AGG-ID: pR6B-2KbPWOH_UyghnHDEg_1796643047
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso26488205e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796643047; x=1797247847; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=33aRYA28kzVE2I9UeoseQuuxFsb4ik3R9cq6P8UfRQc=;
        b=onvAtdJDVgEVi0PNVbFsTY6HuCWzbXCHSZXeiPFSfVA/8H/QQYlIr4oc2rojymIeI7
         sXMWFgO9wVfOOWlSp/0WcnanvURiAN2rVS5GAzEAddCE9E+7cMUOmCBWzK6gyTayR/Z/
         T8Y+PMaaxYKfd9dPJWxksqbvJzfEaIxCF4vbbOxIibTjkna5F0bbGt2c8Bf83IJcwoL/
         8e0BWKmPNGm/a2T275ESfAbQrG7HVRq6nfIOQCjB+JI5+RpcRXZZ9R5qcKEefBnVJ8pK
         dRZKeKlANIVsPajogv/K2Mo3KoSYGbHHpPJ5pb/5SND9xuoxcDjtLDQmbwp6Blt3mfpF
         2B5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643047; x=1797247847;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=33aRYA28kzVE2I9UeoseQuuxFsb4ik3R9cq6P8UfRQc=;
        b=u+fMssWOKlD2JPheZb2VwnbE3YG1PQ/9jWgE1HfDe4O7yWAoJid6Hg2jr8Q+EzBcfY
         ImeVTWHPNpIaqLFx3AHnckyx4LtB4dm1Y+ils84h8h5gdMKy9qlTyVUjemkSN5/4Bu2/
         WT9ARwety/G8TsB1lfGkotSzobt+RGONk0x7HOe6UmStqly6rW9ave0oTRQwfL2C52TT
         YNMyaf91L+gRi1dhGRA6gVvNPCBRoUAv940pL1VJ+aF2919DsI43U3rZp73erhFYpN3g
         hNKYFShogm3vHmqGO/wKl7/3RZ+By8sQqAcJsrDFjXcllO/Dc5pV7DpnjCrGcUI4b5OP
         WYzA==
X-Forwarded-Encrypted: i=1; AL+hErG20PRpYQRwZ8aVbjrWBpnhUG1pibeFgwbLDy8EodTLRDrz+P0U/adZQ7O0sCjcYoxXNa88nsQmMXBBnrw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FRyN8+hshG4v6QMkxELSrg2U5+1La27gdWCTJqRhtTPHsM0vQ
	8s2kSdKylY8dpiW1oS1w5zpVEAS+OWNW1WH/iaSOi6YJRWG04sWK5ecbDL00SiVheg9IwdSYVW/
	RhCnWjhtU8KVI+rbyp699zMvep+reXGfg9ld9PuTlc74jO5YmPeT2fuXowimnqzvzIA==
X-Gm-Gg: AZFdTZd0uJnk6moQtEK1GTPAP6ERxxb3meNkNr8kobWryLRy23AvnoFacvGZFjE8dME
	eGJtTDCkcPlezf0cjPrpa7iq/97sM5oByvUB4xfgYsT/DRDa76c5OXV/qk7NqLh4S/ld+zbciAh
	l8aom61eVuRWwnyL9idEYFx+hv8rNwg3wziSesmQAKu6H2VIH3All2MEVLfqmv55m2tMtPFL/RP
	B0JPCbCg65r3UPyswzMSZUuet6ytwN4CNp8jPPmHInLTLFPREEnhm41lw17GnADoXkyy8wCqytB
	EfuvAyUf8Zeq8p7e5iqTAd4toO5XmoNQ16tGnfhur7igdvrLYIvOVeW7J8uNjTC2Pf2B8gA36hr
	iBiohzp5MylhCuy/WXc7vRDLcz2S3obVYLLvAiQfgCrnDpfkcqlMM/KC1FycG86iP8ff1ffFSwj
	5euQ==
X-Received: by 2002:a05:600c:3d9a:b0:4a2:5267:3cd4 with SMTP id 5b1f17b1804b1-4bbeb6eede6mr208516355e9.3.1796643047395;
        Mon, 07 Dec 2026 03:30:47 -0800 (PST)
X-Received: by 2002:a05:600c:3d9a:b0:4a2:5267:3cd4 with SMTP id 5b1f17b1804b1-4bbeb6eede6mr208515835e9.3.1796643047081;
        Mon, 07 Dec 2026 03:30:47 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm316646515e9.14.2026.12.07.03.30.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:30:46 -0800 (PST)
Message-ID: <d564bd3195c5199cce78144001a211c9f8513862.camel@redhat.com>
Subject: Re: [PATCH] rv: Fix BTF confusion in rv.h
From: Gabriele Monaco <gmonaco@redhat.com>
To: Nam Cao <namcao@linutronix.de>, linux-kernel@vger.kernel.org, Steven
 Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	linux-trace-kernel@vger.kernel.org
Cc: Tobias Schaffner <tobias.schaffner@siemens.com>
Date: Mon, 07 Dec 2026 12:30:44 +0100
In-Reply-To: <8733sayyrh.fsf@yellow.woof>
References: <20261123083709.62502-1-gmonaco@redhat.com>
	 <8733sayyrh.fsf@yellow.woof>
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

On Sun, 2026-12-06 at 20:50 +0100, Nam Cao wrote:
> Gabriele Monaco <gmonaco@redhat.com> writes:
> > The private rv.h header includes directly the private ../trace.h header=
,
> > this brings a series of unneeded dependencies and, if included with
> > da_monitor.h, may cause failures for duplicated symbols in BTF (namely,
> > the events symbol).
>=20
> I presume this is only an issue with the BPF series applied? Should we
> stick this patch into that series then?

My bad, I should have dropped a link, this fixes a build failure in [1].
I'm going to send both during this merge window (you can see it on my for-s=
teve
branch).

Apologies for the confusion,
Gabriele

[1] -
https://lore.kernel.org/lkml/20261127113609.650286-1-tobias.schaffner@sieme=
ns.com
