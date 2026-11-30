Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796050985;
	b=FDXSkg3cpFOrCJq+KyJqBTVLPjZt3LHiQuxl/mZ49NfL8UJhCeoi2FPJWYYkzgaMtRf2
	 EL7St22BayPWMzbs9sgwZaUPMOJzo9/mBfupMCObwvnhde0erPOJj4fT83+H7jWKJCKHA
	 100DR/dMfssI3PO4i4D0aX6EuWHMzCxjUTq6hOqTW2zp5orFx5LJX6zk0kDIeVNVnCmbv
	 TgawwrQuHB4mh5coCqsJ++uakT2SQvUCAbnTuQjCZJKsPED4fHw6DzauKHuAckmWT++aZ
	 Dj6FNax6suxriliFlYANNMETDx1bIHG5KH9OsXg0B4iZ7iVJq+wZFX2zEPrk6G9upZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8JKIr2dkrjr5/FAv2+ttw8OYKgUsJD/vNv8T6Ri7rYg=;
	b=QsNFzpDE+/n8O6VJULs12MJhCBSDvVi0FeBgiZtEyDyTpDOrF0c6IVqKCd/bqubzdHkv
	 KRxLnAa7vUl0DG2YLAU6vQ9F0aYtTLasyQM0aPlMiGzCdzpZ8/KyndWXJOa+OI/YM6em/
	 CP/3pW18S7vfEGit6MJpH0+b4j4rQ7Rmo3Zs02zR5rf2ghaVBgLA0HezsZOmp+eR6o4W8
	 VG3hHFOGy42yo+uavKUbD0swyzSyl5Znu8D9ugm1OgGxMwHhBtfzDoRxLecizB9C56rm3
	 nJIHahp/Ck9jK3yVHgLivEQ8RYqNXZFPZ8eGzdGagou/RkLccBtpBhuexdq47a0zxOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xyCHi2Fd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B227E606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B227E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xyCHi2Fd
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-483a66818edso5390792fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:03:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050983; cv=none;
        d=google.com; s=arc-20260327;
        b=geUxRtYLOBHYvOmTNzylPfs5x5uWLUMNPJPO9OdVVU+ukvjYvIqtbDgxxIBFVaO5LQ
         W+yYTZHCyVONJE+Q3Bn7Ww298nNKSNk/Hiam4swu3Kutp/qmCaafbVQxAnWiyWeSMx+w
         aNj+lM56xIH5uFavr2fgUuKc2ntg6ZkQ/+tEB1rSIJ/9VSZQGkosjGYUjIai/wMXpF+i
         2Px6icRN9rw/0Miv9ZefcjroIjTGHLCSaaopPOHY1iaLwXwnQa99pNP25oXXbQvCu5ry
         Z7YkDD+h65QU0TVyjFQAy74s4cIWOtMLMYRYU6TfnQq9qDQ3ivwW0IZ00OH/3f8+rXL/
         d3fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8JKIr2dkrjr5/FAv2+ttw8OYKgUsJD/vNv8T6Ri7rYg=;
        fh=Aaye2QR/Gd31vImPWLDXJ+notVFknlCZl+nkFRbiCms=;
        b=lSuOAGgsgTc/bkXWu4gDWpqfVJekmpnY07oLB6SZHlL9s66pergG/GnSrB3/XjLDeR
         VnCFuMJjSzF8xj3mCUgUIhqCq55cov/pRgPbzyNC8IRnq9y4gCKwhFHdNaMRvinxM+/Z
         sfb6KGKy2097My/2JsLnwxwp/R1ClwoBFHywyPUqTFJfDQHOT79WzWLNAyh2wp/eeLLS
         LE9nxoyHEoc0JY7rGl9CjPnSGy9XOFv+lN6CTR/jL4rG8+IKDfyb1qU8zAbPeaYfXqfc
         nUfnobFS+BqHVdemFoWLg7M+Jeu6KTUY1LF4ZYVuNnz+LjmvvgOpUS+nrS0k8Rej+4Bf
         ECCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050983; x=1796655783; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JKIr2dkrjr5/FAv2+ttw8OYKgUsJD/vNv8T6Ri7rYg=;
        b=xyCHi2FdTh24yPMk8d0WQZOspotzbSUEPawm+Wx4ge+E/QJ60tUowq+ALgER+RkQhN
         LBpijEAYUX7lLa4K7DYWo90QzmYJgkj53bXPsctXA88g7cxM/sv/7PZMxGHezTLyUWP+
         GsCQa9kSP6OUrKJWqsWfYLS+RfBcJuI1lOMWVVlqALsBsBDdXO1WQriMjtmzkG3n7hvZ
         lfKdtQT80pXz+mOPyPuk+zkCDTwBf3STuolWIrIlrk8QCWqKmdU1vTXK9Gbbn1XoQoOh
         bFDNI1qSaWB5qbgpzMsMRzT5sbOUJJFulgr2qvhSsKk6AVuwwmhv70LBzY9u/XjN25vI
         mF9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050983; x=1796655783;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8JKIr2dkrjr5/FAv2+ttw8OYKgUsJD/vNv8T6Ri7rYg=;
        b=g6BhlZx0FGXR4EeltbMsPLbbkCcyOj9/xVcr/RLQIhMVVBMOJFd5bCr2396DqhWkAL
         TBHqAIayLm6dxwt1PSJfFx/+2hX1/gKZtQBmxIEakj7VIqO1sFoyEHSN0wcuhWLNElJ0
         zmjGMjvRufZn9IJb2fH7/MzZP0lMTxlGoCawGqaM2ZDsLgfiVX6jZUaZjOP0DJUYBnDW
         LLkapWSItjQQvtnFSmJbtsWkrkzZhOmWozldbZy5rG/Mm0aT2jJDhsM2rrILNvni2zHt
         HqNFhnlbBpQ/hdfxBvDeCHiaFkl9Qy1NGQa5X6v5JzU4ER0miLo1TkV7/zzrdsaZagZG
         RLHw==
X-Forwarded-Encrypted: i=1; AL+hErGLcQTV6LLXuvNzs75KNm4aVBOO4mLgD9e1P373tEe/JFFic6N32Gnxv6wta+m7jirzcrUakORYm9YFlGk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bdm6DhaAxQ9dqZ8T3m3/W5p/aGibyL1qUYpo+K8onqc1uClVI
	3DcL6E4IyedfmWxaUjDGCE0P7kEvC3vItJe/ASt9+HOrbG/MEBPun8dtxwqCJfL6EYQc/fCxnLh
	YJ6SKfcvY3YN28hmeevHERhqhpluHXtE=
X-Gm-Gg: AZFdTZfx0jxcdSpnmCC8EsWZuVzEcy/BBO0WXiIv1dLynW3vaT/b6Lg7XhNE+jT5Pv1
	UiwJrZX7DBnIGV1zkL00JiumxfgwY4SE9Irlr4lkOSxkXxEnwXRdvI5bsTw/fo2Q8fJhYDXppne
	F3jPikraJQDEEvGCe7WOXvvoLt7UiLR20Sq+m+laIlxmz1jjVIFfGCZxCQ0LO6JxN0fd56lAg6P
	6BpdJJJm2to5N+OPI9/pSiQHffJk8bzCsRVTDiqknpaIHkIhNf26SdHfF+dlQOC34HUD6FNXCPs
	9uGgo00am0SKKIBWgjjm3KczBTTi0T4k4xwXo5p9rM0Gysl0Yxg3NJw4SdLdTO1v9XpXSolf5d7
	pQUSvUqINN2dyn/mWnl+dGpKlvDsftyanlTMvJsSB+VgOkdr+Mdxk2vqiG6D/CD849wbhL21Miv
	3tRmZWcRrlySKM+QJLQUIqtFKos1xky1g=
X-Received: by 2002:a05:6870:b0d6:b0:4ad:8667:442f with SMTP id
 586e51a60fabf-4bc8289cfebmr30060725fac.25.1796050973892; Mon, 30 Nov 2026
 07:02:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1785338381.git.sean@mess.org> <1178dae8744431b7adf8cc92dfb42270cd56b700.1785338381.git.sean@mess.org>
In-Reply-To: <1178dae8744431b7adf8cc92dfb42270cd56b700.1785338381.git.sean@mess.org>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 30 Nov 2026 23:02:17 +0800
X-Gm-Features: Aa3M54ootCAeSJnU0NulYHssNP60mMH64qynfWU-oum9kjNiOT0lK71LsNSVq2U
Message-ID: <CABOQOSWde4BJ4std=4ULmOwOPoDnGLrCHE=-_6=67c8J7pj4nw@mail.gmail.com>
Subject: Re: [PATCH v5 13/15] media: rc: Fix race condition during rc_register_device()
To: Sean Young <sean@mess.org>
Cc: linux-media@vger.kernel.org, Mauro Carvalho Chehab <mchehab@kernel.org>, stable@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

I had realised I did not include a good explanation for my other patch
at https://lore.kernel.org/linux-media/20261130145937.933260-1-hjf3108@gmail.com/,
so here it is:

On Tue, 24 Nov 2026 at 19:46, Sean Young <sean@mess.org> wrote:
>
> Device drivers can call ir_raw_event_store() or ir_raw_event_handle()
> right after rc_allocate_device(). This means that while
> rc_register_device() is being called, those functions can be called
> from e.g. interrupt handlers.
>
> Currently dev->raw is being allocated and populated by
> ir_raw_event_prepare() which is called from rc_register_device(). This
> is not done in a safe way, e.g. dev->raw is being set before the
> raw members are populated.
>
> Call ir_raw_event_prepare() from rc_allocate_device() instead.
>
> Fixes: a3572c34da8d ("V4L/DVB: ir-core: Add logic to decode IR protocols at the IR core")
> Signed-off-by: Sean Young <sean@mess.org>
> Cc: stable@vger.kernel.org
> ---
>  drivers/media/rc/rc-ir-raw.c | 20 +-------------------
>  drivers/media/rc/rc-main.c   | 19 +++++++++++--------
>  2 files changed, 12 insertions(+), 27 deletions(-)
>
> diff --git a/drivers/media/rc/rc-ir-raw.c b/drivers/media/rc/rc-ir-raw.c
> index ba24c2f22d39..46c50f423798 100644
> --- a/drivers/media/rc/rc-ir-raw.c
> +++ b/drivers/media/rc/rc-ir-raw.c
> @@ -71,9 +71,6 @@ static int ir_raw_event_thread(void *data)
>   */
>  int ir_raw_event_store(struct rc_dev *dev, struct ir_raw_event *ev)
>  {
> -       if (!dev->raw)
> -               return -EINVAL;
> -
>         dev_dbg(&dev->dev, "sample: (%05dus %s)\n",
>                 ev->duration, TO_STR(ev->pulse));
>
> @@ -102,9 +99,6 @@ int ir_raw_event_store_edge(struct rc_dev *dev, bool pulse)
>         ktime_t                 now;
>         struct ir_raw_event     ev = {};
>
> -       if (!dev->raw)
> -               return -EINVAL;
> -
>         now = ktime_get();
>         ev.duration = ktime_to_us(ktime_sub(now, dev->raw->last_event));
>         ev.pulse = !pulse;
> @@ -129,9 +123,6 @@ int ir_raw_event_store_with_timeout(struct rc_dev *dev, struct ir_raw_event *ev)
>         ktime_t         now;
>         int             rc = 0;
>
> -       if (!dev->raw)
> -               return -EINVAL;
> -
>         now = ktime_get();
>
>         spin_lock(&dev->raw->edge_spinlock);
> @@ -166,9 +157,6 @@ EXPORT_SYMBOL_GPL(ir_raw_event_store_with_timeout);
>   */
>  int ir_raw_event_store_with_filter(struct rc_dev *dev, struct ir_raw_event *ev)
>  {
> -       if (!dev->raw)
> -               return -EINVAL;
> -
>         /* Ignore spaces in idle mode */
>         if (dev->idle && !ev->pulse)
>                 return 0;
> @@ -200,9 +188,6 @@ EXPORT_SYMBOL_GPL(ir_raw_event_store_with_filter);
>   */
>  void ir_raw_event_set_idle(struct rc_dev *dev, bool idle)
>  {
> -       if (!dev->raw)
> -               return;
> -
>         dev_dbg(&dev->dev, "%s idle mode\n", idle ? "enter" : "leave");
>
>         if (idle) {
> @@ -226,7 +211,7 @@ EXPORT_SYMBOL_GPL(ir_raw_event_set_idle);
>   */
>  void ir_raw_event_handle(struct rc_dev *dev)
>  {
> -       if (!dev->raw || !dev->raw->thread)
> +       if (!dev->raw->thread)
>                 return;
>
>         wake_up_process(dev->raw->thread);
> @@ -612,9 +597,6 @@ EXPORT_SYMBOL(ir_raw_encode_carrier);
>   */
>  int ir_raw_event_prepare(struct rc_dev *dev)
>  {
> -       if (!dev)
> -               return -EINVAL;
> -
>         dev->raw = kzalloc_obj(*dev->raw);
>         if (!dev->raw)
>                 return -ENOMEM;
> diff --git a/drivers/media/rc/rc-main.c b/drivers/media/rc/rc-main.c
> index dda3479ea3ad..d93e98189c1a 100644
> --- a/drivers/media/rc/rc-main.c
> +++ b/drivers/media/rc/rc-main.c
> @@ -1701,14 +1701,24 @@ static const struct device_type rc_dev_type = {
>  struct rc_dev *rc_allocate_device(enum rc_driver_type type)
>  {
>         struct rc_dev *dev;
> +       int ret;
>
>         dev = kzalloc_obj(*dev);
>         if (!dev)
>                 return NULL;
>
> +       if (type == RC_DRIVER_IR_RAW) {
> +               ret = ir_raw_event_prepare(dev);
> +               if (ret < 0) {
> +                       kfree(dev);
> +                       return NULL;
> +               }
> +       }
> +
This breaks dvb-usb rc handling, mainly around how
dev->change_protocol is written.
For example, in rtl2832u_get_rc_config, it does not set
change_protocol, so d->rc.change_protocol is NULL

Before:
- rc_allocate_device(): does not change dev->change_protocol
- dvb-usb setup: sets it to d->rc.change_protocol (which is NULL)
- rc_register_device(): calls ir_raw_event_prepare() which sets it

After:
- rc_allocate_device(): calls ir_raw_event_prepare() which sets it
- dvb-usb setup: sets it to d->rc.change_protocol (which is NULL)
- rc_register_device(): does not change dev->change_protocol
the result is that dev->change_protocol is NULL and no IR protocols work.


>         if (type != RC_DRIVER_IR_RAW_TX) {
>                 dev->input_dev = input_allocate_device();
>                 if (!dev->input_dev) {
> +                       ir_raw_event_free(dev);
>                         kfree(dev);
>                         return NULL;
>                 }
> @@ -1724,6 +1734,7 @@ struct rc_dev *rc_allocate_device(enum rc_driver_type type)
>                 spin_lock_init(&dev->rc_map.lock);
>                 spin_lock_init(&dev->keylock);
>         }
> +
>         mutex_init(&dev->lock);
>
>         dev->dev.type = &rc_dev_type;
> @@ -1917,12 +1928,6 @@ int rc_register_device(struct rc_dev *dev)
>                 dev->sysfs_groups[attr++] = &rc_dev_wakeup_filter_attr_grp;
>         dev->sysfs_groups[attr++] = NULL;
>
> -       if (dev->driver_type == RC_DRIVER_IR_RAW) {
> -               rc = ir_raw_event_prepare(dev);
> -               if (rc < 0)
> -                       goto out_minor;
> -       }
> -
>         if (dev->driver_type != RC_DRIVER_IR_RAW_TX) {
>                 rc = rc_prepare_rx_device(dev);
>                 if (rc)
> @@ -1979,8 +1984,6 @@ int rc_register_device(struct rc_dev *dev)
>  out_rx_free:
>         ir_free_table(&dev->rc_map);
>  out_raw:
> -       ir_raw_event_free(dev);
> -out_minor:
>         ida_free(&rc_ida, minor);
>         return rc;
>  }
> --
> 2.55.0
>
>
