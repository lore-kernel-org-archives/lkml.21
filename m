Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833053;
	b=saYrbOjUV+yTgIBz+A+xArbjt1yu7MwKwgW9AoMzAPRc6bRJSZc7DDp+psZ8B5rK18u5
	 NcenQ4GoFDYWVjgPXFquXWSN/W3m6p+y5Xp/X8W4+QF6+Hn7oCxeQzcHmvDTwvdf7DlAn
	 HL+dM+YmW67L0wA1279c5VEp2mY4KhJR2L25Jy54MqvoWMCSNmdYL+1w2aM3/7OZxIRcA
	 M7RQ5VzZjPNgHcVXdMnp0FXzzmwIfNJNGvYVxjCkWmUAvh2F1+Qw4U7kwNgE1f6Tk4cOW
	 1Mp6jz/01O/aalBA0Rc6ppLNh1ZXf5F6ebb5F5SIS26Doqccw+oiQkW8wjCFCivKg7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833053;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=cgM2ejBQvu+/OIYlfihSLwuDeDS2BHQ907ho0/dYEgY=;
	b=zz/ZpOuCYVaP4VLlc1evIBQitANlqRteebDUqsZUjhbqLGcmy/OENlUigKAFKw9WI1KY
	 tLqnzHwkMdrbrc01qp66Cu6zmS/9WDTswH/HZGgnXU/FCVkLTBvEz+MkiByM+/QYKbVTN
	 CUMxk7Fc//kHYoZCxl4zsyF8nA28KTK+CUTCFPy3xPYnMAcuGnSVzc0ve/DCuxuAm+2eY
	 4ACSJurHVLbQ84Ae+6JWZSNZtUvs+vWDx3AhIOtjEJ9CA8cs84p0cLN3rLymbMNQ4V14A
	 bfMPzL/0kcLGk+pxwm6gmU3UmlBb7KquITPGx82tRzOqZ9vxIDg9Cans+EXYB2GLdYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pnYYVn0F;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UAFfMMLO;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2371A606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2371A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pnYYVn0F;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UAFfMMLO
Date: Wed, 9 Dec 2026 17:17:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796833051;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cgM2ejBQvu+/OIYlfihSLwuDeDS2BHQ907ho0/dYEgY=;
	b=pnYYVn0FNlbsauKmZuPeoJepDpbAmZeLoDOgOD6EDnM+mxMlMY4So7v4hFeYuRUM+kq7vQ
	ZqgJICSxPkW+Wct4q/z+1+G0QSnWYUVwsUyibVMea5q5Wc2IzbYl4E3kDUvSk1nIWDsNTO
	eB5y4DTiLFtmL7SCEZJub9Aag3AvEEOZ1HhG4kEo6W+LuBcB94D8GxUW7YzSt13AxYNg5P
	Y7A288XSoFjEys7PDWPsYZyGnNJIhA2KOCI4ftxQ2i4WbPBVv7DqJ/sWQ0WgkKZxc1hyqu
	JDELyWPh+y0qVUiUEuVOBytCyzwPvV3ea4xsyHOtqMpt49qdkReNlp0bhCNHUQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796833051;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cgM2ejBQvu+/OIYlfihSLwuDeDS2BHQ907ho0/dYEgY=;
	b=UAFfMMLOg7+P2ErtoDRXHuA7HV3EOYPSfkJwENj4U1OL+p65XSKMExC4LLLWTjbXGxFgU/
	QzGZHjUVZFWDSFBQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Paul Cercueil <paul@crapouillou.net>,
	linux-kernel@vger.kernel.org, Radu Rendec <radu@rendec.net>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>, Marc Zyngier <maz@kernel.org>,
	Paul Burton <paulburton@kernel.org>, linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] irqchip: ingenic-tcu: use direct MMIO access in IRQ
 path
Message-ID: <20261209161729.t3R-ysvn@linutronix.de>
References: <ec5c23f864f975feb85b65a7f074c14ec9d17fd9.camel@crapouillou.net>
 <20261209125743.328465-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261209125743.328465-1-shanshanzhang711@gmail.com>

On 2026-12-09 20:57:43 [+0800], ShanShanZhang wrote:
> The TCU IRQ cascade handler runs under the parent IRQ descriptor lock,
> and the generic irq_chip callbacks run under the generic chip raw
> spinlock. They currently access the TCU registers through a regmap
> returned by device_node_to_regmap().
> 
> The TCU device node is shared with other drivers, so this regmap may
> already have been created as a generic syscon regmap backed by
> spinlock_t, which sleeps under PREEMPT_RT. Map the TCU registers
> directly and use the generic chip MMIO accessors instead. This avoids
> the sleeping lock access and does not create or register a second
> regmap for the shared node.

Okay :) Then this.

> Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Sebastian
