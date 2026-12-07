Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664600;
	b=ZWchTobEUIfevBD2SyS0zNGHZJ37qZ0iYDcpRT2PppBmWreOvLiUDCui2/YwyIdOqS0v
	 mDfbgv0mEKcUEaLkssjKGeHb6Oxj2eyYsJmqFwNwnN8OxND7UOyiWOIwNssGg0a2MAKhP
	 ubp5zj11ajb9qEwWOxuEXoK2QSIqNui0e+lcVu02r7HjyV9ysRg/Ol7occpfOT9Nwaya4
	 pdQQEWicTcLbhGZrZPLaj+hL8ZWg1DRPnswPdlHgYtWyzl3Z3LnmTHVSPwbnJdMxYeBSJ
	 v7dJyb/NCgcgc5xaCgwFMH8m3sLqcSpaBWwd8rQaRBaOGVVJNf7r5VNto18lrOu/hpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sVDSxy8m6CmIg2rsuwjROa2FjasVCEQHKK1tQkP91xE=;
	b=QlgT4eIJ+t8fFghZr8n2+uL+N3CuSnCf5RS7BGZWqK23Qk0/whnmuIetWHbsRFELmPbK
	 q/l3B7MsyWmQeX9XivDC8jr5I/gJSSErddd8IesJQW1Ja3FqCon5kG6tfgzcPQdx0eJid
	 tPMAV+x1NI8QdS6JW42RgBOj4PVxWcYiAOBEipIQ7byGnmvNUgM05SUiRVKx9u0e9+740
	 usigxZGIlSRMWUNmuALTRo1Jy8UT/P9+IeSy3/tmTwnA5ouFKLm9mm8d0vWgqNGsSOG0N
	 aIwMaIloT47RtPJjb3cOfpsP8+OqGKnYhocmz3sI3UG++t/YowfVX53DkybHogw0nQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=etO7zzUv;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07230606A337
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07230606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=etO7zzUv
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386ab9ab619so5721335eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796664599; x=1797269399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sVDSxy8m6CmIg2rsuwjROa2FjasVCEQHKK1tQkP91xE=;
        b=etO7zzUvrX5IZYGSUft2ZbZOqiVJceGpfd+qAi3JFLj5e5kUEy0RdhoxQQAGHGml9I
         gu2ylqfSDAvMT+ViwcaYN5X+d9wNdHmTqru9jHWogmwbY8F7iHw1/tYn7qnT84l9Q8eG
         xF4QEdzVZxOCQRtfizxjmYmu2f1mSQeopn7L9PgSgvIsNJjqxOVQqN6RV1UhwyLat5qz
         ttkux9I1JPG3xylpxFANk9ElPU4IBBSa1902TYOwSH6eSlXbeWHlN7sPjzBffgW7B+xm
         9Gpi00QV1ABb6R2PUseM4F+0jb2YwicZm/yPQ4wropqa7y37OgHm+xnKkFVYlBYALLWZ
         NXBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664599; x=1797269399;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sVDSxy8m6CmIg2rsuwjROa2FjasVCEQHKK1tQkP91xE=;
        b=ADooaoq8NjcxqzFkhJlULo9HxFcC7/spwZKb3AInHeS7F+YGHaZl1Cvw3fL/2UvLS/
         ScCvzSiimrczwtMkFAffMWTX+CYmUzkHXbNxgtJtnM6N+Fcdnijw+uCT0aFEGOUtCNm2
         jvTbY5HgpT5VOylhPdS3dmtKusSi+24UEP4E3W4oRrqEv7ZyKD7chJpR8fl6tKQsON1v
         YDQUBwknsZRy0+izjJJxrMPT/Imo5VmBtUmMZTOKccD00xS/Eq8gd1qCKrpAZeJjNgVt
         nhmyQ84Nw58AoGOg+LWlMBOWICM87KnFIB9mf6puBGj9RzbFSAupzIExocfCJuGK2v2p
         BrMQ==
X-Forwarded-Encrypted: i=1; AL+hErHNrtjqZbWR6yerB4CzZCbWKxSyuv7/cgE4CVf02sQj2HvLfrc2CrKbR23/omp9Rul+O4J5e/ZcUkvM+18=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bCg2ZARfd75GbfKYcWSnREERCO6nPcs//izvf4GiL+W9u2qBP
	+yKttEtLgFDbzbMf/1+m8Q2nW+5ZQXsVZL2ctFuM18E4b72mQadWoOMt5V8TQzG72Qo=
X-Gm-Gg: AZFdTZeeLrJMAurVm2V2qLuwgnou4q0fSesU8fAuKPAPFdpTo4w4XvmPi+wsa5VMyFH
	vCYQ7fFDcGQPqwrFk1cBOTCTfz8JwIGTPl9PVSaO9690XXVqftbGSBiKn+eZcg7cqkh82YQOoaf
	OW90bHUTbiHp5Y/r3Qkb04sh+0dskQZUMpzB7YPDVVcj+g3X8F4ot3ORnZd0+ugQvX88xpr2iHF
	gX54oVFymZmL/Dm5zlyNmUIs9WUstaJCB29Yzf6n1NmXE8Pyp8F0eJIUqy0mutClFmlEYh8qXv1
	4w2zmicgd0+4AdKtHi8uSv/rl10wSdDbYWSEVVMrGsXEmCBvAQsPi6I+52TSDxVFU+EdQH4UuHS
	ArTaGtkzuRwzQX4yi19dE4wflHTswuDJgfyMYInectMxH11U3CwR80VyG6nJJOwhM1cjp4yBf93
	GwF5OYxMG8jgjJLC5hfe7QKDbDQJgV89Zm9fMzqRm6HFiUub1p7qgpoaL/229f6F2scx4qt7DIG
	X6eWPYg6laUrEEE6IY7iBwdjyU4+8z8MCvjTWbcwrIJOIsljgBMZJ7+MYuop7wjvZexPkgfSpuy
	YvELX1H6wihFyunCniZs5qOMjzFiLrQ+911IznVX4cmB2sBwRV8TksxHxTCXYBXk3wV6zOVa/4j
	nAJvVV+fkahC3BGSqJ9MhFKznUaJXAQNuw255VOGoUU/yDQ8=
X-Received: by 2002:a05:7301:d819:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-38752173510mr11774813eec.38.1796664598954;
        Mon, 07 Dec 2026 09:29:58 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm46203745eec.23.2026.12.07.09.29.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:29:58 -0800 (PST)
Message-ID: <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
Date: Mon, 7 Dec 2026 10:29:57 -0700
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
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers before
 ENOMEM
To: Juanlu Herrero <juanlu@fastmail.com>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yedidya Feldblum <yfeldblum@meta.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
 <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 10:25 AM, Juanlu Herrero wrote:
> Hi Jens, Pavel,
> 
> A gentle ping on this patch. Is there any additional testing or info I
> can give to help with the review?

Queued up now! Fixes looked wrong to me, I changed it to:

Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")

-- 
Jens Axboe
