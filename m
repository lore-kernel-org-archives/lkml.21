Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030306;
	b=G89pFM77feWEU0TXE4Gi/54VM7Wi4wuxO2fh0beZUYdvzzAOHWTgdfe3K1UBuclLTXQS
	 MyVDmhvORxVZSKQOUjMW7WkIOo8XP9N0Wy+ImT1fDRq5K8y2Airsd5/IM0DPGS0Dd08BB
	 vRh4rwqJIvYXuVd8CyMczInNHz7Mq7jQKtoDIv+viT+SOQHwOxfBkcYUrw8KJNrtiAhFV
	 9Q7NEd+0MSMIRMW2Ndm6qVuxpsF0viEjspyDUs7+EkXqYrJc/ZSOcGqBVPi+CNphtBSmQ
	 XRUgaGPBswNbQHYez2/yuHUJ45uI9j4ERJANqkULJ3R8pfLT4LY/onvrvWK9AxDwE5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=329n6EV79JNXomOGyqg5g6VV1jLh8n5Vrr1ISO6qHr8=;
	b=sQ9AIk2ek10rzblB1U2esfswkbE9xabpTbjFc/11kdwWgxCNppsKf800vFDeylMuhCEr
	 E6reASAq2vcSRHFnSYVhcyxaqR4/MiG1cD0Dq6F/yvUkh6QrJDWzLgecU3edA6Yu5b+e4
	 5xAyIkFu+auM1bv5sL1E5yr4B3pe6L5EyHgRh995tWJjcjs3GRqpggdQdhJguYFcti+M3
	 YHdyJqa0n3yoodYPuu+TapkHZcuw0UuXew48hhd8sy+Th3f4x1JNzXvp7odxvzUzDeYeB
	 zuUYZSTD5uhHAf0WHsZvMgWu5nZ/5NX8EpSZRteXsP6yoNrttpC1oQd5H1fO9yRoQrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=minyard.net;
	spf=pass smtp.mailfrom=minyard.net;
	dkim=pass header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=hBN056Zr;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56F4606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=minyard.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=hBN056Zr
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86667bee4d4so1042569a34.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1798030304; x=1798635104; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=329n6EV79JNXomOGyqg5g6VV1jLh8n5Vrr1ISO6qHr8=;
        b=hBN056Zrk2FPoTk0tCq1iVSvKlNK6h9f+lKk9kiR4h24yXkPVsj+aNoa8HjHH9H1qs
         ZG1CmP+Mgx5TnJiPvd8YYKENAi90dxjS+S6wDHpRmSbY+Ve8oNyK27GAve17dqK5cCeI
         WCYm22Z2R0TzO/qJeMZSF9Znk5dysKorfPvbUh1YY3GRJabct+K8ZnJuUqr9jPk1CxfU
         qz+0rgZRdHs1yGsyaLX73TwpvM01oieObtwTLcnFttiuxT2T0gGG0axiSdHqvkntpTSl
         9ZdaVGCS2eFNxsC64DMCEOTVi8S52sKYJ7gKge4i8D7RuEEqEeNHkrdwebbKNiOq5nKP
         u1Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030304; x=1798635104;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=329n6EV79JNXomOGyqg5g6VV1jLh8n5Vrr1ISO6qHr8=;
        b=xzgl/sz88GvJPtENtoQLX4xtTLwF+Ob8uxwvdSNItwdq778kPA09yYjjXre3uC+A23
         8EyMH9ZNXndbM60RGiN14icMddEuyAW/PkEbB1kEhBoU/k3yKafGB9FZLxxvGcPdfXiZ
         e9/8iT7GS3Kyir4boOBHPIQjpYv8NT2n6MhVov4xxmO1Di/amj5/AKOTqF+DGhy7NI2t
         wul3njdJtGFWYAzwKrF/wnNj69Yejxs4Mf8cC7wJmJ1uCqWxkut4jyildcXf6eqYMgxl
         6kIAVaJW9DmD3cSfkG4I/b86DBvK0zF3l1Qo2Z3YEj2afdOQlpWY58rhg40waz8D169P
         joEg==
X-Forwarded-Encrypted: i=1; AL+hErFs7kWMu97dBgeql3/UMNSge2kQ2mBamsb6rYdXUGcEDu8MLf6gh5e0Dqx9Kjyd1wVEVw5jKtSciOIHqO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVhtR6w3pz2xQr4mRqoGyoRbE/mamgF7bWbHJIuotojusmt0cn
	ZPGacQft4lUoOeTvXY4hLLAaP6/NF6lj8PAhgYFsZdxXtNdzVJf8yPvG488bkVxD0jY=
X-Gm-Gg: AZFdTZdEVT+N/10SN7wBLcXK8CzcEQimNSfYg12o6fJXygeVQFB1nsTeDzCFcn3KVDA
	WlcQB1si4+A1DzU37kVpBQaMGxPVVNcXJamGc1QjqcpBm/ffsuzw9PD5TYe+X/6xiEJa9UnDdIb
	cd0UyfOnkb2kQTj3kd76JgBStvUo29TVlVAjwUhoiY2XOa4Rw0AQ7HLA5UojM2JUXi9DidpnVYO
	udcaA1+9KdZnAxMidQm3SDtWUZVZm+UVS6koYWDmnYM8YgI6NElVmaikKc383N3RSImKLy/ecpM
	YlNwwl1LiirzveIi76ICtSH1TmdxrEyIS5NQmDXEMv4MmmuhY6fT677Serz59PMT65r3thWRNjU
	kp3ditm17TZl+1ylLEyoNN71Ss5SWLbqZXGcIjX/j3gCDXBn4GSaqRiDIdimBnkzCdqU7URBHyY
	jb6rr5EzYpuOca5vTrcnTFt3+YVKoeKGzA2EXE4uX0R23rGjF21Whr5ksqQ4oAf9dUwo62P7zg0
	D0/TNG1DHhY+oh1c1Nihxs8qslcaF3AbWn+/iv48SNKMQH5ZLvnoacb3XJ2JT3RHZAalmc2HnbV
	S8JcZDDIL5TGrcdUj8yhfZf6wF39QiEDmjPFd4CpP5IMTfpfKHWyeiXeQSYsYZJ91eIv1o9/0sC
	MWC3I+ttlxh5qDWzGjt3WkQZxkfqB7F24IVgSHKWZV8jo+WgDrB7Rgl9zmfNx0ZnQ5gxD+IKF5X
	Eg9BJrNA41q8ZyBCdLrRTaoHR0vd7DLn0=
X-Received: by 2002:a05:6830:4388:b0:866:5662:43e5 with SMTP id 46e09a7af769-8668403a184mr4207780a34.18.1798030304527;
        Wed, 23 Dec 2026 04:51:44 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:2f32:e466:d3ef:5b82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm9620867a34.24.2026.12.23.04.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:51:43 -0800 (PST)
Date: Wed, 23 Dec 2026 06:51:40 -0600
From: Corey Minyard <corey@minyard.net>
To: weidongw@illinois.edu
Cc: Andrew Manley <andrew.manley@sealingtech.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ipmi: ipmb: Stop the transmit thread before clearing
 client and slave
Message-ID: <ayvD3J6fW66GaGIV@mail.minyard.net>
Reply-To: corey@minyard.net
References: <20261223-kbug-l2310-v2-1-369c9585d216@illinois.edu>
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
In-Reply-To: <20261223-kbug-l2310-v2-1-369c9585d216@illinois.edu>

On Wed, Dec 23, 2026 at 02:31:51AM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> ipmi_ipmb_cleanup() clears iidev->client before stopping the thread, so
> a thread waiting for a response retries and oopses in i2c_transfer().
> Stop the thread once the slave is unregistered, before the slave device
> is released and the pointers are cleared.
> 
> Found by a static analysis tool.
> 
> Fixes: 63c4eb347164 ("ipmi:ipmb: Add initial support for IPMI over IPMB")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> Changes in v2:
> - Stop the thread after i2c_slave_unregister() (Corey Minyard), before
>   i2c_unregister_device(), since the thread reads iidev->slave->addr.
> - v1: https://lore.kernel.org/all/20261222-kbug-l2310-v1-1-fb971fdcb7ef@illinois.edu/
> 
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
> index 0396e024c1b0..fdbc4a33eb6b 100644
> --- a/drivers/char/ipmi/ipmi_ipmb.c
> +++ b/drivers/char/ipmi/ipmi_ipmb.c
> @@ -445,12 +445,12 @@ static void ipmi_ipmb_cleanup(struct ipmi_ipmb_dev *iidev)
>  {
>  	if (iidev->slave) {
>  		i2c_slave_unregister(iidev->slave);
> +		ipmi_ipmb_stop_thread(iidev);
>  		if (iidev->slave != iidev->client)
>  			i2c_unregister_device(iidev->slave);
>  	}

Well, in this case, it's not run if iidev->slave is NULL.  I think
it would be safer to put it right here.

-corey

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
