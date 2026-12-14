Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232142;
	b=qdcBk/MVREIlRmy2PcjecbcSDNV7ux0wRkhEz06NlEqJc9Xk8a3PRgjT8uWFAYgh+PO7
	 /hKxtm5p0GDE7dbWI0PPwJ86iFPT5Ex0NB0WqBRlbh8P5Xt2QOkgJThBiCFPrrTrGp7qM
	 b9sBkkMU3HpGy9z0ZDvFp4lkzH+5iKn0sQeyDFPxxeM7BQmvR+6Ja8C4KhdSGj75SLfBZ
	 13hEoUy/BCAx7xlixN4D74FWUA5yC7YM1EBArUsP3K75DvjATeeHp2awziqHAthafabEf
	 n7IYmPSEeo1+m5X5wEayd0Uhv5e7BK8tw859bcTBqM6ce2LV+ouDe8FXFFEl4Dtte1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TO7fIC55uG4Xy4JjS21uZxodcwqYnKAnR1EKvpQrm2w=;
	b=Mdg/8ELcfLj/TjDwAuXqgYmUvhnxJQ5SUNR3txAzx8inqr0LvjF7+dJWy5ATYIYClEPn
	 qG4PsrCPM4NJ3NuDW7HrNn1dYWINZ4P2nWZQ8k6A2N2O9yCKZoxaLVR6jCZtNESnd+tat
	 TYoImZgGHl6h2ERIZHLnL96BTZJh/1rYO5JBo0YjfJNG2E1g1i61455PYwP2e3PQEz7k6
	 AOw3VBpFLxiB006Pi6SwsjL0EBoq8pWhgV69fEuTQXgXYKnmHtA+LSzMhVFRwSKHNhQnj
	 WvpTuvR7chwzJKfWAvGr7KEqZJ71+m6QxVLg4mOe23htEomLQTcv0i7xdktEDX4HgXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOKvrd07;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6CB606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6CB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOKvrd07
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4b28d7c729fso1863320b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232141; x=1797836941; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TO7fIC55uG4Xy4JjS21uZxodcwqYnKAnR1EKvpQrm2w=;
        b=sOKvrd07nbwy6yeMNpRi6kpQeQkekxMHcAmhcm5S3Cf+G/9/YXuiph9SLUX+Xwa/27
         kunGoGDNjazFW1Ch0Fs2cOy6lB5dV8TyGqCWSVVFWCotJugrRhcG4xNJbdX/Ie/MH6BK
         5WUdh+VC7t7W5jSAqqwC3uU7hvK1yuVD6aYo00+wO84ixoDIWFuFq9smCcIGfUe1zjny
         ZPQe4hxlLDPLe2qhvLn2TGx6QgofoTOFCqLybcVtmTJRWh4MuH2v3+RtQoCvY92I8vOC
         IlCY3CjgGUSkIYaewX3Px2BsxtRUpKQyOsnzPsUov5FjrJ1UovL2NW5sWCgxjlDl6GRi
         RScg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232141; x=1797836941;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TO7fIC55uG4Xy4JjS21uZxodcwqYnKAnR1EKvpQrm2w=;
        b=Z4/8SMxoaHA9xvRnBtlL3wFYdWF1DCBaXvl+/zaf4qvFmvRSi3NeGS4L3Rm7CKuobO
         ErofBHl/nAOPe6S7jsQIiFrWcCyl23YhCFDK7FdiO1b6/HTxBLjCRg+i+ncmDLlXcZIM
         TXSWMOoiUNtd4FRMpaCJEdeC/TyfQCwNmqdHO2xKRZ0Yibsyc/uwFhlTSW7OdELJN+Gp
         BKLC97etre3SqcInRhysL3Y5YvBNLkfwazXI5l38BRwWbSVkjV0JVOwr4BY56SBZcoNJ
         iCV08PxB2Ie6eawomQHDxeLdGhIt6mhvAIbCq9wY0XK1ynwfUv4lBxELMwrRPRnfyn2t
         q5Dg==
X-Forwarded-Encrypted: i=1; AL+hErF9UVsLQvRr2jak3HdX8jsVywVIvxgvt9zBy4laDbpKzVmtdaNrRQbC1nfUCK1mDGagC0EUnqpNBHRn294=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tMUkO42/OvirKA75bgvoW5YM1tJi+I4aWBDZQGOnSAoRSl/ye
	ybnlKTN0fg1tpPFVHn6VshXp3NLgna0ieGepEmZcEUdhYMr4k0m8RfdFPzwQGBj8xcXVvg==
X-Gm-Gg: AZFdTZdDHDc/nrAy8cOT8E70qP2+jJmi9dgubXXW3lFoqRJJahxUgOqPli07tLAfn8f
	6+JK7GetccGCOGZcYX0M02WUtvcgkxGFXdIBCUxJ+Cf7dDAh0oE2Hr2xr2+IdvX1r9zFETItQmc
	Ot/5mnohsquZE7SaDaZN3u55sGuidxo7/MLhPioyFQ2zSLRnns/7YqNU7NKI8V+zHWRIlx+2zN+
	2TfoxY5A2KBNsjxAqXkku9b5B0qjsn74bCiTNtWHLZQmkdg7p3ZlJxEexpxXU/GqwfhSkro1e+Q
	7TSvDUT3tHJ5KPL/5B+y/Ih8RnrxqdajGm+YV35/2EGVyjm2a1+H+cZxewQTwEZtbLJFOsf3j+w
	Sr7aRPDyVyiUhlsRRr+5b30LsGrREKNgN17VPrfXtpPLejoY/mmtAokQtMHfz0v0uThNL2akcqK
	Rra/xr9s6nud5ZbDK23utQWoh3RUhCV8Kqea0pQLEBl6ZjDBknU0m54mYqqrRl2YluvV6F0+oE2
	BFAyx3qMUNSHmpzwoJS+7BlKBfnG6iH+KncYZ15D0mVes1xuknU9IxeIEmxruALKBK1e+atcR0h
	K9mccsI6GpQdKt4G34mm3fh0v1YVsJ/kVx5pJn+mWvxVNuxkosFQyHBzI1FlD1pM2sXechooPbQ
	PkngPsasLNyBXumbhyPmpxmemsHfjf4MDNh+vYSUb/qFL5uWfcoU+Y6jk
X-Received: by 2002:a05:6808:23c7:b0:57f:4406:a220 with SMTP id 5614622812f47-57fedbeb789mr6378292b6e.34.1797232140851;
        Sun, 13 Dec 2026 23:09:00 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe70bdff7sm5154745b6e.4.2026.12.13.23.08.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:09:00 -0800 (PST)
Date: Mon, 14 Dec 2026 08:08:54 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: luob87709@gmail.com
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ublk: prevent starting a device after deletion begins
Message-ID: <ax-WBpzO1NsRx0WG@fedora-laptop>
References: <20261214033358.494-1-luob87709@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214033358.494-1-luob87709@gmail.com>

On Mon, Dec 14, 2026 at 11:33:58AM +0800, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> In ublk_ctrl_del_dev(), UB_STATE_DELETED is claimed atomically before
> calling ublk_remove(), which runs ublk_stop_dev() and then
> cdev_device_del(). When no server holds /dev/ublkcN open at the time
> ublk_stop_dev() runs, ublk_get_ch_file() returns NULL so
> UB_STATE_STOPPING is not set and nr_queue_ready waiters are not woken.
> 
> Before cdev_device_del() finishes unregistering the character device, a
> concurrent open() on /dev/ublkcN can succeed while pinning ub->cdev_dev
> via cdev_get(). After DEL_DEV_ASYNC returns 0 and removes /dev/ublkcN,
> that server can still submit FETCH requests and issue
> UBLK_U_CMD_START_DEV. Because ublk_ctrl_start_dev() checks
> UB_STATE_STOPPING but not UB_STATE_DELETED, it allocates and calls
> add_disk() for /dev/ublkbN on an already-deleted device.
> 
> With UBLK_F_USER_RECOVERY, closing /dev/ublkcN then leaves /dev/ublkbN
> live in UBLK_S_DEV_QUIESCED while /dev/ublkcN is already gone (making
> recovery impossible) and UB_STATE_DELETED is already set (causing any
> subsequent synchronous UBLK_U_CMD_DEL_DEV to skip ublk_remove() and wait
> indefinitely for ublk_idr_freed()). For UBLK_F_UNPRIVILEGED_DEV,
> unprivileged_ublks_added has also already been decremented. Similarly,
> if UBLK_U_CMD_START_DEV or UBLK_U_CMD_END_USER_RECOVERY is already
> sleeping in ublk_wait_dev_ready_and_lock() when DEL_DEV runs with no
> server attached, ublk_stop_dev() returns without waking nr_queue_ready,
> leaving both the waiter and DEL_DEV blocked.
> 
> Fix this by:
>  - Unconditionally waking ub->nr_queue_ready in ublk_stop_dev() even
>    when no char file is attached.
>  - Including UB_STATE_DELETED in ublk_dev_ready_or_stopping(), checking
>    UB_STATE_DELETED under ub->mutex in ublk_wait_dev_ready_and_lock() to
>    return -ENODEV, and propagating that error from ublk_ctrl_start_dev()
>    and ublk_ctrl_end_recovery().
> 
> Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
> Changes in v2:
> - Drop the UB_STATE_DELETED checks in ublk_ch_open() and
>   ublk_ctrl_start_recovery() (as suggested by Ming Lei).
> - Wake ub->nr_queue_ready unconditionally in ublk_stop_dev().
> - Move the UB_STATE_DELETED check into ublk_wait_dev_ready_and_lock()
>   returning -ENODEV and propagate its return value in both callers
>   (ublk_ctrl_start_dev() and ublk_ctrl_end_recovery()).

Looks fine:

Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Thanks,
Ming
