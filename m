Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923346;
	b=b/m+TtBv3gkUMrt2iuktJIQCExpeiz46jBZhdSmgHPWpzjXlJTArxiX7EhbGNqT6YeGG
	 sm7XDnEfcpEWUbRv+CfG427b33RRMK0XpmEcsDeAycx/y+kN4UpPFyzecNnUPeQ7PRVYH
	 pFVUyXS7/qk65gXU/siC0Ow4aLqCwmFlfntCw8PXxfNaneJvPmGl97qR30OnLveDUbpAp
	 9XekEVGOLcCq+EwPyxmd35Vfu2Eb3RxrGuDV6eCeB1As79Qg6swBsyzVaLqUcRiYaNeam
	 dIfM7Ll16QilisKpqOlTzNotxYPq4GC76PR3jpZ6SVGgiHNAv6Gpu54HaIl6gA/nRWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923346;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=LAtIQmL+tCa98uuYzJ03IrrZ6dRm52vun2LD2mq7Slo=;
	b=fEVLTOW0tNSjtLJmUNrUnh2l1anDC9uNocgX296RUWgPW4EjERqV350M+b81xJjCRKgM
	 Uo8noPPI5REjDIrkwzCm46527aty5aasOd9Q/0iciwEHkVYfHPmsPLCRpbPV3Kzcgvy+d
	 ozwe4EIUdFH0CsWzw7MzH88mUchA6ekCtlXHVZhF7yn3W+Eogg3akQRsUbbE45H0uEHI+
	 OkOlwTC6ZuMnT1KezJJQSryIpqpwDy/zAE0N5+bva6UMj1hE6acFPShfRXiFwiuVS5QNd
	 iwl9v63uibFu1wAmEH0x/f479GpWahfSKbZdKAgBTVMlOUzgWX0cWTj3rlTnTbVMCJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Qbl/m03T";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cIH0sn0s;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73701606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73701606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qbl/m03T;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cIH0sn0s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796923344;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LAtIQmL+tCa98uuYzJ03IrrZ6dRm52vun2LD2mq7Slo=;
	b=Qbl/m03TZ731eOH1gZtScdTzImf4TfgAmVygrpSMac+Q5ghhAabEwRDikbBZK/apoEretz
	NBkJqfjxk7JcrXdq52CsiEmGkhdElvqy9GPXy/5TtGgeu1Iw31wJHG0s2oldoEh8/8mDEi
	CXqmN4DzX+7uJF30f3HOiRr3mvRS5CM=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-207-uwiyaqjUMgCaqe1ZaIZWWw-1; Thu, 10 Dec 2026 17:22:21 +0000
X-MC-Unique: uwiyaqjUMgCaqe1ZaIZWWw-1
X-Mimecast-MFC-AGG-ID: uwiyaqjUMgCaqe1ZaIZWWw_1796923340
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4d9d71cae48so1969043f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796923340; x=1797528140; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LAtIQmL+tCa98uuYzJ03IrrZ6dRm52vun2LD2mq7Slo=;
        b=cIH0sn0s4CQrWWzO1FBrx/1zEOYWOGbRiVMt+xGlFH/VRrkulVZP+1wSAHWdQbSoht
         61A6zfnqx5i/gje1vrierpG1sKVhPwcDW8li2VL+gJVPZG58pwkHsWpp90es46W84fAB
         MTl14sTmgh3m5Cyh4yxG6QeTTRXlpFliv7IYWB3hZSEFlRHbgKCq0KzAotHKHxC29TRM
         X0Xcnk0MsWBbzbCrqjc7kbCGe+2H75DqNRO6D+jXHSN9g+SuzD6xta63ZK3YzF9cI58S
         Y0s2KQm4zGYdAMNJ1nwb1Ao2lGQSuu5PveKNw1M+x3bzWkFdxkqOLl88Gf5bIp31a+FM
         fFCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923340; x=1797528140;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAtIQmL+tCa98uuYzJ03IrrZ6dRm52vun2LD2mq7Slo=;
        b=bdVuH2dVWk0sKgcoUVdiNfojqVcAWWSs49bqfJG03BdsRgRD+bx1sF8wWmIwn+KjQp
         hdC9dLVHeILdX4xOQzAM7mHjB8woHIpg1e1tzWAEv4+Ju78P9uem84QqUeAe5hHj/764
         Mh5a1RqDMpZAppuL/5epJItitu9/zWBSfaerT9M+WD26Q+0rIcKN0wdy6RJBYuvn/t85
         L4snPwVAFhIoerNbmiPa4RvslbWQXisAN3rZTAiSTS6B4ibDK8GDaXfDu/KtR8D67rtG
         l1cbeGws9foRrACKG4NyndEIKJD1882adjUBmx03D0eGDq1yAuHquEynq5E9t432hTFt
         IiUg==
X-Forwarded-Encrypted: i=1; AL+hErHpD3Td/7WG5jZZYn12u1Sfp7phupdxafA9et2ATMzbr5oMn4fS4RaEshbQ1I8Mh1EZYKyVmxSr5I+a98Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgT5FUncXlXsw+hmVAOrkWGqV/zkHMXrrJMTlwZja7gtLbeXYe
	Hsq5biVemVVm+0O/ybrcz2gmZnzHfM1YjnG1qjvWoA4vwXN9HdWAgFC2QYiAJo2fWQ17DZ6cuKt
	joX9r0Cq0U+5KlRd3tMBwklSszaaOscJNnPcBmq0/JE8ZO3RFLv4iArvw4SirArdXLuvrpJBeJq
	n9BWlaSb7GpoxrgSpFq1GY5V8GinzYzTA8pbw11B/OYP5hRRVMTA==
X-Gm-Gg: AZFdTZcI0JFiHrFUxIKuhioaMt5WoQJ+9qusvn7fp4wHJzzkwaNtn8fBRNUVO795I8C
	87WPe0xejvYTNmQE4F5Dyh7ulbqO6Vu/XgI89nfRz07kCEh3OA3oFlMK35QDLvVI5emj4nAd0gs
	Wu9Cqd94UyE2LUYcrpoByt/3XSs4DFxL7t7u2lJewAoK+YEU90Dx+i2zAd87VZ5yTMDr4odtOCD
	YKOZAwktfUO0M8Uz5VmR1f25JnfAED+N0xaree5mZnETtZtcv2f7v7gXRk4mzqPCoOhcAwp30Gc
	zXgIYDl9gTYerCygbjf/cfypnMxRBEcKTUt93bBHiR4v++GgUUFe23jYig5g+Zz6VYSN7ctziCk
	TEQkOJYUKkvCFHCfwPQslU9l8Z0mocrospyNJ29rQSvbXUBtppQYz6A5A7xI6yN6GroRJcg8WR/
	Qdl1LKXqeg+7Cqw5QZ+6MhovRxCQKNmw3BRw==
X-Received: by 2002:a05:6000:4381:b0:4e2:cf03:59a with SMTP id ffacd0b85a97d-4e2cf030611mr2254342f8f.47.1796923339919;
        Thu, 10 Dec 2026 09:22:19 -0800 (PST)
X-Received: by 2002:a05:6000:4381:b0:4e2:cf03:59a with SMTP id ffacd0b85a97d-4e2cf030611mr2254292f8f.47.1796923339495;
        Thu, 10 Dec 2026 09:22:19 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm13929821f8f.21.2026.12.10.09.22.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:22:19 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>, Ingo Molnar
 <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli
 <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
 <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
 <mgorman@suse.de>, K Prateek Nayak <kprateek.nayak@amd.com>, Tim Chen
 <tim.c.chen@linux.intel.com>, Chen Yu <yu.c.chen@intel.com>, Davi Chaves
 Azevedo <davichazbh@gmail.com>, Keisuke Nishimura
 <keisuke.nishimura@inria.fr>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] sched/topology: Claim sched_domain_shared by span
 weight
In-Reply-To: <20261203125235.180354-2-keisuke.nishimura@inria.fr>
References: <20261203125235.180354-1-keisuke.nishimura@inria.fr>
 <20261203125235.180354-2-keisuke.nishimura@inria.fr>
Date: Thu, 10 Dec 2026 18:22:17 +0100
Message-ID: <xhsmhcxr9nj92.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 03/12/26 13:52, Keisuke Nishimura wrote:
> @@ -70,17 +70,14 @@ struct sched_domain_shared {
>  	union {
>  		int	nr_idle_scan;
>  		/*
> -		 * Used during allocation to claim the sched_domain_shared
> -		 * object at multiple levels.
> +		 * Span weight used to claim this object during allocation.
> +		 * Distinct overlapping spans (non-NUMA) have different weights.
>  		 *
>  		 * Note: between build and the first periodic LB tick, which
>  		 * rewrites the union via update_idle_cpu_scan(), readers of
> -		 * nr_idle_scan may observe the transient SD_* flag value as
> -		 * the scan bound. The flag bits are small positive integers,
> -		 * so the effect is just a slightly relaxed scan bound for one
> -		 * window and self-heals on the first tick.
> +		 * nr_idle_scan may observe the span weight as the scan bound.

That's still for one window, and still self-heals on the first tick right?
If so that should stay in the comment.

>  		 */
> -		int	alloc_flags;
> +		int	alloc_weight;
>  	};
>  #ifdef CONFIG_SCHED_CACHE
>  	unsigned long	util_avg;
