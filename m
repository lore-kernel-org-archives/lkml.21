Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516410;
	b=dqfvZIoCDDqcE4IK5KnLVtwevTdkT6h4STvVP7R9tb5yZtVP7JQ2Mw+8ewBo9CUFWF/6
	 S+xknytJqfwFJnl6HakKrsXSQDzmUljCFJCjvm7EdrjtgLjnxiJNxjK8i1nVHGEzmPM83
	 BN8PPXXfBRIvUArU7BGRwX+zglLob+LWQhHpiM7NWwELih/mEUEBzdqTITpHtySMpztFh
	 yZVWlKbOIEVBeedyUJ4QqXY/xBhqtGxdbx6ZIO7LvyIPoKBN/xwK0l4mR1JOiqWbfwCgS
	 xDPryqAAtMYnao7ZoU7kdVAnzu3yfrNGq7u9iB9xYVvShqN9DOf9iMp8FcfYD6uPbzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
	b=W07z72XHLNFYxNBrCwKoDsIFxRUaiRqNSOrl3kRqhTFUTUNz+c6AH6j8z93BeheVoc67
	 Gzoq5s+K9CZ4398+Fc+iFzliBjscA81w5eJTN1uzN3vPbfGEOk7dvr3OMarzbw23kEcyE
	 b7g/+31GUsBO2NTBRPu5H6rTGPOr7ACSwOk+FBCd7yRjy1uM3Ctojx5MsBF12L7zjYOsi
	 2DUyjaSukIB1Bxx4rUlf4WjR7fmBDuWqTdbv8GgHialqjF2w+1wWnlfDkFdoZhLB9pmTi
	 RT6z6leKVxcWpp2pdBEcPkSBBw3YT0XwB30jjWAlWGdpauuDi9PXUfCaq2CU5ZlIy6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZ8A6UuV;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19300606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19300606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZ8A6UuV
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so47295675e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516408; x=1799121208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
        b=mZ8A6UuV5w64lJW/fBqS5OSZNAB4GssOzweu2NxkE5n8PqcuqHCLB3DDKHDyZrGlJ5
         OlwV7IrfqhBZQKX5u91vROeyD7H/eSa7oI8uiC3YMLh+/JODtJXgB14LMbXJ2xmnOH/G
         PiORt+nKWWSPSZwT3CQTxpEh7umleBQV6HyMgQlZuWV3AXum7a//Ipx+kf6QVJLRwA83
         /Cmda4mmTG2Dmgsx6eTujhjxeq5txWGDCooIzDbNZ1CHYUljl84JojkezyjGL+ZbeGSg
         Fv2jhrB3c1ZHYaRBTzM5Y10e6g0MUKbe7DVZP0gqsZCQaOId0i4yZJ2cfvTpZ4RHcIIk
         so7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516408; x=1799121208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
        b=MPvQDtyJHTZJ8NIekGK1oxOTbhVF35f6AYqfsZoZEBOsaWB39qmqU79VNCItd9crCw
         axPgGV1pQlYAbymE9/USrwpJjrDrJU4Q36V6m+fQnI+fACfTENN8jjJL0GYel20owOTJ
         1iDf3KIUzSNzIr8ux4dnfZozhnYmqLeuQjlu/5j/YD1rexjMOiw7CCzu9+Z2I1lArAoq
         YkDt9ZDAUJeCkuhVRqYpsLyvvmBWI3yFlWmS9+tGc12c3ON5NNJyUOMgtQZ7iOzGbpaG
         8XJ8YqJxpQUSj86ENgtppJ6ZfEtMEhj8E7/dqlBxchk5zHfyif/93oYcKVvfCVlGjEmy
         SwNw==
X-Forwarded-Encrypted: i=1; AL+hErGb7Oksad+W5QH/gHI3mEGHNm3NNnJeXSkDfo7ujAhNtp2c65bSVir5WZ+6ZtBTLb2uDEY/CRDn8JvUGdk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXojDxZ9fo86Hl22hwqYQFTlDhIugwniEjjoUorqcldD/2GnU/
	RF7NgBRAcd03+RedjWNhqfU5Uu91CKuniN2zN1gaVHpRGlOg+ellJY+o
X-Gm-Gg: AZFdTZcQ9NptDOjsH4Ip1hLhM7mWMXdFZIGLb9AlLxQJpjzUq60+hk4C7BUQgvpzaRr
	ZPG57x1W5V/Qs5awnF1UERQ95/M0qfQ15azbEIx06OKY247yVk5uPKWsa8u8DPLPkC3lPD/3mgo
	Ww+JhzV6Fw1zVcz22sk6sIOKwVnGsScUQWlEpNbsNQj/Btp07DXXWZJ8SIWWUAgyS+zDxmG3qUP
	3NJKqS+2ECagNU69djAt+shbIvXPmnT3+DOhs6X9BMNeWPcfmoq9R5ut7L4x2pb8mqHpooNyoPX
	H1IDgsR9h19o1Xv9IVx06JgRVQZ/F/L5Yv8ZBlLsRsPNiui6KRfQuvd76GD5imtwNQWK+BXgF70
	YP8RJFQGyntZ6HiePPubTqFNR+TyNOijRghhattlK7VX9QgGn5pkVYD4S92gkJ+bnr587AtzrLq
	JG6EP0vKy92Br/6UXiRXr0BkLz4z8uanujIpgb7OmKORPRHVB7bQi27wsPHHvKre1mCYw1WcwGy
	hhYRx8scnQKpOhCc+jpfuPMQyv8fFkJyJTkS/w2R0/whM01JDBGvqeYroKitlz5cX1QnLXMa3an
	gSFYhA4qv4nNJBQzkDrzZMyyjCTCbiBzxAEe1jSFpnWUo2HGSJT+/m2wg6A1D9MuRwsFm0qdA3E
	0WA==
X-Received: by 2002:a05:600d:82e6:b0:4bd:c422:c8aa with SMTP id 5b1f17b1804b1-4bdcf8bea79mr313029255e9.31.1798516408311;
        Mon, 28 Dec 2026 19:53:28 -0800 (PST)
Received: from [192.168.0.2] ([212.50.121.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm554655275e9.2.2026.12.28.19.53.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:53:27 -0800 (PST)
Message-ID: <f5c5fee3-d3ce-4821-9394-8a2634a559e0@gmail.com>
Date: Tue, 29 Dec 2026 05:53:44 +0200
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
Subject: Re: [PATCH v2 26/33] MIPS: ath25: mark the AHB error interrupts
 IRQF_NO_THREAD
To: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org,
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 stable+noautosel@kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-26-be8ce9341ef3@bootlin.com>
Content-Language: en-US
From: Sergey Ryazanov <ryazanov.s.a@gmail.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-26-be8ce9341ef3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/24/26 20:45, Théo Lebrun wrote:
> The AR2315 and AR5312 AHB error interrupts are requested from
> arch_init_irq(), before kthreadd exists. With forced irq threading,
> creating their irq threads dereferences a NULL kthreadd_task.
> 
> Request them with IRQF_NO_THREAD. Handlers only access registers, print
> and restart the machine.
> 
> Fixes: 1753e74ed8fa ("MIPS: ath25: add interrupts handling routines")
> Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
> Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
> Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>

Yep. After receiving the AHB error a system is effectively dead and 
there is no more scheduling delay problem.

Reviewed-by: Sergey Ryazanov <ryazanov.s.a@gmail.com>
