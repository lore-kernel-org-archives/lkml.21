Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797777208;
	b=mX2KNP/f/wuqiWPyTE3kccrPA9aYElD/46lz9TXtAykvLwFJWjTzVqTq2Idi0HPJbNQW
	 CjenVybCBsgtw6Sc0c6opktUgxgW/Gt8xbJT36E3FfgIlLVvLS6PZAunmFphShAMwUb8n
	 m47Bxa5K79PMr2Gxf3ufRH6YDc/ZbhCsQkCwXIBYPdGJ1uqTxQ/hGY94euRVR1BKmjwmP
	 Ux/qCgtc0J8cuWbHK6fCqP60WXjmGH3abKmC6t7Pk09Wxm6wAuJXbEe2oEMN5n6SrQd7v
	 wVz41htyT2EHqx5534p6BL9ZxrwI7brvaEkAy03xUiExxcYgQhZ0xZJABD8letw0I/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xAjzrJgMjUI5TF6dHeR9O5Jaf5cDA5HXDQACKhnpic0=;
	b=YrFhhrgIChydTdXXaFxfPx7+R9BhErTHeHY5hDqmHhdI7xMLgI5g8v4HqxzqK8vmAl85
	 sEWf3A7HCqNepV8PGMTKgMZ+22nyW/c/x4Wo7IR5JN6QddMiT55P5eSF+bZjaUvKlO49u
	 rkqDn6ONmEBnL1krpcQwgaugOtH7URLb5oEe6AzbmeQZ1qa/xUYAebcPAQTh1Ki+hS/Hd
	 d4lK6P7AwH12iiw1ag6aclQideZUO0CGQt7mQJaHp9p8gmgc3iPUaYAe9dlTue99m15V+
	 TWyngHvSCmvIbU6f9jNfMdvLl8TKwwLiShD5KrFdUzBGkRucQBEm7aja6iBYRglBJZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orSGwTtu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711B1606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 711B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orSGwTtu
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-681e52d248bso430393d50.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:33:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797777207; cv=none;
        d=google.com; s=arc-20260327;
        b=eU1XcFyYiiF2rsWqbgEJE7DBim44TPDFQnrj+9/g6s9cxMm/p4hLJZutjAbkX5VeEz
         kkRXB4V4WjZNM7H4YeBcLIcvaqzqOXEp7gpwZCt5Kl3JQ9ru0k75oGo6ML+zDqCMIFdD
         AQx9inox01eopiaUpjHPNKOBYZItmpLfpunuj2hMQqSemlKGhUh1dNQmG/QufBaNNOLx
         TyhnL3QuZgbdkJknrIyIYwy4CC3ynl5AgJaVa/2qi2z08AHZ3HGNQXt9J0qcnHsJiMQR
         DZFOf8W7hwNpFd+XNJ4x2XozwXIwK5V+VDWAcg3mlZQan7+YzYhFJqjL/S7kiCRhGRsA
         +KlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xAjzrJgMjUI5TF6dHeR9O5Jaf5cDA5HXDQACKhnpic0=;
        fh=6Ir5qbU6mI1lZRro4LnLbA8zgrne7BFKHuFhWP5Ko1g=;
        b=AUQWoelgfRCyUBCQlPTzHhhVwx2K/aE+rgsAcWqxPXwctrnpjIh9vabmiXnV6Df5Hs
         bNeDaYEIgm6Ha7bk0BqQMblYXxbVO7jGnk0WF2GYW/ttuwfCIgmXJYaUmlgUBKuuDTQH
         eEaJW36tguM9H8wlSl8XZwDyoU3Mw3t0Sy3basb3S46D8fvyoGWWv2f0D7mXn4R1kcW2
         d6hY1qRwGLQziLZ+qeRTgBok9OBOrUuIhzpUagqmDQ079ZgEm7ZfSrGpQ7Zesyv7JubA
         4SyHyjNhjK/Cx+mUwbSS1z6zCh8CCWmD5jaAYoXF7xNjSXYJX8l0ecFVzehq9wDRcDw9
         DPng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777207; x=1798382007; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xAjzrJgMjUI5TF6dHeR9O5Jaf5cDA5HXDQACKhnpic0=;
        b=orSGwTtuLa6+YY9+nIduUPBMgdsZs5pYmiyor3YzFhVMXeAwpLUucl3GiD8L9HbmUL
         nbxxgRAYoPCSiR9UydhNZqGR1kYyraRCrSMJu+nAlqgtVLky1IuGHNjG0YzuQuwXYtct
         4OdfN4V7yIBzDEU8wX0pXUrVFqx9eHPIbCLSWtUmW9bpgRqb//60ONHXTApSv44qFyM9
         seZcDLM5qiNK2tKWW6CHC8Y3uzm/1If8BeG++nHAB76zqf/MnUPUHEcscQemtC5xw5R3
         KFN8XxDICjOLCa+OZsErHvm85bfDx2IwKvR+nKY8cK73r36KtazvKMXayYh/ZsNNgdfD
         /KVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777207; x=1798382007;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xAjzrJgMjUI5TF6dHeR9O5Jaf5cDA5HXDQACKhnpic0=;
        b=hoFqjIGzCvBpkXW7UKJ5d1Ca5e9lNjclusCtLbUTeJdeMjSUty/ua9ZayW2nZXehl4
         OsWg3+8hfCKTdbOsp1mJeXtWEnuBqjAmH+OrIW5F8eICvoZZOiNU/5CGBgBz/bIwMg4V
         BwrbDgYexZSgeugyMSNr18wGKZv7NojroGq0bTmb7S0dCYdsYBAFAbTuAoswpFFErup1
         iGgy1+MfG/WMRw8f9egVX+KP3Bc7FAfSt1S7uNggvjUQn2OtHY+wkHytDiDUdYuHb8df
         MB2tRtyLd6tA14c1M0VqnPDdHCgpQtGbz+OUoQI2QatNWVLPqFgeyPUndq/uYX8boZmI
         OkjA==
X-Forwarded-Encrypted: i=1; AL+hErHMHO+HURmErkXI4hUZno4tuEmb1M392cPcxHAieqYudmvFzBiVbvPjMLtZ7gVH6x5sb6EwTJoXQ9NPItA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcPbE5RAd6fnAkvNt0xln5OdC/RSnS2P8zgcA8TQUzEwNEbhBr
	/vdBSn/3AJiGDxmWm8TV16hQFUiu12N73uZPL7J4Fu9gvvY6aEzpyHmJswdq4Mv5JrrUNQpw4Od
	EdYnWDUC6j+vhLkloWucqxYOByn6rq3IM4Ntg
X-Gm-Gg: AZFdTZd2MAmbNcLU3SDkJWAG5zDtfQdtbMbXJ7rvcWWcQETxH+WQAA+mfYd+6dClkLP
	mszc73AQf3mxQwrahDmZCUxsS6biDg0UnYdajnTp81CU9tE0pAEkRtqsPDRgWVYxjrMsGXRUkp5
	ZY8yw8kAEuVabRFO/kJDL+lY55iE6m+NIdI2L/FUSs++2Kh2RpST+hZRFpmxKmrmmaB39KX90Or
	eq8ACifhszVw6BqKM6psH8Ywvp4FawYRsdoF/+gvFZ+qGhwwwXcyZfpRGbffNd9t4lehQ+Jm9BY
	nYOqT256E6nUMJ2fpXhVkwhX6BuaARBpsqabNhcnIH4jsUPl5FRzTqvkV8Vl/fQfLDOLfRCkNdx
	HSd8KfMhO7ywfXGkg2fFvybQiBD1CW7kcoYls5AOdH5x6UA5G2sGFDawkI+Lf
X-Received: by 2002:a05:690e:13c7:b0:681:d666:b1cc with SMTP id
 956f58d0204a3-681d9ee7926mr1100758d50.108.1797777207398; Sun, 20 Dec 2026
 06:33:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com>
In-Reply-To: <20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 20 Dec 2026 23:33:16 +0900
X-Gm-Features: Aa3M54o1QoKt3hEPP3sU2-bUr5Vpw03VC8Za_idAXsiuokjN86C5bruyt14CNXY
Message-ID: <CAKbEznvSGVet-2BCEsZXC_wKGbcJeNBQu0mmwLXfONzyVYDVTw@mail.gmail.com>
Subject: Re: [PATCH v4] drm/imagination: re-check firmware idle state before
 runtime suspend
To: Baihui Liang <liangbaihui@linux.spacemit.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Brajesh.Gupta@imgtec.com
Content-Type: text/plain; charset="UTF-8"

Hi all,

> @@ -1469,19 +1470,38 @@ static void pvr_remove(struct platform_device *plat_dev)
>         struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
>         struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
>
> +       pm_runtime_disable(drm_dev->dev);
> +
>         WARN_ON(!xa_empty(&pvr_dev->job_ids));
>         WARN_ON(!xa_empty(&pvr_dev->free_list_ids));
>
> -       xa_destroy(&pvr_dev->job_ids);
> -       xa_destroy(&pvr_dev->free_list_ids);
> +       /*
> +        * Power the device off before teardown. If this fails the IRQ may remain
> +        * enabled and its handler can still process firmware commands and look
> +        * up free-list IDs, so the ID arrays must outlive pvr_device_fini(),
> +        * which releases the IRQ.
> +        */
> +       if (!pm_runtime_status_suspended(drm_dev->dev)) {
> +               int err = pvr_power_device_off(pvr_dev);
> +
> +               if (!err)
> +                       pm_runtime_set_suspended(drm_dev->dev);
> +               else
> +                       drm_err(drm_dev, "Failed to power the device off (%d)\n", err);
> +       }
>
> -       pm_runtime_suspend(drm_dev->dev);
>         pvr_device_fini(pvr_dev);
>         drm_dev_unplug(drm_dev);
>         pvr_watchdog_fini(pvr_dev);
>         pvr_queue_device_fini(pvr_dev);
>         pvr_context_device_fini(pvr_dev);
>         pvr_power_domains_fini(pvr_dev);
> +
> +       /* The IRQ is gone now, so the handlers can no longer look these up. */
> +       xa_destroy(&pvr_dev->job_ids);
> +       xa_destroy(&pvr_dev->free_list_ids);
> +
> +       pm_runtime_enable(drm_dev->dev);
>  }

Looking at it again, pvr_remove() seems to have been wrong from the
start. It should stop all users first, then power off, then release
resources: resources are still used while stopping users and powering
off, and the HW must not be in use when it's powered off. sashiko's
High seems to point at the same thing.

Currently the power-off comes first. As sashiko mentioned, the IRQ
thread and the watchdog should probably be stopped before it. For the
watchdog, I think moving pvr_watchdog_fini() before the power-off
would do. Does that sound right? I'm not sure about the rest.


> +pvr_power_device_off(struct pvr_device *pvr_dev)
>  {
> -       struct platform_device *plat_dev = to_platform_device(dev);
> -       struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
> -       struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
> -       int err = 0;
> +       struct drm_device *drm_dev = from_pvr_device(pvr_dev);
> +       int err;
>         int idx;
>
>         if (!drm_dev_enter(drm_dev, &idx))
> @@ -381,17 +383,38 @@ pvr_power_device_suspend(struct device *dev)
>         if (READ_ONCE(pvr_dev->fw_dev.initialised)) {
>                 err = pvr_power_fw_disable(pvr_dev, false, true);
>                 if (err)
> -                       goto err_drm_dev_exit;
> +                       goto out;
>         }
>
>         err = pvr_dev->device_data->pwr_ops->power_off(pvr_dev);
>
> -err_drm_dev_exit:
> +out:
>         drm_dev_exit(idx);
>
>         return err;
>  }

As far as I understand, drm_dev_register/unplug() expose the device
to userspace and pair with probe/remove. drm_dev_enter/exit() seem to
be the guard used within that window, by paths like ioctls and
runtime PM callbacks.

pvr_remove() does the unplug itself, so it has no reason to take that
guard. So how about keeping pvr_power_device_off() as a plain HW power-off
without enter/exit?

> +int
> +pvr_power_device_suspend(struct device *dev)
> +{
> +       struct platform_device *plat_dev = to_platform_device(dev);
> +       struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
> +       struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
> +
> +       if (!pvr_power_is_idle(pvr_dev)) {
> +               /*
> +                * The firmware has not drained the GPU yet. Refresh last_busy so
> +                * the PM core reschedules the autosuspend and retries this callback
> +                * until the firmware becomes idle.
> +                */
> +               pm_runtime_mark_last_busy(dev);
> +
> +               return -EBUSY;
> +       }
> +
> +       return pvr_power_device_off(pvr_dev);
> +}

The enter/exit pair could stay here as in v3. That would also put the
idle check inside the guard and resolve sashiko's Medium?


-- 
Thanks,
Gyeyoung
