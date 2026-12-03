Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314614;
	b=z17dB178iwQEhUGRI8EHWQMaQQVWvuKQZqqQtM+UuEmvtHyQGXEVnIzdOQ9xD5QSwXxt
	 jxWgXJo6ECS1rmFbfgcVU9mrWUZFhWCocgaHOaBVMO4BzYp4oEti6kKwr8sMFswsXjVll
	 Fvb2wUhp4yCGl0Bube3/8+Vq5SL/FdYnEBWpMAN0Zj8yq++vacchfzOmT42u+hFnOFwAH
	 7PILNPlgrJvOswhXDX1WfDpGHDN2Au0HIsGlYk95qmxve//cKwQ3b52E2WbzmgTBX5Vcf
	 LkJpuDvQt+ltAP3hwfPSTqinZZBVsdmTxlm6lgzKImI/urs6GnnW/bsbmzAe/rfRK6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HSwAEfQbMMMSnvUzNSx2Hu+SvOQHEcchaYDmnM6yfjw=;
	b=CFopyOHjHBvrbgUGM2A8AtvPcpP8jF77VWSmh1mDst2fJIJmcWxSPC5WDJ2UYw+TS+IH
	 5SPoFmTwzv4jTzEKTaB0iH0joClu2E2wVDeNKKcdWBPvp53ydzCgwrUq5cnp7jV5oZsS1
	 UvSIg7q+UP7NYDx/Lw4jZ4x7jJPyBNmcPEspPGJpO4Axo96DeIsO9XsCjADgcnSc8Nk66
	 NyoVoYuTYfvhOOlt5T8+bp8Q0gTJTEMpFx7j1fZbYZmMhtWf8VxgPoriTM88UNU29hbfd
	 Ie/hEBIGa7PY301n7Gy3aD6gtK+BaQFcgG6kfOzox9YoHuy6BoKIJaUQPCaVQP2LOow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5nEfHwc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1727D606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1727D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5nEfHwc
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b335eeb340so125588457b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:16:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796314613; cv=none;
        d=google.com; s=arc-20260327;
        b=VogJDyMvdFEukvAPXQsCH1eweNf+fLieuN1ooWGzuayTM/gMr4RiQ3jGZclJRMtV9a
         XIZHWGbH8dF3hv8pM6FQbxDNVC8wBArVJyde+7Klrv0aUykb3OizGUEy7tiOTcOdPYQN
         rPhjhex+sTlLehq24BrRieCKgsCVba0Szw7Eyv6+I8BFBzYh+Sp6MKtWiUJT4CdOzdik
         XXRKo4e3YnMnJ8+kWvAZRP1HUTGDl9sBIqgZU1PrztIQleIQi3MWFf5MpvnAFez2w+/E
         MWvfnWOsEnoktTKEy6pe9IKEObefc5K5OiMGzktWzJ3MVZUDpPtPnqgTtKsqSZeUywbi
         MBCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HSwAEfQbMMMSnvUzNSx2Hu+SvOQHEcchaYDmnM6yfjw=;
        fh=2kHKniOb7g8tmUHTEGIHo9swk2NZzFffwrDttxM9fpc=;
        b=Oa4OaRNhRltBwhUlsnwftRQNffHkRUEQ86EeWR91oivqBu/HshxzTDBHSHh5kGWSt8
         FPMWbJWEOrS0jQvTY6HkO9gC5e6e8a6l+iXyVpzRfbHIr0pH0wrvOREkG+FTFaELXi/H
         WJZ0euqDU7uK+VgYaJbMiWyGE0rRYmk+a8ZZ7ZgSSsiBazqGF/4Pe3MiRF6FhRolU5b5
         fsU0ORk5HY/LLrtybqkCOhA2UVWfpp/ufZLPOqMsNrvNp92y9spfOFei6SA9hFnYi0dZ
         hKdXga40pHCNrqH9d5/XEWwXghD2nLSkGzgFJAnFW4xGfGVqfCjUB/MN0PJP0XbE7bOh
         xV0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796314613; x=1796919413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HSwAEfQbMMMSnvUzNSx2Hu+SvOQHEcchaYDmnM6yfjw=;
        b=I5nEfHwcmuKZOEsFEfxfwwyjq2kU0wO8BLfeMARfB+n51DQRIKlZ/BSXPal6JA6Swa
         8o9F8RgHv7LMhYVIcmvGbxUOxhlNMkgb0LvhmT1nhz+5Y+fRzESgJHNEBW+KJTTbamEa
         TC5uHrAMVlJUGhgdefTZYLDU248rpT1rMKeeUSiDx+izxF2mJfo3PzPXkXCqBAo9GsjT
         71eb8hrJxcKA/UrKPwKIsb4zwi11xHdfL/3bhhGgPjIxDSiKZ9BgPxra0snHulgTrLQM
         kIxRh/O21m8ga6+SA+U5R7RgHKXEvGW2GonRvaCKuuNwMYUEMqEeFy9jl1/quKfkaU/P
         N04Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314613; x=1796919413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HSwAEfQbMMMSnvUzNSx2Hu+SvOQHEcchaYDmnM6yfjw=;
        b=rFH6H5F3qcpXhI2mypQh8ljKaut/Mmsd805u8tW2AO6wgDjyH+WgWbzzTMWyPCUhk5
         gXgtFOycnEwQeUi0Q89AESiKyo/t5aAAyEehil8+0y+myexBhodqsDDuwBlicDAOBLen
         NTkwDdUXoP+kcOeffGjngKBNLgfrFzBIz0Q5+VFj/MIuID2UJFyqVaaFI0oAhTLNlxq5
         hyyHyM58xO2JSloFMJdJlSAd2uYM8VjZYU69kLv0hwKM7lRdvEEivypFgfWX3S1VYCov
         3lCFPR3EcoRISkbkkyu4mUYZLjOhqA+jwth0LN2s15dFN40WilfL5ifN3ftfCSRxBgId
         NMow==
X-Forwarded-Encrypted: i=1; AL+hErHHM2vgLRZjbYWAFsxQyUZX/iTtcyoYjZ3puLCrCPttBb6jaE5l6SliYI0nN9nVgAgFCVf3DzNJ58QFmu0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cR79ysNVc01YRgBqC20jXejih+LxJ3SyeoB+OdaA7BB/Rggso
	0CGcj30I4nVCkkEJj81Ob8422cZNMHkX+xSt6LUmkxm/K/fBG5xdd5ATo+rZ+pjB0vxzFyUOObn
	sR4YABzaVH4slIlsjE1uyRJepQLoXX8E=
X-Gm-Gg: AZFdTZfXUBzKdgpZvgfeuTa8mhBb6uEsNCs6ZzVyX/u2OHxjmM6fbgtauFVTA2v0BZk
	CUTY4G6D3NR3b8m99drdA4L+gOjwCDLneeddJ03oHAO6bC7oQAJCV706WpjgMBoTRK2AWiKFCtL
	HADaW+S3jJlT2i+hM3e16j1Pzg4zUaGKG+yx4KK4k9bcauJx2tfs98rafpN7RTMDD7y273hlgJF
	bEGLE4yK4v7A9Jsm5NxIBKNAH0Lj2vt7Vefz0iVZGao6SFORG5cYtc6Ab1IXQlXPlelIZw0oQf6
	CJcnIHAhEwONesjOYqbnv5yyDAHNU3BiFy2KrzdSWYLOUe60mYerhz6QHlX9emVWYuc2tgxEUx0
	2Cw3Ufb/5g0UUnD8UhVNvJj6+6jL0+su3eK6+cdlBrU4fSfS74Pt8qs4aNMmRCtZxKn/E2c2s0s
	gEUnf15bFZnVl/+aAG9JdozzXQNF35F9T9g0aZQEzSLQ+rfLHqzppA77+uD18=
X-Received: by 2002:a05:690c:c4e8:b0:8b4:ef8d:88a9 with SMTP id
 00721157ae682-8b52031b991mr177667297b3.12.1796314612969; Thu, 03 Dec 2026
 08:16:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203105952.3324247-1-sashal@kernel.org>
In-Reply-To: <20261203105952.3324247-1-sashal@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 11:16:40 -0500
X-Gm-Features: Aa3M54op9jSIUTehDBT61s4BprHB6jYWZhWyLX99YSNtCn6P28VQx2hzfDnYQU8
Message-ID: <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
To: Sasha Levin <sashal@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>, Ajay KV <ajay.k.v@intel.com>, Kiran K <kiran.k@intel.com>, 
	Rosen Penev <rosenp@gmail.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-bluetooth@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sasha,

On Thu, Dec 3, 2026 at 5:59=E2=80=AFAM Sasha Levin <sashal@kernel.org> wrot=
e:
>
> With clang 23 and CONFIG_WARN_CONTEXT_ANALYSIS, which drivers/bluetooth
> is opted into, btintel_pcie_yoyo_send_hcmds() triggers two warnings, and
> with CONFIG_WERROR the build fails:
>
>   btintel_pcie.c:981:2: error: mutex 'data->hdev->req_lock' is not
>     held on every path through here [-Werror,-Wthread-safety-analysis]
>   btintel_pcie.c:1049:3: error: releasing mutex 'data->hdev->req_lock'
>     that was not held [-Werror,-Wthread-safety-analysis]

Can you give some more context so I can try enabling it in our CI to
avoid committing new code with this problem. (No need to respin just
want a lead to enable this sort of errors in our CI).

> The function takes hdev->req_lock only when its caller does not hold it,
> and releases it at the end under the same condition. The analysis cannot
> match a conditional lock with a later conditional unlock in the same
> function.
>
> Move the part that runs under req_lock into
> btintel_pcie_yoyo_send_hcmds_locked(). Callers that hold the lock go
> straight to it, and the path that takes the lock releases it
> unconditionally. No functional change.
>
> Fixes: 738af1958d2e ("Bluetooth: btintel_pcie: Dispatch yoyo triggers at =
timepoints")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> Based on bluetooth-next (738af1958d2e).
>
> The two mac_access_lock errors of the same kind, in
> btintel_pcie_apply_yoyo_config_sets(), are still there after this
> patch. Rosen Penev's patch fixes those:
>
>   https://lore.kernel.org/all/20261126000439.318058-1-rosenp@gmail.com/
>
> It needs "git am -3" on today's bluetooth-next, and can go in before or
> after this one. With both applied drivers/bluetooth builds on x86_64
> allmodconfig with clang 23.1.6.
>
>  drivers/bluetooth/btintel_pcie.c | 111 +++++++++++++++++--------------
>  1 file changed, 60 insertions(+), 51 deletions(-)
>
> diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel=
_pcie.c
> index ab24c3c75f1b0..a5bef0b24773f 100644
> --- a/drivers/bluetooth/btintel_pcie.c
> +++ b/drivers/bluetooth/btintel_pcie.c
> @@ -923,65 +923,20 @@ static void btintel_pcie_release_mac_access(struct =
btintel_pcie_data *data)
>         }
>  }
>
> -/* btintel_pcie_yoyo_send_hcmds - Send all HCI commands configured for a=
 timepoint */
> -static void btintel_pcie_yoyo_send_hcmds(struct btintel_pcie_data *data,
> -                                        enum btintel_pcie_dbg_timepoint =
tp,
> -                                        bool req_locked)
> +/* Send the HCI commands configured for @tp. The caller holds hdev->req_=
lock. */
> +static void btintel_pcie_yoyo_send_hcmds_locked(struct btintel_pcie_data=
 *data,
> +                                               enum btintel_pcie_dbg_tim=
epoint tp)
>  {
>         struct btintel_pcie_yoyo_hcmd *hcmd;
> -       struct hci_dev *hdev;
>         struct sk_buff *skb;
>         u8 plen;
>         u16 opcode;
>
> -       if (!data)
> -               return;
> -
> -       hdev =3D data->hdev;
> -       if (!hdev)
> -               return;
> -
> -       /* __hci_cmd_sync() requires req_lock, taken before yoyo.lock to =
match
> -        * the order setup established. Suspend and resume do not hold it=
, so
> -        * take it only when the timepoint has commands to send.
> -        */
> -       if (!req_locked) {
> -               bool found =3D false;
> -
> -               mutex_lock(&data->yoyo.lock);
> -               if (data->yoyo.enabled) {
> -                       list_for_each_entry(hcmd, &data->yoyo.hcmd_list, =
list) {
> -                               if (hcmd->time_point =3D=3D tp) {
> -                                       found =3D true;
> -                                       break;
> -                               }
> -                       }
> -               }
> -               mutex_unlock(&data->yoyo.lock);
> -
> -               if (!found)
> -                       return;
> -
> -               hci_req_sync_lock(hdev);
> -
> -               /* A closed device rejects the commands and a user channe=
l
> -                * consumes their completion, so __hci_cmd_sync() would o=
nly
> -                * fail or time out into a controller reset.
> -                */
> -               if (!test_bit(HCI_UP, &hdev->flags) ||
> -                   hci_dev_test_flag(hdev, HCI_USER_CHANNEL)) {
> -                       bt_dev_dbg(hdev, "YoYo: hdev down or user channel=
, tp %u commands skipped",
> -                                  tp);
> -                       hci_req_sync_unlock(hdev);
> -                       return;
> -               }
> -       }
> -
>         /* Held across __hci_cmd_sync() so cleanup cannot free entries in=
 use */
>         mutex_lock(&data->yoyo.lock);
>         if (!data->yoyo.enabled) {
>                 mutex_unlock(&data->yoyo.lock);
> -               goto unlock;
> +               return;
>         }
>
>         list_for_each_entry(hcmd, &data->yoyo.hcmd_list, list) {
> @@ -1044,9 +999,63 @@ static void btintel_pcie_yoyo_send_hcmds(struct bti=
ntel_pcie_data *data,
>         }
>
>         mutex_unlock(&data->yoyo.lock);
> -unlock:
> -       if (!req_locked)
> +}
> +
> +/* btintel_pcie_yoyo_send_hcmds - Send all HCI commands configured for a=
 timepoint */
> +static void btintel_pcie_yoyo_send_hcmds(struct btintel_pcie_data *data,
> +                                        enum btintel_pcie_dbg_timepoint =
tp,
> +                                        bool req_locked)
> +{
> +       struct btintel_pcie_yoyo_hcmd *hcmd;
> +       struct hci_dev *hdev;
> +       bool found =3D false;
> +
> +       if (!data)
> +               return;
> +
> +       hdev =3D data->hdev;
> +       if (!hdev)
> +               return;
> +
> +       if (req_locked) {
> +               btintel_pcie_yoyo_send_hcmds_locked(data, tp);
> +               return;
> +       }
> +
> +       /* __hci_cmd_sync() requires req_lock, taken before yoyo.lock to =
match
> +        * the order setup established. Suspend and resume do not hold it=
, so
> +        * take it only when the timepoint has commands to send.
> +        */
> +       mutex_lock(&data->yoyo.lock);
> +       if (data->yoyo.enabled) {
> +               list_for_each_entry(hcmd, &data->yoyo.hcmd_list, list) {
> +                       if (hcmd->time_point =3D=3D tp) {
> +                               found =3D true;
> +                               break;
> +                       }
> +               }
> +       }
> +       mutex_unlock(&data->yoyo.lock);
> +
> +       if (!found)
> +               return;
> +
> +       hci_req_sync_lock(hdev);
> +
> +       /* A closed device rejects the commands and a user channel
> +        * consumes their completion, so __hci_cmd_sync() would only
> +        * fail or time out into a controller reset.
> +        */
> +       if (!test_bit(HCI_UP, &hdev->flags) ||
> +           hci_dev_test_flag(hdev, HCI_USER_CHANNEL)) {
> +               bt_dev_dbg(hdev, "YoYo: hdev down or user channel, tp %u =
commands skipped",
> +                          tp);
>                 hci_req_sync_unlock(hdev);
> +               return;
> +       }
> +
> +       btintel_pcie_yoyo_send_hcmds_locked(data, tp);
> +       hci_req_sync_unlock(hdev);
>  }
>
>  static void
>
> base-commit: 738af1958d2e7205008ca818352199ae8e454509
> --
> 2.53.0
>


--=20
Luiz Augusto von Dentz
