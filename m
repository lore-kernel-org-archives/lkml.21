Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814214;
	b=mQEkgsBUNICo4Gs500ZJDOjBukeOus0FG/LtlRKJFPW7Sy2O0M5blSoKKlJ6+kX2WpNO
	 URvL+o2j8nP/Ut9ZWWplD4fUdObNgxZB/tSiI+ssi48plQFZ3/au8SGfNRMl3hrJV/uTG
	 If6R9jUj8p1Vwp1fZYYX+XFdft03wrdbvEF1igPmrqSfKOveCCTf0fbsiOOeg3OHfiJ0v
	 M/Yua9kShw/xd9lreVKngBIynm1FfXNuwNTAlVNdM4GwttHBAGe+bGZRn18SdNs/nCGVx
	 pRhYZPd2SuFYyGkSW6egbeiuuFgNTa3u0qhRa5LQyFW7AQPJLvFKSM+gfzy38zTx4rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=TX10bxNM8F+7gLZ27VVmimpVo4hX5w+rZc9AVC6qc9E=;
	b=lXbad0jOjnVve/7uNyyJeMR7+DqNeK8svRODwds4mptrTf+A0VbUPBJzwmTZ3lTBc1NV
	 TsPzOfy/K1snw1Mr12V0YvxusulSw3MmQspg7DOe9XcsxG5Cpde425JhLQxGvSJ+OwkqA
	 8xtFocEFtUQpkFyP0+sDQpGKsu4nx2RoH6v5FK8TFpz/TyYDMYzS04QCaSh9mHluVEBjG
	 gGy5cX/lgZsMj/ZA/zMMhfuJzDKkvXWaZng/Of6gm3NUpc11cP7BGtGqXbBYKodRoUTkZ
	 y/WtY/nG8fnl5eUy/2zVp0Z1H9Oi2qudi6bVxZd/JWf4wJm3/LMPeGmu3gqloKvsHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fRbC5Jaw;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E38C606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E38C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fRbC5Jaw
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so5460865e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814212; x=1797419012; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TX10bxNM8F+7gLZ27VVmimpVo4hX5w+rZc9AVC6qc9E=;
        b=fRbC5JawNmQE3Nc8S4nLqv5ceOsgU+dbevyNdJqAXWE0AX8E7X5i4W8pmIo5UzQ2wL
         N/rc5GkavhDgUCnGKR6VPgkNgele9MVCjfZGHYU0oPNBtUYp8raBAzRJAWfST4XpX3JV
         dfPr1gJoFRgXqEt70QoIkCHYmQy01BeNAA75QPMXNMN0PeN9pW6BtB3lP03a0IS0AyZH
         KXxvqIUc1oyyBGJ2m+Mc0RyziKuU53zqbkGapc/xMI7ZmfYrkoG7NyE0oWPM+Of9Y9JN
         PLCujOhyP602s5a/ldUcxu4y3eHpU3A7PjCN8QaOMEBfcd370joSX37MTpK/rMaXOtT1
         1XKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814212; x=1797419012;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TX10bxNM8F+7gLZ27VVmimpVo4hX5w+rZc9AVC6qc9E=;
        b=wMHedFwPYcYNCBG3rZtnRjc5hYK0ZOmEoN+wkHZ/8/vhDLfw2FerKxEuRFsyw9E1iF
         WuJbpFFdamMOtjcXlYjy0rNDtqfjtfpiAGmq+aQ1Ivp7I01q0rIX/Ae7dgEGj7aEaopz
         Qa9hEDRA4dUIHLwcSU5kdphUMlqf0QH/Or5maPqXibDBreYPM0kdkw8E35k4rIeWAM57
         JSfXl6W8eM5nn4sq/PUqGFgbSRdC/MUuZ/fv3R3NU1o07S//FTi2K10SZUTFD8Q5rx58
         +I5lqeSEmzqen47cHn2QQ7h2RvYUejR7KZ7eu3vu4uh+yxv5vyABWiXnTn97sd3wRzUk
         Sczg==
X-Forwarded-Encrypted: i=1; AL+hErF6+NKjIUBdJqZJ+yNzQiFC9wk6dLHX6yTjhLxD9TuroIgfm+r8Je/3W9g195SeVqnn8n1volzcTZ3WqjI=@vger.kernel.org
X-Gm-Message-State: APuU4Z95chF7zSpKItvfUWWtL16YwmJQZ8GplFeb3oe4a8W/KSDmaJkB
	5My62rUBvCIf0ziyIJcr5oTRToGfKvLicDfHe9PdjJ/e/53fISLg4Mf2
X-Gm-Gg: AZFdTZdvr7PlrGhHEIMg5Wr9l6A+nWDnQB9tCt1p3UW4IJQMFA/Vra1go6TRZ0o6zCs
	Jmn62SKg0tTyTfaTluFDr92WAJzuKHoxtcJfSBmX11IgOOpM+Zy6iVfD70Up3eueDnH6ec3QxRu
	W/cbJdHjEfa/YnF/cvLhw17BAKksCjalLzcWpxvQJfav2plupBM/xABZROdwi43TeOpgq+nj40D
	g+SLeeGJLWOtm+lIHGkLS8vroG7C5VB3/QYG+07GYBDlhnw8JocQUYf0bOP8hXzpDeWiW1iSCh0
	hUKa+/ljMLidSFE5gSfZkPHWUimXWCDYHZaIKSZOtj3quNsNhK5s8yZrgOIQXW/qj06fA7S5BXK
	HBegQ8E3Y10BYfr5C58v03gXbnPAt0HIeGOyVSJ/F1mZcrT0nEyGYgQAfg7tXOddNkjIl+Eq05R
	fGTij146XWl3XYn3rQh8lbpjY7/RmWYoG7/yasaWVll0bXdBREQbEy2drjNA9Jg6TezRSs3O3ec
	0Lfxx0O+KEgioynW/2n45vJiyu9GftSzsDXgn+o1LGBfqBZ1rvO3SS4PeQk2w4J9yeyESekEJKN
	t0coTMdkRCpz/c2eoYlMh4Y5/OW3ZHpcS1Fl5vtuq2M114Ulw+bNo2FNanuZeLmaL7h/AfLNAEj
	/Ep+m
X-Received: by 2002:a05:600c:4e8b:b0:4bb:a602:6c8b with SMTP id 5b1f17b1804b1-4bc0ed24c6emr50762985e9.14.1796814211622;
        Wed, 09 Dec 2026 03:03:31 -0800 (PST)
Received: from [192.168.1.42] (115.red-2-136-224.staticip.rima-tde.net. [2.136.224.115])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11da44e0sm28183435e9.10.2026.12.09.03.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:03:31 -0800 (PST)
Message-ID: <22362c7f8f4f62cd927765756d1c7ddb70867648.camel@gmail.com>
Subject: Re: [PATCH v3 1/4] drm/amd/pm: move
 smu8_populate_umdpstate_clocks() up
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: hornejd@etsu.edu, Alex Deucher <alexander.deucher@amd.com>, Kenneth Feng
	 <kenneth.feng@amd.com>
Cc: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Lijo Lazar
 <lijo.lazar@amd.com>, 	amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, 	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 12:03:29 +0100
In-Reply-To: <20261205-smu8-overdrive-v3-1-46890aa116e7@etsu.edu>
References: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
	 <20261205-smu8-overdrive-v3-1-46890aa116e7@etsu.edu>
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
> From: Joshua Horne <hornejd@etsu.edu>
>=20
> The overdrive support added next updates the UMD pstate clocks from a
> new helper placed before smu8_set_power_state_tasks(). Move the
> function
> above it, so that no forward declaration is needed.
>=20
> No functional change.

I would prefer to just add a forward declaration in the patch that will
use this function, in order to avoid the extra churn.

>=20
> Signed-off-by: Joshua Horne <hornejd@etsu.edu>
> ---
> =C2=A0.../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c=C2=A0=C2=A0=C2=A0 |=
 24 +++++++++++-
> ----------
> =C2=A01 file changed, 12 insertions(+), 12 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> index 5a3f697a37a2..a19f7a258c67 100644
> --- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> +++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> @@ -846,6 +846,18 @@ static int smu8_update_low_mem_pstate(struct
> pp_hwmgr *hwmgr, const void *input)
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> +static void smu8_populate_umdpstate_clocks(struct pp_hwmgr *hwmgr)
> +{
> +	struct phm_clock_voltage_dependency_table *table =3D
> +				hwmgr-
> >dyn_state.vddc_dependency_on_sclk;
> +
> +	hwmgr->pstate_sclk =3D table->entries[0].clk / 100;
> +	hwmgr->pstate_mclk =3D 0;
> +
> +	hwmgr->pstate_sclk_peak =3D table->entries[table->count -
> 1].clk / 100;
> +	hwmgr->pstate_mclk_peak =3D 0;
> +}
> +
> =C2=A0static int smu8_set_power_state_tasks(struct pp_hwmgr *hwmgr, const
> void *input)
> =C2=A0{
> =C2=A0	int ret =3D 0;
> @@ -986,18 +998,6 @@ static void smu8_reset_acp_boot_level(struct
> pp_hwmgr *hwmgr)
> =C2=A0	data->acp_boot_level =3D 0xff;
> =C2=A0}
> =C2=A0
> -static void smu8_populate_umdpstate_clocks(struct pp_hwmgr *hwmgr)
> -{
> -	struct phm_clock_voltage_dependency_table *table =3D
> -				hwmgr-
> >dyn_state.vddc_dependency_on_sclk;
> -
> -	hwmgr->pstate_sclk =3D table->entries[0].clk / 100;
> -	hwmgr->pstate_mclk =3D 0;
> -
> -	hwmgr->pstate_sclk_peak =3D table->entries[table->count -
> 1].clk / 100;
> -	hwmgr->pstate_mclk_peak =3D 0;
> -}
> -
> =C2=A0static int smu8_enable_dpm_tasks(struct pp_hwmgr *hwmgr)
> =C2=A0{
> =C2=A0	smu8_program_voting_clients(hwmgr);
