Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725219;
	b=Xo87tF8tRpYrG6RaTNW8WjMB9c4R/tz8GTHQLnkzbgeveZx6qdvn+yVi5tExC7c7DkCS
	 9sthKjHOleF2fTkucwkMj/oz9qDx3ScMcTXuSNSuip+GrBbYkM4gTbgYfg+O2uddJVroD
	 sj8F6qj/Ic5O+DYM+Vy2YZ4C/9j/sXme2bKVXlkkgSKkqFeilYmbPZ2W75eTwwd2L/yl4
	 if8Fqn0v3vyVpU0K4J8eUqwnj3615R5Ela17ONkPasFQgvsN8TR5DjdNbJnKjLFYPi0F0
	 EGodVISt117La/lAC5SQco2SCnSLln1boAUUHqdgVLKaeUZvFxKAYX3H6qQ6bxZNneg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725219;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=5xR+SuLBitGUDYpS4q2GenKOQhf4RqqMy3y/2WzZ4tE=;
	b=2pp0jFHWhjjo+v1EmYtV7gQwFvBJLG4sR2w19soo+r0pFdpsgjSEfyakxCi/ACqgLNGA
	 10V5s+vzjBAu8igmLNzusmaO1OAtb30hjnxna44rHYH7paLwTeE5MGENBE7hClxKb/z8V
	 Z+8uTSxyz6qPYy+9iM5xOzrMPG9jXNh/XdzzI1ftJbpaf14LBwzVJ0TrVOYSgvVzun4YA
	 CO5O9m8v/qE3d3rhkn+vOERz3bbvem4S+ZND7cQkuCzkl5Kr84ta6BKxOMaJeSookBQFn
	 +iF/54Lodpb7n5hk/qRhQSS3QSJmnheS5xGoE8ALHb5ClOg734e30P80GU9MONm+kjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=flW3BUga;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TMwFpY7d;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62F1606A33C;
	Tue,  8 Dec 2026 10:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62F1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=flW3BUga;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TMwFpY7d
Date: Tue, 8 Dec 2026 11:20:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796725217;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5xR+SuLBitGUDYpS4q2GenKOQhf4RqqMy3y/2WzZ4tE=;
	b=flW3BUgafZ08T3QpcIXbXbopt4sJoF7B6Y4/Io3YrryZyyC5ZTCOqI8VpvcUf+rGb4BPcm
	o5ZivsDTd6IUhdALk+W1oJfJMc5kDgKNgkrndAyiCCS2UauJx8TP1uTdmkiy2drfbwTp/T
	HtQ96I9T0nOFI3TUqThzA3JlUHox+Akil5kdOpxwnB+RgJovdYMj3/r49cCoMN48uXMZa9
	k+i2nacTxLm/fWtzkItmEnJkU6yMdoOOBZMMcNYTTYgxiLsUza4wycMgc/vPcLViFwshFV
	vGoM/7IBJYwUY1SspPY86TA0ax526k2VhFR65e5QsByHdbYKSuSARf7fR3NPOg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796725217;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5xR+SuLBitGUDYpS4q2GenKOQhf4RqqMy3y/2WzZ4tE=;
	b=TMwFpY7dgCJIgC+1zy9OsefpCeSJVIHU7MId/OpIVG7fNSzN5u6ZPqdb1TT/oXuPXUz4/X
	eTs/cXhKgn1CraBg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Lee Jones <lee@kernel.org>, linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
	Samuel Ortiz <sameo@linux.intel.com>, baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Message-ID: <20261208102015.E4T7qHIX@linutronix.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com>
 <20261207094544.Ax0LCyGs@linutronix.de>
 <20261208090350.214321-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208090350.214321-1-shanshanzhang711@gmail.com>

On 2026-12-08 17:03:50 [+0800], ShanShanZhang wrote:
> Regarding __setup_irq(): the patch does not modify it.  It is the
> caller of the ->irq_set_type callback during request_irq():
> 
>   request_irq()
>     -> __setup_irq()                    (raw desc->lock held)
>        -> __irq_set_trigger()
>           -> pm8xxx_irq_set_type()
>              -> pm8xxx_config_irq()
>                 -> pm_irq_lock / regmap / ssbi->lock
> 
> That is the second atomic entry point into the same three locks, so
> the commit message mentions it as a call chain; the fix is the lock
> conversion in the driver, not a change to __setup_irq() itself.

Ach, okay.

> Thanks,
> ShanShanZhang

Sebastian
