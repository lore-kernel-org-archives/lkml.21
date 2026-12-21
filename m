Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878512;
	b=PEA2AaIDXqKXztPMsDBnEzOlL71FJohDbKWv/lrCcM4ZcDWnnIZesTj3CXtwLtUlrEmo
	 9uMvSeIb58br8QrLEY3Cg8xILyZs2qVOQ7nVYhzmEDUjC9Pv6zJ+AZbaSlfvkTQsVUOuK
	 nmveve8noGY36ilCnZc/JEZ8SpmAXZoI5lAplDRF/BZ/uug98+K2Ix6QvmtGzR7opoRxE
	 q2a5Hc/NmfSDpM//pZlpNStZOTXuzB1yyR1S7ny2pBRDrqbPLAspXURmcMBj271c4R53R
	 wXNyl6PQkWGOUHgjulJMkoBPbNc4zKQbWIgXk90D4jGoZEpRJ7HSf93Xv+FgM0HRNdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878512;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=jQEgmGTfc+XPGVtLUXswzZl9Ut1g/34jtkZRxOdpu+I=;
	b=Vr2DBBpt4Df9YYGsRYZgKj8DLIUaGJzVhycUYbgDmwiW0fI36bddH4/CKOha3xKu4wJ8
	 Ef986Jf+uHsduMkCcH6pA5KP+22KlYmWqWhqDog7cKJDp1Yvl/VQymRpqju5GBmySukya
	 pJoxcI1BRhuZ3/CHxsNvpmzVpfbe36DddH+rrh6WXNQJ6qJDR836SMJtgi0lmR30w3rzV
	 NNw4ZInTkbMLaXPYAo+PJMhgZ1C0kp9mxoTvW5s6162IguFj23RGw8erKXisePVWCZ2s8
	 yYqheiF28J8h/lbS9L3+3BLbim2ZNlL4MyvXwddBeIhMoSvQdbJMRjr3qA2figuxe7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aYStTCj9;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9804960726F5
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9804960726F5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aYStTCj9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 28A9D4E41A76;
	Mon, 21 Dec 2026 18:41:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E240760360;
	Mon, 21 Dec 2026 18:41:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3A892103C1A6A;
	Mon, 21 Dec 2026 19:41:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797878509; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=jQEgmGTfc+XPGVtLUXswzZl9Ut1g/34jtkZRxOdpu+I=;
	b=aYStTCj9d7hHDQz7/CLgPafgxi9g40yaz7Do7gMVwSOmcj50fG8BGyIWbLnSmk6+UqgiuJ
	lJpLtNdn5tpGXMyOZ78Ooy0K6NufG9VAVRpgdnoNOanUxewqSOto5DL6ZjwMiozz7FLt8A
	RBRxDJjvJkcQl+lbzaGHacMVt2nL+CeCzqUIfLt6moPqIoSn3uvxYqnZK14XqhMQdkTdJR
	3POm+lJu/sSr3jKzYlUcFLVhypiiQIQS/zqDQg6CicCZNwuEKkLCbmB6w7aYEZjsFiZmKh
	GwkLke/YHAzK4ws55SJ+1AiaAp3SuhgREp8rXk5Ffm4fRq4WIyQ62rVZ1q6rSw==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 19:41:47 +0100
Message-Id: <DNQMQO4HTNX8.147V6HRKTZO7N@bootlin.com>
To: <sashiko-reviews@lists.linux.dev>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 15/21] MIPS: TXx9: fix the i8259 cascade interrupt with
 forced threading
Cc: <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-15-860f28dc63e9@bootlin.com>
 <sashiko-outbox-281675@kernel.org>
In-Reply-To: <sashiko-outbox-281675@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello sashiko-bot,

On Mon Dec 21, 2026 at 2:17 PM CET,  wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] MIPS: TXx9: i8259_irq() locks i8259A_lock with IRQs enabled
>   under PREEMPT_RT
> --
>
> commit b90002ff03c45ef540036d92ab185fa9b1290cd6
> Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
> MIPS: TXx9: fix the i8259 cascade interrupt with forced threading
>
> This commit replaces generic_handle_irq() with generic_handle_irq_safe() =
in
> i8259_interrupt() so that the TXx9 i8259 cascade handler can run under
> forced interrupt threading.
>
>> diff --git a/arch/mips/txx9/generic/pci.c b/arch/mips/txx9/generic/pci.c
>> index a52082878e8c3..dfe2e6358aa14 100644
>> --- a/arch/mips/txx9/generic/pci.c
>> +++ b/arch/mips/txx9/generic/pci.c
>> @@ -248,7 +248,7 @@ static irqreturn_t i8259_interrupt(int irq, void *de=
v_id)
>>  	isairq =3D i8259_irq();
>>  	if (unlikely(isairq <=3D I8259A_IRQ_BASE))
>>  		return IRQ_NONE;
>> -	generic_handle_irq(isairq);
>> +	generic_handle_irq_safe(isairq);
>
> [Severity: High]
> Can i8259_irq() deadlock on i8259A_lock when i8259_interrupt() runs in a
> forced-threaded handler under CONFIG_PREEMPT_RT?
>
> Under CONFIG_PREEMPT_RT, irq_forced_thread_fn() runs i8259_interrupt() wi=
th
> local hardirqs enabled, before generic_handle_irq_safe() disables them.
> i8259_irq() in arch/mips/include/asm/i8259.h takes i8259A_lock with plain
> raw_spin_lock(), whereas i8259A_chip callbacks take it under irq_desc->lo=
ck.
>
> i8259_interrupt()
>   i8259_irq()
>     raw_spin_lock(&i8259A_lock)
>     <hardirq>
>       disable_irq_nosync()
>         __irq_disable()
>           disable_8259A_irq()
>             raw_spin_lock_irqsave(&i8259A_lock, ...)  <-- spins forever
>
> Because i8259A_chip sets .irq_disable directly, __irq_disable() calls
> disable_8259A_irq() immediately rather than lazily, so a preempting hardi=
rq
> that disables an i8259 IRQ self-deadlocks the CPU.  Even without that rac=
e,
> lockdep reports an IRQ lock inversion on the first i8259 interrupt.
>
> Switching i8259_irq() to raw_spin_lock_irqsave() and
> raw_spin_unlock_irqrestore() would avoid this.

Agreed.

Let's not try to make i8259_irq() run-able from threaded interrupts.
Instead we can guard it in the only caller (TXx9) which calls it in
threaded interrupt context.

So I won't migrate it to raw_spin_lock_irqsave()
but instead local_irq_save().

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

