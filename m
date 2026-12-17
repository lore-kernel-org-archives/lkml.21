Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521340;
	b=w0i+bKSJ63kC3RK6Wnowlg1rxni0Ott+X+sOsfUceKrieQh1I4Rh/O9uzwpjecNGUejB
	 CLHf3lcG1mEbghXnAILuxHSTXNu8epNgdILcoStqEieMr8rSw4L4dnmOrLYI9+v+MAqTw
	 isR3fo1NvjasbbAuPBb231ikGlYpcAWyTkIU7HtUleYGmtdrkW517JJiLNEBjcDwm36CJ
	 RVczMcchloqSs83mLtqeqV8c7OX5FKXgNQ/zJooZ9sx9L+RHjNSswSAnlZX7io2BQ4aNp
	 BzhYbvw4/miAk5tbHCmtqkWNwmI87d/3PxcatQs8J60F34MdTrIchK6X+QhZYLYh+4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FsTL03aWtHJnaRq9MVSAQTOV738ES9yd79cqKXR9pWU=;
	b=zZ4YB6KDmaxstDM0Lxxo50d8Jb/90eiUBBQkyx8XC+i+OPYQBMTtwV0aou401VeKKeDs
	 X8qkT8MX2fUZd5pmfYZE3n1eLRNDqpOpQRlZKg6l3DkzQp5wCIcfBPw6jjczAQ51N5H3v
	 hsvK3uSm3cZZih+aXDPOaHxpThrv2zu3jeCPDAsUTfcIFqyCcNi5LT0JWivti+nYtEX8X
	 6hCIW4+bfmLV7j1lA/Lplpoy521ctLFJKEEnbdQBOugAnI1NREg9aVAc2g19gELwUM7gp
	 VlT9kSxzK8nMK+Bv+qzksI9DWt5VQ/nooHTRyCa6WrOLD8IulIkBiu6bLcz2qRbl8QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eMzCAnCr;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FDC606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97FDC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eMzCAnCr
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so7828245e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797521338; x=1798126138; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FsTL03aWtHJnaRq9MVSAQTOV738ES9yd79cqKXR9pWU=;
        b=eMzCAnCr/DhYbS/FRGoLa30Z5YFQ90qFp05vG15Ub148iUvu9nvNbCGbUD70TdDjfp
         71coPwsTehMn7nvICp9FaiCWkGXG/3y3WfPxBfiW5mC45qkN2OOSHIgunrMR/bHxX4ma
         9syBXh6lqGsdiMppIxc2tJJY4WhhiktJx/t2Fzdw0xza4jjL8GFFJ3XAMQXTwOUm8J9p
         B3jJDsNQGMsUltFKFlPzV+sh1wH8UQEMd3/NFUvqxyiKmYfqfWs+WepryV4A7MbGqy5x
         k+cTtbFXd7N+xVvYnJQG86AhJBZUsy2Aa7Xa3R2DxJf0Wtb2ZanVBke2jQqQbDnyWthv
         TJfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521338; x=1798126138;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FsTL03aWtHJnaRq9MVSAQTOV738ES9yd79cqKXR9pWU=;
        b=0rNW9ncQCa8SPYuaRwJiiXRdPV5XB4yU5eqVPFVpaBnWJS5+ZZRgjSDF6/H8Y/SfTr
         Ew0XvRkyRUYYFac9u7e71jLGTuJYHgADeSuDd1Lb3cEt4ZSplpoO35plqQMhNJh0qOGp
         DfudSeRwjPXVtP/fFcsXJAJH6zjtP5fqZ4t0BGnYYLlGOmyJGOj9elOYtAs9ivj/FynR
         wToKcNtqGSaoIe1goCVoBXtGCHmQUoYfLuJ5e8oSFbWrxhElpVMvMkBbKkHDB6kDx1wV
         qUi+HQ20pZrNJmfapGygqY8bce+u+mYe7q0fNFnK1oo6PWIXOhneHNdTEiwS/c0AmuQG
         tRdw==
X-Forwarded-Encrypted: i=1; AL+hErGv+mk8VJ5lKCkuQvQg2J4GLkOzEf1VCCyiepaOfRx7d/F+fJ+FB/iGKEJD3Rl2avqio1QNbrG5jS+dtDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8J8a2tMtDcaKvtsmUWxQWWDzuZViF1xA952Xnxj1zk5n8qvUg
	G2x1vwGF1hKSwvVjEvmipublDqm3NMsJyMX76xnCp5SBs1ImOHp8UO2DRYgHOBc56CQ=
X-Gm-Gg: AZFdTZfnNlREV/02dJKmXCyrI42U8QbYsNHGKKkmuUmhSOLeBVxJuMKcrq+WcXU3hGm
	e5eGlXXGI/Dtp9QaIC120DFCGNe8TaCszmIRf7ll/X7l0Isseh9TtsZlCr5fEg76uqreSb66/B5
	AMPe7U8kBbmzfHv0fV37NuTSqvz5/kVyg+lHqtJDXYx3NdwSGJrMIiIT/MJI0NHyNcX+sKxR3qD
	ZEdLtnEwXrtqlEaxVX3zaN/2QfZmxB1TZrsCOfO4haWE8eOzNavx+13w8Wzu6ef+L4Yp72afdzt
	eZEGuV1fI3/+ik+H+jGiWexBAcL2SHS8nfpP6zjqDHhteQ1F+BFy1/O80usf6/3vYq1S9fPLm4d
	0BGu2hI3SQ7QrfpEq0B9qt+wZiHdDzgW7j0TRGqXNwaBidziDZgOPXlxD08fHtqcwzjj1/vGyWO
	CVq+2PeCyeAMHnwXrLGk+VgUAjaKHF5V7vr1KbtxMAzqODVoFFQBGjAZ1SYXCvIlNTsb3BYM6Y9
	nbIDHFK+9oSEURrMK6TFkaWY8X/kFgwGEpM202n2CIPzCoJHE/BqCtecRZY8UPIu/u63++PhQox
	UlQQTbLyeNfOACz/evnTAhrw06Mr1UZx6Okb9P0eWSGww3zMilJDEZ0RUjmmntVr
X-Received: by 2002:a05:600c:354c:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bd9e0baca7mr42419425e9.18.1797521337988;
        Thu, 17 Dec 2026 07:28:57 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm211522695e9.1.2026.12.17.07.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:28:57 -0800 (PST)
Date: Thu, 17 Dec 2026 16:28:55 +0100
From: Michal Hocko <mhocko@suse.com>
To: Josef Bacik <josef@bacik.io>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Alexander Mikhalitsyn <alex@amutable.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/oom_kill: don't trace the raw value of a kuid_t
Message-ID: <ayP_t6sx_bRHmOWI@tiehlicka>
References: <20261215-b4-oom-trace-uid-v1-1-848fe92db73e@bacik.io>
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
In-Reply-To: <20261215-b4-oom-trace-uid-v1-1-848fe92db73e@bacik.io>

On Wed 16-12-26 15:17:53, Josef Bacik wrote:
> The mark_victim tracepoint has the raw value of a kuid_t, which only
> happens to be the uid in the initial user namespace.
> 
> Use from_kuid() instead, like the rest of the file.  No functional change.
> 
> Signed-off-by: Josef Bacik <josef@bacik.io>

Acked-by: Michal Hocko <mhocko@suse.com>
Thanks

> ---
>  mm/oom_kill.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index 5d48bd862c27b..55804b3aa2d2e 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -764,7 +764,7 @@ static void mark_oom_victim(struct task_struct *tsk)
>  	thaw_process(tsk);
>  	atomic_inc(&oom_victims);
>  	cred = get_task_cred(tsk);
> -	trace_mark_victim(tsk, cred->uid.val);
> +	trace_mark_victim(tsk, from_kuid(&init_user_ns, cred->uid));
>  	put_cred(cred);
>  }
>  
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-oom-trace-uid-f7d694a2038e

-- 
Michal Hocko
SUSE Labs
