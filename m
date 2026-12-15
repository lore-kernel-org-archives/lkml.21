Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367646;
	b=QFs5/l3QPkUMijVn3oG5br3lhmU6W3BUQRx5TVsqvG/v1MiufoqSn8NEeqBarf3DdrOh
	 MhzUePg1r4guceZ6KjAzXlJwR75XsqXYp2nUZLFfwppb/PwTv2gMHghqZR8uuJwSlOkT0
	 CqMth8Ps10dH/pRGjBOESYXuLrvgTNTaWBXkW9si3h8Gwiyh4OJ7hwoYN9jO646tp22IN
	 PuStL3VguyHCqfNfqy5LNjJ0ZEH3LJntzVrA7uw1ID+DSW5QYK2hdnbAt1w5/Y4TmEAt8
	 BaocbUhMgUopxAjNgR/IbvN+pFLE3s/mFS7oRV6YUQpyGd7rsQ/M6NmcvLSWKbQ07RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gwLJ5KCNOQnfVggdzUsD7Jfvg7s64XOImd9qdIdyCVk=;
	b=apmMX36DCfJRdAm319uIAqMyJ7/nwc9iXo+lu4ANWVT1t/bFhPGsCj4leOUIx33eFVPr
	 dHo3doezZIfzxHas/rySn2furB/TaIEBVEO+AkFAkVi7juM75RC3bjCpUKA6J4llA12Vj
	 dE00HzYCC3JyLpnP70/xrgudCeXltlO4hMexgJkr2dv6mPnkv4+MwazHWPVEfqNVXCwln
	 QXuEwFHGwjyYlDSJC9Pq+z8xJL9RBEtvT7P6buCrfi+GVMUij6MLLCmaPkebtI3lKxe++
	 J0zwcyf8jmKgIh/h3hgxeSBwj31OeRo4YOi59ZcKaT9JEYcEeSGJxHNcdd9t7eS13yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhyrwnlA;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B51606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhyrwnlA
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2190538c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797367645; x=1797972445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gwLJ5KCNOQnfVggdzUsD7Jfvg7s64XOImd9qdIdyCVk=;
        b=JhyrwnlADs7rKNnqZ8vu5RA7wwq/7Uai0MB1bEFt3LjNijgLwF40PcZLPrFX6wa5uk
         i3UcJvwGXbMni10J0jRxC2YVCiqDtHmvi4s4ReWnxaO6qFGGcMRzQKooqCC4/j4iwOmA
         Hq46w2zKbWWP7cPe2pfpYO65r43YpjifFOFQVDPakHR0CyZX4w5YYvrxfW64ZKbNpXCg
         WqCE3Tqk/8M7QPLirFQDJzmIM1dC4+fCqjRDz7NgsXCM5ho2nOU02c+LlkGcHkOCGL0v
         7heXQYU1FfYjMdyD+mCwMDtH7iGWjhZc0KfhUVUvx1vyycinlf22CX8ogxAXBaEixdCR
         yTRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797367645; x=1797972445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gwLJ5KCNOQnfVggdzUsD7Jfvg7s64XOImd9qdIdyCVk=;
        b=LlVv3OatjwPGuTTYadY7i7tYQmAR9D7KI/cQEayI/VIKpf+AUxKAmRz+E20jqAfQH/
         IOJ9QLwzGRnvJZyAPSgkewrV4R9SCPKYV3DJjsub8kqHk6k3OO3NSKKLxW7HQEqAbR8x
         jmqwWILuyyCKgS7PTLs55Kx8ey/juSGMydNxbovNOUo2TFsC912wi8bo4kETBMRs0Qpd
         o/2LN59TQ5O4RybBNf8Mv07quCiWyxBRfCd6nUva6cg64uDiFXbxh9Ddq7xUs2Mkmsfx
         YPL56d/APX11Dmhsz7EAfZnI59KAyhnuTNXi2aC1XDC8gJEkrXjLJfa6W7Bw/Zh267Rp
         qGeg==
X-Forwarded-Encrypted: i=1; AL+hErH+bKX+svorSiaducqQjMSwzuV7lqaAUjDKgJ5kSD9SV9exetF2Q3m8vLCGhfJhYFa7868tHtdFHGfc5AA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkD8sGyZYa4NLz15qq5zPHZrVsIQExIjGtpVWqesEP8tu1jXtf
	6hhyuR1rssknD75EGWv5ECWVEloZfQOaTwYQuVbjAereRSMAYuUhlILy
X-Gm-Gg: AZFdTZfyH6gdKr3CexWKts1BH5l5OQ0IQUDGkJ1+KHpNBodUWCb6+OJIuV+7fplevNd
	QJNw0bUCAeth22C/+ExaQtma4XN6SBCr0/PC2HY32eDJJGLhluzBQK2bJ1fHY08HLcuOEvymW3G
	GP2ec4fablW6BE1O5jNr68w49CKGf17Wre/T7Llca+Bdwn9nchj3BB77pUvFWVYbJ0ZCJJMSLJu
	2HnMDS+KcsOu/AZ1PoR0MegX/Qa1RHLB8gjQ8JFC0GLT3h3J7nJIn/H2WKC+kKWMs7xZYbosTWD
	3QyRTUzZ4l7TbjZtFMAryv8H2VlcFZZYoIthGHW4vvzXhhnNYjTmoKA9XS6gvLYdr8ANTOG+/+9
	VhQU/K1lsaHW1uHbtQK5VoZwDXURW/S2F+2RuiE1tKl6gYDYPEJCZuKL0GYa1glhcL8K+6i9nRq
	6csim/5BRnJg+EhGU4NtnY9wXg7FNjbbnzEDB271KpnePxReClakzuB391JCZw+DV9cDxFsHgb5
	ZdQyvJ3w94GnZs2mP47nLQ33n5Uo3x0cWJb7KU1r5ulktID4XF/aVHBrCIrb+wUkAe38+Wqe+47
	SF7ER3+MKvGLiz1f4CYVgI3psvwUfRtsW8ni5ovFWtn4+oZaBNrWDkLVcNKrfZezSZV2Z0Wff4s
	DZSJFImbZ8fSwulORFHNKzex4JvuM
X-Received: by 2002:a05:701a:698b:20b0:1b3:a927:f17a with SMTP id a92af1059eb24-1b85ae260d4mr664017c88.5.1797367644794;
        Tue, 15 Dec 2026 12:47:24 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:a19b:d23a:f2a5:b5ee? ([2600:8800:1aa1:b100:a19b:d23a:f2a5:b5ee])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm5808496c88.12.2026.12.15.12.47.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:47:24 -0800 (PST)
Message-ID: <51ca0c6e-a060-4073-ae65-df49ef58b3a7@gmail.com>
Date: Tue, 15 Dec 2026 13:47:23 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/vkms: stop the composer before the vblank state is
 released
To: Oarora Etimis <oaroraetimis@gmail.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261209161551.560226-1-oaroraetimis@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261209161551.560226-1-oaroraetimis@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Oarora,

On Wed, Dec 09, 2026 at 05:15:51PM +0100, Oarora Etimis wrote:
 > The writeback cleanup runs after dev->vblank is freed and calls
 > vkms_set_composer(out, false), which can put the vblank reference on
 > freed memory. Drop the composer reference in vkms_destroy() while the
 > array is still allocated, so that cleanup observes composer_enabled ==
 > false and skips the put.

I've been chasing a different bug in the same place, and I think the
fix for it changes the premise of this patch, so I wanted to raise it
before either of us goes further.

kms_writeback@writeback-check-output times out on vkms (out-fence wait,
1 s) whenever writeback-fb-id ran before it in the same IGT process,
and every writeback test then keeps failing until vkms is reloaded.
That's the sixth kms_writeback entry in vkms-none-fails.txt; the other
five come from CI's pinned IGT, which I'll report separately.

The cause, as far as I can tell, is that writeback and CRC capture share
the composer_enabled bool (the "Writeback support" item in the vkms.rst
TODO). The writeback core cleans up a job from system_long_wq after
signalling its fence, so job N's vkms_wb_cleanup_job() can run after job
N+1's vkms_wb_atomic_commit() has already enabled the composer. Its
vkms_set_composer(out, false) then disables composition while job N+1
is pending, so job N+1 is never composed and its fence never signals.
With temporary prints on drm-misc-next (b95aec41b479) I see exactly
that order: queue A, queue B, A composed and completed, cleanup A, and
no composition of B.

It then stays broken because drm_writeback_signal_completion() completes
the oldest queued job: B stays at the head of job_queue, so each later
job completes its predecessor's fence instead of its own.

Reproducer, on a freshly loaded vkms:

   kms_writeback --run-subtest writeback-fb-id,writeback-check-output

It fails every time for me, passes with a 200 ms pause between the
two subtests (--hook 'post-subtest:sleep 0.2'), and passes when they
run as separate processes.

I'd like to fix this by replacing the bool with a reference count: one
reference held by CRC capture while it is enabled, and one per
committed writeback job until its cleanup. A quick prototype of that
makes the reproducer and repeated full kms_writeback runs pass, with
kms_pipe_crc_basic unchanged.

The overlap with your patch is that a refcount takes away the
"composer_enabled is already false, so skip the put" behaviour this fix
relies on: a job still holding a reference at teardown would drop it in
its own cleanup, after dev->vblank is freed. So the teardown case would
need handling in the refcount patch itself, probably along the lines of
the drmm release action the Sashiko review suggested.

How would you and Louis prefer to order this? I'm happy to base the
refcount patch on top of yours if it's going in, or to handle teardown
in the refcount patch instead, whichever you think is cleaner.

I used an AI assistant (Claude Code) to help investigate this and to 
draft the prototype; the reproducer and test results above are from my 
own runs. I'll write the actual patch myself.

Thanks,
Sidharth
