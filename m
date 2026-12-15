Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333608;
	b=BzM13xHKy6CrM+L7fafIenKb+Gq/w8Lf20xZay6WFsjaqhmXs1jV7faB7jV0HmVY84Yg
	 GMU38NExLLODlOoL74Q3g/46QdhNojGajUyQCMrJvXbw8MJBGvTK2bYti5DpA3nso2/Bc
	 xIOEoQp4hIF9azgbtZpPQHKFIJs5g8i+cZaWuESPDHIZtp2kohyR9lCxxzLQ4U7Ym2AQG
	 v6hen2DMjg+vkjO+sazWQIiSjC27PtVJGB8ZAU7MYMbzUR6zp69I/RshXg2583wtWzBic
	 rAAH93zYXYZSPo5++X8ihE9eYqgYePAQTKfggE5c4a0CUANkBJQWLIbrFKovWaGJsQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=eRodqOE/kWJd6HcZpTbi/buwsZ8JuW3sYe3z0sjaHjg=;
	b=mJBk8Bg85LJAp7JsmtIyLjo7XUSxMHRCfpw54h2tau7aKCno3ugLn3RsNseR/PClvjhb
	 mjRP5XbZWDzYDbzwYwY40V2cwem0lMoZ34RF1QmntQOq2A4KgaglBkzYWk9rhP7Bddvhc
	 Qr6KS6CP71pVb/kImwp4Bw5pzcYppIdFFHoyfimm3C88pRaArsUUHCKoPISNwXYfF9/4D
	 0hy24BsiR0VDT4nlNiwu8Un+SIDIyX5cQMm2+wBVlHEY9RQgKcRIVIxu0hql8TkavJa9z
	 6xPrFdA897u1y5gVMFFO7fq7agwsB9xJCSO/zsTl/VKVmcSwC9ib9F7yTpYghJFhMtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0t1ciCmI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2368606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2368606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0t1ciCmI
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-475920b9ca2so192804fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:20:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797333606; cv=none;
        d=google.com; s=arc-20260327;
        b=UTJeT0KKTLilOCapH8biecPuYEQR9GwcstHT2InBKr9WYBsplppZkISL+39rQGOq9K
         MRMZ1jCCOXW0S8h37k/ungwHA97K1JWapv0oWxDL+BMwr0XF3kld72RI8ATDcJtIu4YS
         mv8qi0vnzETT7GP6v5V5bv//kWKpFxl/iW4RAOhPK5AftwvXU6s4zwBZT6U1LQk3sDtn
         fzwkoHRE1gF5EOdH41shV5hrJf6Uy9sxzAnQVrPJbX3EQz56SuMUjRFolz9i6UC8GpJI
         NrqNpj3KFzPmcRBbs4sLzFr0TVsKnSj01s7NwlppP05ovA6J8nTwNV2ux4WwmR059W27
         aG/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eRodqOE/kWJd6HcZpTbi/buwsZ8JuW3sYe3z0sjaHjg=;
        fh=V9AeBafJgTW96HdC48wsxGAfd7Fe9P2uAL8tLCjpUN4=;
        b=Uj1oZMSu6ucV8KOBqSUnMuL66RJlt8sLfFlux9eE9wBY8P3tDtVWvYZlP9WnvAYQLM
         VgwfgBnL2BXDOQCp+RAs3OVVJ6GAUpApIdBEfthGInk/MGeC2ETi9p0XNTm747XFcK3j
         1N60hykhTHoCXfE678Mf4nQgVu3e8zQAwl7cEMM9ntWqHwVSsXgQeK3LRCb4ropm+zSF
         14Z86++y2tsTUK2ixjsdTGS5v9Q7LkiSEbaFE/VDIsGrzu1tQR8q6EvHrlp2LqghKDSW
         fPbbMLLN+JLPoHPfEFVXaBmno//tRE30gZx/7oboX/pKHhwFlWfc6sOxVOS2NXwrl+SH
         gnGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333606; x=1797938406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eRodqOE/kWJd6HcZpTbi/buwsZ8JuW3sYe3z0sjaHjg=;
        b=0t1ciCmI0uM3XHhtVN3K1Tv0BqiG8+7S+2kaFTG4t8g6K4TkoJW8Pk4rlnmdc8v1uG
         0z+kygkHL1FEs1ofz1e/vJfefsUGXIlMqHjVCUOYMTHxa1hvp4lOcy6aEnzQX5PRqmix
         HPuGi6R36CvMnOsKOPVkJjVBP5X1MGQ3K/Ot1BqwQ9e1aaNc1NGOfnDwAdZphyqmQRkZ
         0RfLUSvGePnO03c/PB3e6GBfBMaQP79p7YB12kA604tltXm6MmHrKqhkIgE6jg5zYuIp
         Lwl4q52rEC3Qi5t9cM6dHK5EGH+EgDsCk/1UfzChdgkUAT8Zv+Uws7KOtFiWIM9Z+vXr
         oALQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333606; x=1797938406;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eRodqOE/kWJd6HcZpTbi/buwsZ8JuW3sYe3z0sjaHjg=;
        b=0AnDMDrcRPtF/A9PUlgglKhSUsVi7cEjjy320kzvzjHIYb+zJIIow+//qWk8rS6Oxs
         wLrCQEMoXRzi96cv9lCD6Nq2NreLjwFwSrOlPQyQ52xH3Zs8zw+hplJF6ARqUtHYeLPH
         +pfmknxXo1InypaIMvHnM1fcPdEbI8J8aMnMr+8+YIon3X2oHi9lcmjiFRXf/cJMxIv2
         4390R8jmNmQaGn8WM7gOehP4Sw7hlRu0mySa/r3Kpm2Mc3dOzPWe8hUxmVfxM2R2H+85
         ZomEXOqfe5Xz5EMJBBi//TkAsbcuwpLGv8w0yBBgKgSCQcGjPVqmp/df3Ilsrnc0ln2z
         /IYQ==
X-Gm-Message-State: AB4q+uEHgAbpTsqk/njGTpaSXL6Uj6gyaWTqp6yibwMX3U4GIOtVdvkw
	frNNTRLmKtqCD4dhqk2xoYdEGXBTfjq+JvnetetqdymUyKOB79xFdJBa0W0vjyDosDQ1yxUhETm
	OPW6YbzryHMa78yU0YR4+UvClsvbvNb1qPbagfAM=
X-Gm-Gg: AZFdTZfQU1j46toLOF8GeQyI6B3D6B7DZpAEw/skgN8eKDUPZ/MO6rlEyrdvJLB+wEo
	3huVS8gmYdvwwqGhxKznHpyaup3Tg1bK4QeQ82frTAFUul2cRLPW6BYvPOV/ID3TtTSaSP402fJ
	1fW89mihblr/AaNM8C0Xwx/4zHrkRrKDibK+sGVdi+tgIOlSBMEJLlCo3rjWIcv6Booy8b8hFpr
	m+bY/g9ts9B9yZfwZ+Ib2XXC1VkOe/JDbc0GIm259UZzD/Nv28qhgQkH21cZS7NYJpUNMEWXN0A
	sUYiD1VbdU1PXDtb68gs4DJEIWews5FhKYbgDTXNyAVSDeZLIJ+NLXQAuA7ZY34pYTPbke165UL
	Bp2QJelMOxSqQTawEYhJApH92pUL+VLbZ7I3wF+ITOk2GX+eTyAc4E4I4eto=
X-Received: by 2002:a05:6871:5f07:b0:4e1:965d:867d with SMTP id
 586e51a60fabf-50661e314e5mr1525383fac.29.1797333606614; Tue, 15 Dec 2026
 03:20:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261009235040.8059-1-isenasakujp@gmail.com> <CAPOZdS1gWXdaf8Cd0pSJ2J19iTG9rCf=RULarQ=uA54gRcoRsA@mail.gmail.com>
In-Reply-To: <CAPOZdS1gWXdaf8Cd0pSJ2J19iTG9rCf=RULarQ=uA54gRcoRsA@mail.gmail.com>
From: =?UTF-8?B?5b6A6KaL54Cs5pyU?= <isenasakujp@gmail.com>
Date: Tue, 15 Dec 2026 20:19:55 +0900
X-Gm-Features: Aa3M54rBbPWHMeG1u-BBh6wSLcC5jsyZJ1oBMYHqQnwUI74aMZd6Fw1T4SmpykU
Message-ID: <CAPOZdS1s6J=6d6dv+WHyDi+fqF7pRpoT+X1E-y19K+SZpOGVUQ@mail.gmail.com>
Subject: Re: [PATCH] drm: panel: quirks: Fix minimum backlight on MECHREVO GM5HG7A
To: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

I'm following up on the GM5HG7A backlight quirk I submitted in
October. Is there anything I should clarify or test to help with
review? I can retest on the laptop and share the relevant logs if
useful.

Thanks,
takanashi-tetsuya


2026=E5=B9=B412=E6=9C=8815=E6=97=A5(=E7=81=AB) 20:16 =E5=BE=80=E8=A6=8B=E7=
=80=AC=E6=9C=94 <isenasakujp@gmail.com>:
>
> Hi all,
>
> I'm following up on the GM5HG7A backlight quirk I submitted in October. I=
s there anything I should clarify or test to help with review? I can retest=
 on the laptop and share the relevant logs if useful.
>
> Thanks,
> takanashi-tetsuya
>
> 2026=E5=B9=B410=E6=9C=8810=E6=97=A5(=E5=9C=9F) 8:50 takanashi-tetsuya <is=
enasakujp@gmail.com>:
>>
>> The MECHREVO Yilong15Pro Series GM5HG7A with a BOE NE153QDM-NZ1
>> panel has an excessively high minimum screen brightness under Linux.
>> The lowest brightness setting remains visibly brighter than it does
>> under Windows.
>>
>> Add a panel backlight quirk to override the minimum brightness to zero,
>> scoped to the specific DMI product name and BOE EDID identity.
>>
>> Tested on a GM5HG7A running Ubuntu kernel 7.3.0-9-generic. With the
>> quirk applied, the backlight can be dimmed further while the image
>> remains visible. The AMDGPU driver confirms the override with:
>>
>>     Applying panel backlight quirk, min_brightness: 0
>>
>> The quirk and commit description were prepared with ChatGPT assistance.
>> The submitter reviewed the change and tested the module on hardware.
>>
>> Assisted-by: LLM
>> Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
>> ---
>>  drivers/gpu/drm/drm_panel_backlight_quirks.c | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/drm_panel_backlight_quirks.c b/drivers/gpu/=
drm/drm_panel_backlight_quirks.c
>> index e417c75..96d85d7 100644
>> --- a/drivers/gpu/drm/drm_panel_backlight_quirks.c
>> +++ b/drivers/gpu/drm/drm_panel_backlight_quirks.c
>> @@ -29,6 +29,16 @@ static const struct drm_get_panel_backlight_quirk drm=
_panel_min_backlight_quirks
>>                 .ident.panel_id =3D drm_edid_encode_panel_id('B', 'O', '=
E', 0x08df),
>>                 .quirk =3D { .force_pwm =3D true, },
>>         },
>> +       /* MECHREVO Yilong15Pro GM5HG7A with BOE NE153QDM-NZ1 panel */
>> +       {
>> +               .dmi_match.field =3D DMI_SYS_VENDOR,
>> +               .dmi_match.value =3D "MECHREVO",
>> +               .dmi_match_other.field =3D DMI_PRODUCT_NAME,
>> +               .dmi_match_other.value =3D "Yilong15Pro Series GM5HG7A",
>> +               .ident.panel_id =3D drm_edid_encode_panel_id('B', 'O', '=
E', 0x0c8e),
>> +               .ident.name =3D "NE153QDM-NZ1",
>> +               .quirk =3D { .min_brightness =3D 1, },
>> +       },
>>         /* 13 inch matte panel */
>>         {
>>                 .dmi_match.field =3D DMI_BOARD_VENDOR,
>> --
>> 2.55.0
>>
