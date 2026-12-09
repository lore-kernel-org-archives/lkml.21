Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814128;
	b=TeoWzXQVELPbHpZzwkcxsPtWmoqccKiQWs5yqapvw5RVJWTRRNvIqfFTw1RSyh++N+l+
	 CElkTF5wAt6Yk8lEHgpcPdI8CCMK4LSFv0JOhiFOncKLBxq45JqfY5FGb+oi4Kx07A7pO
	 hnTMGYU3yrpwlzPrLFYRMD31zA1PRzFEIkkDNLAJr0ZX4Ph2ZxgawoKNnXyTD1i5OtVfg
	 6dzZgU4nV5awnDekKNdfHQXD/eId6Y/Zwzqm3bECEjj69UIWP47nA2HylVJvgQdzIWUFh
	 rTgre3JSsAm8PHmhjHt8UrkuLEf6YiK7SyKLABOdNH+U+9Dp2OOS9Jthm/jXBrJnW3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=kRd9aC5hYM317nVxUrek7oDwTu9VsuN49lgi7OdBvM8=;
	b=3dQEURfQg/Ji1igHVprV8AytFap44ftUR5Tnin5TfKB7MrhCBWhvpWlYv3Qy1E987KQ4
	 ylj0pvH/4Z+Eb4cT3/XIkQXqYlN1Fd/R4u8UIzk8ge8dydsb5HwLumeQ+dUupXqOZog/s
	 z8CU4qiMtcFVWFUa4QltrTaR0le4/YOH9oJg6Z7XjUjrIKEPkxxwTRo2iA1mjcZF9u+xy
	 5cQ4+m4dnbzhKkaZL+VGyJof0j78+gRIwmxBzyjmVXij84EiqMhO7NEsZpKIGm/C4P1VS
	 JdlJAvnsc6PaAjRHOUuG1YApUQPhJ4HcRV9C5waWhzpToWJErVdAKt1EwBNV8BFqaOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLKWEDli;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A77606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLKWEDli
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so875587a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814126; x=1797418926; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kRd9aC5hYM317nVxUrek7oDwTu9VsuN49lgi7OdBvM8=;
        b=rLKWEDlin9pQbvkH+4m1VE4xPryRTlcngtCFPomX7INH/qu+7de9kXsD0w5GBMfkAj
         8xRCKexQ8urLR4VGIgkNSqiepNnz++CyrUmTaSRI/2k2yd1B4zyZy1QwGHmaM7ntseqY
         GcK3BPQ22j3cTkxBpsqHR4AhW1WQeh9vgzFh4SrlQTs3VClUPA7DDAq9J15+pKA+u/ub
         zkVBIjWH+AjRVL2mHaWN1yDkDWNKeVEQofR4WLXz3xmy/RhqiIL8KpiTB1M/8nvoBnhA
         1n9e6M3M5WdYKoMFrHZGh2FTSoAq3w2D5voLK/qoiPC5+GJRz7IADeLLpaoG11770uX9
         RnNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814126; x=1797418926;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kRd9aC5hYM317nVxUrek7oDwTu9VsuN49lgi7OdBvM8=;
        b=ob8UgC1w/aEkbZHsRE7eGCJhm+9alsStdwMWRhukNUHYP+KKcH5jcupuKHUGG/f5it
         C+TPivVQIpAeJ8jln9M/btvJvwWxO8pyH/vzSIeKegxZ15VuotQJdXVb41y/LvrrIV1m
         hp7SIgaDnUWq5btJHlNw+CaeMWNStpzvXaWrVDlMhRNYtfMD5LdmrnfEo1E7zS4ZqwOe
         XGnRMnt52L3bbDI6kv29VrxCrJTikSzJTFpxZeZ8a+70b6fK5yr6ZzJBgn1iZFhNmek5
         j+0iLF/WvHlTUbYFkFZfemTMcx+gCcX/PGYXA/y0f/0QuEmLOYe9AsTnOy/s3tjuXifg
         pM4w==
X-Forwarded-Encrypted: i=1; AL+hErGKG77uM5vU6jPK8j18THe0FPfN+zd9hgFB34mnU7BhezCVv9DJnUHsS17qTOwMnHEKSNVGjdD2ryNnnBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlDP3Q4S0O/UieoQ3Hi8sgZekz/AGCmFxnVGu3CzO4+DZxgXS3
	qipdMdAkB2fPa7XMqZ6+VDzTNygeGB7/Hz8xhx5baku3MMp72r6aGdr0
X-Gm-Gg: AZFdTZdZ9HZgL+OB7Ag201yLR6SRLNeE4eHsL1BlhtHlNygR6Ef82+ovWOAE8Qq3Zdf
	Ds1KAjbAHQ57u5aO9mOSzJeO1uGWpJpHQOAMemAyYAh+ncGRweEE/XwbzwHj95Se3LfUFZDYQHV
	dEZr0bUSpuPyTJ4HqwdMY3nxD7oyOx3dUvD2pR7VpO1c68nT55UVTX7290APc4W6RCHgHgj6i9L
	Qz9dO5ewVxxpnZddq9HsstPPwne+s9sQw7c+7+8GyfJK9mq6y1G6mxblVP/Mv717u1kioET4PNi
	NwRitGg4oguKDyC0IoBE+vauD5Q/4bXQbBfvrezQRhYFy8axIMRU/QRZriMhKeWZqSg891eMkgY
	OmmZnXtomCaG7Bp56oYX1lRluwurLhXmXRCSUcnVAmp0RXq3EH3KXz+Bb5jrB7gbgzTU3+jJ6CW
	+caSH43bl5Z3gAYQjdE6dWGN7NMjaJ6ZnC3A+c4LaG+YgxORT7Wu5czpcNEWAdtpLsAqYDwz4jr
	macJaMkbp/ZLC3DinYDuBLWbxowBb298g35/TrZcgjNCbi1enLiHqV0KZvCca87sPhc0G6ntzNN
	v4HnpQBOKKt94JjrAz/MoXE48JnmiEeiAQ23V5lGpNdMYmDrRg3OsmLeIIur5/mDDwI/scVVxCJ
	W0gpeFhE2muBJ3Vt54EPfzAVi8Q==
X-Received: by 2002:aa7:c708:0:b0:6bc:5f9e:cf15 with SMTP id 4fb4d7f45d1cf-6be65f99ba1mr1062484a12.32.1796814125784;
        Wed, 09 Dec 2026 03:02:05 -0800 (PST)
Received: from [192.168.1.42] (115.red-2-136-224.staticip.rima-tde.net. [2.136.224.115])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006aa2sm5887404f8f.37.2026.12.09.03.02.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:02:05 -0800 (PST)
Message-ID: <547f313c48d489d69585c40121189a586305ce6d.camel@gmail.com>
Subject: Re: [PATCH v3 0/4] drm/amd/pm: overdrive support for smu8
 (Carrizo/Stoney)
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: hornejd@etsu.edu, Alex Deucher <alexander.deucher@amd.com>, Kenneth Feng
	 <kenneth.feng@amd.com>
Cc: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Lijo Lazar
 <lijo.lazar@amd.com>, 	amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, 	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 12:02:04 +0100
In-Reply-To: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
References: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-05 at 23:52 -0500, Joshua Horne via B4 Relay wrote:
> This series implements pp_od_clk_voltage for the smu8 backend, so the
> graphics DPM levels of Carrizo and Stoney can be underclocked and
> undervolted, or overclocked where the VBIOS declares an overdrive
> limit. It uses the smu7 format and stays behind PP_OVERDRIVE_MASK.
>=20
> The voltage is GfxVid, which drives the separate VDDGFX rail; the NB
> rail is not touched.

Can you elaborate on what is the NB rail exactly?

> The allowed range is the GfxVid range of the
> enabled VBIOS levels, so nothing goes above the highest stock
> graphics
> voltage. Earlier APU overdrive support is clock-only;

What do you mean by "Earlier APU overdrive support is clock-only"?
Where is that support?

> I can send a
> clock-only version if that is preferred. Patch 4 documents in the
> kernel-doc that a committed level takes effect the next time the GPU
> enters it.

How is that different from overdrive support on other chips?

>=20
> The series is meant to go in after "drm/amd/pm: keep smu8 sclk level
> lookups within the table" [1], which was patch 1 of v1 and v2 and is
> now sent on its own. The series applies and builds without it, but
> with
> the highest level underclocked below the display's minimum engine
> clock, the SclkHardMin lookup returns an index past the end of the
> table, and that fix selects the highest level instead.
>=20
> Known limitation: DCE 11 reads the sclk levels only once, so after a
> large underclock its bandwidth calculations still assume the VBIOS
> clocks. smu7 and vega10 overdrive have the same issue on DCE 11.2 and
> DCE 12; the fix belongs in DC.
>=20
> Tested on an A10-8700P (ASUS X555DA): underclocking, undervolting,
> invalid input and S3. This VBIOS has no overdrive limit, so
> overclocking is untested. Stoney is untested as well; Tested-by from
> Stoney owners would be welcome, or the series can be limited to
> CHIP_CARRIZO.
>=20
> Changes in v3:
> - Sent the lookup fix (v2 1/5) on its own [1]
> - 3/4: removed two redundant comments
> - Rebased onto amd-staging-drm-next
>=20
> Changes in v2 (only 4/5 was resent [2], after the Sashiko review):
> - 4/5: resend SclkHardMin after a commit
> - 4/5: keep the exact clock for a level's VBIOS clock and the
> OD_RANGE
> =C2=A0 limits
>=20
> I used an AI coding assistant (Claude Code) for this series. It wrote
> the code, the changelogs and a draft of this letter, and wrote and
> ran
> the build checks and test scripts. I reviewed the series, ran the
> tests
> on my hardware, and I am responsible for it.
>=20
> [1]
> https://lore.kernel.org/amd-gfx/20261205-smu8-sclk-lookup-fix-v1-1-e16f35=
ce434c@etsu.edu/
> [2]
> https://lore.kernel.org/amd-gfx/179481705669.12281.9149615824591242380@et=
su.edu/
> v1:
> https://lore.kernel.org/amd-gfx/20261113-smu8-overdrive-v1-0-763f07bdfca9=
@etsu.edu/
>=20
> ---
> Joshua Horne (4):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drm/amd/pm: move smu8_populate_umdpstate_c=
locks() up
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drm/amd/pm: show the smu8 overdrive sclk t=
able
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drm/amd/pm: allow editing the smu8 overdri=
ve sclk table
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drm/amd/pm: stop disabling overdrive on Ca=
rrizo and Stoney
>=20
> =C2=A0drivers/gpu/drm/amd/pm/amdgpu_pm.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=
=A0 6 +
> =C2=A0drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c=C2=A0=C2=A0=C2=A0=C2=
=A0 |=C2=A0=C2=A0 1 -
> =C2=A0.../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c=C2=A0=C2=A0=C2=A0 |=
 325
> ++++++++++++++++++++-
> =C2=A0.../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h=C2=A0=C2=A0=C2=A0 |=
=C2=A0=C2=A0 8 +
> =C2=A04 files changed, 326 insertions(+), 14 deletions(-)
> ---
> base-commit: 910fd45c4364d29810d0d10e848f8f7ef4e7b3ef
> change-id: 20261113-smu8-overdrive-4208a3756d57
>=20
