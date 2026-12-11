Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998506;
	b=JY76n8+++VWf/i8mAOpUESzRj0injFNC7c0J4p1ji+tDZUt+J/VeK8vY66K8tAvZ1EvW
	 lOCZhpBXwBkRpIFGN2ypk9hhl8vT411gjPK7NRdfe+L4GUQq7rOCy3uAgmKis76YuQofj
	 XwfFwlfpxAqdpYufPzZSkKIZ9gcy7nb29Xrh0ozqNEQ6yGevrvw4Yh2i25EgtMHBcgjv2
	 HZZOPuQhONZrIqY8Mc4C8fPJIC2ZECCToJ7lnI+fnaIK3GXLdY+xdJS2c1avg2DnAWobc
	 BW0IRUhSrLu1ljwCsY5ihvDGr3iNxeRWtSLMUUGKv/COnTsmwF9Hul90TC/pUVjfRnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
	b=n6D1kCfTFaubjNhxNaz8MwsdI+ENT5rJFof7uwridVkYUrbsWyTYCCNRenp5GY6mZQwy
	 ZwNXuPMsp1xcC+bVJWPeDgiir8fqYZNkQLEzAMFA3miGi4lrzyO7PBkFg7rPE+zk/UKvU
	 yZMk7Y3ykS3sE+jeZRtAahgPdCPsnqkQlor1Ujk93lu2eGYUQIu0A0pQ1mCwniygqiA+2
	 0CUQKMltwVYW0Acv2QbeePcLucGK3xN5AJM+yPW/6i7sKPfAelYe6ZKRMXLZGaKyYK5pp
	 FpZPWay9h/0pEI6Z6sgrfNNlu9YWJQgpYJztTdsA7qfTtB/Xi5MAsCEDXhJGD9mp3rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ITexbnCX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5074606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5074606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ITexbnCX
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so500247a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:15:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998505; cv=none;
        d=google.com; s=arc-20260327;
        b=F6WUx+TYUEJCzLQ1S3bBU0hLlwOOYlmpal7/73mus/hucFo9s7CEuEq1I0N23OE1zZ
         Lt0lGQbKIt5iVzP2LugQwykJATpCoBXBwnBfwpP3yR/aQveD0MbVjTTKx+T80AHTcLsW
         8d7iMz4X4G/IemOemfqGQSPqFTZm4Zfom1Dsj1n1dwvczMoBOyqVk/xW9d244d3vjYA+
         Vk80Wkga6CSs8iBJuhUkfty+FSfa7kZI6j1r9FIeh1P2QEAH4ubTZUDE8HUf85VcggZp
         ZX4XX/Ev1kpBBa69onzKB0xyRkDBe3ySzZVNoew5O7kcOtjo4xSUdUTfDaxR2gHKocsI
         h7Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
        fh=ZE5LFRrs2fgk13LmSLOLpEJLIcD4auDh6AYapbHZahI=;
        b=alithzkJ+5SeLbZ/1cVZDv7QBSVoRc3y+q7RwMGwVJQNoKAP1BznkmlvdloMRaMKY2
         STSF0nDaqV57h0kfUFbvUJHcr1i1qte4XYH2tMK/HxUIm8fv9YtUp8gl7zHyYDC/tzUR
         3hDOcpu/MPv7DqLV3XuoToN+rAnHaqW9SJNAfM09f3fxW2a5tHLpT8+90je78fCU9g7Z
         DE5fKyLcasQs8GG15Ic+9EyA0VuFWJDiUydrMpoh+V5pu4BOXGBTIS/9kxBm5QhJ3bfQ
         MkkJ9nqPMRgie/bVg1UBpo/Hz9Dbvj8Zdj9Z+eNnkQKfIzXQWptsd/fHFFD8yY8sVzO/
         Imlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796998505; x=1797603305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
        b=ITexbnCXJ4QG9j5tlEiFPuMIPOHxd/IFOUpDU/lSoWs7Q+7mt62VjOLNHylRQ2ifbj
         8tWkqtaYkrs7lg7NkOuNa07B9R//yiHD00WR60kidcV9jTFYewWVTyracmOT1KWNIhjP
         K01KAnBI8CyLoN1HK4A0iecgtYscV+0oGFl8U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998505; x=1797603305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
        b=ExF2tAyVl47IMThn/MpFtAdpbuC0pfgs4K8nKTJrQJBLFFCtXFPIUYN4eCEapJaILX
         mbPqvLdrYDe9mfbLmPxjUxISkIQVbr4IfS3EEFDYBJt4MIfxCf3H090ilcIcneJCQ9s6
         R2llf12J9JNPlEFvzYIkNql1rh2ObWtH2bRLWxPpfAVdah62oPg4Qq2yqiCvFfWIz/0+
         ALCnrQwyiLvIHb2PmB0rULN2fHMPEgKvv3SAY0Oh1Q+01OpQ/p79Yij+BSU329vsBV0V
         ckOnjBADNwd7zJ59nHbMAn3q95IqsKK3pG3HPYNYacdcgFv9VxuVge/ak4Mf3hoC7M6G
         OYiQ==
X-Forwarded-Encrypted: i=1; AL+hErEgbwIvhIjsvD4hT7aKhFohNqCFEb9sxzbxfSHLy8mpgnE8oAXWnbKMMCBAhcfFxsn4yMlDLm0Q8q21vqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAn2LZIaJKXKLDHNbZxCYKY7VhsoNLlY88lEJ6s3BNMueXoFOM
	aD5/H9nQ5EfrXoCEa81+TC1I5bUl3kKnSfSsTgl6BBpSPy1E8ElsnQZRhFbwTz+Nij03fSBl9Nu
	SBWNuz20aCVpew7G7aQLsN/55Tzejhfo25uKwj41d
X-Gm-Gg: AZFdTZepwP8uwkyKSehp8OiyzqrH231M/e35/Hr67JRHYfvWZzTqrl7mUgxOUI2GGPM
	b/4SRPkqIIPJoCd9UvPfrR5HD/JkWhpA/l7C+REKFLSiljT7WLqwuD37wLoJARs1kV0tdh/6nbP
	VfaxzzcD74dFdag+Flw7aujnLEpaM1cTLqsjifGCNa46vJZiwTV4S8vavUuIZGESudvmWP0vdSC
	7gX8i1Xq9eQJDLLRIP1ew8COqUdEuk658Oqatm3v/MpCBRJBxc4qPW6ssj7oq1S+HfdYd1wBRKH
	k1fbDyF7QyvK1UCUAimesKB8V/wXowlkULAMvo8qyygitXtCr4i0/YS86o111PQUPIbno3K0uwT
	xIXymTLYlzYuce3Y9JHW2hwwdaSkbU3BmqccE+6Zmv5xJDrO8e+7Yw8BJyLi4mBIW0I+VzLqDo7
	zWWiYyJbi6lLPl
X-Received: by 2002:a17:90b:4a03:b0:3b5:c654:bd84 with SMTP id
 98e67ed59e1d1-3b8ba803374mr2744891a91.60.1796998504843; Fri, 11 Dec 2026
 06:15:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209050231.387-1-luob87709@gmail.com>
In-Reply-To: <20261209050231.387-1-luob87709@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Fri, 11 Dec 2026 15:14:53 +0100
X-Gm-Features: Aa3M54pOwBU6xFTNv9NU3RBaYxGqtHvkIrkBVpRxGb5gIKOkgkmXyLtr4aFRKwU
Message-ID: <CAMMMRMdam6yDOi4HOgYZwHg-zD2+De1xPnWtXTpxA2Wq-hpJgw@mail.gmail.com>
Subject: Re: [PATCH v2] platform/chrome: cros_typec_altmode: drop lock before typec_altmode_vdm()
To: luob87709@gmail.com
Cc: Benson Leung <bleung@chromium.org>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Jameson Thies <jthies@google.com>, 
	Tzung-Bi Shih <tzungbi@kernel.org>, chrome-platform@lists.linux.dev, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:02=E2=80=AFAM Bin Luo via B4 Relay
<devnull+luob87709.gmail.com@kernel.org> wrote:
>
> From: Bin Luo <luob87709@gmail.com>
>
> cros_typec_altmode_work() holds &data->lock across typec_altmode_vdm(),
> which invokes the partner altmode driver's .vdm() callback (e.g.
> dp_altmode_vdm()) and acquires &dp->lock. Meanwhile, dp_altmode_work()
> holds &dp->lock when sending a VDM via dp_altmode_configure_vdm() ->
> typec_altmode_vdm() -> cros_typec_altmode_vdm(), which acquires
> &adata->lock.
>
> This creates an ABBA lock inversion between &adata->lock and &dp->lock,
> caught by lockdep in QEMU KVM KUnit testing with typec_displayport bound:
>
>   WARNING: possible circular locking dependency detected
>   kworker/3:2/60 is trying to acquire lock:
>   ffff88800a577cf8 (&adata->lock){+.+.}-{4:4}, at: cros_typec_altmode_vdm=
+0x2cb/0x650
>   but task is already holding lock:
>   ffff88800a5774b8 (&dp->lock){+.+.}-{4:4}, at: dp_altmode_work+0x96/0x7e=
0
>   -> #1 (&dp->lock):
>          dp_altmode_vdm+0x64/0x5b0
>          cros_typec_altmode_work+0xd4/0x270
>   -> #0 (&adata->lock):
>          cros_typec_altmode_vdm+0x2cb/0x650
>          dp_altmode_configure_vdm+0x144/0x1f0
>          dp_altmode_work+0x60e/0x7e0
>
> Snapshot header, vdo_size, and up to VDO_MAX_OBJECTS VDO words (when
> vdo_data is non-NULL and vdo_size > 1) into a local stack array under
> &data->lock, clear the fields, and unlock &data->lock before calling
> typec_altmode_vdm().
>
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Tested-by: Andrei Kuchynski <akuchynski@chromium.org>
Reviewed-by: Andrei Kuchynski <akuchynski@chromium.org>

> ---
> Changes in v2:
> - Drop patches 2/3 and 3/3 as partner altmode work teardown is already
>   addressed by an existing in-review patch.
> - Copy VDO payload into a local u32 vdo_data[VDO_MAX_OBJECTS] array
>   (clamped to ARRAY_SIZE(vdo_data)) instead of a single u32, as suggested
>   by Andrei Kuchynski.
> - Drop the unrelated Fixes tag for commit 3b00be26b16a and keep only
>   the Fixes tag for commit dbb3fc0ffa95.
>
>  drivers/platform/chrome/cros_typec_altmode.c | 27 +++++++++++++++-----
>  1 file changed, 21 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platf=
orm/chrome/cros_typec_altmode.c
> index 0d06fb2a7d0b..f94340b643f8 100644
> --- a/drivers/platform/chrome/cros_typec_altmode.c
> +++ b/drivers/platform/chrome/cros_typec_altmode.c
> @@ -41,18 +41,33 @@ static void cros_typec_altmode_work(struct work_struc=
t *work)
>  {
>         struct cros_typec_altmode_data *data =3D
>                 container_of(work, struct cros_typec_altmode_data, work);
> +       u32 header;
> +       u32 vdo_data[VDO_MAX_OBJECTS] =3D { 0 };
> +       u8 vdo_size;
> +       bool has_vdo;
>
>         mutex_lock(&data->lock);
> -
> -       if (typec_altmode_vdm(data->alt, data->header, data->vdo_data,
> -                             data->vdo_size))
> -               dev_err(&data->alt->dev, "VDM 0x%x failed\n", data->heade=
r);
> -
> +       header =3D data->header;
> +       vdo_size =3D data->vdo_size;
> +       has_vdo =3D data->vdo_data && vdo_size > 1;
> +       if (has_vdo) {
> +               size_t nr_vdos =3D min_t(size_t, vdo_size - 1,
> +                                      ARRAY_SIZE(vdo_data));
> +
> +               memcpy(vdo_data, data->vdo_data, nr_vdos * sizeof(u32));
> +               vdo_size =3D nr_vdos + 1;
> +       }
>         data->header =3D 0;
>         data->vdo_data =3D NULL;
>         data->vdo_size =3D 0;
> -
>         mutex_unlock(&data->lock);
> +
> +       if (!header)
> +               return;
> +
> +       if (typec_altmode_vdm(data->alt, header, has_vdo ? vdo_data : NUL=
L,
> +                             vdo_size))
> +               dev_err(&data->alt->dev, "VDM 0x%x failed\n", header);
>  }
>
>  static int cros_typec_altmode_enter(struct typec_altmode *alt, u32 *vdo)
> --
> 2.43.0
>
>
>
