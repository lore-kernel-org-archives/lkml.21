Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408626;
	b=s0u+/CS8eroNL12iuriENH6XY3Gx07zqHTpLFoAJGahEBfSv8KCQL8oz/Wdoy/Fc00wZ
	 qscOhXariRkkUpvCbVuJSCwNhU48NK0A5RzLcsuoAHVwiVCZ3ZmQbtCBDlJDRVvpi1mH4
	 KFM4N5KFtsfKmO5/9KTxgbuwyQ8FWLzgQiWex6HbCnjUR8D52l4eVvgA4e8ETCS11JBQd
	 jPiZNtJdYi9ceSgrkDrrV2m3hVadiNJ65jBTHRZGbTmGG+/n/uvdFpkIJwcEhTI0aKij9
	 0OZ/6BqJuiZXQo/umSGZqWTolVDAFULUUKkMOU85fvNeNHucEuMkvYal61AwoWkOWLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=riCovrsRvVOycs/jHicHt7r4DTHh0OIFgokhcG2eLN8=;
	b=XkHJAPxwydWQgzn504q3oo8VHQ8cBDUTuyRdNLQQd62ZkQTK2DzrUJwfFeKczq5L4+SX
	 eHL7LdMpTbAD6ZsGwOoGKVgGQBZopLVGiMjYMw/MkFh9jbUGKLVI0RZiFyBC424ACWiVY
	 NoT2shREkDfC1IsEXzx7skb3YRi9W5W5dHHEdfi/Oq9s/9bgjHjt91PLnKBGOGI0BlsS6
	 HRo2W6ls5l6r+wtyFmyxXg2aQ86WtvFZys/329Zt3ySI03W9Mv/XNH/cT5v4PO2hh7Bmf
	 pOxUbYF25xfw0hY765ukvU2njfwwsTY4VLFhYngvPyb4pUsavhHv5sqiOxwCFZsIdBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=B6v4bSEN;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FB4606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55FB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=B6v4bSEN
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso6222923c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798408624; x=1799013424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=riCovrsRvVOycs/jHicHt7r4DTHh0OIFgokhcG2eLN8=;
        b=B6v4bSENUiR+62YYOlU953Jvcf9n9ushV3yHA39gH9X11Tl2GyRmJHS/QNsm5XCkQp
         Cvq1iyjXvnB4maWpyQDMftHPua0gzPjnut+EM9e15ZdtnPJgWeqDIpuQaBfYGp4HYxiL
         DtolxsqhAmgGSakHxPMPTPx6fkBChWkhPL9KBwfIQbFSuJA9TivB+Mi5regFuAyBG+tO
         /f46NSNEt1rVdLarzgP2tcQ0zrC51oVRthKmJ3/ouo0Ri+jSqijJw8yX1gTszwQaLOgc
         Arcm+1VbcZApiI4Cp4Kw3RMAWamsisGVW+JBzFHIvQFX8PCmclkQ3NA0inmgnB9Bqdud
         yTpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798408624; x=1799013424;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=riCovrsRvVOycs/jHicHt7r4DTHh0OIFgokhcG2eLN8=;
        b=fnI4MX9acXFr5lBQ+m2plu/g0HCALgOzjh+jEWFsPOKyMfta+RPZgA7huKT+bWmDlU
         mROQbbk/UFAlt6wPqpNN4hxiiyA9chzyhPZHboRh7OjngsJyNt+Q+tOdBx34T6WPiKRq
         TQrIbtN0NZ45KAJC/2stPWsLTuAVf+TgGtCJWBcuPepD8WPHlWymUZDrYtzOIqED0YOC
         wqd1TUNJFgZItsqFMbQ5Ky9OKAtVMN655Nye/1OUaHgZn8HdAhMFLQ+af2Dk/cfvbqwp
         MJOPDtbf3stqzMEYZhhwljzgtGPPh1fu0M3NkoE95OcqDUI+n90yJ+7ywRaceIYglPoz
         iUjQ==
X-Forwarded-Encrypted: i=1; AL+hErEJE3lpjtkyG7kjagQfcqpBtQb767LIwEQJw/gD7Iyzy52fnCrPXnszat4YTHrEnVQ0Q/pvC1PVgc68GII=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1LWUISxfo9EEkZt+IWmMe0OqTjPpcwU/zE6FFk+l8slxK+Taw
	ePLUz1uyjEiADt4f4mUnzzveELS3Mdk7EQoy5sEdOma3A3LLX9Gw63hl2/VdSe1lgmA=
X-Gm-Gg: AZFdTZeqTM1vbMJ3i46Ull7NVj2xcc7NxH0kxdVI0QBvXEmoETuAaUv9jaAWeULWdQS
	O1sP1p/x52J+v4KmVPszCIn0E3ZsNbddl7/+4j111H/Iab8INw3seSwv40o9fTx18B+0a5ztlDC
	icPudLPN50QMaqGKzBdFGNlFertTKmYl/tTK6A9iE9fAxBfSdseztDwUcSzGc0YXHjpenoYhtSQ
	U3cLaQyjjSoO6Cg+Wf4SyKhpkwA2ErU65wYQylQMHGBElAx9Wx585Pz+jHq/hWHhfSLBGEiJ0lz
	e0UjXS2M2kRBiKtxIL9Z11knHXHs0OPg+G+kTUEw/JJeWX9JIXf5p1QUNsQs7VK3Ip629AzsHJC
	lESVmjf2INr7cs1LZ3LW2aMyp+CoiyAGpsmfg9Q7zVRlKE3RpNefUoUgVtLh8OKv/sHir5uWFGW
	KwjihNwVLlce8DTK81Bmg2mbUG5OYFGsvjYL74Yc23HlpEqLV1zeX4ihmuFZKv2OaLN2586b91+
	crU1O9K8U84VQA4UtFcOkBWRdDY4xiIvtullZuAbiLvA5T3VlRV1ahELMUvL+19mW53WVelHH+N
	pLplyroaCZmK2F735tYRIRPd0HpysbKDurjK6TtUJkP1fBMz7YjHEmwQImHqEVFZL6tk2LPt4dD
	4ZF8i7KdE/tVThn6D5Bik0LhVBjGO7XtPc8BGmVv0yFknZ9UyZjm02iVeVrgZ/rzgtHRk5GRz
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr17306961c88.9.1798408623920;
        Sun, 27 Dec 2026 13:57:03 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm75266659c88.15.2026.12.27.13.57.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 13:57:03 -0800 (PST)
Message-ID: <2a513ec1-3130-4180-b39b-13451d327b1f@kernel.dk>
Date: Sun, 27 Dec 2026 14:57:02 -0700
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
Subject: Re: io_uring: read of a signalfd ends with -EAGAIN after 127
 unrelated signals
To: dominik.a.frisch@icloud.com
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
References: <DABBEF41-0309-4039-97B3-C1A935949ECB@icloud.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <DABBEF41-0309-4039-97B3-C1A935949ECB@icloud.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 11:39 AM, dominik.a.frisch@icloud.com wrote:
> Hi,
> 
> An IORING_OP_READ of a nonblocking signalfd normally waits, through poll,
> until a wanted signal arrives. It gives up with -EAGAIN if enough unwanted
> signals arrive first. In the attached program, 127 blocked signals outside
> the signalfd's mask end the read. With a blocking signalfd the same loop
> passes 1000 signals and the read then returns the wanted one.
> 
> As far as I can tell from the source:
> 
> - signalfd_notify() wakes sighand->signalfd_wqh for every signal, without a
>   key that says which one.
> - io_uring checks the file, finds no event, and as the poll is one-shot,
>   issues the read again. Each round uses up one of the APOLL_MAX_RETRY
>   attempts in io_req_alloc_apoll().
> - After the last one, io_arm_apoll() returns IO_APOLL_ABORTED, and for a
>   nonblocking file the -EAGAIN becomes the result.
> 
> The comment on APOLL_MAX_RETRY says that the condition should rarely trigger
> even once. Here an ordinary stream of other signals triggers it.
> 
> Is -EAGAIN meant to be a possible result, so that callers must submit the
> read again? Or should a wakeup after which vfs_poll() reports no event not
> count as an attempt? I have no patch, because I do not know which other
> files rely on the limit.
> 
> I found this with Claude Code, an AI coding tool, which also wrote the
> test program and drafted this mail.

Why don't you have it take a stab at writing a kernel patch too, and
verify that it works? It's doing everything else already seemingly. With
that, then this is actually helpful.

-- 
Jens Axboe
