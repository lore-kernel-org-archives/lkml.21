Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810635;
	b=IuEdW+FFczBDhMp589TxTctNd5HF3RcLcXR/E156wGw41TXEBCa5tbVgOB/0LjB+5m7H
	 37WwNik+SAK3Z4D/GDLVy2PmsKIdrXxZsfsIatDMM81wQESBCZFQG9tWmzPZYTMLIR0B9
	 AfG5ugGtPyuGtIyvWG13bLPemNQq3yL4/6Pi529ItHPXhWWtqOehgvNPeCtxXLXDzyAyh
	 PEPPq4qp23VK3OVzvlO3roLe4sdCNc9jkMi7Dd3nwK7nRCYvJDPcMqI8mxwxYTfBvFGxW
	 MmPamoceTieAh4+yaZemWYuB6lFPxni5TAH8mc9QfK+Q7hYFRtrMaI4annqQwGmJEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ObkBf+V+w2HggqkkYyZZqpSNnctyG2u/RkN9yqAemok=;
	b=ukqzg5dwOkl9mMt4L8B1qd32zP9K5rSRps8ch1FYRnK3F+AUtZQe8WTcKSensJMjphzz
	 tP/xHQWBf7ZBBFF6HlwezqM+XAsq2MbJsNsTWklPQ/xYTdKZ3T4d3BMp+PKyJGLBwXdht
	 fQoeHQYqSx/Fm16tI5yajFOqxGhWqpjyeXvGSrLS5h+tMuMkmGi9ChXOGbRbSg6sIrPmx
	 cstcZJZ+qo1pV5xl/slFMvkioaerm3XN4tqQM+pjAwQgATPe233pw0lCnIuyY8EJ0GoAY
	 LI9l9YY0XLCTewtXLa1dOX6Bsng50lHDJc19DFSNA/bze49MbJUpoM9LJC5coPkwk7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWuYMoe3;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D36606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWuYMoe3
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so416776a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810635; x=1797415435; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ObkBf+V+w2HggqkkYyZZqpSNnctyG2u/RkN9yqAemok=;
        b=OWuYMoe3NGEMWKywEqTZtuxiEgiCFJbIkqdiK/PUnTjoJZIlJbHQKaHBXmRFPRDhmK
         lwL9xTCUaujr41JTk0SecqYbML0g3qG04QyOyxybFyCA0jisLl2vVI3jM65j82R5f6Wi
         3+mM3uMYztopodgev9Sgp72uZt7iHdadz1v9NvFGn+UDg9g+WzSYggDCllVoBuin4Y/+
         fC0OWf6+vdwoZcM/n6sOYv+8px2bmsenIK+b1M/m1MA4AoeV4mNaY5vJtV77Gwnvel7T
         V2FWr85FNXa026ojXs8lX1o315JR0waYLLpb0mzIGDfv1vk3xU9b0P5NNNbwPL6cMery
         7XCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810635; x=1797415435;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ObkBf+V+w2HggqkkYyZZqpSNnctyG2u/RkN9yqAemok=;
        b=fAgI8xdYSHNxusOoYG060WZuAPNie8r2Ltb1FogRYaKpijq+Qoi3PPp59SU2tKYNGX
         BJ/1/hmMr5WvEFAkcQcq0XwxsP8umUO0tDgjqu+759ILLY2Fg94yESf6VFZB4SSUb3K8
         uudheAqNUi8Nq5EY8LtUSHhfQAEFaU3IUkcFwpTlG2/jPE1vorCJvRzWkHScZ/PX9cEr
         kaf7NeStwMo9Z2/KOkDzKFOuLgzY0SgrndybFVVmF8zNy7oFxTZh99oHI7xy9NBGh/8G
         KWcjXhskLmwVTXYC0ao93A0eC0i542VN94dpgHRAevWtqvaRDeuVXBQk7wJJ51cLtB0r
         LctA==
X-Forwarded-Encrypted: i=1; AL+hErGxhgL9jIdVQSGIXoPjmKiAHy6JErYmAZf+RqJueABqeIPKNbvdpJHj7XMl2jKCWheUwh1iBkvgj4LYyfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb3xH03C3qYV076O7Rhr+3iBkLiEMrrBJL6o29B8z2IC4YUMah
	Xwp546MPx4TPbN9pSrOhDs8Z+x95bRqV0VK5A9UUT2S4LBvPm4J0kNLB
X-Gm-Gg: AZFdTZeQk7fGjPC0susYpEASXL7chzCFB+135bYdQ/LQqoRJAEgEtbL/DSziHOw9L1C
	+2ZNujIiYsuJX1DmQXrB8qZyEsxG57DPHtgaFmdPMnfh3/SWUoS+Uq+NWta5wwRNiaHG/QUVkqq
	kAKF5he3vXdi/ozKG/vXsVwBmEPPeYcKdPhYuLChq0NpSAjMn8fqrhFYh84o91xoLw85tvrrSV+
	24hV0yBF9HFb8RGzDbOpdLKPI8jPOg5L2pCMNgf+afyltCIkItLLkLlFg32E14r+SYCWBGQ/DWH
	AsmDjbds+NCRD0AMlTAFbbmWbWT/bYRYUh6nWSAtgH4gidk9nqHzKPiF2pwfEsIBjEE6mN+yx5v
	O46x/jZbqv2fOd6hxxE5XilcwLQQYvN/0TROeBLKGRy+MH5oB92weeAMYODlaq/4JUy6nuFtvEJ
	jNs+GskPV51FZZEhoRuPBSVu2DVPsA4pq8xVisfbGaFD5QxKvL5Mgay1AIo+pLJH2KUqKrKUuY4
	TemtWFfYeDcnFvLI8VX5/fvcpyAl1glWi1u+b2bRVX/JLeJ6OIRGAyfbjspGr3YmKkf2cRDq8Oz
	rGbvX2ZEOKejEmBo8AMQaKwj+7t2m+zRTanIKQcduokfVo8NCNOLt9KTEMSXU1m1
X-Received: by 2002:a17:90b:17ce:b0:3ac:96a3:77d5 with SMTP id 98e67ed59e1d1-3b86f6db270mr2340479a91.36.1796810634516;
        Wed, 09 Dec 2026 02:03:54 -0800 (PST)
Received: from ehlo.thunderbird.net ([186.208.68.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7b2782sm1396521b3a.21.2026.12.09.02.03.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:03:53 -0800 (PST)
Date: Wed, 09 Dec 2026 07:03:48 -0300
From: Arnaldo Melo <arnaldo.melo@gmail.com>
To: Namhyung Kim <namhyung@kernel.org>, Lalit Maganti <lalitmaganti@gmail.com>
CC: acme@kernel.org, irogers@google.com, wusamuel@google.com,
 james.clark@linaro.org, adrian.hunter@intel.com,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf python: Accept events larger than union perf_event
User-Agent: Thunderbird for Android
In-Reply-To: <axj7rCbPtqy-lafh@google.com>
References: <20261018074528.974953-1-lalitmaganti@gmail.com> <CAG2KctqPvou3A_EGiov9yZJrCWMmoEX-k4-Or-RGj_Cxdtc7Fg@mail.gmail.com> <CAP-5=fX6aqHuaV5c+Kfk5iY7SWgXKu+kWX+ReQ4agqkHg89tUA@mail.gmail.com> <BCA0C66E-7AF5-4368-AAE3-FB96B09712A6@gmail.com> <20261207160600.1481471-1-lalitmaganti@gmail.com> <axj7rCbPtqy-lafh@google.com>
Message-ID: <01D09578-33D1-44AD-8A4D-D8F3CCBF4724@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



On December 9, 2026 3:56:44 AM GMT-03:00, Namhyung Kim <namhyung@kernel=2E=
org> wrote:
>Hello,
>
>On Mon, Dec 07, 2026 at 04:06:00PM +0000, Lalit Maganti wrote:
>> On Mon, Nov 9, 2026 at 8:02 PM Arnaldo Melo <arnaldo=2Emelo@gmail=2Ecom=
> wrote:
>> > I'll pick it for v7=2E4,
>>=20
>> Hi Arnaldo,
>>=20
>> Gentle ping on this one: I don't see it in perf-tools or perf-tools-nex=
t
>> yet=2E
>
>I can pick it up to perf-tools-next then=2E

Yes, please=20

- Arnaldo 
