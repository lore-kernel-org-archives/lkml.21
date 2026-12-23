Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035146;
	b=yo3ZLS/iB00zUcd+JeA2A+6prOrf6SkRV0khWjV0aYz00lOif5AxBHzLowmdSYKD/DXF
	 vR/cQTfDGjxonv6oRd/aPWWKW4rjBv8ek47W3MDlYmWyjpawnB0I65P8jxdvifGRwV/06
	 VxKFM8ljgPCv7rK7ScyiH0JUq3Dqya5DafIQirV0S8uuJblNb2kWIwawrvSmRMqnJ5k3L
	 3wm5Vt5dKBKlw2YTrBpLRtfm5+fbC4XqeX0fplCuKkrS4VwNGeJO/v9AxbZZqImVaW7If
	 10rC4wtdFljaVKwEGfZrhXgvfhfYb2hsRhlXN0ac7xjNCT+TjhbeX1yY98R7jHlTKFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PFoR4Uiemg+3lq7c84DEBQErHjDwiRR3iggp5LUwKfg=;
	b=F2atgEVJuEy3dK/SOTw9+xxe+o7YgQ8BcDJ612VOEGyD5FrEhYf+s9xOJBjJl8HxxRu1
	 W3yYiDw3qwbgsjdSKB6LbnWfZ6/abNbvrSPoFJpgFQnymz6P+hqT+79J4R24VjpBhXrGT
	 DQBQJq4+oo91GvBnuORYkOB4VJN9Zr94R1c1vRj7/hcunlOblEKo/jmiRmjwrYDsQg59G
	 rVNlwxXztfAIYa1kOtItA7HetU7zNOB5hwonU1zI9NJvcjO+w8eShNunG3oG+yz7B2m63
	 rvYVxWL/Ra5ZeCrB18H8yVrew9BeIwWPY8rtb7QrisHadGXLCeWLMa9HW/N0G6nGtAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=sWFa0kkc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC47606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=sWFa0kkc
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso1695058a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798035145; cv=none;
        d=google.com; s=arc-20260327;
        b=Yav08sHZ+aR9YS1y+ksELC2QLWEOh5qqk2yu9fQjFbGYBDxXZ5xbl7V6brDzI+q91I
         56Oz8zOXjFmodf0U3Jsqed9JGSY6nmoes2vsnPhg+rCvsXn3wFShIwWatuRidN3fKJrO
         HN5/gdi9gWGmI3BUS4MC6CNdPQhVtOf+chhnHVW8aDiPzK16QkqG8yJrnDRZsWHc9Ps1
         /PkOovT5FAf4oPJF8Rz4kiOwL27deu98GGQ3s0izNpMRFtZOedFtK5sMQtCFPqkVImXY
         RS6D6TubdGyJdhFPduBHGuHqsfyOdfB8XwR9/LvXjR4bu8HiJ8dYK7kboNDKMPnKaF+J
         Keig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PFoR4Uiemg+3lq7c84DEBQErHjDwiRR3iggp5LUwKfg=;
        fh=W0xcgiMJ2D+Rg5Wlm6XGFhhUjNRAO6NvGUQ/uI5Kq/M=;
        b=Tkq3CcD5jAEIvXOktilCnwMgvtladTJ0V/JxXDgjAXaW/XzuwSPqwT2aORXkVO5vzB
         HYv6k0QTg9TN0dE/SD4hobN/vBQAPyZKc1xQppWa/Oh9owJ4xBqmxpnqDE09ZXi00MhU
         KttGywUk8uWF/Xa4JTlBjCBus+MG+NUnzgNez9wj5WXv44ijtBNnHMAqhy9TYjIcUehX
         TNHAP7JRZLDWyiBBOwJrniLZwOlb2LGTZpo9r5OHcUR0oVeYuVuR9UErBHY6RQ1vp7Bt
         hm2bHJKslzDij3VeNTivcsrCijyHGdcxCofZTvQjw1QfOVJwxnnE05d6sidaiLAHkWWk
         QZLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798035145; x=1798639945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PFoR4Uiemg+3lq7c84DEBQErHjDwiRR3iggp5LUwKfg=;
        b=sWFa0kkcnnr7cO0+mYbc5d2CwdCO7/08UFkAJXY6iI5s76LO4H+QBraewM49g31k5r
         ExQZ5jQ9fyZEW/Ilh8mJUesbdewFCo9kuu70sEw5hz27pBWxRHhsT511ynFjkUyz5g83
         8xOv0aXYOeCKce74IL7On1jhGFfBOQqAbphrmAUMXUoiiOE9YMQ67Ew8g1hk0cr+EFZu
         H6SFpLlM8FP012P+B/rUjYhFY8S5Py2COeHiiRLd7ESd1DKA1YX6rKv717f8xyGdSrQZ
         YuV0tQbmfgs6lpHZAzJNfIzih8uQWX25l3lB6xTggpKVKl99zCwkG8z18IKzLyQiuuke
         hBew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035145; x=1798639945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PFoR4Uiemg+3lq7c84DEBQErHjDwiRR3iggp5LUwKfg=;
        b=CiBcY/e1xIuufJyhPk69SR1y4DSVpkZCiuXxKYRiwY5/r7EFLj1WpQOFmeywq5HnaD
         valp9a6N2ibVmRtu9qUtwFJbfRe3ydFjk/uJWZFMhdAYObgvs7aIs567dzVkX+GoKtYs
         Bi2qUgHXJRYT0R5Tx8ZIAOJIzqpU6LbXfwtpQRCf8WHKmde5wkqsWsntxZfyiK8MqY/d
         fwI8Ej/LZv7mt12neEkI8Jrqu9yjLHpsaRDjxYf/idgd9H17k0S9TKojDnGSmeDv0EpF
         BS00CLGyRfWOz2mQdkcGwrpnASg3BCHscgQbANpyYzu6lKHxIvH6EYGYYmFiw4F68l11
         iEhg==
X-Forwarded-Encrypted: i=1; AL+hErFUkQ07iFFq1kFWrRBNtn/xVzYG5Few6nW7ZC5pPgUxk86U68cIGgoEhEVnismq557ZAoJ2ZkMYHgtToig=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa9Pz85eKHkHoUbEYMYUJdIsSDGBwNYeHYouXYO9ff04dXHP2d
	ryXAQvySLvR99s3ur5nS73BUmZCgDzrPmmT1CPBB35tWmkMl0SY34iJS6lMpkKwGPaG31+3yXv6
	THxFbQioI4RSmT2vS8ElpBFUY2r0z6qm0fC/5fA+DWAddZvYsEn6NXhM=
X-Gm-Gg: AZFdTZe5TRGS8d1Xcw6gM+Jz7p/0T5if2e/0xr1o9iwd/q5RPHpYBi7qWLnlT/yjQV2
	qKx35fZBUD0BMDv0SqbwcbeBVpwKQidvE48WjDz2w+nqiSePOmwmJB31u9WNsugyqS6RdJL84Es
	dL5K7DiGxU+suDz3NrEqVMhFKA005sqT4UrMw+d3EAt3xNJtIpUqNGfcNfx9CcSy5+K5TBVX6y4
	MyQQxAdn6YgBLXHedV3sQpjkF8M/lOwZoETNuxV6HUWOUmnufvw666mZfJfNOgLjGi68NgES1K9
	Pe0Mgca8+WvL/0VdYImVqehra/kzCVSCicLpK3Wr64oz2K/N+GjXGmSUni4id5pt/ZfvvVXAQlR
	ulHaWjmIj9TiFccjCbGIpBrOsXx3XmBD2CSkLsCr7PJGPQuBYPWAKJOMpkZSayxJ1cvObEMU44t
	aSZqoiZYB2LUwmjzcRSCDIbIkePGmssFR2wL25bhLNB6mkmMUha/+GLJHQf5SKTg==
X-Received: by 2002:a05:6402:234c:b0:6d2:9149:4415 with SMTP id
 4fb4d7f45d1cf-6d300086841mr3422993a12.29.1798035144692; Wed, 23 Dec 2026
 06:12:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217030831.193-1-dangyuyan0427@gmail.com>
In-Reply-To: <20261217030831.193-1-dangyuyan0427@gmail.com>
From: Philipp Reisner <philipp.reisner@linbit.com>
Date: Wed, 23 Dec 2026 15:12:12 +0100
X-Gm-Features: Aa3M54oqrHFjVuxJGDEmHe7DdTSfk80ly426cX_T46DpFxaflCOieQabd7aKbzk
Message-ID: <CADGDV=VRdL_y+BqJYTwj0DtdGrLovR_Z07f=f2evz3Or55Dr6A@mail.gmail.com>
Subject: Re: [PATCH next v3] drbd: fix peer_device conf and rs_plan_s memory
 leak in drbd_create_device()
To: dangyuyan0427@gmail.com
Cc: christoph.boehmwalder@linbit.com, lars.ellenberg@linbit.com, 
	axboe@kernel.dk, drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yuyan,

Thanks for the patch. Christoph has applied it to the out-of-tree module.
It is commit 5c14331ee519, on drbd-9.2 and on master. It will be part of
9.2.22 and 9.3.6.

https://github.com/LINBIT/drbd/commit/5c14331ee519

Best regards,
Philipp


On Thu, Dec 17, 2026 at 4:08=E2=80=AFAM Yuyan Dang <dangyuyan0427@gmail.com=
> wrote:
>
> In drbd_create_device(), create_peer_device() allocates a default
> peer_device->conf (32 bytes) and peer_device->rs_plan_s (128 bytes via
> adjust_resync_fifo()) inside drbd_create_peer_device_default_config().
>
> However, if a subsequent step in drbd_create_device() fails (for example
> idr_alloc(&resource->devices, ...) returning -ENOSPC when a duplicate
> volume number is requested with a new minor, or
> idr_alloc(&connection->peer_devices, ...) failing), both the
> out_remove_peer_device and out_no_peer_device rollback paths directly
> call kfree(peer_device) instead of free_peer_device(), leaking both
> peer_device->conf and peer_device->rs_plan_s:
>
>   BUG: memory leak
>   unreferenced object 0xff11000028301dc0 (size 32):
>     comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
>     backtrace:
>       __kmalloc_cache_noprof+0x55a/0x720
>       drbd_create_peer_device_default_config+0x45/0x110 drivers/block/drb=
d/drbd_nl.c:4822
>       create_peer_device+0x24a/0xa20 drivers/block/drbd/drbd_main.c:4363
>       drbd_create_device+0x14b8/0x3410 drivers/block/drbd/drbd_main.c:456=
9
>       drbd_adm_new_minor+0x451/0x8b0 drivers/block/drbd/drbd_nl.c:8192
>       drbd2_do+0x63/0x230 drivers/block/drbd/drbd_nl_drbd2.c:1967
>
>   unreferenced object 0xff11000039011d00 (size 128):
>     comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
>     backtrace:
>       __kmalloc_noprof+0x5aa/0x850
>       fifo_alloc+0x22/0xf0
>       adjust_resync_fifo.isra.0+0xc4/0x680
>       drbd_create_peer_device_default_config+0x95/0x110
>       create_peer_device+0x24a/0xa20
>       drbd_create_device+0x14b8/0x3410
>
> Additionally, in drbd_create_peer_device_default_config(), if
> adjust_resync_fifo() fails, the freshly allocated conf is returned
> without being freed.
>
> Use the existing free_peer_device() helper in both rollback paths of
> drbd_create_device(), and free conf on error in
> drbd_create_peer_device_default_config().
>
> Fixes: 0375d719bbc3 ("drbd: rework module core for DRBD 9 transport and m=
ulti-peer")
> Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")
> Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
> Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>
> ---
> Changes in v3:
>   - Add Fixes tags for both affected commits and Christoph's Reviewed-by =
tag.
>
> Changes in v2:
>   - Resend via git send-email with intact tab indentation and no line
>     wrapping (v1 was whitespace-mangled by webmail).
>
> Reproduction & Verification Notes:
>   1. Create a resource via DRBD2_CMD_RESOURCE_NEW ("r0", node_id=3D0).
>   2. Create a connection via DRBD2_CMD_CONNECTION_NEW ("r0", peer_node_id=
=3D1).
>   3. Create a device via DRBD2_CMD_DEVICE_NEW ("r0", volume=3D0, minor=3D=
0).
>   4. Request a duplicate volume with a new minor via
>      DRBD2_CMD_DEVICE_NEW ("r0", volume=3D0, minor=3D1), which bypasses
>      pre_doit and fails at idr_alloc(&resource->devices, ...) with -ENOSP=
C.
>   5. Tear down the resource via DRBD2_CMD_RESOURCE_DOWN ("r0") and run
>      kmemleak scan.
>
>   Before patch: kmemleak reports unreferenced 32-byte (peer_device->conf)
>   and 128-byte (peer_device->rs_plan_s) objects on every failed call.
>   After patch: kmemleak reports 0 leaks under the exact same reproducer.
>
>  drivers/block/drbd/drbd_main.c | 4 ++--
>  drivers/block/drbd/drbd_nl.c   | 4 +++-
>  2 files changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_mai=
n.c
> index e5fb543c3..090ef0148 100644
> --- a/drivers/block/drbd/drbd_main.c
> +++ b/drivers/block/drbd/drbd_main.c
> @@ -4662,7 +4662,7 @@ enum drbd_ret_code drbd_create_device(struct drbd_a=
dm_ctx *adm_ctx, unsigned int
>
>                 idr_remove(&connection->peer_devices, device->vnr);
>                 list_del(&peer_device->peer_devices);
> -               kfree(peer_device);
> +               free_peer_device(peer_device);
>                 kref_put(&connection->kref, drbd_destroy_connection);
>         }
>         idr_remove(&resource->devices, vnr);
> @@ -4679,7 +4679,7 @@ enum drbd_ret_code drbd_create_device(struct drbd_a=
dm_ctx *adm_ctx, unsigned int
>  out_no_peer_device:
>         list_for_each_entry_safe(peer_device, tmp_peer_device, &peer_devi=
ces, peer_devices) {
>                 list_del(&peer_device->peer_devices);
> -               kfree(peer_device);
> +               free_peer_device(peer_device);
>         }
>
>         __free_page(device->md_io.page);
> diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
> index 1e879a3f7..9db0e9f9d 100644
> --- a/drivers/block/drbd/drbd_nl.c
> +++ b/drivers/block/drbd/drbd_nl.c
> @@ -4825,8 +4825,10 @@ int drbd_create_peer_device_default_config(struct =
drbd_peer_device *peer_device)
>
>         drbd_set_peer_device_conf_defaults(conf);
>         err =3D adjust_resync_fifo(peer_device, conf, NULL);
> -       if (err)
> +       if (err) {
> +               kfree(conf);
>                 return err;
> +       }
>
>         RCU_INIT_POINTER(peer_device->conf, conf);
>
> --
> 2.47.0
