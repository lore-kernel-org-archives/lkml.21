Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386744;
	b=PBEl8CXqK3eZ6R6mzgBsG+Rsn4cs8RyBixF1vFgsqV0w69w7lhNkAAjZurKoEuirUlph
	 XgKGJZ7YBS8viEI36IVIwdlXOxUBIen01hq2ePRqVInx9LT1BlUX6yMmpeoHWRFfC5Fhg
	 I/7cyCvQsDSu2uv079tRN0iF1WXuaDyoCftOKKa776vJ6yYuhx6B0okPcsxCp4elrdxkO
	 JemnuVy1fCufYiMtRf9fwDRhwYCScr1agVqCXmoME/w48TYUjtOogTMSh5oXoK+UOAJex
	 rGJMGBw/VkQ0kfAF7UeGSvL01CEw34ZygyZSppsWnF/khWXmUJNJ00/gzE1iO63QxVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F/XuqVc7mmLcyH8KOPNKkbtEhzJo8nbh/WHCvM946Bg=;
	b=N6VplZucPPIXr6J4fvLoR6veatVxxSK9fIjsSqJ5LqFJR/qlcklH0m1k5B4cPFOYZYQy
	 ebwEYzkjseFKf2LmkfCB5Lzq8ciHIQmVTopHcY+AWKjNJ3gNkwATUpeKwu1rws10WOsAF
	 RjliNwLwclU1LNTpJnZM5EZuowTB2GsOvJhZRakz/+QODtzNHlTajgN4GmVr/0d2RTTZ+
	 EHIURh4IzOAPLpV21eeOCrTiVbkprDq6X+NPaSTa4iiPJI9AY+KS7PRfJARow1kiIrdsv
	 p2+BnmDJr3cdX7IPTOFjFKDMS+ksr6dQEVr/EBsoFcg/XTIfS8YnAYrOEv1/z9t3eIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=minyard.net;
	spf=pass smtp.mailfrom=minyard.net;
	dkim=pass header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=fKnbNNyg;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837F9606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837F9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=minyard.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=fKnbNNyg
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso569147a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796386743; x=1796991543; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F/XuqVc7mmLcyH8KOPNKkbtEhzJo8nbh/WHCvM946Bg=;
        b=fKnbNNygE4P5zOFR3g2VAmWQvFMduOA8dOCJx5vXCB6vfNk7TjCE5QcRTDyHfD5X1b
         qf1U05sRHoLrGz4AvheByqov2BwFwfZLdmoTwwj1RFEfLS4LDvUt5R9DCkAV4cQM13Qt
         CJ8UofDcS4Fn/YAAs/AtdB1lS8qwgWQFqRYAKsRz8Jtf2H2tQixSDd09RoIv8H6CDB0u
         6Qc6XuiakcyHeFIMKbPd1mX1klT6dvxK1zg6zis1CQCKzLYpFsE3HgZViWIX9VYs2XW9
         GDRtPOcnds9vjaPB7yp66RCB4x0bLsdntUzV8STpDfB1kDGMVE72puGotkB4JJ09z3Rl
         CYCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796386743; x=1796991543;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/XuqVc7mmLcyH8KOPNKkbtEhzJo8nbh/WHCvM946Bg=;
        b=hjr5mWMk0Wj1O3nsN1sa7x5fZMeoegCfYNq3aMICIuwOxURuQBmlACNTfC+roZqjWr
         cMH+kr1EPKCfs1ULetSGdzIjiNan8UYf786gFLGFFFYtupO1Krt4YkXJSHlM7ufjpqeL
         P7x6OyigigwCgn6/xE+/ShEW7+K7Und4zbUyjLv8PbTZ3684n2KdXnC9zWl4raMYQK+f
         YbpkLS0u0MYllvZicdJdkThCrSORw4sTOQAoVsDTD9eZ+iRJsd2AB7KqzcuvYbCbGmh+
         T1Augzki+/VKaq9AyqpEtecLjc34KwqQoztTGEkPE8ExKcJsgDyzEbM3/XiaJCD/pdFP
         GdeQ==
X-Forwarded-Encrypted: i=1; AL+hErHzM/+EdgY4gB2lc2I0tu6MrIwQfoRMEmHSevrcoDNNTIUxX0AgX/ZNpxATbxvnstcrchlP4/ga2siezNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcuzPvRy1lOARbSyGobg7UaNNe6xtzPSrZWvnk/GHBw7Odrn9P
	WkUdnxAzPbk+/fwCTqWv06lwsucwiS8oiOtanm+toQVGBmxRpZDG7yAIoU7EBhhUUZuveFKGSwk
	PVxGrGe4=
X-Gm-Gg: AZFdTZdjLnXJB+tC2PuAs8iGz6QqP1GWF/cJWu4CNV2aYPKko4CmreQ8VuNLgkdRiVh
	weuRHadG0I/rwjrEK2pXMDF57rOfBB2/X8wBOQJY3c5VkgCpwVdAHQd43FPA6rgRfYLIT9s0kUa
	bSwPsh/JOrMaT+GDaEgbPQti8thNZOu1GhKbWQ6IyFCbierV8l5+LSZ17kcfxU2T/XBTkGYtUl7
	JjGsFKCpW7Jho5KihyukHmPQSCjlNDKAqBbWRziQS2AgdSrJk1cNpOR6PCnei/7v5bOn1cBEdSH
	j4iekIzGwwCbUTn52pK+dtXAQAE5sgzbaJVdbDYJPpgw9YZzzZPm0PzL+A6JNs/toboaKSLRnqk
	allwffIbFov5k0DPkLbguSYs5Ihkj3+yqR8b7eyDZglNo+urqB17NNMYbniQYk3imSZL0arFwM+
	2esUkHg6MTovqUc7WBc/eUABcWBzIrEreY7ETIUsCtU9yh2ahHVyJSZ/j4LoYMKB2GFcPryB5lD
	Z/7a35ZemfL1wF0GRCDsb3tzvOkIFXK1T2XehhKK9LVN+8l6pdgvYz9jPpeIyauPrKtuP1Xi6jy
	NBhfI5gDY5pxqnq3PXAsi+SWEwkdhkx0Oa83nY6+SWfO3ZsAgMHkJUwbzpxIefG36Mf2XhqAIwo
	DKEj8EvyE6/9seAvZVi3Xd4Tqt09q7UOkrB7dtZivQtCxCk+I
X-Received: by 2002:a17:90b:5808:b0:3a7:9e3d:b3 with SMTP id 98e67ed59e1d1-3b5e06c5e5bmr1572092a91.66.1796386742604;
        Fri, 04 Dec 2026 04:19:02 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:8845:54f1:ad2b:39ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881bfsm3746853a91.1.2026.12.04.04.19.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:19:02 -0800 (PST)
Date: Fri, 4 Dec 2026 06:18:58 -0600
From: Corey Minyard <corey@minyard.net>
To: anhnh.4work@gmail.com
Cc: openipmi-developer@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ipmi:msghandler: Put the interface on the BMC changed
 retry
Message-ID: <axKvskwx8ViIajqD@mail.minyard.net>
Reply-To: corey@minyard.net
References: <20261203-kbug-l1316-v1-1-233b33545491@gmail.com>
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
In-Reply-To: <20261203-kbug-l1316-v1-1-233b33545491@gmail.com>

On Thu, Dec 03, 2026 at 08:53:38PM -0600, Anh Nguyen Hoang via B4 Relay wrote:
> From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
> 
> When __bmc_get_device_id() is called without an interface, it takes a
> reference on the first interface of the BMC. If the BMC's device id or
> GUID has changed, it re-registers the BMC and jumps back to
> retry_bmc_lock without dropping that reference, so the interface is
> never freed. Drop the reference before retrying, as the other retry in
> this function does.

Correct, this is in my for-next tree for next release.

Thank you,

-corey

> 
> Found by a static analysis tool.
> 
> Fixes: b2cfd8ab4add ("ipmi: Rework device id and guid handling to catch changing BMCs")
> Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
> ---
> Runtime test: QEMU, x86_64 defconfig + IPMI_HANDLER + IPMI_SI +
> KPROBE_EVENTS, on next-20261202 (its ipmi_msghandler.c is the same as
> the one in ipmi for-next). A scripted BMC behind ipmi-bmc-extern changes
> its product id while the guest runs. A read of ipmi_bmc.0/product_id by
> uid 1000 then takes this retry. The interface is then removed through
> the ipmi_si hotmod parameter, with kprobes on ipmi_unregister_smi() and
> intf_free().
> Before the patch: the refcount is 2 when entering ipmi_unregister_smi()
> and intf_free() is never called.
> After the patch: the refcount is 1 and intf_free() is called.
> Same result with two KCS interfaces on one BMC. With an unchanged BMC,
> both kernels free the interface.
> 
> This patch was drafted with AI assistance (Claude, claude-fable-5-2).
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/char/ipmi/ipmi_msghandler.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/char/ipmi/ipmi_msghandler.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/char/ipmi/ipmi_msghandler.c b/drivers/char/ipmi/ipmi_msghandler.c
> index 52e95e1949b9..f80d16dce449 100644
> --- a/drivers/char/ipmi/ipmi_msghandler.c
> +++ b/drivers/char/ipmi/ipmi_msghandler.c
> @@ -2770,6 +2770,7 @@ static int __bmc_get_device_id(struct ipmi_smi *intf, struct bmc_device *bmc,
>  			 * the next interface for the BMC.
>  			 */
>  			mutex_unlock(&intf->bmc_reg_mutex);
> +			kref_put(&intf->refcount, intf_free);
>  			mutex_lock(&bmc->dyn_mutex);
>  			goto retry_bmc_lock;
>  		}
> 
> ---
> base-commit: 551bbbed906516e04956e4de0896fb8c1317ea86
> change-id: 20261203-kbug-l1316-6fcc56d75287
> 
> Best regards,
> --  
> Anh Nguyen Hoang <anhnh.4work@gmail.com>
> 
> 
