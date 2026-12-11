Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982679;
	b=xsHZvNUN66gXC9KqAQNIUZRCSC1YVuRHCwui0o25wgqbstS4SNcAaGt+9UBdnV4zdGIO
	 Cp4d2V1I3X6n8728tcsO7iO8beqylqOFvvprv9kHK20NKhvbZ8md1ZfAkOBCXtqt0gLT1
	 cVi3IrTRmTsx5rGvl1KyhISs4aG/wKkC6im+m2laM2alsnM9DYRPLl0t4MhkwwDMoeqHy
	 RIHieorSAsUU12T0swBUeN2YoMiu722SNBqNdsYz2L4MAFbRt8tfXdt0xXDGh1x9/VwNf
	 Rd5UEAGUP+zdnMuIsiFm8aTof8CyB1HDnl5VDTFm+WrcBaM2gv4l1+l3A2xTpuDXh1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982679;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=FYZ7QEe35LFzrsoYaKEof/3GbvSmZCxZOJXc5R8L0G0=;
	b=nYwnyLWGghV0X9Yk6q9j62e3HD9yv1w10yyjTNBxRmBD50n7h3qcdAupo9036s5zPUpI
	 FwibaZ0Ji07VHHbXOdZc176Eh8bX+zUjDfzmMPZOhv8QNuCP6+lYwyPvN0dwWRsZan9d/
	 GqCGd9adYABC7kNskkXetHTP71KJgC9qThEUOQuPALRN6ZQ90EDGmjSnk4mrwCfIKf5j2
	 nFtnL/QejUkIixgH88cMHTrYjuqj+CaHPmVG3XNuCViDWbyk+NmMqZr02JmDWOAj3Mu04
	 wpP04Lq/GwuSiJ1tmtqMLhE9lt05UkSEcHKileczdXDVUuD8WkxeUwIPWOgLQzOMG1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HhIxY9E+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDBA606A68A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BDBA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HhIxY9E+
Received: from [IPv6:::1] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: lst@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 266A42020F7;
	Fri, 11 Dec 2026 10:51:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796982676;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FYZ7QEe35LFzrsoYaKEof/3GbvSmZCxZOJXc5R8L0G0=;
	b=HhIxY9E+BzA05bXUxSj0zuDOQ7pUFVGSVA9rY9DfNWdxciOSU6oYizPqtWpVOHH9vpNbh3
	VE10PYgan8M9nSW57Q5zWFKoE763hVAzCXy9pER8Ov9AqLoeGmcd/xEuebt78AbQd+mvaW
	oCdDu1E/FGEVWg72PDg/xb9AmEWoCcK1aZngmfBJnsFDvUjMpq/0W/URIGUx/Fy8LMrfHd
	Bz8cTvK1drVRa4CzmG2q/8PNGOHQlMVH6MjYm+kLmDdI7ElbyQp9yJaiXLhhw/Ln6PXgHl
	9QunRIbT+uyAOw8rv0Q8tq6FI0zFLt8YLRk/2VQDbuNlhVnkS8M7gUDrkGw+7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796982676;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FYZ7QEe35LFzrsoYaKEof/3GbvSmZCxZOJXc5R8L0G0=;
	b=FEfwoTEwDZBLF3IJJla/yhWZDZgrsaWBhm3x3z4AF4h2aj6vQcfiNGCjpDkWS1XuWQ5SAh
	wN5AU2K8juB4aikxEsR0UTL7qbcpWNjgJLt+9/8Mw+2s7e8+G6OFRbAlUbSwZLfcgSe2Q1
	HPOgT1kRy7yHCiZOorHQJQAuMpx8jsiC23n8w8JNJglVgedp8ZCF0sqnWuYu08D96YFqVo
	SU+iCLLJVC9qFMm4E32ODHU40+B7pezlL6K2WkpAblThe60MQB+ZJzMi2TZPd5/A6JtQn0
	U5RVvzjaTsTz3CbTOrUfir/gOLKQWhcoLPU0GonHOtV7t2Fob6n7SRJ2RP8zyQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=lst@pengutronix.de smtp.mailfrom=l.stach@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796982676; a=rsa-sha256;
	cv=none;
	b=Op89PUIV//heHgEyuKQpvjc5HrEmb4ZjESn6yQp3gyTDoQyCJDEmupQZZdjP6tAF5JY8zN
	A9wZTxHEhrwa2gnaZPEBswum1/j3E5X6eBWdnWhlEwVt9S8uGeThDrFz5koiDiHDZ7BYYX
	qNerHoJlowa+klNMX0zNX/s9HwLN4LRms96iTM8HQVXCDIpW2ngJ0VSLn68Ymr6CGJeStB
	0TK4WFqHQPVRMU8qhZN4PkuIajpu6WmrdpTo+vDs5OIdEpCh8tyyAQgCjYmfciiA+s+Nuk
	jLkFF2hOiGwEEP7Fu5707j6N4QFShRvqt5Ptr985oYmn/drzlfzq54Jm1pALAA==
Message-ID: <0efd463c05e57955f8e5790563c155dfdd247f74.camel@pengutronix.de>
Subject: Re: [PATCH 5/7] drm/etnaviv: Change the GPU clock between jobs
From: Lucas Stach <l.stach@pengutronix.de>
To: Christian Gmeiner <christian.gmeiner@gmail.com>, Russell King	
 <linux+etnaviv@armlinux.org.uk>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard	 <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Christian
 Gmeiner	 <cgmeiner@igalia.com>, stable+noautosel@kernel.org
Date: Fri, 11 Dec 2026 10:51:15 +0100
In-Reply-To: <20261120-etnaviv-gpu-freq-trace-v1-5-445fc6eacddf@igalia.com>
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
	 <20261120-etnaviv-gpu-freq-trace-v1-5-445fc6eacddf@igalia.com>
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

Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> From: Christian Gmeiner <cgmeiner@igalia.com>
>=20
> Thermal throttling changes the core clock while a job is running. This
> can hang the GPU. On a GC7000 rev 6009 I toggled the cooling state
> every 200 ms during glmark2 runs and got 25 hang recoveries in 24 runs.
> With this change I got none in 34 runs.
>=20
> Hold back new jobs in etnaviv_gpu_submit(..) and wait for the queued
> ones before changing the clock. A hang recovery counts the dropped
> jobs as completed, so it ends the wait too. If the GPU suspends while
> we wait, the resume applies the new scale.
>=20
> The wait gives up after one job timeout. Then the clock changes while
> a job is running, as it did before. The timeout is needed because a
> hang recovery stops the scheduler, which waits for the run_job work,
> and this work can be the job held back in etnaviv_gpu_submit(..).
>=20
> drm_sched_wqueue_stop(..) is no alternative. The hang recovery uses
> the same pause_submit flag and resubmits jobs without looking at it.
>=20
> A cooling request now blocks until the GPU is drained, up to one job
> timeout, and with it the thermal zone if a governor made the request.
> The held back submit blocks the scheduler workqueue, which also cleans
> up finished jobs. So the IRQ handler wakes the waiting clock change
> itself.
>=20
Why can't this whole thing reuse the event/etnaviv_sync_point machinery
used by the perfmon samplers, where we already have a clean way to stop
the GPU between jobs, do some things and then restart processing?

Regards,
Lucas

> Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
> Cc: <stable+noautosel@kernel.org> # needs store_release_wake_up(..)
> Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 51 +++++++++++++++++++++++++++++=
+++++-
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.h |  1 +
>  2 files changed, 51 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index c819f5fc4418..9b112d053abd 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> @@ -1452,6 +1452,14 @@ struct dma_fence *etnaviv_gpu_submit(struct etnavi=
v_gem_submit *submit)
> =20
>  	mutex_lock(&gpu->lock);
> =20
> +	/* a clock change waits for the queued jobs, don't add new ones */
> +	while (gpu->clock_change_pending) {
> +		mutex_unlock(&gpu->lock);
> +		wait_var_event(&gpu->clock_change_pending,
> +			       !READ_ONCE(gpu->clock_change_pending));
> +		mutex_lock(&gpu->lock);
> +	}
> +
>  	gpu_fence =3D etnaviv_gpu_fence_alloc(gpu);
>  	if (!gpu_fence) {
>  		for (i =3D 0; i < nr_events; i++)
> @@ -1542,6 +1550,13 @@ void etnaviv_gpu_recover_hang(struct etnaviv_gem_s=
ubmit *submit)
>  		event_free(gpu, i);
>  	spin_unlock(&gpu->event_spinlock);
> =20
> +	/*
> +	 * The dropped jobs never complete, count them as completed so a clock
> +	 * change does not wait for them. Resubmitted jobs get new fences.
> +	 */
> +	WRITE_ONCE(gpu->completed_fence, gpu->next_fence);
> +	wake_up_all(&gpu->fence_event);
> +
>  	etnaviv_gpu_hw_init(gpu);
> =20
>  	mutex_unlock(&gpu->lock);
> @@ -1652,12 +1667,20 @@ static irqreturn_t irq_handler(int irq, void *dat=
a)
>  			 * we can end up processing event 0 first, then 1.
>  			 */
>  			if (fence_after(fence->seqno, gpu->completed_fence))
> -				gpu->completed_fence =3D fence->seqno;
> +				WRITE_ONCE(gpu->completed_fence, fence->seqno);
>  			dma_fence_signal_timestamp(fence, now);
> =20
>  			event_free(gpu, event);
>  		}
> =20
> +		/*
> +		 * A clock change waits on fence_event for the queued jobs.
> +		 * Job cleanup wakes it, but a submit held back for the clock
> +		 * change blocks the ordered scheduler workqueue and with it
> +		 * the cleanup. So wake it from here as well.
> +		 */
> +		wake_up_all(&gpu->fence_event);
> +
>  		ret =3D IRQ_HANDLED;
>  	}
> =20
> @@ -1789,6 +1812,7 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_co=
oling_device *cdev,
>  				  unsigned long state)
>  {
>  	struct etnaviv_gpu *gpu =3D cdev->devdata;
> +	u32 fence;
> =20
>  	mutex_lock(&gpu->lock);
>  	if (state =3D=3D gpu->freq_scale) {
> @@ -1798,8 +1822,33 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_c=
ooling_device *cdev,
> =20
>  	gpu->freq_scale =3D state;
>  	/* a suspended or not yet reset GPU picks up freq_scale later */
> +	if (gpu->state < ETNA_GPU_STATE_RESET) {
> +		mutex_unlock(&gpu->lock);
> +		return 0;
> +	}
> +
> +	/*
> +	 * Change the clock between jobs: hold back new jobs and wait for the
> +	 * queued ones, as a job that runs across a clock change can hang the
> +	 * GPU. The wait must be bounded: a hang recovery stops the scheduler,
> +	 * which waits for the job held back in etnaviv_gpu_submit(), and that
> +	 * job waits for the clock change. So give up after one job timeout and
> +	 * change the clock anyway.
> +	 */
> +	WRITE_ONCE(gpu->clock_change_pending, true);
> +	fence =3D gpu->next_fence;
> +	mutex_unlock(&gpu->lock);
> +
> +	if (!wait_event_timeout(gpu->fence_event,
> +				!fence_after(fence, READ_ONCE(gpu->completed_fence)),
> +				gpu->sched.timeout))
> +		dev_dbg(gpu->dev, "clock change while jobs are running\n");
> +
> +	mutex_lock(&gpu->lock);
> +	/* the GPU may have suspended while waiting, the resume applies it */
>  	if (gpu->state >=3D ETNA_GPU_STATE_RESET)
>  		etnaviv_gpu_update_clock(gpu);
> +	store_release_wake_up(&gpu->clock_change_pending, false);
>  	mutex_unlock(&gpu->lock);
> =20
>  	return 0;
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.h
> index e89d591d7404..dddeabce6eb4 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
> @@ -136,6 +136,7 @@ struct etnaviv_gpu {
>  	u32 next_fence;
>  	u32 completed_fence;
>  	wait_queue_head_t fence_event;
> +	bool clock_change_pending;
>  	u64 fence_context;
>  	spinlock_t fence_spinlock;
> =20
