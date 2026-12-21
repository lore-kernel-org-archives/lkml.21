Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864729;
	b=nbxGLOGon7kchhpdToxuDETo0qjNkxJ/oK7MO10MKv19WMM0+nLvAQwRrNjwoLrQNXcG
	 aI9TU6xzmvtPCISf3OHAKhYWpCIDgOk1vwmFC2lBR5hM7mSwMnz0+DO3yuUbjlAJUdPh0
	 x3Hnvy6IKGyGtEOqEG/wymQ5ux/HNuPTkH3f124i/3o/CTk9cT5+/QUksWwME1dbX0jtU
	 lnfprrTzxCkOwUP2/gP6KAKmIHXtr3ToK2MbMwN0tcVKziqFQj0WwoCEXnt4PsTsoCwdM
	 NVyTsugIPnO82FA6WRVXP76ZO1sWlt3CbNqNWO02E9QiZ5hlrsHSOGNJB9PY2YlMewQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uHhat25I5SWFSaoY9ANT5M0fGz+MzJeOnG07BLb2H7k=;
	b=24QMkYsMR2n3IpInlNVMQNonj6AmR1Fb3bX5MtnZZi4OOM+CqOvaScbMFi9SYn6nrF1a
	 MrLuJtk/xSmUv4sz07xCi+0JUaqj4euSxNX3UVyZcwp02lY/H7JDBHH88sL2K8lRWE9Jv
	 VDrli8P0AWNhIy4Tbz+Qr7D1k5fkHNJEvfXoasLgP2Otb3HGYZ3Ad9k7jPkx1mPlNsUK8
	 niyD6CvCJJkdMF4wd9eGncXiwmI2XJRg1bUaC2Vksgdh9MOvqC/Xs/O2pdqoXPvC04Uok
	 ntL/14+698s60qGHg0WX2qg51cJqS5uFpIPod4AYCs4JMATXAylIzWO3PWr2O8hc0fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=PFUcNG6S;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA15606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=PFUcNG6S
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-716b58a4365so2304522eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1797864726; x=1798469526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uHhat25I5SWFSaoY9ANT5M0fGz+MzJeOnG07BLb2H7k=;
        b=PFUcNG6SaJr6oH+wfpbylL+uG57hCMWGhUg3n05CPJaz1Q9LyMKddWwcbHp6WRPHWW
         15giTR6Ua0zsDE+OoE+aC3l2oUGl4s8VBSoN4K9rUHVXzqWGT1+dZYq6PwdvBfKxsbx/
         sb9YSuygXQOnmyev31taNfhIIwnrdAzeRDmc8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864726; x=1798469526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uHhat25I5SWFSaoY9ANT5M0fGz+MzJeOnG07BLb2H7k=;
        b=HEx/HDrCoFYdxnGKgMlnoFNqkUXKFucJ104UJuGl6QAU6tV5NAwswiCy9exyAIKGzE
         26Le+jeEw5330GslQubU9CnySU7NC54gu5Jb9F6Z5mwLy15H33Cb8uvzrJTORXa5hOzA
         tcp/366y8fwAdY9UuNBkDpSGRMwibiQbsxNDCeGUyr9g7sPxevGfdCWJu+8WgaX/htWx
         bRq/gV9zN47vgttAeE2lv3q4RJtKXq6hOk/MAqaTpe+YRbjrQTk7nFpdpf0pQodYKT4K
         Au0qNT2tNsFX94xdv7+/PsUf5HEuKFueJQaJR+pD9Y0xKTCsVcfixtKYv+Tt7JlArDvX
         i8Rw==
X-Forwarded-Encrypted: i=1; AL+hErHZhO471On9w/84aCRJ411igSuRpxMtuxvJ2JB1WdvyRHCclnjAR6CrMZC0gmn+YBPHdmhr4v7IUd0ZokQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsc5ErraH9Vlnbh4qpAPLVfJWS+tMDnUHh1gnKSqceS0nauviJ
	B45s8JBUyYN8k1INa0g5vuCQGlMjV65ptFlcqQR6Ysg8PODV5rYHeBbdjfcTR2KE8A==
X-Gm-Gg: AZFdTZfgZ7dhjcrSFX6j0k5LXwXY5zy0VYrQ4I9VdmAy+6TesmFxFZ0Gpy3ui05y5z+
	MO6R2cyW8YZMGMXSP+9RRwUFFBF1TXUbYxeVH0mC7t/AlGByKYaqu1bV8dxm8EsB79Gt96nL+aX
	mfEXuRDsQBUGFrjpJCqsanbL3tLxZz+rnIsKbzym76YL305ydzXQD8/3rE59lex2Z+YlgcPbujB
	73VZZuKop6rSUp2Dj+JFLlxh5mqtiwP4I9ubQK9RoHEe8lKCWG3sk71niAA8rIu/QDM8bEaM1kA
	qeWoJqwWRtlK55uwyXsNobzgkYgFdlS6afgZTPpTG59gsWv13NWZu1DQheU2TIspPiQ1TcpCi27
	IPssElJxIMw2ditIoYy8HFGUi4t3n1YwtxVoLA2vTxFt8q2JoVKf4yiOa9JzH79fI6fez5EKxVX
	kxMSx3VOFDx9vp6PX+2ChtdwLSeVd9fUMctNTE185YzYNOCd4AwXvZz+khl6hE/YQ13qWdEgMrP
	H56QBwg/ZqwhX5TsOepHaVcWo++sDp8wfccq989hYPqzjp/6YTb07lLFtQYl2yCTnoJSMWHUcZ7
	sISxTO6/hf3rQNOX094tQAdeIAha0ivZNoZYmUnsBd3xn3KT
X-Received: by 2002:a05:6820:2904:b0:71d:fad1:5d5b with SMTP id 006d021491bc7-72ede24e647mr5075827eaf.20.1797864726596;
        Mon, 21 Dec 2026 06:52:06 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 46e09a7af769-8665c53ca2bsm5290521a34.25.2026.12.21.06.52.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:52:06 -0800 (PST)
Message-ID: <fdd75c02-0ace-436c-9630-3b54957c7084@ieee.org>
Date: Mon, 21 Dec 2026 08:52:05 -0600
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
Subject: Re: [PATCH] net: ipa: use atomic_set_release() for modem_state
 transitions
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, Alex Elder <elder@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179784542789.438758.8435227566049237943@otcaix.iscas.ac.cn>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <179784542789.438758.8435227566049237943@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 3:30 AM, wangyang wrote:
> ipa_modem_start() and ipa_modem_stop() call smp_mb__after_atomic()
> immediately after atomic_set(&ipa->modem_state, ...). Because
> atomic_set() is not an RMW atomic operation, smp_mb__after_atomic() does
> not order it on weakly ordered architectures such as arm64. Moreover, the
> barrier sits after the state store rather than before it, so it does not
> publish the preceding ipa->modem_netdev / netdev teardown updates before
> transitioning modem_state, and ipa_modem_stop() reads ipa->modem_netdev
> before its atomic_cmpxchg() acquires the RUNNING -> STOPPING transition.
> 
> Use atomic_set_release() on both exit transitions and read
> ipa->modem_netdev after the atomic_cmpxchg() check in ipa_modem_stop()
> (atomic_cmpxchg() already provides the pairing acquire ordering).
> 
> Not build- or runtime-tested on Qualcomm IPA hardware (verified patch
> context against current mainline).
> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

I haven't tested this either, but it would be extremely hard to
reproduce any behavior where this would matter anyway.

How did you find this?  Was it simply by inspection, or did you
use a tool of some kind to identify it?

This looks like a good fix.  atomic_set_release() ensures that what
we did before setting the modem_state variable is published, which
is what we want here.

I also agree that in modem_stop() we should wait until *after* the
atomic_cmpxchg() (which implements a full barrier) succeeds, so we
know the data we want has completed. That includes this assignment
in ipa_modem_start():

         ipa->modem_netdev = netdev;

Thanks for your fix.

Reviewed-by: Alex Elder <elder@riscstar.com>


> ---
> diff --git a/drivers/net/ipa/ipa_modem.c b/drivers/net/ipa/ipa_modem.c
> --- a/drivers/net/ipa/ipa_modem.c
> +++ b/drivers/net/ipa/ipa_modem.c
> @@ -356,17 +356,16 @@
>   
>   out_set_state:
>   	if (ret)
> -		atomic_set(&ipa->modem_state, IPA_MODEM_STATE_STOPPED);
> +		atomic_set_release(&ipa->modem_state, IPA_MODEM_STATE_STOPPED);
>   	else
> -		atomic_set(&ipa->modem_state, IPA_MODEM_STATE_RUNNING);
> -	smp_mb__after_atomic();
> +		atomic_set_release(&ipa->modem_state, IPA_MODEM_STATE_RUNNING);
>   
>   	return ret;
>   }
>   
>   int ipa_modem_stop(struct ipa *ipa)
>   {
> -	struct net_device *netdev = ipa->modem_netdev;
> +	struct net_device *netdev;
>   	enum ipa_modem_state state;
>   
>   	/* Only attempt to stop the modem if it's running */
> @@ -382,6 +381,7 @@
>   		return -EBUSY;
>   
>   	/* Clean up the netdev and endpoints if it was started */
> +	netdev = ipa->modem_netdev;
>   	if (netdev) {
>   		struct ipa_priv *priv = netdev_priv(netdev);
>   
> @@ -398,8 +398,7 @@
>   		free_netdev(netdev);
>   	}
>   
> -	atomic_set(&ipa->modem_state, IPA_MODEM_STATE_STOPPED);
> -	smp_mb__after_atomic();
> +	atomic_set_release(&ipa->modem_state, IPA_MODEM_STATE_STOPPED);
>   
>   	return 0;
>   }

