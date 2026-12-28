Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798500326;
	b=ibIZDh/2L0pup2Wt8Hxxq6cTvLPI71EdVtVhrZSHBCnU4k44bpKoKBFB3klfX9ZY6jT/
	 4YizkMGa43DyEFChixE+Punshl6RKJRFDsqZFKte//UK+XYKlXsmEHsYGhR7xNV8h9DYK
	 IOKU7hULS4e2aI3Z1OMKH5l6HrDLF+KaAcYkDbJPyEWPoF8IZCbDNJ6qonDRsSnqeVviG
	 EzHdq14caTy45ZuHNeFMEYpVTtTRxw0DhH1Lfr6frHzDkhKK00WQRtJdlAlx1XitBHXYm
	 XN88feTX3YWVoJj5bEihktrb8pB2YPpge89guSoyRKtsE5/EFYIYpiNxE0LbrE/DIew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mVmeb3N4P9wzt7Q6fo7Wtmpaj/CtZFBn8JZW7/Cfz4w=;
	b=02ARtp9IU4DZ+lv88IQyGRb5yuiujpCmkueBG4qJbuwC8KOb3WK+nuOoiWU9iPf46Q74
	 P+L62R2cTE2/7ZoGi6KdCQ7khQhirb6b5VIaRn5Lv5Wv/xMilMjxCmLWyAWN/CJf/DlmS
	 cnapP+dR5Zm4tbBCwH24N62J1eFxhFUpF/ASEFLRmaSEyY1mjfBiZbCOao91d4+DnN7C1
	 yYZzNwCEAR9YdG5jCOj3klaN3ct81iUEagzJnq4eW/jfO4vVIkyvJHatM0Ea+1nDW0R6Q
	 o6y6kfG1vxh0XSpds/xDWotu6qBGQr2UwX0cvqv1vtsklvROgfcmPc+HUcVkFXtDBXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jk9PM+Al;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FE6606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jk9PM+Al
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7dd924f6485so1516363137.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:25:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798500324; cv=none;
        d=google.com; s=arc-20260327;
        b=eiuUhnUPkey/mZZoSJ02Bzjr9/LneBjGQc2muvI7dtLTYi8vFUOKvgayQupHUTMAAt
         65AJ7DluBim3SUBmnTwTVkRW4xyAWMskkkcxi0yW/F2RTjAgADkbnsZNlYTIsdVK5e2c
         XikxB6hEl+rUg62Drv3SA+SbZ3mPPpJYF/4TChOXcp/Ibddr+urKgg/xXcaosmmu7Ch5
         oRGi4fz6HxCmsSfmQPKbXXZMGG8UIWw5L8HR6foOJ4eIDxh24G55DEAjPwfjxcUQz/rG
         TfzSRy2lTmc8q2z10mQ/NN9kBX7r2RqhHX5xNpH6qcqL51ncv9KqCqpl9ftIvGNMqqvt
         unFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mVmeb3N4P9wzt7Q6fo7Wtmpaj/CtZFBn8JZW7/Cfz4w=;
        fh=vedgYCAxELo5awFT5efvMEk2cn/IM+Vfz61NjzgA5fQ=;
        b=XYuMfubBSrkXDJxx/Npe4C1jdczIkQhcEFPLJVMeOcMJHoNDB2fi9Vp4BE8v1JNkCS
         7XhpiZpvkB0stRdVW9JTee/EfkQs8P8dr2xnrooD5U+aB2wjiN7I1wGJJnxNpm17agpE
         CCLUWAGJAGBVRrWHUBRBDQlokbFCr87ACEbp3GxpN4yWh3hi9eZ9xVkkDCBFkMD7KOe2
         67XwdmItlp8Wjfg4vnsA5hPl9K/NUBMLpX199dOXoVRUdfQ/aYrjQ4S0j9qSee50tVkf
         jXJgFnKs3IxmLFw6+jVCGEgHuV99Js4DRz/SQ0EtdqAbsyNiXXelXfXcz2W6tLfofjCD
         vgJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798500324; x=1799105124; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mVmeb3N4P9wzt7Q6fo7Wtmpaj/CtZFBn8JZW7/Cfz4w=;
        b=jk9PM+AlamEQgZ8t3+Kq7wRaluWg1ek/9fQ9MievoLQ9HtEHlO1DmJWtqYkOGojcoL
         oaOic1qmSVlmocdjK1GpmKXbXjKUm0/N94pzYX0LUlUOKfGW5RClc6AbZlNVT1RmZJnw
         mKXSLcZjE4gJv6DVnbnp6loXA2JWgWnNG9QGd/Y6+h7/mOvsdt1BYYZz6RT7PclIGuZS
         Tz8aOfnupnNUFUQYBwZIOrbp+Cdf/msIRlPCxVeF/Gtk71+hDDgpCZSRW5OYtZ59wMG1
         6IuHmaEvIrWVzzHQXUXjCd6FTMogUcFTvYXZhnGVl3QnSzIY7pdGLVCoTmpKNcnVZ3lO
         3C0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798500324; x=1799105124;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mVmeb3N4P9wzt7Q6fo7Wtmpaj/CtZFBn8JZW7/Cfz4w=;
        b=F9EOFAu0n+2NCUYld/Am7JV65+T6RxYoYEkfWmgAc51I6dINBjI4BV3rE7gn7x+hYK
         yZfKbDO6ov3JMjJYqBBaARhQ0FcxAoXDVjvTC4ppS/XCE8W0rUuB4yvY32HGDivWsJC1
         E+CHKpNd+pbXU1BHN9VOeSe9BDVNaN7Mu9NLW9nxxoYCzeXcLXt19gPcS325kGZfN+iR
         Fder7vuMm15cmsr5Tk7RB/1dfFk1Cp54kM+vj7W66kDSyEFfqMrhszj/UyQ7E3+9JG/a
         tyAYVy8sQGd1kERhvT17BEyAzFW368RKzW+cs/1pDCloSEKRFJQcoqIYS9qjDlRqi1ln
         QRxw==
X-Forwarded-Encrypted: i=1; AL+hErGh3bARibdMeBalD1xvT9iJkDh1HB7MnXK4Ne1jFU/nb79/e+QeUzIlXIpQNwywcOfv+u3nK8BBhn8fUAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGq3u//hJFXa6t+LmwBLKQa/tRKdS0QE1aftKQ95227+aveOZew
	JgLBzPzU2nY8fh1lQG8xZaxpqyG0hwnlADmIGMXdMso8S0abzakaYwsijp0u7c/XZ3S0+zIwDR2
	QgiwZd9F4ctljQ5Utx0Zqg/pwVIVJBe0=
X-Gm-Gg: AZFdTZfvlyIwVmB6698zi2Svceclap/1WsRGgNK9W18i2kwTk+10s8CAr1UbIEPF4th
	QmoNDedJFrSUGSyrWuozrQSkcrAi1uSSImCTcikOR5MxQw08SDCnU32nSg5N3VO7TNK9Or/VAZv
	p8OvKQkyeq+CgWwp4iXuEzvYNtqp54ydvygXvAc3XnZntSh4iYLq39brJBCbjDcmufUGjGoBXAl
	vYD8O8RmvIwT7r3Kj+uOXuUep8bo747Y7/KhJ5u9KSnfDORT+9gcQOFFTKIT4pAOulCw1//PxA+
	0O/Ln4vgc9ntKKN6RzEmOsw3gQjkC4SWx15s55EP93vYDQ2v6H6U2s814RDjSq3JY4qj7alH51Z
	IAEKXmYeQzsetO1qmhvV0lD3P78v4Ajxjkh3WBJ2Vru+yNkO92nv9jm2OqD4/eIutEfrnSFCYgQ
	zQLNlwzV1JxhOsrt/K5xhl7uLNca6H3qQzX67E6bQTTx/jqSzSSCg1Gg==
X-Received: by 2002:a05:6102:370a:b0:7db:b809:81f4 with SMTP id
 ada2fe7eead31-7ddc003e9a6mr4912108137.25.1798500324097; Mon, 28 Dec 2026
 15:25:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228224747.1196706-1-zack.rusin@broadcom.com> <20261228224747.1196706-4-zack.rusin@broadcom.com>
In-Reply-To: <20261228224747.1196706-4-zack.rusin@broadcom.com>
From: Martin Minkus <martin.minkus@gmail.com>
Date: Mon, 28 Dec 2026 15:24:48 -0800
X-Gm-Features: Aa3M54qltRkebt5MMeFWwro11BgZm3ekP18796_qkPxNLmtgFPBs0k_BCTR7A44
Message-ID: <CAE4EYqP_5aoy79RJay1Y6f8N-R7-ZP592QZFuWBP-Odm-QUPKQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] drm/vmwgfx: Stop the device before a kexec
To: Zack Rusin <zack.rusin@broadcom.com>
Cc: dri-devel@lists.freedesktop.org, bcm-kernel-feedback-list@broadcom.com, 
	linux-kernel@vger.kernel.org, Martin Minkus <martin.minkus@sonic.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Zack,

Thanks for the quick fix. I tested the series on the setup from my
report: ESXi 9.1.2 build 25946735, SVGA version 2 with command buffers
and guest-backed objects, headless, fbdev console only. The mainline
base is 204d9a62039b (7.4.0). EL10 is AlmaLinux 10.3 with its stock
6.12.0-264.28.1.el10_3 kernel.

Each run finds the old kernel's screen target table page, reserves it
for the next kernel with memmap=, and does the kexec. The page is then
filled with 0xa5 before vmwgfx is loaded, and checked afterwards.

  old kernel          next kernel         page
  EL10                EL10                overwritten
  EL10                7.4.0               overwritten
  7.4.0               EL10                overwritten
  EL10                7.4.0 + patch 1     intact
  7.4.0 + patch 1     7.4.0 + series      intact
  EL10                7.4.0 + series      intact (2 runs)
  7.4.0 + series      EL10                intact (2 runs, 1 with load)
  7.4.0 + series      7.4.0 + series      intact (1 run, with load)

"With load" means kexec -e while three loops were writing to /dev/tty1.

vmware.log agrees. With patch 3 in the old kernel, the 1280x800 screen
is destroyed about 0.6 s before the CPU reset. Without it, that happens
6.6 to 8.3 s after the reset, when the next kernel's vmwgfx loads. A
normal reboot with the series applied also works.

Not covered: 3D clients, SVGA3, kdump, and the FIFO path in patch 2,
because this VM uses command buffers. I only checked the screen target
table page, not surface or context data.

One question: without the fix, can the surface and context write-back
also happen on a headless guest like this one, or does it need 3D
clients? That decides how we treat guests that already went through a
kexec.

The tests were scripted and run with an AI assistant (Claude Code).

Tested-by: Martin Minkus <martin.minkus@sonic.com>

Thanks,
Martin


On Mon, 28 Dec 2026 at 14:48, Zack Rusin <zack.rusin@broadcom.com> wrote:
>
> kexec doesn't reset the SVGA device, so it keeps the previous kernel's
> object tables, guest-backed objects and command buffers, in memory that
> the next kernel owns, and can write to that memory when the next
> kernel's vmwgfx sets up new object tables or unhides the display.
> Resetting the device on probe only helps if the next kernel has that
> fix.
>
> Add a shutdown callback that, on kexec, writes 0 to
> SVGA_REG_CONFIG_DONE, which makes the device drop all of that, then
> frees the dropped command buffers, signals the outstanding fences with
> an error and masks the device interrupts. The DRM device stays
> registered, so user space and fbdev can still call into the driver
> until the kexec. vmw_pm_freeze() can't be used here, because it frees
> the command buffer manager and expects user space to be frozen.
>
> Fixes: 3530bdc35e99 ("drm/vmwgfx: Add MOB management")
> Reported-by: Martin Minkus <martin.minkus@sonic.com>
> Closes: https://lore.kernel.org/r/20261222222511.3490860-1-martin.minkus@gmail.com
> Cc: stable@vger.kernel.org # 14c73a2b061e: kexec: Add helper to report an active kexec reboot
> Cc: stable@vger.kernel.org
> Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
> ---
>  drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c | 75 ++++++++++++++++++++++++++
>  drivers/gpu/drm/vmwgfx/vmwgfx_drv.c    | 44 +++++++++++++++
>  drivers/gpu/drm/vmwgfx/vmwgfx_drv.h    |  4 ++
>  drivers/gpu/drm/vmwgfx/vmwgfx_fence.c  | 70 +++++++++++++++++++++++-
>  drivers/gpu/drm/vmwgfx/vmwgfx_fence.h  |  6 +++
>  drivers/gpu/drm/vmwgfx/vmwgfx_irq.c    | 41 +++++++++++++-
>  6 files changed, 238 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c b/drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c
> index f45d93e8c1c8..65beef88d956 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c
> @@ -107,6 +107,8 @@ struct vmw_cmdbuf_context {
>   * @size: The size of the command buffer space. Immutable.
>   * @id: Monotonically increasing ID of the last cmdbuf submitted.
>   * @num_contexts: Number of contexts actually enabled.
> + * @stopped: Command buffers are no longer submitted to the device.
> + * Protected by @lock.
>   */
>  struct vmw_cmdbuf_man {
>         struct mutex cur_mutex;
> @@ -135,6 +137,7 @@ struct vmw_cmdbuf_man {
>         size_t size;
>         u64 id;
>         u32 num_contexts;
> +       bool stopped;
>  };
>
>  /**
> @@ -299,12 +302,21 @@ void vmw_cmdbuf_header_free(struct vmw_cmdbuf_header *header)
>   * vmw_cmdbuf_header_submit: Submit a command buffer to hardware.
>   *
>   * @header: The header of the buffer to submit.
> + *
> + * Must be called with @man->lock held. Once the manager has been stopped,
> + * completes the buffer without submitting it, so that nothing reaches the
> + * device after vmw_cmdbuf_man_stop().
>   */
>  static int vmw_cmdbuf_header_submit(struct vmw_cmdbuf_header *header)
>  {
>         struct vmw_cmdbuf_man *man = header->man;
>         u32 val;
>
> +       if (unlikely(man->stopped)) {
> +               header->cb_header->status = SVGA_CB_STATUS_COMPLETED;
> +               return SVGA_CB_STATUS_COMPLETED;
> +       }
> +
>         header->cb_header->id = man->id++;
>
>         val = upper_32_bits(header->handle);
> @@ -339,10 +351,24 @@ static void vmw_cmdbuf_ctx_init(struct vmw_cmdbuf_context *ctx)
>   *
>   * Submits command buffers to hardware until there are no more command
>   * buffers to submit or the hardware can't handle more command buffers.
> + * Once the manager has been stopped, frees them instead.
>   */
>  static void vmw_cmdbuf_ctx_submit(struct vmw_cmdbuf_man *man,
>                                   struct vmw_cmdbuf_context *ctx)
>  {
> +       if (unlikely(man->stopped)) {
> +               struct vmw_cmdbuf_header *entry, *next;
> +
> +               if (list_empty(&ctx->submitted))
> +                       return;
> +               list_for_each_entry_safe(entry, next, &ctx->submitted, list) {
> +                       list_del(&entry->list);
> +                       __vmw_cmdbuf_header_free(entry);
> +               }
> +               wake_up_all(&man->idle_queue);
> +               return;
> +       }
> +
>         while (ctx->num_hw_submitted < man->max_hw_submitted &&
>                !list_empty(&ctx->submitted) &&
>                !ctx->block_submission) {
> @@ -1383,6 +1409,55 @@ void vmw_cmdbuf_remove_pool(struct vmw_cmdbuf_man *man)
>                                   man->size, man->map, man->handle);
>  }
>
> +/**
> + * vmw_cmdbuf_man_stop - Stop submitting command buffers to the device.
> + *
> + * @man: Pointer to a command buffer manager.
> + *
> + * Command buffers queued or flushed after this are freed instead of being
> + * submitted. Doesn't wait for the ones the device already has.
> + */
> +void vmw_cmdbuf_man_stop(struct vmw_cmdbuf_man *man)
> +{
> +       spin_lock(&man->lock);
> +       man->stopped = true;
> +       spin_unlock(&man->lock);
> +}
> +
> +/**
> + * vmw_cmdbuf_man_abandon - Free the command buffers the device dropped.
> + *
> + * @man: Pointer to a stopped command buffer manager.
> + *
> + * Turning command processing off makes the device drop the command buffers
> + * it has queued without completing them. Free them, and wake up anyone
> + * waiting for space or for the manager to go idle.
> + */
> +void vmw_cmdbuf_man_abandon(struct vmw_cmdbuf_man *man)
> +{
> +       struct vmw_cmdbuf_header *entry, *next;
> +       struct vmw_cmdbuf_context *ctx;
> +       int i;
> +
> +       spin_lock(&man->lock);
> +       for_each_cmdbuf_ctx(man, i, ctx) {
> +               list_splice_init(&ctx->preempted, &ctx->hw_submitted);
> +               list_for_each_entry_safe(entry, next, &ctx->hw_submitted, list) {
> +                       list_del(&entry->list);
> +                       __vmw_cmdbuf_header_free(entry);
> +               }
> +               ctx->num_hw_submitted = 0;
> +       }
> +       list_for_each_entry_safe(entry, next, &man->error, list) {
> +               list_del(&entry->list);
> +               __vmw_cmdbuf_header_free(entry);
> +       }
> +       vmw_cmdbuf_man_process(man);
> +       spin_unlock(&man->lock);
> +
> +       wake_up_all(&man->idle_queue);
> +}
> +
>  /**
>   * vmw_cmdbuf_man_destroy - Take down a command buffer manager.
>   *
> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> index 78fa6a59a24d..e48fce53eb94 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> @@ -33,6 +33,7 @@
>  #include <linux/aperture.h>
>  #include <linux/cc_platform.h>
>  #include <linux/dma-mapping.h>
> +#include <linux/kexec.h>
>  #include <linux/module.h>
>  #include <linux/pci.h>
>  #include <linux/version.h>
> @@ -1411,6 +1412,48 @@ static void vmw_remove(struct pci_dev *pdev)
>         vmw_driver_unload(dev);
>  }
>
> +/*
> + * A reboot or power off resets the device, but a kexec doesn't. The device
> + * would keep the object tables, guest-backed objects and command buffers it
> + * was given, all in memory that the next kernel owns, and can write to it,
> + * e.g. when the next kernel unhides the display.
> + *
> + * Only stop the device. User space and the fbdev console can keep calling
> + * into the driver until the kexec; their command buffers aren't submitted
> + * and their fences are signaled with an error.
> + */
> +static void vmw_shutdown(struct pci_dev *pdev)
> +{
> +       struct drm_device *dev = pci_get_drvdata(pdev);
> +       struct vmw_private *vmw = vmw_priv(dev);
> +
> +       if (!kexec_is_in_progress())
> +               return;
> +
> +       vmw_fence_fifo_stop(vmw->fman);
> +       if (vmw->cman)
> +               vmw_cmdbuf_man_stop(vmw->cman);
> +
> +       /*
> +        * Turning command processing off makes the device drop its object
> +        * tables, guest-backed objects and queued command buffers before the
> +        * write returns. The FIFO isn't processed until a driver sets it up
> +        * again. Then restore the saved enable and trace settings, as unload
> +        * does, so the next kernel can use the firmware framebuffer, and read a
> +        * register back so that the writes are done before anything the device
> +        * used is freed.
> +        */
> +       vmw_write(vmw, SVGA_REG_CONFIG_DONE, 0);
> +       vmw_write(vmw, SVGA_REG_ENABLE, vmw->enable_state);
> +       vmw_write(vmw, SVGA_REG_TRACES, vmw->traces_state);
> +       (void)vmw_read(vmw, SVGA_REG_CONFIG_DONE);
> +
> +       if (vmw->cman)
> +               vmw_cmdbuf_man_abandon(vmw->cman);
> +       vmw_fence_fifo_abort(vmw->fman);
> +       vmw_irq_quiesce(vmw);
> +}
> +
>  static void vmw_debugfs_resource_managers_init(struct vmw_private *vmw)
>  {
>         struct drm_minor *minor = vmw->drm.primary;
> @@ -1621,6 +1664,7 @@ static struct pci_driver vmw_pci_driver = {
>         .id_table = vmw_pci_id_list,
>         .probe = vmw_probe,
>         .remove = vmw_remove,
> +       .shutdown = vmw_shutdown,
>         .driver = {
>                 .pm = &vmw_pm_ops
>         }
> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.h b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.h
> index 38bea8abab84..d334254b587d 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.h
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.h
> @@ -539,6 +539,7 @@ struct vmw_private {
>         atomic_t last_read_seqno;
>         struct vmw_fence_manager *fman;
>         uint32_t irq_mask; /* Updates protected by waiter_lock */
> +       bool irq_quiesced; /* Protected by waiter_lock */
>
>         /*
>          * Device state
> @@ -1016,6 +1017,7 @@ bool vmw_cmd_describe(const void *buf, u32 *size, char const **cmd);
>
>  extern int vmw_irq_install(struct vmw_private *dev_priv);
>  extern void vmw_irq_uninstall(struct drm_device *dev);
> +void vmw_irq_quiesce(struct vmw_private *dev_priv);
>  extern bool vmw_seqno_passed(struct vmw_private *dev_priv,
>                                 uint32_t seqno);
>  extern int vmw_fallback_wait(struct vmw_private *dev_priv,
> @@ -1284,6 +1286,8 @@ vmw_cmdbuf_man_create(struct vmw_private *dev_priv);
>  extern int vmw_cmdbuf_set_pool_size(struct vmw_cmdbuf_man *man, size_t size);
>  extern void vmw_cmdbuf_remove_pool(struct vmw_cmdbuf_man *man);
>  extern void vmw_cmdbuf_man_destroy(struct vmw_cmdbuf_man *man);
> +void vmw_cmdbuf_man_stop(struct vmw_cmdbuf_man *man);
> +void vmw_cmdbuf_man_abandon(struct vmw_cmdbuf_man *man);
>  extern int vmw_cmdbuf_idle(struct vmw_cmdbuf_man *man, bool interruptible,
>                            unsigned long timeout);
>  extern void *vmw_cmdbuf_reserve(struct vmw_cmdbuf_man *man, size_t size,
> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_fence.c b/drivers/gpu/drm/vmwgfx/vmwgfx_fence.c
> index 384c6736cf6b..7ffcffcd7495 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_fence.c
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_fence.c
> @@ -15,6 +15,8 @@ struct vmw_fence_manager {
>         spinlock_t lock;
>         struct list_head fence_list;
>         bool fifo_down;
> +       bool hw_stopped;
> +       bool aborted;
>         u64 ctx;
>  };
>
> @@ -103,6 +105,10 @@ static bool vmw_fence_enable_signaling(struct dma_fence *f)
>
>         struct vmw_fence_manager *fman = fman_from_fence(fence);
>         struct vmw_private *dev_priv = fman->dev_priv;
> +
> +       /* vmw_fence_fifo_abort() signals it once the device is stopped. */
> +       if (unlikely(fman->hw_stopped))
> +               return true;
>  check_for_race:
>         seqno = vmw_fence_read(dev_priv);
>         if (seqno - fence->base.seqno < VMW_FENCE_WRAP) {
> @@ -171,6 +177,12 @@ static int vmw_fence_obj_init(struct vmw_fence_manager *fman,
>                 ret = -EBUSY;
>                 goto out_unlock;
>         }
> +       if (unlikely(fman->aborted)) {
> +               INIT_LIST_HEAD(&fence->head);
> +               dma_fence_set_error(&fence->base, -ENODEV);
> +               dma_fence_signal_locked(&fence->base);
> +               goto out_unlock;
> +       }
>         /* This creates an implicit reference to the fence from the fence
>          * manager. It will be dropped when the fence is signaled which is
>          * expected to happen before deletion. The dtor has code to catch
> @@ -210,7 +222,10 @@ u32 vmw_fences_update(struct vmw_fence_manager *fman)
>  {
>         u32 seqno;
>         spin_lock(&fman->lock);
> -       seqno = __vmw_fences_update(fman);
> +       if (unlikely(fman->hw_stopped))
> +               seqno = atomic_read(&fman->dev_priv->last_read_seqno);
> +       else
> +               seqno = __vmw_fences_update(fman);
>         spin_unlock(&fman->lock);
>         return seqno;
>  }
> @@ -390,6 +405,59 @@ void vmw_fence_fifo_down(struct vmw_fence_manager *fman)
>         spin_unlock(&fman->lock);
>  }
>
> +/*
> + * vmw_fence_fifo_stop - stop signaling fence objects from the device's fence
> + * register. Stopping the device clears the register before the device is
> + * done with the work the outstanding fences cover, so it can't be trusted
> + * any more. Call vmw_fence_fifo_abort() once the device is stopped.
> + */
> +void vmw_fence_fifo_stop(struct vmw_fence_manager *fman)
> +{
> +       spin_lock(&fman->lock);
> +       fman->hw_stopped = true;
> +       spin_unlock(&fman->lock);
> +}
> +
> +/*
> + * vmw_fence_fifo_abort - signal all unsignaled fence objects with an error
> + * after the device has been stopped, since it won't signal them. Fences
> + * created after this are signaled with an error right away, and waits for
> + * sequence numbers end.
> + */
> +void vmw_fence_fifo_abort(struct vmw_fence_manager *fman)
> +{
> +       struct vmw_private *dev_priv = fman->dev_priv;
> +       struct vmw_fence_obj *fence, *next_fence;
> +       bool cookie = dma_fence_begin_signalling();
> +
> +       spin_lock(&fman->lock);
> +       WRITE_ONCE(fman->aborted, true);
> +       list_for_each_entry_safe(fence, next_fence, &fman->fence_list, head) {
> +               /* Leave a fence without references to its destructor. */
> +               if (!dma_fence_get_rcu(&fence->base))
> +                       continue;
> +               list_del_init(&fence->head);
> +               if (fence->waiter_added) {
> +                       vmw_seqno_waiter_remove(dev_priv);
> +                       fence->waiter_added = false;
> +               }
> +               /* vmw_fence_enable_signaling() may have signaled it. */
> +               if (!dma_fence_test_signaled_flag(&fence->base)) {
> +                       dma_fence_set_error(&fence->base, -ENODEV);
> +                       dma_fence_signal_locked(&fence->base);
> +               }
> +               dma_fence_put(&fence->base);
> +       }
> +       spin_unlock(&fman->lock);
> +       dma_fence_end_signalling(cookie);
> +       wake_up_all(&dev_priv->fence_queue);
> +}
> +
> +bool vmw_fence_fifo_aborted(struct vmw_fence_manager *fman)
> +{
> +       return READ_ONCE(fman->aborted);
> +}
> +
>  void vmw_fence_fifo_up(struct vmw_fence_manager *fman)
>  {
>         spin_lock(&fman->lock);
> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_fence.h b/drivers/gpu/drm/vmwgfx/vmwgfx_fence.h
> index e897cccae1ae..917f2a859f0a 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_fence.h
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_fence.h
> @@ -91,6 +91,12 @@ extern void vmw_fence_fifo_up(struct vmw_fence_manager *fman);
>
>  extern void vmw_fence_fifo_down(struct vmw_fence_manager *fman);
>
> +void vmw_fence_fifo_stop(struct vmw_fence_manager *fman);
> +
> +void vmw_fence_fifo_abort(struct vmw_fence_manager *fman);
> +
> +bool vmw_fence_fifo_aborted(struct vmw_fence_manager *fman);
> +
>  extern int vmw_fence_obj_wait_ioctl(struct drm_device *dev, void *data,
>                                     struct drm_file *file_priv);
>
> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_irq.c b/drivers/gpu/drm/vmwgfx/vmwgfx_irq.c
> index 05773eb394d3..231d3830ab4b 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_irq.c
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_irq.c
> @@ -129,6 +129,10 @@ bool vmw_seqno_passed(struct vmw_private *dev_priv,
>         bool ret;
>         u32 last_read_seqno = atomic_read_acquire(&dev_priv->last_read_seqno);
>
> +       /* The device was stopped and won't process anything any more. */
> +       if (vmw_fence_fifo_aborted(dev_priv->fman))
> +               return true;
> +
>         if (last_read_seqno - seqno < VMW_FENCE_WRAP)
>                 return true;
>
> @@ -236,7 +240,7 @@ bool vmw_generic_waiter_add(struct vmw_private *dev_priv,
>         bool hw_programmed = false;
>
>         spin_lock(&dev_priv->waiter_lock);
> -       if ((*waiter_count)++ == 0) {
> +       if ((*waiter_count)++ == 0 && !dev_priv->irq_quiesced) {
>                 vmw_irq_status_write(dev_priv, flag);
>                 dev_priv->irq_mask |= flag;
>                 vmw_write(dev_priv, SVGA_REG_IRQMASK, dev_priv->irq_mask);
> @@ -294,6 +298,41 @@ static void vmw_irq_preinstall(struct drm_device *dev)
>         vmw_irq_status_write(dev_priv, status);
>  }
>
> +/**
> + * vmw_irq_quiesce - Mask all device interrupts and clear the latched ones.
> + *
> + * @dev_priv: Pointer to the device private structure.
> + *
> + * Leaves the device interrupts masked, so that the device doesn't raise one
> + * for whoever uses it next, and waits for running handlers to finish. Waiters
> + * added later don't unmask them. Unlike vmw_irq_uninstall(), the handlers
> + * stay installed.
> + */
> +void vmw_irq_quiesce(struct vmw_private *dev_priv)
> +{
> +       u32 i;
> +
> +       if (!(dev_priv->capabilities & SVGA_CAP_IRQMASK))
> +               return;
> +
> +       spin_lock(&dev_priv->waiter_lock);
> +       dev_priv->irq_quiesced = true;
> +       dev_priv->irq_mask = 0;
> +       vmw_write(dev_priv, SVGA_REG_IRQMASK, 0);
> +       spin_unlock(&dev_priv->waiter_lock);
> +
> +       /*
> +        * Clear the status the device latched. The status bits are write 1 to
> +        * clear and reading the SVGA2 status port only returns unmasked ones.
> +        */
> +       vmw_irq_status_write(dev_priv, ~0U);
> +       /* Make sure the writes are done before waiting for the handlers. */
> +       (void)vmw_irq_status_read(dev_priv);
> +
> +       for (i = 0; i < dev_priv->num_irq_vectors; ++i)
> +               synchronize_irq(dev_priv->irqs[i]);
> +}
> +
>  void vmw_irq_uninstall(struct drm_device *dev)
>  {
>         struct vmw_private *dev_priv = vmw_priv(dev);
> --
> 2.53.0
>
