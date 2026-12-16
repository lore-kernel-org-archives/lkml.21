Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393420;
	b=mGdmBm1Nw914HbrtCCA+137pAHg2fm3lWaFrGxquQgi562B6C4XzQHc/DmkBHKjRrQTs
	 bPqMlApSTx5fpnprBruZG8ilWQfCT6tEbw6A6nwAGjnPh3ap3eafJtLxUHR7pHuyO5XmS
	 Sr8qKJwMbHpta8aaZbdE1flryA7P7yU6NmlqDrECOfBPtoqfIciANPabHVeh6Ksg5bvjM
	 SVGzmg8XaoavgrGJhuJzeOIR/aI2tCwJR8L+bujfWqFik/xtDzyWCIGDS/lKUi1AdY7kR
	 40tdU6AsXS0FTiuYu29fgDshTrvSiJpMoCyBwuu8F6KCj6Z9WnVKllKpSoV1KkR8osg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=9DGJqYXotL9GmGfjcCzskL0W3syMQinlV+3e4BXpOWI=;
	b=iciph2L0NfXotbNdcFK3AscaXpMqKralbkjnF/xVy6nE7zY2xa6aPCtGMOtER6DZ5O30
	 AMqi0myV5FqIk105rw9KSE6rd1UNTn4k+VbMNLyPM6lp3/C7TyP9+mlt+oHgfDUf5HIYa
	 tcOi1tL/HvHg8vrmmpLay6QzW2JP/ZszUtIqRxXCCR58vgTfuHjUqX7PWpqgpE6DhMPKz
	 X2W2+dyiytKwYqBWKaXWg4zmUFZW1Lj/Zut/icWxpQmConwyfj5cC0FAP3dJpkHJqw2Lr
	 UBoEgQY94uEzUVVy5e6XxsIwYsa6Tw5XVrKVBEaxn6CIO7mKph4rH7NTQPDIfU3duHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vn5F85qF;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB24606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB24606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vn5F85qF
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so2439650eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797393419; x=1797998219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DGJqYXotL9GmGfjcCzskL0W3syMQinlV+3e4BXpOWI=;
        b=Vn5F85qFYuRIxPcr1SAjjbHd5EHbPt4n4IA+fNozT9doJo/tLjFqo+mpJtNbihDvuj
         yp8jBU6pbHUNt1YpFM18S80CZG5T9ZMwTKvcVaArIsCIwruF42QuYhKG1K9Ll+vGar/2
         MwJczsoWOi89mSld4dDQSlknmURQI9TcTP+x7eE8EAPwk932cOkKsI7c/JRF660kunM/
         NU/ZHAD/i1hJ1+HTH2mFyr7E/8zoolYy7CCW+Sg0i4x5xnKBydKR0/TywcdZrwRKmFG9
         fE2tBT3roYg4vyZ8WSP7+FHm1cNizM3oSRV9U+0llW8o8Hx5CeaiiQ7TtjHFAkZGoKyo
         TIQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393419; x=1797998219;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9DGJqYXotL9GmGfjcCzskL0W3syMQinlV+3e4BXpOWI=;
        b=J4/+Wi7SYjs+ldwjXh8Y4m55myEZovMbwRBP/jVMYUGuyxnMDt/lmfPDBP9y+6I2Sp
         JCBBpCimTNK3ZeXP3vcK0iqacXi29RfFrURZNW5bdVQsJdEQkgts76i2Y4CQZ5JY0b8i
         2QpR/xMM1d2/WLAhz/wECdhljguJq7Z1O5LloCAS7VQ4QTYs/I2+RDlrkbPJaFSMW4hL
         Y/JN67613Tm/eFOwmEvGJqVux4xKPcx4REq8+ClcmEaxcwfQvM0un+aNCxT6O693jesj
         A6P5XjyqbL/PLXMoSK0L57IXG1ercmYnINypuzw5/7SjcYBtJnQhb0g42tcLBNemvHP6
         eohg==
X-Forwarded-Encrypted: i=1; AL+hErEctUP8cHvtq8v/7Alte4h1q9V6FEN8IbXJC5pCRto1aSfQ3Y572sc4blz/TW1IWywWyCquWH0WdHjrqZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqWZ2svqFaDpI+tBPEPZgwgbQt8JtZLoSsYIbP3UmqJ1Z4NAMA
	g4idoI+Jpqj6yJAO6/hLQ9ujSUIcLfk6OaDL6TI35dcNZkKpKoHVnw5fqAo+21wng8w=
X-Gm-Gg: AZFdTZeuXT6YeFF6lfaBbMgLTIMP211k6u1jcpIx1PlUtB7c1xLQvvQneTpYpRwsP6x
	2+pJqZ3zJKoqX5SUOjY4MfM2H81KCrntz75p7tvULzuPcF2vYbxbolH6Mxmgg2u83VYEyP9osY1
	t/O9WCMWlyVEoUPc29k3ijqANWnW8XwzCmAplbnFePJUa2Vkr/Y2xO+ESouwPSige5rTQs/AXQu
	84czwhIs54Lx6UIfp/3FmVfyT1UgtdDf412ZwO6SLNhyfsyPKz3Sqk0dnxnde8VVGr+x/Ktyj1V
	Xx5HyqLzMNVHm0UiMQI0cMxXYT0w0Au0kJIh4QNtZbihjaJ5DCFjb/ooafikX3HRV5QDGP4q58l
	Z1OHmyHW9q3LHcb3BBECLLBHMZCTDheqZVLAcEV2b/HzXNJF9mjlZWs5E2W/1yyiSS+XPBAR3ix
	cFwt1WgqxE42jaXaalTKr8CfSD7FVYTvo0weDzKabTThFfUQ3SBNVx8yaEyB8QXv0VxiEXbSdRC
	xavSm/IEb5PR84hRZzdm1Hykf6D6IvIt/qfqcWYcjDmoWBcdk86cwjnFZv9bfK9nNHEEVXRZ6Pr
	/q8uMZmBsEZOxFPx75Zbl5sLPvdJFr2f1wuKdmSAUKl4Ju6Dq+QcufIpdnFWFeY6CBuZ5rb8D2z
	kx+TgS7QdqrGJcseDccV9Zz7FiOtTZwVAA89zENRU4wdD2b+obkmMzVk0+DC/4OdgNOGcMw==
X-Received: by 2002:a05:7022:282:10b0:1b6:aa23:a37c with SMTP id a92af1059eb24-1b852b056e4mr1702767c88.3.1797393419189;
        Tue, 15 Dec 2026 19:56:59 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841f8cb3sm8017152c88.15.2026.12.15.19.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:56:58 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Pavel Begunkov <asml.silence@gmail.com>, 
 Pavee Zheng <pavee.zheng@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261216-patch-fix-vfs2-iouring-bpf-ops-unreg-v2-1-13ef7153bbec@gmail.com>
References: <20261216-patch-fix-vfs2-iouring-bpf-ops-unreg-v2-1-13ef7153bbec@gmail.com>
Subject: Re: [PATCH v2] io_uring/bpf-ops: serialize bpf_io_unreg() with
 ring teardown
Message-Id: <179739341829.284843.14721890123179309056.b4-ty@b4>
Date: Tue, 15 Dec 2026 20:56:58 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 16 Dec 2026 11:35:51 +0800, Pavee Zheng wrote:
> On !PREEMPT_RT, bpf_io_unreg() can race with io_ring_ctx_free() and hit
> a use-after-free on ctx->uring_lock during mutex_unlock().
> 
> A mutex must remain allocated until mutex_unlock() returns.
> bpf_io_unreg() holds no reference on the ring and relies on
> io_unregister_bpf_ops() to serialize against teardown, unlocking
> ctx->uring_lock while still holding io_bpf_ctrl_mutex. However,
> io_unregister_bpf_ops() first takes ctx->uring_lock without
> io_bpf_ctrl_mutex and returns early when ctx->bpf_ops is NULL. If
> io_unregister_bpf_ops() contends on ctx->uring_lock while bpf_io_unreg()
> holds it, it can acquire the lock as soon as __mutex_unlock_slowpath()
> clears lock->owner, observe the cleared ctx->bpf_ops, skip
> io_bpf_ctrl_mutex, and free ctx before __mutex_unlock_slowpath()
> acquires lock->wait_lock:
> 
> [...]

Applied to io_uring-7.4, thanks!

[1/1] io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown
      commit: 639dff83d8375d57a5cb0b1fd462101638433da3

Best regards,
-- 
Jens Axboe



