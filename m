Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736218;
	b=ziJbn/R5X9gfhBDPyTTus06gr5CJ0wh3R1AWPXxf2dbdcboVtx6/SAqmhxrJy/4iBZt9
	 zvRNsDmpWRtpDOsGXQtHB7So04/kd8NDhV5JLiNTfo4OWKkoDDQMUTCOyPeGlDdcIM4+V
	 dCZ08iYXWiytidPceu4Qd+zuOV04UNemtnc/xfWmXbaSd963OIzg4DhAtj8y1pYz859Cn
	 ltsxbFR+SDWq9R3I85qsdma2lIAb0O57uZzlmoxjXkOb1jiLG48pw8wEQHX12N0gPkgs6
	 CEROQGdLiohXja9cwrjO1AYbNHK1MV12JFZ96daCpPQWD1GyDg8PP1fX4Uv2XmXCpYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x8Enc09C0qIfjZguJtQZZa6leeZlzfyU0VlTw8b9g48=;
	b=z7ZtsGHOVNVe20g17TMMsZm7yWHiKrn35d8TUGIVBBIsN97clD3a2jxz/VW5f2sOb6Pi
	 1Rta2Xbudeqa1foh4bmEYfXstTKMtGSpBKiH8wr+usWoy39U5b6u9zfLptg8oW2BmMdnY
	 jYV2pXnaVBur53WNbcq23RXRDjbvngPNLqsz2w2Hy3FHENu6wX8ZE79/Fp1CZR8301xSg
	 eCOqwgsD1OulhCMoWy4CgcwAItFmQw+QE0N7CKvRzHFSNfP9hVE32W+KcG0k06kpUNoCv
	 R0+yR6yErV9t1TQBUPDdxOWwz4l/e4EnPvL6CE2l8omYTPlE9r3ial8eIs96mg4j1/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=X+MK6zAy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE1F606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE1F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=X+MK6zAy
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b439e37813so3068613a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:23:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736218; cv=none;
        d=google.com; s=arc-20260327;
        b=OVj+IGn2QWuFx8zWy1aKkGBVjRJybzcgkzsrwpwgeaq1l4KvhaZeFNXlivJwqNqoRL
         UrletciDc1YUjIvG7qdmI3lfmDjL/eNXdCn55OO7NQCuLjXc8ZnmKC/lD0XsxNp6+iIU
         1avm00XGcNxShnYYo5biVV5XzT2SP1O57uXHbGR8S5yVBRjY/lIlgQWZG2qD62AJjZ/7
         jYOjlDSW4/ZhuNrmXsUYPrxfaxx+06ijbgjRUbP94b3XCWStqE0US1Ie64GM6oyNuC+i
         ISCYrYovlSvxq/VNaWpdt5/OifMR0xj1OHnGJSdych/mk3qD9SsK9/UQGTgk1DxZRoG4
         nxzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x8Enc09C0qIfjZguJtQZZa6leeZlzfyU0VlTw8b9g48=;
        fh=ZYb6c9vbM5dsAb/9Ther+kva7bQlwxSH6mzfjjdBeys=;
        b=cVCyMjuAQ6sZLaPL06itB+6aevBP8UUW08PWy5mDoPLR29plm/VRUJt4gGCpMx6J/u
         oKO3c6vUqO8JHBh+Cw8i2fAqv08Fz2HP6akLgPb6HDh2H6OZ4bUp2lSZw9VC/FWAfjp3
         gd6icti6JO+l4ZTA1D3DXev8FrhB3aecsxtnkj5mM95BBExS2dcpmw95xmdefFsjNhke
         nRwxW37ngIQ3guW6dUHj73WaT6BG/xm85ZnmDBCCgKAVc51Urm+jeRDK5k7vYL1Wp5VV
         /geTigNJHY3VRanCjO5EdDHGXdplQWMvz5itjwl5IpURXo27HcM4viIltPw8TKEpENW2
         8eyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796736218; x=1797341018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x8Enc09C0qIfjZguJtQZZa6leeZlzfyU0VlTw8b9g48=;
        b=X+MK6zAylEfZ8kl7qTVHh4x3MhnXDdpPBB0Y9gQI/qMA+YuF2X9RTG0RQUtk6DcsfT
         M9wHeWPW2QvqlndlVOiqzJmDo7ePxVKxuGs/jvcK1khO9yeIlT4/8G4wj1vKBoyLnyv8
         paCf+5bRSVFTtAR0TM0t5bezSgHfOmR5iX978=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736218; x=1797341018;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8Enc09C0qIfjZguJtQZZa6leeZlzfyU0VlTw8b9g48=;
        b=CnyPneUON+qb9bnwDNuPXjTdIuqSgFiKKUSEbcPFLH0FPKnj2PsZx/PiuWOe+toqe8
         /za4tR0FLoHKQi+bzS9e6aslr2TNxLomEGt98EoZSjLMQaJRrrp73hpqMne4eJWlvgWA
         7zGC6o5wm/RWzowXJ0tm1zUeI7X0CT7VHqQHVpY+wlzVTtJVQ7iu2ODGGq3Yd3XYRKSc
         ibQmah8/qKTbArs4aEnkA1vGY5b9RXs4segjpbZFykEfelTnYYX2pZiCLtU4iL0Q/8rb
         t4NKbnQ/9GYtAyad5qFtufqH0YdYEp5prDJXAbA9x0pZEQaeRgZSlsOxO33RYotMIPMV
         vFFA==
X-Forwarded-Encrypted: i=1; AL+hErHu1zoPu8S22qo151Ied3CCRq11+YGx1PcoXK6QZ2ZINq49Oeex+1Zg6OiTrMuTdSzG84DH40nlb7x4+5s=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6eexH9qXgFh0Zq3ksqctx8PDyRIGlfXq9GftLPimFbibpJqlN
	R+JvdD0WfVcqu7JJ7gTz+JMAwxKjrksz0aWeGi9SLIyCr93RSRfMFON/4YqMYVDYSCQ5mud0pqL
	ETwKtkgP8KiZ6Z4LQvvPNOvAIsNCfJCsteuVrJPv4
X-Gm-Gg: AZFdTZfTsqxK+XZGMZosFDu/kDfydU+Ab22H+tnhKE3Gjn/sNENxD+lI/VL+J/5Z+jU
	F9eOOfws2Ri8AkLuPgKN8v6v2DFeMO4COiiJU9/+bHnGqsbyYgiSG8O8xIsaI7T1U0sGr6bE/KK
	5mAILRXbFSLY3HupsQrLsf8whqs1gr/2EAiwowNGA0fq0r40sg0GMuAW4BWocDGaOtvGcUj6cUJ
	+zOuhs9EQXrCrkOKd6Jhw8EHn71oAgokZLzKuaT9UOUwvLxhIgbpDDvej40zzQYMs095fbxR1XL
	Wj6brVc1yCEzjF2OXscZYh7PqHWaWyV6MHp+P8XhzoeBRKrmEZdIjQqDSVQr4+P8OjT16sk5/q+
	dYUGUphdNjpEC3sHYayAN0FD/VytrxVJIpGBEJ+qp4b3EEKbJ4928zL9yf++Opp1gdkU=
X-Received: by 2002:a17:90b:240e:b0:3b7:e613:3408 with SMTP id
 98e67ed59e1d1-3b7e6133e0bmr4976795a91.4.1796736217793; Tue, 08 Dec 2026
 05:23:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207105439.380-1-luob87709@gmail.com> <20261207105439.380-3-luob87709@gmail.com>
In-Reply-To: <20261207105439.380-3-luob87709@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Tue, 8 Dec 2026 14:23:25 +0100
X-Gm-Features: Aa3M54qfJs6ZqDaRyN22h3NohLBm6e65zm4S9QckIVVUq49dNTyGQX8_BhQ4y7o
Message-ID: <CAMMMRMcruyJ2WG7J3CxkoJHb4_aaAtoPR9-r3Or3O4ZVwh-f6A@mail.gmail.com>
Subject: Re: [PATCH 2/3] platform/chrome: cros_typec_altmode: disable work on
 altmode release
To: luob87709@gmail.com
Cc: bleung@chromium.org, tzungbi@kernel.org, abhishekpandit@chromium.org, 
	jthies@google.com, groeck@chromium.org, chrome-platform@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:54=E2=80=AFAM Bin Luo via B4 Relay
<devnull+luob87709.gmail.com@kernel.org> wrote:
>
> From: Bin Luo <luob87709@gmail.com>
>
> cros_typec_register_displayport() and cros_typec_register_thunderbolt()
> allocate driver data with devm_kzalloc_obj() on &alt->dev and initialize
> adata->work with cros_typec_altmode_work(). That work item is scheduled
> from five functions (six schedule_work() call sites):
> cros_typec_altmode_enter(), cros_typec_altmode_exit(),
> cros_typec_displayport_vdm(), cros_typec_thunderbolt_vdm(), and
> cros_typec_displayport_status_update().
>
> However, adata->work is never cancelled or disabled before altmode
> teardown. When typec_unregister_altmode() unregisters the device,
> devres_release_all() (during device_del()/device_release()) frees the
> devm-managed adata and device_release() then frees alt while
> cros_typec_altmode_work() may still be queued or running, causing a
> use-after-free of both adata and alt.
>
> Reproduced on unpatched v7.4-rc4 in QEMU KVM via a KUnit lifecycle test
> that schedules adata->work via VDM/status update and immediately calls
> typec_unregister_altmode():
>
>   ODEBUG: free active (active state 0) object: 000000009f944d51
>           object type: work_struct hint: cros_typec_altmode_work+0x0/0x27=
0
>   Call Trace:
>    debug_check_no_obj_freed+0x4b7/0x600
>    kfree+0x2e0/0x530
>    release_nodes+0xbe/0x120
>    devres_release_all+0x105/0x170
>    device_del+0x574/0xcf0
>    device_unregister+0x12/0x30
>
> And with no_debug_objects:
>
>   BUG: KASAN: slab-use-after-free in dev_vprintk_emit+0x336/0x350
>   Read of size 8 at addr ffff888008498008 by task kworker/0:1/12
>   Workqueue: events cros_typec_altmode_work
>   Call Trace:
>    dev_vprintk_emit+0x336/0x350
>    _dev_err+0xda/0x110
>    cros_typec_altmode_work+0x1b3/0x270
>   Allocated by task 62:
>    typec_register_altmode+0x124/0xbf0
>    cros_typec_register_displayport+0x43/0x360
>   Freed by task 62:
>    kfree+0x308/0x530
>    device_release+0xcd/0x240
>
> Register a devm action right after INIT_WORK() to call
> disable_work_sync(&adata->work). Because devres actions execute in LIFO
> order during device_del()/device_release() in process context, the work
> item is synchronized and permanently disabled while both adata and alt
> are still valid. If devm_add_action_or_reset() fails before
> mutex_init(), disable_work_sync() is safe because adata->work has not
> been scheduled and disable_work_sync() does not touch adata->lock.
>
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Fixes: 3b00be26b16a ("platform/chrome: cros_ec_typec: Thunderbolt support=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
>  drivers/platform/chrome/cros_typec_altmode.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
>
> diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platf=
orm/chrome/cros_typec_altmode.c
> index a93f80f..4cbfc44 100644
> --- a/drivers/platform/chrome/cros_typec_altmode.c
> +++ b/drivers/platform/chrome/cros_typec_altmode.c
> @@ -37,6 +37,13 @@ struct cros_typec_dp_data {
>         bool pending_status_update;
>  };
>
> +static void cros_typec_altmode_work_disable(void *data)
> +{
> +       struct cros_typec_altmode_data *adata =3D data;
> +
> +       disable_work_sync(&adata->work);

The partner altmode always unregisters first. It also disables this work
queue. See cros_typec_unregister_altmode() function
https://lore.kernel.org/all/20261018023438.3902617-1-mhun512@gmail.com/
or cros_typec_altmode_disable_work() in the 3rd patch of this series.

Therefore, calling disable_work_sync() at this point will never result
in the work queue being disabled.

Thanks,
Andrei
