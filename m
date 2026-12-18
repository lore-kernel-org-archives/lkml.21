Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578623;
	b=xOCB/sCcUOAjt1a/rQ2RcSaFEjmRCNWLiM16UHYx8gPxkTc8yEIZLWk/Q7dIoIYFn2WL
	 xUS6RVeMYrZnU2k//VirQa/e2awaGuuDu1yhFgctqbgwRiMizwZDCd8RA1od68jUs9TD8
	 3smzteS/7MZU/SKonAA5drPc0qZ6WN3h4kYVKYLGs6+1hChYJyuCvef38laR8rE0uUZ4t
	 iXtvBI/Jc8KamDTahdfGg92HNQKZB6AizaNybDp963GeNOxFwAHYDrksV33qZmeW0sTJ/
	 uUiD4/DLZXcrK2LnF0sljvR48ZtVN36Ivo0kANQ5qNTDrkScnkHBps7TAucgtr51LLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=sNk1UvWK86XbBtHj998vD2HbENTvlpQ/tf3Z86wzFYs=;
	b=QyAS55Tljny81MKGF1UMsNxxkSfYpcMHHFjWQmZzXm4Z7ObCPUQ6sddwG1KPUM14bPJp
	 frCZ8eStZIJAGFS4YIewHe0NUTi9jCFz+ZRFwW/y7xlSy8sNwL2MnEtoaKe2OVMiDmHMz
	 cwk151HbStp3Vx+HIR/sVoUwBXq9LpKMxgo5jB3pJgRR9XgZX/bgVdlEMD/vLu5RGMPtk
	 2brFsWw78DIZFBdJsarek0VugGYvCMoWis7QxVjLrtQtgQXftryqDAkm+tF79nI6No5AF
	 6VyOBkJVr8+a+UCYZKGYBmRnCQBq80bTYzOllI2naSKHlRxqZ0H1fDJW90q4a1dpsug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gBMTJk/A";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331CB606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 331CB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBMTJk/A
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so1146779b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578622; x=1798183422; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNk1UvWK86XbBtHj998vD2HbENTvlpQ/tf3Z86wzFYs=;
        b=gBMTJk/A4b7YRm1JMOv2wY4ezB96CjtjipAOWYL6xqlyf7lSFVpj1z8Mqr4ZarJUia
         NA/qlsMQKNu1LvYF7xX9DCsPp88PDf2k85Pu+nmFnwybrRI1iCiHLi0zFor7aF4eTptQ
         g2b00FB6tTmUwDAtiH9Idl3wAL7qKY8j6V7t4ePGkNcM3S2DHlZUbFkDjE0Um9nLO6fE
         ZhxGwE2xCv/+SqwKGHOVrQARYJY3WY1l2dHHNEN1V+qh1A3cWY4HHA5H1jTgLL+Rl+b8
         +2V/pR1zRqHkMh4A/ipM69p3j0PZ16tBH+TV66CWTaGYUCF91NXMk0ShtsbZ4N+K6IBQ
         G/mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578622; x=1798183422;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sNk1UvWK86XbBtHj998vD2HbENTvlpQ/tf3Z86wzFYs=;
        b=E6xgM+p7X98KpIswK9JIodzAQmLmgLbFlpdQ9waksZNT10VYQ/bpmE6HJEFfTwSZf6
         b0Z8Od1K2RKEYzwyYLYuzc0NePdzcX9UQEbJCchH/0lgd4XJHoKDMh0WYwnvUOAV+xhi
         N2ZOVoyWH7Aacde5H/OhTOvwR5H0HwNPq3ol46589WPdR9fpd7GkY+2EKI5uM+O8JS95
         p9/PxWers10VNYk38xlg30/rkAzzKDuaxEixQsAcVpWko1PBLb4AJF2Nn7eZyZgRTsHU
         0NXUNVNZ7Okz1Z57vvuYn4V2smj6CAceznxYgyEQuZh71OSuOJrzx0CZ+0v3ED4NxIct
         aGwQ==
X-Forwarded-Encrypted: i=1; AL+hErGXq0RsdCefvDItXqX+EJStu5bfxc6MbzCsuPYfxoyoJ3Fd42AmB5qrSRjrieTrs3smtrOKxtP8VSIG7oc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTotaJfD+Rlly2vIPFH/FpYRQ6m5zKzk3NcGfZLU7eEfpnTABq
	P2OeBjDtHhRbBDr+jDSTlQZ6QEiyf4TAwgz+kX1bcYy1JyDKNEvNxjmt
X-Gm-Gg: AZFdTZdyQQTyC09F/hZuMlhY7ytpgNmIjG+XmTufgnwnzc4/0pnMsyBNR4QJa8ACrTP
	80GlnN59T5eTeF+EuGzNtO5SWJ17ua+5iwZMFhGtbLtoEiomr7S0Hb+k4KrbK5nosLLLlhiX5ey
	BveS+XpJ8zjZPyF6QQVcJA4uE9gJIyd1//1p2P2GIyVZ/4m8mTTTNrDT12NImu7e9xGMXG3/bsa
	Jszda+/FFnPgv6Hh08CMzm9ioJLn7Hflg7z8jcddKVy57zH5V1v3aqBBnsPca++b/reDKOH7mej
	70uMtgAGxC6jFXA1mrlRWA8fKnKxvSbTS1ofgCQTNANPe1TV6evrjFy7BlNNpoq9woQKxd59LCJ
	N2UljM6YRNF/4xMXKqiaojl3OTnLpKcxGCMc+y60odHtBTCP85Hv1CjgjAOqXo1IfJruUDHGdJw
	EOBePwo0+7Av8wYpCG757K/xnrRtbug/SXq+9FRTv79ZVCWjzTI0Yd2KcfltCUw069ruz3mXvqZ
	LN9G1bqq9t0T7sJc51vP69jDcZGlMLDx0PVURVpFXnTZJWx8R0KFC2SgPr9HpV8hulp3LPxvsSE
	lhIVw3YaQA08Q5oxlFIWhUsjEMDoEehoHofT5L6AfmfM0zOqw3l/bJ8endkz0o3vOY8UVn+KDqp
	I29wgq3Dz1BhCf0eIQ+PFrEqdDUjEolMD1qfWOY1wE45gpw==
X-Received: by 2002:a05:6a00:3496:b0:8e0:8606:43d0 with SMTP id d2e1a72fcca58-8f22c5da38emr1112583b3a.47.1797578622406;
        Thu, 17 Dec 2026 23:23:42 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f227b332fcsm1379591b3a.20.2026.12.17.23.23.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:23:41 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Heiko Stuebner <heiko@sntech.de>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Hans Verkuil <hverkuil+cisco@kernel.org>, Jonas Karlman <jonas@kwiboo.se>,
 Sven Pueschel <s.pueschel@pengutronix.de>,
 Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 Weihong Guan <weihong.guan@gmail.com>,
 Lukas Splavec <lukas.splavec@puresig.cz>,
 Arun Iyengar <aiyengar1990@gmail.com>, kernel@collabora.com,
 linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 6/6] media: rkvdec: Add multicore support
In-Reply-To: <20261211-rkvdec-multicore-v3-6-4046795546a1@collabora.com>
References: <20261211-rkvdec-multicore-v3-6-4046795546a1@collabora.com>
Date: Fri, 18 Dec 2026 15:23:35 +0800
Message-ID: <179757861528.3168229.10750741338475253340@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Detlev,

On Fri, Dec 11, 2026 at 09:26:11AM -0500, Detlev Casanova wrote:
>  static void rkvdec_unbind(struct device *dev)
>  {
>  	struct rkvdec_dev *rkvdec = dev_get_drvdata(dev);
> +	int i;
>  
> -	cancel_delayed_work_sync(&rkvdec->main_core->watchdog_work);
> +	for (i = 0; i < rkvdec->core_count; i++)
> +		cancel_delayed_work_sync(&rkvdec->cores[i]->watchdog_work);
>  
>  	rkvdec_v4l2_cleanup(rkvdec);
>  
> -	rkvdec_free_rcb(rkvdec, rkvdec->main_core);
> +	for (i = 0; i < rkvdec->core_count; i++)
> +		rkvdec_free_rcb(rkvdec, rkvdec->cores[i]);
>  
>  	component_unbind_all(dev, NULL);
>  }

One teardown ordering question on rkvdec_unbind() (also present in
patch 4/6 for main_core): cancel_delayed_work_sync() runs before
rkvdec_v4l2_cleanup(rkvdec).

Is anything preventing an already queued or newly scheduled m2m job
from running rkvdec_device_run() -> rkvdec_schedule_watchdog() and
re-arming core->watchdog_work after cancel_delayed_work_sync() returns,
before rkvdec_v4l2_cleanup() stops the V4L2/media side?

Francesco Saverio Pavone recently looked at this ordering on the
single-core driver in v6 [1], splitting rkvdec_v4l2_cleanup() so that
new requests and m2m jobs are stopped/suspended (taking
mdev.req_queue_mutex as well, since video_unregister_device() alone may
not stop already-open media requests from being queued) before
cancelling watchdog_work and disabling the IRQ.

For the IRQ side in multicore: as Weihong Guan noted on Hao Jiang's
single-core IRQ patch [2], the multicore rkvdec_irq_handler() reads
core->curr_ctx rather than v4l2_m2m_get_curr_priv(rkvdec->m2m_dev), so
the single-core reproducer does not directly apply here.  Also,
media-next now passes rkvdec rather than ctx into
variant->ops->irq_handler() so hardware IRQ status is handled even when
there is no active context.  When rebasing v4 onto media-next, it may
be worth checking the synchronization between core IRQs, core->curr_ctx
teardown, and rkvdec_v4l2_cleanup() -> v4l2_m2m_release(), since an
in-flight job completion still reaches rkvdec->m2m_dev via
rkvdec_job_finish().

If this needs tightening in v4, a teardown sequence along the lines of:
  1. stop new V4L2/media requests and wait for / suspend active m2m jobs
  2. cancel watchdog_work across all cores
  3. disable/sync core IRQs (aligned with the media-next IRQ handler
     status-ack behavior)
  4. call v4l2_m2m_release(), free RCBs, and component_unbind_all()
would align the multicore unbind path with the single-core discussion.

[1] https://lore.kernel.org/r/20261208095342.67877-2-pavone.lawyer@gmail.com
[2] https://lore.kernel.org/r/20261212092614.2751849-1-haojiang@stu.pku.edu.cn

(Note: based on code reading only; not tested on Rockchip hardware.)

Regards,
Yaohan Li
