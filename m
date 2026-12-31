Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713203;
	b=EL/w40+0ZVjW2mpYj3qxf3vGnwRo1TaC9p7A/E1k6K57dx5bCJcx04TRE0Qc2Bf6Jgtp
	 SVGpyIjO7bqWgdIA/nrsA8SrDhh3mO8ozA2xUX3Bvj2axBtyMLFgxZcae6dkUm3GMvVqX
	 YcBqcDTzhffY9fpqJb1g0OGv3LBbBKZla9+ga1SHXxb3hY+bFSNlSI5CN4JEXH6P8Wm4l
	 iXWl8y63GkY59uQXoeRvF4cxzaVW3SRvCFVqIJCUuwBI3bmGkgtw00BpKd/ZK/wE6a6Tg
	 NqeQGtvVd+1QnO2b82hm/R9chtVa9XQyWb9N1lT31sXby8kSDLgiSF+Zf3VAIjI4+eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NVDnV0XlQttUjsFByzwIFZsSCdmOqxe4B1bcKaUgEgo=;
	b=PcCyJaEsCHO/m4hWOsUf25c1n/rnL8m9eV7mt8J/5CSOkwEjieRF204eOUqxDE6duBnl
	 Uxn9m3QpqPbI/hbu1HE18oKiwJkf4gxBqiJKhxzYCMvIfClF6zrp07r3gs0QUSisGmxKX
	 C6S8SRcKu2OWMoHtKlfaqEBAcJoL42O9gpEMrbCKUVTqaKivE/5otSEDUtlduqhGbCKW5
	 RkVNz/dqJqhrMd+Mi6AEVLQlnF1DKcQHrldL1HapF2Vi7kaJTLMi6pI/S9CJYYJmEgbnG
	 oh11PSr10RsJi6qDJit7813xWfjCCal09sP321EqV8fkjbQk4j4qAFSsGk+QaSjAzPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZrXMOkK;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98620606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98620606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZrXMOkK
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0d66a36d5so13630315ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713202; x=1799318002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NVDnV0XlQttUjsFByzwIFZsSCdmOqxe4B1bcKaUgEgo=;
        b=zZrXMOkKefN8wbb03zU4/liSCrWHufMdA9C1B8BUldB/biqEZtYtUvD2RQXcbxnGMc
         B30h6b+999ktmMIuvcIFMscJv1Xne/NtNqw899R9hAj0rJJyuPeinKtCwK1Oa9Y+NdMM
         0n13K603jmJnUrRXgOHOb9uzHjfDDuxUrEFaY/NVUpWKG2kiXlgqA7CeIUbtnrtgIqek
         AQipTm3hK5n8qZ+uAoC7uXT7aKK/7ekUpBKseexl1+fWR3pFMInqFYG1WatpiAGwiz1Q
         49JfyR2la6vOaBj36INYM83pX2DLDe0XAU26ZUf2VE5QCmz/HvOsV+7XREUwy8wiyxIQ
         Ocvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713202; x=1799318002;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NVDnV0XlQttUjsFByzwIFZsSCdmOqxe4B1bcKaUgEgo=;
        b=LT9WibHRNy2ThfMNL1nEV8TnPlL/Wv1T9njw4R8cXjSnHwAoH7Aexeg21L60AgRg2f
         3OHGztEMxj2oaYKopySCLKEYSEXiAQOxFVTl1iLtmh2F/3/6hvdQM8sLCDyXInUd6uHU
         83y/+TTD3xnm67/robOfEWqxuxUxrNwaKxSGBJbBZgrkDreqdMEeLtTR4GOh6zYoo3FN
         dvUqVOcXBHv6O87Flfr80d5jcpQjHW0nAvFsZK44RoL43FFgpLu7zLWaFxPfXqtcaEO2
         2iQyCFhjrVBc/gDTe0tYXoxPkmwztlDH2gBlJwLM0yPKF3M504PXlodGdPWA+zUf6sBe
         vfKQ==
X-Forwarded-Encrypted: i=1; AL+hErFLWBk+XdcxPhWU1q3sCRg4pW2MJnPrSUymjxmnhX3L7JmHLS2KrDmZnPW2dWhJuK48YuYnRoznOFbwCqQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1rUVWcOcRz0q9YVYWODBReYZN+nlrYYnT4jWB2gNn/UBs+Klr
	ZWpfmUYqKHY5hE90LA3jfg4ylyOttOxVQsY54Vmpi/1yHJ0HbgE6jWsD
X-Gm-Gg: AZFdTZc6QY9Y/Oe+hZkA61YqEksp4/C+O6fMJpsltOd3CZvnr5gaZ2aKj7hf5w33giA
	3ZLUu2JxM4cyzmwd4oQL2rVCVLuMw2qZi2WdHBBCWs3GeRcXzLeE28IOsNgfzJfIcYNVrY7/sLw
	RPNpM7tHmOs/QpLOo6WDnnfRsOVtiAsur6CKkB+6a0FWYbuPWvuerkJQF8YPoyL5nz8EJJfel1Z
	Z0oQ9WrMP6CfkFMml7KQak8Y8HTQDm15JAvFB5PTL+6tTCwuibBhDiDvEQNNzXngOJYe6a8TmjW
	9WQRNPBZsy6foD22oGNB3/NA5E5lqhQYFodMngr1Q67ux3g1npKZYNox5b+Jz1DuuMqYG9uq09T
	OX/rUTleqb9zik5xYDL8Ayz66ZJhwFVFxCVakHbfoB9Yb8z32jlXyU43gOhVFxv7p7argy2AhFa
	ibrF+vNm605jXR80u55lXn2zJzAB0N5FmdPsupv2CuY66fvXqdkgrSqGqyJXB+BG1ZGwfwEyFkQ
	4wv9OvVa2jGSth20znAM2CV3uEwv2QsZ/3IhtVmCTk5UOmbXc1wHLd1wLEhUfwQNHuSm8TjIYZN
	pghrShnQoY1WcFTXepaXfygCiTOKO7L5QPEh1RBgIrbxvL/VORSGdmC2Vsv/kgNDfzP6/+7o8mV
	JM1/EkG6eJ4B0zF+b9QH0Uw==
X-Received: by 2002:a17:90b:3d92:b0:3bb:9904:9a4c with SMTP id 98e67ed59e1d1-3bbbbce2405mr34808644a91.6.1798713201952;
        Thu, 31 Dec 2026 02:33:21 -0800 (PST)
Received: from [192.168.29.105] ([49.43.117.78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm32452500a91.0.2026.12.31.02.33.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:33:21 -0800 (PST)
Message-ID: <3174a507-14de-4c29-88c1-13c6f04919c2@gmail.com>
Date: Thu, 31 Dec 2026 16:03:15 +0530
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
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Subject: Re: [PATCH] drm/xe/pagefault: Wake a worker which is asleep for a new
 page fault
To: Matthew Brost <matthew.brost@intel.com>
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maciej Patelczyk <maciej.patelczyk@intel.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, matthew.auld@intel.com
References: <20261223-pagefault-wake-v1-1-c4412fc147e5@gmail.com>
 <ayzA/y6orgYB7DRS@gsse-cloud1.jf.intel.com>
Content-Language: en-US
In-Reply-To: <ayzA/y6orgYB7DRS@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Wed, Dec 23, 2026 at 10:51:43PM -0800, Matthew Brost wrote:
> I don't think you need pf_work->awake though...

Right, that's simpler. I dropped it in v2 and kept current_pf_work.

I kept the wakeup in xe_pagefault_queue_pop() though. Requeuing
faults doesn't wake another worker, so one worker can end up
servicing all of them.

With 8 workers and 16 faults, that took 323 ms without the wakeup
and 62 ms with it. That's on UML with a 20 ms sleep per fault.


Rahul
