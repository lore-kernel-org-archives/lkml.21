Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813903;
	b=JanjsvLXTIoV5yYs/WSBWsJdLgae6u4wuV9F8Gf6BBWa6sL4VR2eqOyB+c5XxfKxjjuH
	 +E19I/rWGQtm3M7KF+EiJYzjkIdP0lz5rEhtpqr6cqAtZomZ9rAbdb/IH8spR6BtzvlYk
	 2wE4J8qzA3MiN6Y0Ctkyp4NZfd0f9JVsDbaQRy+4Ip1iii+hUy0gRC+JHwelqS18uxES8
	 uTCz4melWEV5hzYFRnBHuO8hIrN6lPnc8izQzuOqdJeyKNyTm6PbWi7TxNoi8BBKlwG9K
	 D1Arx4UMYiNqYVpCFeZEdGoc2m+vFKvYRw6KnosrTO/PKiaNUqg7jPm3bVWa2YcSKIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Jw/uJ/Hfxgm9+nQZsUte/jpX+h239q4theYAxEkNVdE=;
	b=pZLc4TLc7MnWg8AxsWI8DzVwWWaku4BwvXwrnCFni+jFpsy/uRdr/lfPUpdGnuWPfleA
	 24c+lvXvwQWpTrua2O9HAehTsEXFyXs7zWZSVWwrWPXblLNTV5gP4WxvO2pR634vcY5pd
	 PPB6hFuhWIw2G6niQaU9YIpU+YTPRdz9jOYed2HGGKaGsBtJwusr/m7uwFaqdkEc/JqEI
	 BJgsf608gSyvAimwlgSqUDejc8RgUup2z7I0eLkyb3tPbNke92QIZmc9QMmxUbDWjOGMd
	 ffoXjFqAIp4Wr8f4u0eJnIFhkhu2ehbxgR/Ig8bN1PSIjictdVCgQTN2fvbxqVZocyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B69FzhJC;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E45606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B69FzhJC
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so537479f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813901; x=1797418701; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jw/uJ/Hfxgm9+nQZsUte/jpX+h239q4theYAxEkNVdE=;
        b=B69FzhJCujrl/13jmnrjKjeUrg07tKbHskHZLi6WIJdg/3AJ9mEJIBV0+rF4L3EE+/
         ORDQj+HfqSFeu/7H75TAFJtHr8DS0h8hW0TgctWbF5CCLZD7fI8Xci2CgG/dppZFHv8P
         Y3ADmjwdrbfJZ/8dEiW1P1WajQYEJDkYLNoGcOZJNQOgjTP+N90Gi+syArDIqTZgUHVS
         Kslq+r6lE9J4eEH8QiHDfQHhIBEVtNrllrDLLo3f/KehebW8GuGyUGmdX9+hwqKkzT2L
         4S7XUHuPDrAPPUDtkiUDaCaU+o250xGiSG5JV/BMIl+B33Nii7YCzg++k5WGadch+O4Q
         Kzyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813901; x=1797418701;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jw/uJ/Hfxgm9+nQZsUte/jpX+h239q4theYAxEkNVdE=;
        b=2wP0/JBQ3AYlBH3fHxeb/R1PZYalRo8BunLGBxUhCVQYLlaigTKp46BSJ3IrXIYii2
         YTEjprB9smxwMXaVMp9TqSTxuDC+BqzfI+d1X8MvvBQ4FZtKQYrStx9yTsiL1RR3LoxX
         6Y4OdajOkYogFo3d6XcS7WChDj3mW9QgvWokDmsUVPqvJ2gqqGd0F5ReyLN42D5eh2T8
         gatEey3j32+aNyFx5ImFziC1xsu3t7HNz6sqx0JK5mfw96TIKXDVaauDOv7B83KXI3/d
         Nghnr1PxgJfWd5KKKGsvfPPZPceB85PC0AvqeemUf/v3KJArWSdb8DC0F7jcc6nNgc0b
         95mw==
X-Forwarded-Encrypted: i=1; AL+hErFlQhQAyswqoIulRQNi6j34mpF1+7kCxF2SO2KcpTPlZBq8LMIpyu8anGnqykaatlgx16jT+G7pBlWjxio=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsKskojoo2tGNlOKUt0pKN1vMk7PTM5IPStH7aHbJ8tY4u3TYP
	SvctS5s2eqHYLumdvYbUVXHCmCvPfxwvdm4emuHoeEthJKe50gqhT5S4
X-Gm-Gg: AZFdTZeVPUotZT3N9ZyePE2+somPE6BVHKm0NfB59tjKjdBDDllaT+EC8CmMCnCBhjd
	P8rEz1hv71gV9YpJba8wb/JdUywE/IMxlsylo5yoi9eEbfWCqkTqlaweR4EaOt254LPUy3okAEu
	DbBp0LA89f0LBegxewNC2fOnVp9S24/2tJqpxA9lBty/uq0JTvVp8B2bpZUVW0ORHYJmpppe3+n
	TuQC3YibhyeTdfdAe7fvv4apYY4ApnXbDpgsSXgPSgelsa0k74xPGeW2/do1S5YpYOv4QZ5T1/T
	heC1J2FW6AeGGmwja6SxSNKbpHn+6JdQatFsUkpEBJCDQES7iFIi+Jf2iMlZBhfWOCZtOEHdSG+
	MLdbm4W2CcbaO5+3D38Wlz1AmW4IhW3DDkKLxU8j8bTuG9byXE6H9iv3H4MnQm26YpbqF8BH6Re
	Nbwh7varvqs6PkCNqgivlV0pzTqOs0l3O+8OkX7drPwco5OMDLal3qqe6BJNOpLrNg/jeGCciTi
	0k1Yhx8ZNniFK1bvOVt6371RuxFZ8CsMU1K1SdOBEpQnUgswzsXUC7v4IPFP4/wZ/3Uqwed2QCN
	zlnbOzeenhQVwe0zRHm8dVffLlB6hq24/vf57WSpv9Vhi7BMNDsVW/MItN9JSBBYGeXuIZ2FMHX
	haX+dOikt7uAc9RffEXRaWqKCzw==
X-Received: by 2002:a05:6000:200f:b0:498:bc2a:8f31 with SMTP id ffacd0b85a97d-4e045d5dd40mr3915961f8f.19.1796813901136;
        Wed, 09 Dec 2026 02:58:21 -0800 (PST)
Received: from [192.168.1.42] (115.red-2-136-224.staticip.rima-tde.net. [2.136.224.115])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885a604sm5672550f8f.24.2026.12.09.02.58.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:58:20 -0800 (PST)
Message-ID: <21994ba70a617f860fb373d348e559ab7b3a0dfd.camel@gmail.com>
Subject: Re: [PATCH] drm/amd/pm: keep smu8 sclk level lookups within the
 table
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: hornejd@etsu.edu, Alex Deucher <alexander.deucher@amd.com>, Kenneth Feng
	 <kenneth.feng@amd.com>
Cc: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Lijo Lazar
 <lijo.lazar@amd.com>, 	amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, 	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 11:58:17 +0100
In-Reply-To: <20261205-smu8-sclk-lookup-fix-v1-1-e16f35ce434c@etsu.edu>
References: <20261205-smu8-sclk-lookup-fix-v1-1-e16f35ce434c@etsu.edu>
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

On Sat, 2026-12-05 at 23:43 -0500, Joshua Horne via B4 Relay wrote:
> From: Joshua Horne <hornejd@etsu.edu>
>=20
> smu8_get_sclk_level() returns the table size for a minimum clock
> above
> the highest level and -1 for a maximum clock below the lowest level,
> and the callers send that to the SMU as the level index.
>=20
> This happens each time DPM is started, so at every driver load:
> smu8_program_bootup_state() looks up the boot engine clock from the
> IntegratedSystemInfo table, which is below the lowest graphics level
> on
> at least some Carrizo VBIOS images (200 MHz vs. 300 MHz on an
> A10-8700P), so PPSMC_MSG_SetSclkSoftMax is sent with 0xffffffff. A
> valid
> limit is sent shortly after when the performance level is applied, so
> it
> went unnoticed. The display's minimum engine clock is not taken from
> the
> table either.

Why are you mentioning the display engine's minimum clock?
How does this patch affect that?

>=20
> Select the nearest level instead.
>=20
> Fixes: bdecc20a986b ("drm/amd/powerplay: add Carrizo dpm support")
> Signed-off-by: Joshua Horne <hornejd@etsu.edu>
> ---
> This was patch 1/5 of the smu8 overdrive series [1]. It fixes
> existing
> code and does not depend on the rest, so I am sending it on its own,
> unchanged.
>=20
> It was tested as part of that series on an A10-8700P (ASUS X555DA),
> not on its own.
>=20
> I used an AI coding assistant (Claude Code) while working on this. It
> found the bug, wrote the change and a draft of the changelog, and
> wrote
> and ran the build checks and test scripts. I reviewed the change and
> the
> changelog, ran the tests on my hardware, and I am responsible for the
> patch.
>=20
> [1]
> https://lore.kernel.org/amd-gfx/20261113-smu8-overdrive-v1-0-763f07bdfca9=
@etsu.edu/
> ---
> =C2=A0drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c | 4 +++-
> =C2=A01 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> index 5a3f697a37a2..8e64f2af019e 100644
> --- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> +++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> @@ -123,7 +123,9 @@ static uint32_t smu8_get_sclk_level(struct
> pp_hwmgr *hwmgr,
> =C2=A0	default:
> =C2=A0		break;
> =C2=A0	}
> -	return i;
> +
> +	/* a clock outside of the table selects the nearest level */
> +	return clamp(i, 0, (int)table->count - 1);

Why do you cast the table count to int? Is that necessary?

> =C2=A0}
> =C2=A0
> =C2=A0static uint32_t smu8_get_uvd_level(struct pp_hwmgr *hwmgr,
>=20
> ---
> base-commit: 910fd45c4364d29810d0d10e848f8f7ef4e7b3ef
> change-id: 20261205-smu8-sclk-lookup-fix-f35f0294987e
>=20
