Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614523;
	b=HjnSzHen1Jvh1l15LoKw7IZRtTlR7wSTlDTQ3VrPZ8Wgsx7TJJLmblswSpMelyDDaCw5
	 GCtMUQPqlhR2aXEkvssSWI0/Vs0sORlp21cHVWhvkVVlJtIxnYms+7iX9FwnrSzPHkMDv
	 8V/KZa191aWk5y2dShOVqHsRh2kSOJXVe9RM03tTfnUcUjSpgzNc69CdSVC2HcVibJO+9
	 eZzySEe6l5ztagPFGr3pPEbPw2QfFPknsjGDSj0NK9MaDu06YbnJR7oSY9zFoZDA3p9Gt
	 YC6i1hckMmPXuf4CgcPw2d+Pfo/zZn9AqbbnurABj4rhkPrU0xeUJrrYJ3PBhdXVjUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=kaEjGzCSCI5/KsoDJBI5YdPV+4YCgbjpM+f5XI+UssY=;
	b=Y+PTQLlooLfjM6Tv78klsFq7mwyp4DYKoPaig0J+T+yUU7hWymG8kiphiyTQF+GUlY1i
	 YWAasdPV9gmRtZd4u5x8wAzghaYBna6nK03DihEF3P+jiPa4QrtIT927oF/k30Az/Jplj
	 1xBf78zw2ZgQLDrQyeQDHlkzsFuO62wJ5UON5dR+hpiupFnEgTjydFYyqdGDvCW3UsjCA
	 os19RyYjKZwUemRO5Ii+T6JWSZq4+bHXDjyU+5FrzXVt+ezQLNTGD66Kc/pdujLABkBlP
	 IrKsG4bURKuY5by7l4w7yjiXKFT9uoxjLvTzeJCsKdBAKVzLDYw9thXKWyM2MGMnvPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iBgCfrMw;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46AC606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D46AC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iBgCfrMw
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so4112480eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614522; x=1797219322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaEjGzCSCI5/KsoDJBI5YdPV+4YCgbjpM+f5XI+UssY=;
        b=iBgCfrMwmCRrbCZdFB0c4s7jLmxSX0EzANpeZSzhdYyo/sH4JRfnN+J7Gd1DwAyqF5
         JOfRFTP675QEvKufrPiHlR66THmjPvYU4eNEh3kj9Ls2FM2nhtIxzbeM4GlAFFUpqp1v
         vF+G93Uy1+fPXvZDdbrtbBwlmRUSZ8UUGcXbe6p6Jytvkf8377M1+o87wyt4hzTghB4x
         4ioL27d9TEqQolux09ZUSKCHYVZ4CndBAvbS5Xl9cyiW8zkHNNcnGXaA2v65d1a4y3ED
         bzKWhDdL8gg9JRJAoRbecMJ0bhFkqyHZtheWXhKzn1k7hsnQt5I7avVcObI3JqUFWzXV
         W0zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614522; x=1797219322;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kaEjGzCSCI5/KsoDJBI5YdPV+4YCgbjpM+f5XI+UssY=;
        b=gLFi4M2fVmTEWgK/SrfvBCj/3zj6NcLbHe/hRqJwZIf39waZvoHAnh8Pbx1oydIp9I
         NvZ9xs0qwt/dnYhO8GXzT2KrtiGgJ8plPPXRLQXJfHSsqMyr2DFJWxTOc19rU8P03rW+
         hWOXkwXkYAZ3walFqnNBFtonVomuNpEQBu7Kt4bPwxOJMh4Vzrr+4TOx32xJgJPIVY8o
         XDCAFmOAKWkbCN6DLxRlAAMtAMQbLf614UCoCuSejdXZ9sW5lw0sqAi2BmINRn4qtp8q
         DaW1isPDXuJq17iJiPUbLiU1XCmEslz0af6Simlw8EWi+Mm9PqVFaO24a81keGUqo/ik
         3HkQ==
X-Forwarded-Encrypted: i=1; AL+hErHng95Hr8EQMN3wJFPlXWFMkO8zMGObrFSEePL2BaK9IIbBj+XE1LcrLiGOJ5/uZzM1OM49vHZLo8gqalY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoh7XAd63HfzVnB7S8PeqsivME7j/uGseLmuWy4xil4rNOcX1E
	oChU0PTxCDnK88U45UDZeY1pIy7HxVlrfzYmtEDGZl5Ntr4Qg45OjAAZlr98qfPmtsdy/u6wpMh
	AxxN/VQg=
X-Gm-Gg: AZFdTZc2ZbZANbdbC5Uu9LlgeONvOiunIpfDtkYM2UDkC/4QwFJkZads24ZRNNAc/zS
	+wk0Rney0mGvkLw2IYoYokfOvfdd0ngAVeFQYUSQQ9UnS3igNPNEq1ZWmgDiMbbokHRca5BR4oR
	mlavCSkz20IIW1OUMH174roAQ/5+i3tc2S2fdMWVCMRCEDqglI37JGi6RdjaVLi7XlFqO/SPl+q
	IOIaWQ0aWAePbbwqMUr5wBLvv12B4iRLZa3leqox+PAeY56P1dW3XyhfDPK/g+5WPnwW0w4jECW
	/aEBDU52Z+6maXcuWHFew5hhEs7AfW0WdY90kDo3gQrimWzl46ZpXL1hkchG4voClxASmtyLL/l
	1z9Nz3JK1hQS6IL9cN4j/kMZ8UHQVOO8u2QTF8QwjdGgyabR570X2r4N4nETT1SGTF6K9dndoyh
	bmzKG5jFYiXM6sAtV0yG64J0KQAyRXpI2vHhMgAUC5LPjwmjjAaciDNX/xLdyvMEu5AI8l0MrJ3
	PuK+MgdjKZoR3r4LyosZ4xFbdxMrUGRAMNJQ5TrdRtb/Ox9x0WcRtgjR6jqUAibnRg5ZXIeMuji
	6cXcEZfhzbtXuGvxZd12BH9xqhyuf5TQU0YeRWjXVVSWgNUzH2al4+cJ4wnRe4DJVcZfN5nso5i
	dZp4FIM7nJSHpLWRFyvQGsguO0KX01So1rjOYnSn9cjpdLhoG
X-Received: by 2002:a05:693c:821c:b0:387:2ecc:c5bc with SMTP id 5a478bee46e88-3875223f0d8mr10565058eec.41.1796614521831;
        Sun, 06 Dec 2026 19:35:21 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm38829966eec.28.2026.12.06.19.35.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:35:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Tao Cui <cui.tao@linux.dev>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261206100449.2060856-1-hang.zhengyang1010@gmail.com>
References: <20261206100449.2060856-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH 0/2] io_uring: charge request async data and iovec
 arrays to memcg
Message-Id: <179661452112.271878.3483036994015121423.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:35:21 -0700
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


On Sun, 06 Dec 2026 10:04:47 +0000, Hang Zhengyang wrote:
> Requests that wait, such as readv requests on an empty pipe, hold
> allocations that aren't charged to memcg, so a cgroup can hold several
> times its memory.max in unreclaimable slab. Patch 1 charges the async
> data, and patch 2 the iovec arrays that vectored requests import.
> 
> The poll entries and the data of a single futex wait stay uncharged.
> They are allocated with GFP_ATOMIC and GFP_NOWAIT. With __GFP_ACCOUNT,
> the first is charged past memory.max, and the second fails there without
> reclaiming, even if the cgroup holds reclaimable page cache.
> 
> [...]

Applied, thanks!

[1/2] io_uring: charge request async data to memcg
      commit: 549733b9cb93577617d0683d778eb42d7a1411f0
[2/2] io_uring: charge imported iovec arrays to memcg
      commit: 4bd421288e3704d5000695eb9baf15b875d0f23d

Best regards,
-- 
Jens Axboe



