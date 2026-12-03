Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310453;
	b=3w9/vzQasoF4VZxREx6V+cvuazP7RbCB97mWdowViAKjnqcgi922ohJwYip3m5hcCfKu
	 q0bU7RC7uJagZP65MCgEZWpjX6GIKufc6S13Otb4tWCJo2RoY+0SR8oi34ogjZ25z2PZg
	 0qbADiLHyHQLxkOd8XDqNsPQbRXFyKLQU3yOj2AojGkxLZz9GXTOSgc9mKDzgxJkKjh+d
	 r61/qlBBh2BRsw5Inlj8br7IfNwMz9pqw2WmfbmU7EWT9ixt9s2vTcqukewm4ypdoR4dv
	 u718v0+GiRLsdmETr/u+w1YUE47WDtYU5W9uYlorPscouuTIJxb+gv2X0MuCLIGlUzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xdn9rt+ZlvANDbXSzxp9xRuw5ZaJgUaB5UO9petZaEg=;
	b=jLvXmaiVYYKbBcWn3nGQm0C+SRdBc99RB45mz17Ts5L7wWKpwvr00aG1oEehVI9m70ck
	 79HN1n9/KTQ3MU9T2FvJh7c1/rhrYVT5TsKGPfPXBz4ZfsVRypJqBHtFnBohi/X8BIVr0
	 IUY59GAZO3O0cDM1OsVon/oEBkkByie4tm1e6DbYCupx0WGtKVwLMrXTbvr7W4zmheJYw
	 sQdFXAiX+e+6cs+f7L+HIvRNI3jTNm3H4svy0nLmK1qqp3MDFbCu3FhuzWdGrEK0jX7Dk
	 0JExmHNYTWOW/m7U+ZohSusjsNoXp+EuEltbUlZ1QPuQW8F8NsCh2pJBVlNlF990qww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6xSVuQC;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27412606A680
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27412606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6xSVuQC
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a9be758734so9318310f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310451; x=1796915251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xdn9rt+ZlvANDbXSzxp9xRuw5ZaJgUaB5UO9petZaEg=;
        b=v6xSVuQC/1a1N5VVT6q+La3i30R29WOYTmuSYxV5z2W8LCv+YgdokMPucnNUP68lOp
         0SQgrTNd3gGPIbD+J63ImRwEgMyibryhtdsn4WbRjsIwJ62B5PBCFtnqHZOSF0r5L3VD
         X+Fxipe3dM0wkL2tPvoQsEmd0P8MKIGPMuG9P1V75CFKF0SFCG0NBjIQuBjU86+WRWyT
         /Q0xqAA8OxsyYgDxnPTiFX96KOl/PZbZwO1HKroPkRd1U3Hn7rSAuiMZ4Emb85dQm5pz
         t+wS9ysIvrqnLr1ibCCNQtgxbVgTagwM9vsh3NDXHsdmT9itJeKDWyJi9KW6BF+GGLln
         G5RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310451; x=1796915251;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xdn9rt+ZlvANDbXSzxp9xRuw5ZaJgUaB5UO9petZaEg=;
        b=pI1KPYMs3ZXmifDkgeOYMahEBnwsm8CMwxXLYhx1fX6m0r5HpXoRyhtNsbziGEAwUY
         GUmsKjchUApq5YNxSihqswEmRU3ZVDLdrimLD9wSVbxPNfTod//AsNHNVhaZCzXTV0Cv
         Jn8p0UTMqK3fqc6+NopwGFSulND2OTsnItkATrLFnNLqAvvyhuRw4RFuyhgnD9XgECY2
         CXHoaZH4unjaBOWKHD13JETbSqkWfh7YMU4Tsvzf5pLHvJ3HNhthkda8a6CBL+gRuSAD
         et8CMdTUHmOM5cY0t5CYQIJmuSR9r/4WwbZj6ofEXjDZbUmm2OO72xt12g7KBwCKmPMh
         qGLg==
X-Forwarded-Encrypted: i=1; AL+hErFZXiyOWcItlJ5e4VhUUZQDtS4B/NLqpbcjDfsMemxJv1TSOnjWRZhKzCeLT+YjHJiMr/JZgSDfYH9G64Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7VtJ2xFv+NJw6BQWsVIO4tT+o9N7HDwpnI2+jLjMoFERJrrCK
	G3e5id0bjYNQlOv/bU4aaJvYIaofj3JAdU15FDjG2nMhXCBJe8+1B+Pv
X-Gm-Gg: AZFdTZd8aTq5xZvKVUPADi6BWHceKJ+W9ooMx3rM03MpjUy3ZczWj4qsNOAWa/wEKex
	ZHw+X6Zj8Bb4EG0nzNQ2xc+tr5vN+zyQY9pGSi00Nx5hsb/GIDAUhnucFzBVng+PRXXmuVrIamj
	WpFGwUvMk3btRz8TvgpMXV6jpKm9UohbW6A6217JL/LoB1XzHpgLyed/qmMSIS0B6w4W4ODDHwJ
	hc+8q5QCP6hhW0J8lxqLbgymMCrXCvC/YqGzS9RVlzZ6SO+wZ6NkqtYgmzABgOJVDgF2I5KqnjO
	DHDPg3+zN4aY7f5/L6sMs/h3lrFTkyTqpdsfGMIuHTgUd62qrA8zdgfuAK2bQNvFRh6JHNM3J1g
	+SnlsXSwIaxEQA880Y9BJ0QumXn/JMjP+4DkPvOD9rnZRqBAhQ85igSn7fnpODISx81oQTqGfyG
	IGs+HUbXmtOtwiqgbUaI2QXbJXcSAQPpyoT8P8QX1f5C+ohuuPtPjL/xhs4UUIno/BCL4AsbjFV
	+ck5ydvrJupSXCgke5cbAbySXb2lIcljIkZ4185U+c1BOVYUvg81wuldRZhNxp8eRT7otkwxU2g
	URMNMH0g0heGIUrqIKx70vMzGkqy72U+87T40FRZQVFjc2fK0lf3Vz6kTO0aplbnXicztUX/lCo
	RtQRYvm+Ig+hWra2TkH215WfLnSz9M6QRtjl5W0b7UhMatb+NCzxeA2tbOEBZssNHUET27ePM+k
	ErHIPepgxGRnesaDzLZi7d/wU=
X-Received: by 2002:a05:600c:3ba4:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bb8880abafmr1039363565e9.9.1796310451341;
        Thu, 03 Dec 2026 07:07:31 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm86477095e9.6.2026.12.03.07.07.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:07:30 -0800 (PST)
Message-ID: <bd9b1fc4-a3ec-4b2c-b041-fe3acd9efdf7@gmail.com>
Date: Thu, 3 Dec 2026 15:07:28 +0000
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
Subject: Re: [PATCH 2/2] io_uring/rw: honour RWF_NOWAIT when a dma-buf map is
 missing
To: Diangang Li <diangangli@gmail.com>, axboe@kernel.dk
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org,
 Diangang Li <lidiangang@bytedance.com>
References: <20261130072837.4191677-1-diangangli@gmail.com>
 <20261130072837.4191677-2-diangangli@gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261130072837.4191677-2-diangangli@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 07:28, Diangang Li wrote:
> From: Diangang Li <lidiangang@bytedance.com>
> 
> On nonblocking issue, io_attach_dmabuf_map() returns -EAGAIN if no map is
> available. This happens before io_rw_init_file() sets REQ_F_NOWAIT, so
> an RWF_NOWAIT request is punted to io-wq and can block instead of
> completing with -EAGAIN.
> 
> Set REQ_F_NOWAIT on this path to prevent the retry. Requests issued
> directly from io-wq can still create the map in blocking mode.

I'm curious, are you using it for something with nowait? Async with
nowait is a bit of a debatable topic, so I was wondering what's the
use case.

-- 
Pavel Begunkov

