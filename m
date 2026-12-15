Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374723;
	b=rXrp8Fw1rXhzPFkvwzIh71seBZzHjlaA1zeTq1nANfIdwCza2i6wHEQM7JuHjw04uJiN
	 QUDmWKu35niSMYSYVhtPqYSl71DFail7ly0zXQA+ecbqAvmwJc4/W0g8dWmF/O3zfqrZs
	 hnlejzGMkSFaW2im214qh3O14IBWDRQEJNulF+XmZP8sasiMoONFTcpyZvsPwityjBhHJ
	 Jn/i/MwQnaVLHx/tt8IhAwcuv7nsBOJMkfu2kaaopAfKAa0Rl7OogXTDVIj5MRAHiDU3Y
	 oyTenK1X4fi7RT6+l7CMugsFVErXkNuZ/f18O4OIvQJ37ytkDQzPsYib5CBixPGQU1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=ukdhBBXgtoRlfwkC5Gu0Y1kXXe+r/nK6U+mB2Yf3e0w=;
	b=sOGd3KBM7JOWwkgyy7+ZrWoC5RIqYtbilDd5tgWM4vz0UjfAeGcWdufOGP1vzFdbraYN
	 x6BqaXqWpkmhBtd14EX71EhaMES+AHr/NRXQ7gFz7un0Q5xyLGrJLj0bp832AyND55StI
	 j5TxNjtfvYIeG369G2glRZ95MMTAa53P2QTyD6NzdvpE7rPcgNCdilb+xgBjdFKz04/HE
	 QRnznfFkZtdFlUdXy7Dph2CPzXY+ozsSQV41vmaEKE29tX9lbiLpE+8QYPnEys3e/W0Mv
	 spnYDrw7Y+lkG36nfLIQSMLByJXcz9jF9HRNeNWW+qSOMmF5cYw21IBeWWk3fFAP/TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVFzdLCI;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9D1606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A9D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVFzdLCI
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so9712125e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374722; x=1797979522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ukdhBBXgtoRlfwkC5Gu0Y1kXXe+r/nK6U+mB2Yf3e0w=;
        b=GVFzdLCIiXtiiAVXSM8LoaGCZnpsrD0r8EFD865hmhHix1JslRsZiDGgiBBgtqsBF5
         DyfrOMx7Z8ZxJCoGhqFOBYDtHRvK42FO2CFlP4lhB9LAodcXKeYLOX/Y2xDG/YuY/22Y
         Mak5eDMs62WTKsg5ZBNW5+6fXadLgFodLDItsV9scqb6XsWHfy7JSGDv89CpknCqOb70
         Lgy20BM1wjJ91vQmYP8PtOfo/uFNbH4fbt8deCg4msygUDvDI74R7bbHkBbEXBpWF3RL
         tvc0rkzqFktdRWVViODaHeKlvE12QGL3VcGmfDxOypU302OX1MaDZAYOhLuAzzNreirA
         zGvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374722; x=1797979522;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ukdhBBXgtoRlfwkC5Gu0Y1kXXe+r/nK6U+mB2Yf3e0w=;
        b=TaKzedeOpG8OBcUpZMF+8onWlBObv68DNwhPdE//IIL6WwWdbv7UPC4OJOCARpzQu3
         qXkXlj4FYPbUc0BXT5F0muLJ3uhODUoQJre5HOE4hOpJwHFlxUWqBA3Uk67BqLEGVqvS
         ylONCS8IaEK5p1BtywPc0lvo1qE9xz6RyADOGjCKlIJn9xaYF6rndVM2e0iZiWqIkFc9
         jkssyVCBx+uLOOnkKxbcKVNnlILm/V4bhdWNXD/F5MgCoAnUrQ803wTFWq/yeaNi52bC
         bh5+yIue21nWQyCb4J+1eXC8FiRC1Weted0CtdY0TfFR7zzUFfE2/1YfA4VSBX1xO8eg
         XuYQ==
X-Forwarded-Encrypted: i=1; AL+hErEBcDlvfDwJ0CbtqAOonmKw3OrGXodD6J0tqo3qvpnwEnHXGBTgCQHmi+WqRReAkaMQuZxkzrwiG5VA40U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYJJCrLwwSt7vaw3KCL8taHOm1WCbsx8423utchrDHNmxjh+2R
	Lgh6KJrYe23Koge2LP+yFBP0AbmDNZUJ6zJSs1xuDriHIETtq+oBftkF
X-Gm-Gg: AZFdTZdUWp930S7bLT3je4BexMZZKK8mFXLRIBQnrdz4CcHrCswZLrQd0iEgXLiIHkI
	BYJdZYbjoQ42DshO7ls3TZ86Fb/dSZJ0nSVb1PLvyj1q77wpAY5p1oHwQNVe6/1n+uhnlJXAkVb
	wnL+JSnNbSAspw1jH0NbDNtar4VW0DyuigHoSoM7G5h3yCpGKk1/ZCjtcH7DzZmcY9kqEp32j8/
	+8PALBDnTICEwxkDPDxzfoyVeCm7JbWpxSLYUBNoEqPyqIt/8LbNKSb0703n/T/JBUh7hL4VQ8j
	50iLlKaqxShMsNZOUusME+wA8YnuCrc53Cpsjt5/8rtWRI718B2Vr7ihVg/WkE9Xt1RF+YLtpF9
	uFP+OylKY6APShN8ZsMkSz6ruUSC9Z6jV4J9BL1kndz/nsz8GI1oi9WQs7tqiyEFtrRI+rrjWtB
	cIcj6vpGzFb5IokLs4mcUwsyiUkqOLyWYsKu1MN98xLYn7fXGjXC5tPcmfbIXrYGjE/nIKQ6mbo
	bCEfWWbUtmMomX9E1giP49uUNGCjQGOvC74t98I7bLni7CrT2pXBtOQAsnmN6CQeWSJLcGfjyS5
	ETHu71JvBCxcnRlylnoiE7FoN0cfyu2VF0fmNG51NtysWB6HtQ==
X-Received: by 2002:a05:600c:1989:b0:4bc:3a74:5cd4 with SMTP id 5b1f17b1804b1-4bd936aa0d0mr8880085e9.13.1797374721625;
        Tue, 15 Dec 2026 14:45:21 -0800 (PST)
Received: from Oarchx1c ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd928131b2sm18401735e9.0.2026.12.15.14.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:45:20 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Sidharth Saha <ssaha2000@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/vkms: stop the composer before the vblank state is released
Date: Tue, 15 Dec 2026 23:45:13 +0100
Message-ID: <ayHAwJlPR6_obiKC@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <51ca0c6e-a060-4073-ae65-df49ef58b3a7@gmail.com>
References: <20261209161551.560226-1-oaroraetimis@gmail.com> <51ca0c6e-a060-4073-ae65-df49ef58b3a7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 01:47:23PM -0700, Sidharth Saha wrote:
Hi,
> Hi Oarora,
> 
> On Wed, Dec 09, 2026 at 05:15:51PM +0100, Oarora Etimis wrote:
> > The writeback cleanup runs after dev->vblank is freed and calls
> > vkms_set_composer(out, false), which can put the vblank reference on
> > freed memory. Drop the composer reference in vkms_destroy() while the
> > array is still allocated, so that cleanup observes composer_enabled ==
> > false and skips the put.
> 
> I've been chasing a different bug in the same place, and I think the
> fix for it changes the premise of this patch, so I wanted to raise it
> before either of us goes further.
> 
> kms_writeback@writeback-check-output times out on vkms (out-fence wait,
> 1 s) whenever writeback-fb-id ran before it in the same IGT process,
> and every writeback test then keeps failing until vkms is reloaded.
> That's the sixth kms_writeback entry in vkms-none-fails.txt; the other
> five come from CI's pinned IGT, which I'll report separately.
> 
> The cause, as far as I can tell, is that writeback and CRC capture share
> the composer_enabled bool (the "Writeback support" item in the vkms.rst
> TODO). The writeback core cleans up a job from system_long_wq after
> signalling its fence, so job N's vkms_wb_cleanup_job() can run after job
> N+1's vkms_wb_atomic_commit() has already enabled the composer. Its
> vkms_set_composer(out, false) then disables composition while job N+1
> is pending, so job N+1 is never composed and its fence never signals.
> With temporary prints on drm-misc-next (b95aec41b479) I see exactly
> that order: queue A, queue B, A composed and completed, cleanup A, and
> no composition of B.
> 
> It then stays broken because drm_writeback_signal_completion() completes
> the oldest queued job: B stays at the head of job_queue, so each later
> job completes its predecessor's fence instead of its own.
> 
> Reproducer, on a freshly loaded vkms:
> 
>   kms_writeback --run-subtest writeback-fb-id,writeback-check-output
> 
> It fails every time for me, passes with a 200 ms pause between the
> two subtests (--hook 'post-subtest:sleep 0.2'), and passes when they
> run as separate processes.
> 
> I'd like to fix this by replacing the bool with a reference count: one
> reference held by CRC capture while it is enabled, and one per
> committed writeback job until its cleanup. A quick prototype of that
> makes the reproducer and repeated full kms_writeback runs pass, with
> kms_pipe_crc_basic unchanged.
> 
> The overlap with your patch is that a refcount takes away the
> "composer_enabled is already false, so skip the put" behaviour this fix
> relies on: a job still holding a reference at teardown would drop it in
> its own cleanup, after dev->vblank is freed. So the teardown case would
> need handling in the refcount patch itself, probably along the lines of
> the drmm release action the Sashiko review suggested.
> 
> How would you and Louis prefer to order this? I'm happy to base the
> refcount patch on top of yours if it's going in, or to handle teardown
> in the refcount patch instead, whichever you think is cleaner.
> 
We already have a similar series in the review queue --thank for your contribution!
> I used an AI assistant (Claude Code) to help investigate this and to draft
> the prototype; the reproducer and test results above are from my own runs.
> I'll write the actual patch myself.
> 
> Thanks,
> Sidharth
