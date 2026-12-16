Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393330;
	b=EUIu7jcqsEfG1lGBnCf6u/bGbhzq8L9KeegFtVnzial6Ycdxxa/cdK/VEBW9cNnatglH
	 sGs40SmYrW4GMNyC8HnvPHBEWLd3WqPw4ckpPchrGHxR7/nMH2rYYgG5WGlpnw6drS0hX
	 JyaChtDYMaNO1Hq+krNh272Q/ns6MyfcZI8OG98771nhgPizL6RloSKbedES1xhbFpovZ
	 3JANGQfQc4M30exOmmFjcBS5vAxO2wfMU2uSPWcrR4P6mW+AgBlhu9QflvWcyMF1m7JoT
	 4o58hlUvjacnk59eX5fARzxaA2AOqI/VkTX4WQktgO/Qz2Qzktdy7jBRoEveKr3qiQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tfBKjp8ZAAwecsxsDGNm6so8Z6MjBz5nVWCHRb/dXTM=;
	b=s3OQRrgEOd/pZQoMmqRrRaoceth+sJIe4pY1imoTP4G7Nz6vvvGHp8rhCCkl2ImNTUkV
	 rjz4lEb+JYCpG8iQNbXrJe5jwW9IDJB6jP2VLVE92UoUuN879niH3vgLUNSIDBiy1by45
	 AeBClsJwXuIDW6rwZuZBemJ3bkvQjy6fn49wDIa4sozP7H3ujSXbxLLIfBrd1E44nru+Y
	 39phLfZLUSXboTA/BnRf38Yvn6GbQ15tmjHbI5X9G0r73VagrNZ0ChdzppieOH4ixYzNN
	 HAW8pS+h0miynM8x/UFLEUL/bgHoPL+3i3jzJd+zwgkHo2rooVVxYgMlagBFf4RGWNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbVmk9zQ;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF6E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbVmk9zQ
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so421201eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393329; x=1797998129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tfBKjp8ZAAwecsxsDGNm6so8Z6MjBz5nVWCHRb/dXTM=;
        b=YbVmk9zQu9NfmiPT0smQ3GN7hxpsjKeKBNqTCWKtPiv4BxBUYTP5Kh0ef+6gIzU/VS
         svMHhIGPWNtdOKKEItnuPrYuJJ6RxmTUGRPhOqWZC8QDTn8M1LwkScNcHApMLUx8yyRK
         Fm8G5HjLkaKOFD98X3JKlvzygLfnqxzRdYryNDSsmoOcj3vpuc5aURl5AMrEn3impDiF
         lPcoJfB27RqLXP1km+J93rqVdmF7TPcEuvG0GvMxHnUfaXl5jOVeF3Lr3RZGoqQYtO/E
         oFeZGNROhhORG1RPBaGwn8yRFscY79DJ0KfDdBOkvj3+XXW0Brgtjgtzf7iWl8hzzPeI
         mnIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393329; x=1797998129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tfBKjp8ZAAwecsxsDGNm6so8Z6MjBz5nVWCHRb/dXTM=;
        b=JQszXeuOtiLefMv04Z2nz4jt70WyRnE2cUtFqdzRD0yMUFNsD+rL5eBDdTAksnjbON
         Oq6bNeP8mK97LIIy+8xc52SrUXA9on9jHCwVFzVbYsnM/M1zkXn2W1gGNm7Xs+mSvqlH
         g5ky0ga9dfn0HQURGMV5pS5Un8chheRrFjdwIYNufnF7OMcAI0RAPGS8hQeAQcOWzs+I
         IxIbuYpPHcNngY2wXJHFoVW6ACBf2oo2eFichOZOALiHo25Q5SySiWr0oxaev4w73Fqk
         NcJLYnnAjiVNKgLLHqrVdcL/YDiLKWpfdUFKEh0bRETbkAWVI+n70rSrcLxJEft5FMLD
         9VYA==
X-Forwarded-Encrypted: i=1; AL+hErGMRjTutz39+h/Fk3c0OYqBKGFx9tlHeFm4theHfv1bGFO5bKodxLvNgUwMdRW/CcN2ShJ24hzunmxqCSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCHAyhDQjclBFG40tDii+vEP8zXXzo2V1E8jPrn2btjrcyBmiv
	gvwjrx9GnL19m+oJBjJB2ptWqTLJ4yM+2rbmycMN3Nr/qTS3pFfVnBFn
X-Gm-Gg: AZFdTZfYXmh30fIo5Wwlp1cuwi8E6GxQFY7t0Z/YAaci8SiOOVsiDvZPzwUIjapui5e
	ctNpguDMPTPt4yss+uDeko+4Wfu1vE6Dq1NgS62/m2o4UAPwppV+ZfgKvGOBUfEVsCCAv4mtL03
	qYfdpxCC73e4vOEisCLxl3XRxagMcSUzTCBs6ATQVnKabYVndGucoIjJySdGbtpx4z3J37LQi/R
	7ab1cpbYxppE/6xPzSLt+80i0LRH4iGzl+lRl784J/oCtO58BrP8bpwrf4Bp8umu81BXYW27eZO
	iIQDheHrUYIqYaimkvt1RsVyyrEHZl44V/madkklAML/k9mT5o82HEAOYsc4d1S81OVCeXacpt6
	cg/+jAaPvFozSlhY5p3YWHKiZtxyFNe391I5Nc82weEQ1iUeZFH7OJTOAij29uzC1w5iX9sFEEC
	wBrpFjbRy5VkP5f+HQThr/QxKQpofXnMbHRCurf4mtg33ItAME2k/lEpDrX2hJxQZsOSShZPCi7
	qhFWQR1M1pQjbRanhh4yuZxp9C/rf4Welv+PufB6i+8dX1AOkybxyc7Bl4nHdWz20qqVS/nAS7f
	PawdZjlOLWI/V7uSEThcoyxJyRZeUHW2/D3uqMNKflHYXD5hJJQFE1V0zfA3YHc7dJI=
X-Received: by 2002:a05:6820:2010:b0:71a:f390:ae61 with SMTP id 006d021491bc7-71f6e3fc777mr1153396eaf.86.1797393328998;
        Tue, 15 Dec 2026 19:55:28 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::d500? ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-7214e2407d5sm94118eaf.13.2026.12.15.19.55.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 19:55:27 -0800 (PST)
Message-ID: <1be03ce9-7e11-4293-a5e7-88bef43812b7@gmail.com>
Date: Tue, 15 Dec 2026 21:55:25 -0600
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
Subject: Re: [PATCH RESEND] usb: mtu3: keep interrupts disabled in gadget
 completion callbacks
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@kernel.org
References: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
 <449e050f-4dab-4403-b507-f20514863b26@rowland.harvard.edu>
 <8c827a28-e424-4a32-8c16-e8389c5c69ce@gmail.com>
 <4d821b60-cc59-4a17-89fd-d9329c2b9384@rowland.harvard.edu>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <4d821b60-cc59-4a17-89fd-d9329c2b9384@rowland.harvard.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Alan, I got busy the last few weeks, so sorry for the late response.

On 12/2/26 12:49 PM, Alan Stern wrote:
> On Tue, Dec 01, 2026 at 10:44:31PM -0600, Ryan Brue wrote:
>>    WARNING: kernel/softirq.c:430 at __local_bh_enable_ip+0x17c/0x188
>>      netif_rx
>>      rx_complete [u_ether]
>>      usb_gadget_giveback_request
>>      mtu3_req_complete
>>      ...
>>      mtu3_irq
>>      irq_thread_fn
> I'm confused.  At the start of __local_bh_enable_ip() in 7.4-rc3 I see:
>
> 	WARN_ON_ONCE(in_hardirq());
>
> and preempt.h defines in_hardirq() as:
>
> #define in_hardirq()		(hardirq_count())
>
> So the warning shouldn't fire, since hardirq_count() is zero.  Am I
> looking at the wrong warning?

Yeah, wrong line, it's the one after it. On v7.4-rc7, it's 
kernel/softirq.c:453:

     lockdep_assert_irqs_enabled();

Sorry for the confusion. It only fires when lockdep is enabled.

> (Logically the behavior you describe is inconsistent.  There's nothing
> wrong with disabling interrupts while in process context, and there's
> nothing wrong with disabling BHs while in process context with
> interrupts disabled, but then enabling BHs again provokes a warning?
> Even though it's merely restoring the state we entered earlier with no
> indication of a problem?)

local_bh_enable() doesn't only restore the count. If a softirq was 
raised in the meantime it runs it right there, and netif_rx() in this 
case has just raised NET_RX. Softirq processing runs with interrupts 
enabled, with handle_softirqs() turning them on, so doing that inside 
the caller's spin_lock_irqsave() section would re-enable interrupts 
under it quietly. The assertion is there to catch that.

Disabling BH with interrupts off is fine, the problem is only at the enable.

> Would holding an otherwise unused spinlock around the netif_rx() call in
> rx_complete() avoid the __local_bh_enable_ip() warning?

I don't think so. spin_lock() only disables preemption. netif_rx() would 
still see softirq_count() == 0 and do its own BH disable/enable.

spin_lock_bh() would set the count, but spin_unlock_bh() would then hit 
the same local_bh_enable() with interrupts off.

> Yes, I agree some fix is needed.  It seems very odd that _all_ gadget
> completion handlers should be forced to run with BHs disabled merely
> because one particular gadget has this requirement.  There ought to be a
> way to do what we want without affecting other gadgets.  (The same goes
> for dwc3.)
>
> Alan Stern

Running iwth BHs disabled is what gadgets got before. mtu3 called its 
completions in hardirq context until 13118959cb1a, and a UDC with a 
primary handler still does, so no softirq can run until the handler 
returns. The threaded handler is what changed that, and the BH 
bracketing would only put it back, the same way the IRQ core does for 
force-threaded handlers and dwc3 does for its thread.

Making u_ether independent of this would mean netif_rx() out of the 
completion (work item, or NAPI), which would affect every UDC. I could 
look at that separately, but I think mtu3 should keep its completions 
where they were in the meantime.

Best regards,
Ryan Brue
