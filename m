Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742590;
	b=3qOcQ8YvBO+p7NzzkHeYgieyk3CxxnB1SAHt2R1714GVKX1/zOr3ydpegfCjo/2pEXsa
	 CTlESFWMGo7pcTfx/NmR3bIR1AVSVE6Rft+QJhwRXuZt/eS80WamQDbtovL3LhcUdBwCn
	 9HG/VFc7SlzS7HS9aZ9xybggICwqNXNNSGG1pNEc+JnRbE4k0Nobyk1N8Zlvbcu6tHxZE
	 WKXvDqmCOGQPSoC6H4+UfMyKjLnhHx5Rpo1LkdtSAz4BVzYElvniyAA/hUtVk2RLdmkSA
	 JN4yra5xWEqc5kCol4RgGl8S8beseIphlVljzZIslOT7/d9Thum83YF+VRH8CvlUQIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gizBd0bNZLitM5OZwALzGPjEZ0cQ4neCXoxaslax5kQ=;
	b=o0XSoQ5byFt1uwP3BXSvjO56hkBM37soY4nuZ4ipgCneBdeJsOfWPh6oK70PD3Z6ttQF
	 W0Gl3hhq/tfWcZF+itsVt7eQkFNf+CY5po0JLtiyGwc5DNgw1+pMZraxosu/YiL1PJYNr
	 k2YylZ0PC8dapG4l7fkPAvk2Yzx49J5mlG9DS27RuBYJQKJ++6fbSP5a/B8p5pkv//Z5+
	 LSNc+1saN2MNgI6UJ/t3qP0B25MHpGOaJNWsQXLyvQH8jbvnsyNs7RF5HIedzDasEFZrf
	 fKPYVqaAxICvEk1u69iTl3B7qnuDj7IyFXBCMEfkyelKH+Tzlj3ihf16XRpz+Elw3rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w8JKlJAC;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945BB606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w8JKlJAC
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1758530a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:09:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796742589; x=1797347389; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gizBd0bNZLitM5OZwALzGPjEZ0cQ4neCXoxaslax5kQ=;
        b=w8JKlJACkAJ//zWpe5P1O1Cdx4JCtUHIr8Tb6zldBWrAkcaByEsYkczBeKq29iTvjA
         OpThe3HPZ1u6OK1e1hzsMtFX/dB8uml3bp3Hw+QMjCNoYM+88dVnZcF9UVXuCWqS+paR
         1T+0WpDoHjgeK0UJDjBhK7BOG/1Kakkn2wsY6g1SJGagJB2zaQekDpFj0PSn5j9P480I
         tzCAVBgEf00zuESZqESfzBwk67+YdPR/2AAe5//0OHo9ZvDLffbFNTAl6CA8j6wEZMWr
         JXXZnF+JqV0C5YrsXbuYPoDZziBfAC+hqQDrz76eYekrWwNZhDXjfLN9pacqUV+XvRQ3
         QgWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742589; x=1797347389;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gizBd0bNZLitM5OZwALzGPjEZ0cQ4neCXoxaslax5kQ=;
        b=FVMX4UulsMYWqCIr1FPY7rQm73Zt3vBQFmFjc5MjmpUse9QRV/se9kaVi42fypDSeV
         4Dw+3agofUbc2PqlGR8y8/dxWXqeF5PdfNbPLoGj1dHdH1HP5QVUYS78DFzSfxzLJngQ
         6YVbtTaMxbix2IeAA6b3heB0csZuJhpvzvro5eKR7wKD1izI/CU8tk2Az7x0e+ScMsI0
         /xbAN9luhpMUokuzCvpVjR0hf/3mqEptf8lgTLfO5doMNdPv23mhUCYhDSrsQYnGrTaf
         6WusTGvz15r7Ha3A4Hyyg7lmyEN63C8KRKY5sXQKFwRdyLPu5z8lRaH1C/B06aQd0aTN
         Lxpg==
X-Forwarded-Encrypted: i=1; AL+hErHWZvW66lLUYtoYCO811DaDxw1/xm1JqUKcRBmIobbjT4qdTsEw0k1UrD7mQTSkS6qNrG6DGRSoe6vjm8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgvCFfz1dAbfdTJ4pu0es4R6vTtGVSgMohSAGxB86weUtoSWXC
	tPvrWVSWnrElX2LmbUOzDspoinzuBUhFKeKvRU1Rx5WZNjJxvl+X11bjhLG6ddyjTzg=
X-Gm-Gg: AZFdTZe33ov6+6g/7Tu9BGl7i7c5Xqd9U7u8pm5Q9F2RmAILFlTlgnA4imwuWojE3BA
	/SQGDwfBIF2wo5VqCpKW8fq7zalVMlM79csS+IBgFa17jIU2T2XPDIJTz9kP5lfrw0ecWh5yVOi
	1SbNO6Zwg6tQe+6u84rLbfNMJoY8dUQ/UmvBy1VvOZDldb+TqkWOdFxIdJMaUQxlPE35sqAV68D
	wydDClA59s1KunjXhbEG3hB86ymSXrs9YjJvDYG6l4w65ICEMxCcgcM09YucLcPV+/Gwl9e/kZ5
	d8ufe5RqcMUXU9Ca14GX10XIcOxgPeCOYxo5S2JVExufwLSrTthfM8haoH8+Z+26bR/ijBQBCaG
	YrbICwwYxA5U3IJ1a4dGfmgGdWVQeHq+9KHKns2hgs9k5S4c4UnXCG6K+DnfNIy2j7bWrv+UgHg
	V/jmgVQygwJ5OzeQ0gHt2n+DQHg7JIJkGlU8hvr7KPzIlgwl5Yl+ogH0/BbkEKDC8OYcBBRnS1S
	xa1AOi/fm4f9NYk4uIk5g/iOy/gL163R+S4KYt6Lc/Lj+Pr7speIDlVSqleHMbqFsXhmnkrq3ud
	JFsQrvqiXulOH5dwsj1jP/QlfLP7VQ==
X-Received: by 2002:a17:90b:3806:b0:3b3:af8e:ea8d with SMTP id 98e67ed59e1d1-3b5e064d510mr13315775a91.39.1796742588727;
        Tue, 08 Dec 2026 07:09:48 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:3cc0:305:3786:f7bb])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce150ccc28fsm3628856a12.18.2026.12.08.07.09.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:09:48 -0800 (PST)
Date: Tue, 8 Dec 2026 09:09:46 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Yonghao Zhang <hyz3367@gmail.com>
Cc: andersson@kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] remoteproc: core: Guard against a missing stop()
 in the attach unwind
Message-ID: <axgdukNX2yZ5cVt0@p14s>
References: <20261124071409.972-1-hyz3367@gmail.com>
 <20261124071409.972-4-hyz3367@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124071409.972-4-hyz3367@gmail.com>

On Tue, Nov 24, 2026 at 03:14:08PM +0800, Yonghao Zhang wrote:
> When the subdevice registration fails after a successful ops->attach(),
> __rproc_attach() unrolls with an unconditional ops->stop() call: an
> implementation without stop() turns that error path into a NULL
> dereference.
> 
> An attach-only implementation, such as commit 1168af40b1ad ("remoteproc:
> k3-r5: Add support for IPC-only mode for all R5Fs"), has no stop() and
> can reach that path.  Skip the rollback call when there is no stop():
> with nothing to roll the attach back with, the processor stays running
> and the failure is reported by the attach attempt itself.
> 
> Fixes: d848a4819d85 ("remoteproc: Introducing function rproc_attach()")
> Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
> ---
>  drivers/remoteproc/remoteproc_core.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> index e44b45510b4e..8c3fc85b8f04 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -1357,7 +1357,10 @@ static int __rproc_attach(struct rproc *rproc)
>  	if (ret) {
>  		dev_err(dev, "failed to probe subdevices for %s: %d\n",
>  			rproc->name, ret);
> -		goto stop_rproc;
> +		if (rproc->ops->stop)
> +			goto stop_rproc;
> +		dev_err(dev, "can't roll %s back: no stop()\n", rproc->name);

Please remove this error message.

> +		goto unprepare_subdevices;
>  	}
>  
>  	rproc->state = RPROC_ATTACHED;
> -- 
> 2.34.1
> 
