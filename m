Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984007;
	b=zAcFVALYEgmsdlBRbT+K5Yhr6S+VR/E3W6DhB4kx3Z+YJclcQsMJfSQYSvfYABnhpUYL
	 gmNE7J+4KgT3+zzGuhp3MnjZzjkZsOSW4vZYDmOKSK+VFa5/2HswYgFD1TRij7D7sgrtp
	 zKOYMAJjbdfY2lorWTGA/5UvqqZcPXdpgZymkOycrcbjaBjI5M52NyB996bm0IcEbFmSn
	 qQVKeMsL2afYPBTcMKfPZ9dmfnk0MFmiW23GYbiR4ZFQ6rWMyr9j59kqvRu9+bQITXGRF
	 shfF7v3E7gC0YgLFgQAXPbsxEJKx/kk7uO+4E61UaYnlXL66BU2UnuPW+sEvxxfQZpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=svFV+caUCPCq+GszhMspt2H3d9wYbHeRBEFRQblNypc=;
	b=k+zTt8m1+jScvsPPqRh5s4BDsIwBx8uM+/zLdqWC17RPXytWzGYCGXFdc5pLd5zSS+Jq
	 hCLqkQjxKox/+Ftl0qRgQ8KgQWy4G3ZBkf+RaRAcHBJmQvW+ZAdjAcrTEJ8ogqOazmWJB
	 8Vv/nhK4V9/4OFIZjccfSu1whx5YNv5qAIakSQDYCnDV/SaUqVw/Z0gRCe3ewHvPlg3Py
	 GcSORIS1qWZkolk2HK3mdjzErt07BD56yPirubEHkqrywLk+vXuroVCTiTIlebedeMXiX
	 bPMe/tVizCgoSKAtQpNboh39njsscM6QRB8I+otCB7tR1odvR1OfH/R+tuvcAr+xgRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=minyard.net;
	spf=pass smtp.mailfrom=minyard.net;
	dkim=pass header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=i0p8BT3w;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5447606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5447606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=minyard.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=i0p8BT3w
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-5883d42c34bso718071b6e.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1797984006; x=1798588806; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=svFV+caUCPCq+GszhMspt2H3d9wYbHeRBEFRQblNypc=;
        b=i0p8BT3wYzc1HKm0jpVCcwf+U/pK1kOQ+cX26ooTzT1Y8RltXHCMLdB5UVxzwsSmLz
         xakrxJsp+lqrDpQZHTvS9pkDF2029NJbBeKXeFAHjqCC1e3Wm62sPSq/fgWlgy3ThxmR
         H0bne9lUS5iXO3Hv3tKARV5h0oeyFaEQri2jqz73T3bepyVl3TAtdkjKPMt6zDwSs1cU
         RUpIgfYVz9FFdp3ER4qNkApIgtu/2guWH8nH5nHenz65HKwcSCusL7MLuY2Sr48h4eR6
         CC2N2/6zDUIIZZmwV62Iy2Zdq57JHTS2T86nN6Zhh7Xb0V7OpiLUPfiWOXKZjw1aPegQ
         BhGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984006; x=1798588806;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=svFV+caUCPCq+GszhMspt2H3d9wYbHeRBEFRQblNypc=;
        b=RgmzfqQOFCWC6VEApcsrmzm7ED6Dp4IFWjibJ2B9qyLPEIWmAo5JRAY1YsS2I17hIM
         9Y09zQ5AX8E+iAs/ranfP+GM85yrKcDnlgGFYMGwn67JAVKb9a7cw7Fc7x17GJrAf8Bi
         MQP4IAQyzdJZcSEvJvB1hkojbCLNN/F8uRHG0RLon0gC2WmVX8gZyIa+VkG2Flu+WtAy
         E1YySBvbc8y8TDwwggD/TjpiHwgFhNX2wcPZIIiFxCeICYya8jeU5NnJiQ2Vu4iyZTXj
         m72hrl9ZA1F0t9TK8fiNvrL2/b6JvTgHiluPlc4hbGSEaGxAc+SmsMlFqJzaPxAyhuUy
         fYow==
X-Forwarded-Encrypted: i=1; AL+hErG6hmlBnglQM8fhq4pTSWCpaqyHlVow4BFQR2/GiIJXJ5FAE31f5/vhhsx/QkhxcV+fBUf0lVKaCr0ikV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB7N2sZ1M6b9N+57uY3jsra2j/650+czuMJZt1tqquBVGZetqZ
	oehLIekoV0Tn60bgRZa9oAi9Gy/Ws/Q+UrIZA5Ki8FLvIp8KOrzrAR6jzFsHIKdBhHk=
X-Gm-Gg: AZFdTZc0eo6QQAL3J2adWW7MamUMQGlQWoRBYLmlIZRJuZn+uTGe0AKdwQaY6Xe7bXr
	6/lnb0ddegJRkvWfQWgvvt61lxNb6i6TvyuHAMhgPpqQz28C00oFoJJqEHA7c4Qsuu3gFkxdhtr
	QP58bZk4beGNM/sM56aAQlYh/xXtv8e9c3no6Y/n/+yTYI6Y+/iXNlLImgi3yPbe3bbsEfEe9SV
	b+CwBB3RrDdkooMaECKD9ib/mT1x7dXAOQX3c77ITJ9uILRzLpARXg82iiFGiNBFoS2OGvZYt2z
	8QSNSwQcNii4msRUXa8Q21q7nyKlakF9ELrId09UAqt2Wf/wh7zdUKntdr6zHwNcDy9T/PaiHTJ
	41FHEq/pW7ZA8jiaxgiYY0NcX6yeHbzJ5Hzgw0ttn6zjArXgNze1XsR0a/HzifbEMOklAC+KOlv
	xdQMIIWsWfxOHh07DZutTSAfXtu5ZWgwyQERVmE1l9C290iPbArIDCp7WQZZy00fq0YPkF+gJ2I
	wp3JKvxeqXqjm1iXchdH4jHKv1EDEaE0sqO4eD7ru4rSd1tWaC+tjL/jzlGZzMW8C4eFsil9k8a
	lSq7jEdQr7z7m+UnlWW8kn2eI6lghumYZ5KBBa8jMYeV/TIsMRe1M8dZOQrVxtSQN6i+k09i3vp
	oUxVBp65xPGyYHMClDGFRhfcQkYbXFLON7yA41hGyUcA2w7pFDfNRoubZMvJ1ieVWbbIgilCJJ0
	+M2dkQiyvcd/9YnOABAwsX3e//6zrE8cs=
X-Received: by 2002:a05:6808:350b:b0:588:9171:c766 with SMTP id 5614622812f47-589a31470b9mr3471970b6e.28.1797984005682;
        Tue, 22 Dec 2026 16:00:05 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:2f32:e466:d3ef:5b82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm8230693b6e.11.2026.12.22.16.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:00:03 -0800 (PST)
Date: Tue, 22 Dec 2026 17:59:58 -0600
From: Corey Minyard <corey@minyard.net>
To: weidongw@illinois.edu
Cc: Andrew Manley <andrew.manley@sealingtech.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ipmi: ipmb: Stop the transmit thread before clearing
 client and slave
Message-ID: <aysO_uoA71BQX2xq@mail.minyard.net>
Reply-To: corey@minyard.net
References: <20261222-kbug-l2310-v1-1-fb971fdcb7ef@illinois.edu>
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
In-Reply-To: <20261222-kbug-l2310-v1-1-fb971fdcb7ef@illinois.edu>

On Tue, Dec 22, 2026 at 05:28:26PM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> ipmi_ipmb_cleanup() sets iidev->client and iidev->slave to NULL before
> stopping the transmit thread. If a command is waiting for its response,
> the wakeup from ipmi_ipmb_stop_thread() makes the thread retry the
> send, and i2c_transfer(iidev->client->adapter, ...) oopses on the NULL
> client. Stop the thread first.

I can see the issue, but I think it would be better after the
i2c_slave_unregister() (after the if statement).  That way you know
nothing is coming in from i2c when you shut the thread down.

Hopefully people using this code will comment.

-corey

> 
> Found by a static analysis tool.
> 
> Fixes: 63c4eb347164 ("ipmi:ipmb: Add initial support for IPMI over IPMB")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/char/ipmi/ipmi_ipmb.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/char/ipmi/ipmi_ipmb.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/char/ipmi/ipmi_ipmb.c b/drivers/char/ipmi/ipmi_ipmb.c
> index 0396e024c1b0..96a30037375b 100644
> --- a/drivers/char/ipmi/ipmi_ipmb.c
> +++ b/drivers/char/ipmi/ipmi_ipmb.c
> @@ -443,6 +443,7 @@ static void ipmi_ipmb_request_events(void *send_info)
>  
>  static void ipmi_ipmb_cleanup(struct ipmi_ipmb_dev *iidev)
>  {
> +	ipmi_ipmb_stop_thread(iidev);
>  	if (iidev->slave) {
>  		i2c_slave_unregister(iidev->slave);
>  		if (iidev->slave != iidev->client)
> @@ -450,7 +451,6 @@ static void ipmi_ipmb_cleanup(struct ipmi_ipmb_dev *iidev)
>  	}
>  	iidev->slave = NULL;
>  	iidev->client = NULL;
> -	ipmi_ipmb_stop_thread(iidev);
>  }
>  
>  static void ipmi_ipmb_remove(struct i2c_client *client)
> 
> ---
> base-commit: fa24f871aa15441dc509b2642318b82d7f5bbf0d
> change-id: 20261222-kbug-l2310-7cc4908e3f60
> 
> Best regards,
> --  
> Weidong Wang <weidongw@illinois.edu>
> 
> 
