Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237371;
	b=kiYEshxahnPzrHAVWlYl0C5seWJGUxuhg4o8k2o23BEMjMJ+qoswPnbYZTejNL06zKF9
	 tbR5AL8EwIGmSe0XHMPq25dDJOnCf3F7BiO8LkvD/+Fyw95pCQHprFKlm6JlauNHrSrZz
	 WAjDoIgPJvoOdlEhQHaXz+Zm7scpKE5fqOEYv6trWBYNFi16XyVrXwbotHc71i+jt3GRG
	 9K2WXkz4BUjt87KbVVswV60H+/HLtnjmNkqXP2enW9BxPgvo/uWYcg4IxypC0R1EdI2ec
	 WdFDqLlUNEB22y1wuQ7xwR0/5erFu6Zq98O/aNOnS69Tk7DBSuZLED4zhmoZPYDFzkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=SVLSEXnlMw6fv0quU09HIGNeeQ3wLLMag4TurfFjB6I=;
	b=wVqkS755dRUfOyxQ0salQAy+22mqEdoYe/dEM3O3/2Vwm3yU6M3Nv8gcB0KAuRuiEvn4
	 Ym5t/5mnDaVauLCCtnB96pdeBEfz4+Ri1vkOlgp9urV5CZiWLzjA4qswUKbFLCrNYI5Sg
	 RxQOyTCp+fq4QfgAewSR3LZ8+kFCBCG6AhxO8WKTPpWva1SefIjFYgaH4VGRPx5WgvQPz
	 kV4i47lyQECehMGD/BUyRVQKuEg/71KvKqDdZfZq+enP8m8aPZqV8ahrxnpCp3qnTeNII
	 dgy2mXpZovAv/CdKFVpviHPzPdXbiaRH2850rD+L84A8BjiKstN8XxhwOreLbebEH9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=JxXIGl2w;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0A1606A692
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C0A1606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=JxXIGl2w
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55d03bfd477so147710431cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796237369; x=1796842169; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SVLSEXnlMw6fv0quU09HIGNeeQ3wLLMag4TurfFjB6I=;
        b=JxXIGl2wZkDDRG2Qbsn991MwlEy2tvnBWpd3/q95E5JwPXGYJWS3Nou3iESPkto8JM
         8jg6yMDO2PXUODqEN2se147bv/np+/ibqPSmOBWOJmjiXrBmRR5YgK8puMeF+AmnYhVc
         r9y1LE14qQjmJJTPjS1mYkHzQCSLr0YahFOgHqwmoOh5tx9h7Ke7jYUlCOaZTwOXsAR2
         c9JUocJhvVEqFHV6stnF/SPU4J8Ugb4ggRoN1ojMn8sctySSg5lO2AGB218a3KhaN2R1
         ewwe/3Ox6tKpCDl05v84U3gHsoNHM5ovYKY1iP4qO6O15CXRwn9o0HTC7zRHN6QOGObk
         /u7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237369; x=1796842169;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SVLSEXnlMw6fv0quU09HIGNeeQ3wLLMag4TurfFjB6I=;
        b=wlo56qwD2oNFsXUWQbq/wsSiJ6bUi3P/ThcIbiTlfdqVLvobaQuosOL6iU1A18wBWG
         f4o8xAOgS+xIPoE/JvzFFit8JxoAQQjwzzsjc7mW9UQ00CUF3yZ7Cz15gP4d4HWsoKzo
         HQuLdvT9LJeoJ5EJp2QXGe1kR/MV1VsWvoCNCpa0tnQy7pec8yyeP0+qKv0EdMnogV3g
         0NvuvsG3URmhKePbvtPzO7n+fMoBJ98aEw6xBPoeCRF1LnmVRxOGy518jXPOf+Oj4QHY
         g4GAzrQ1Izdx3cjIF//jz/KmrHSJa4rsCuht/IUnAnJQ9YPNm7/RH3yk395TPsgMpCIx
         nKRg==
X-Forwarded-Encrypted: i=1; AL+hErEcXd3a4GGMa8EQBWCGi4ZtX3S2cpws8Kr2wge46fcwmCAtOBISS6/2kcqrcbU/M88+ZhRI0ImrCXeFO4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jqz7jcCp8uRbs29MVWgYz0VDCdC3EDY10dZFXFXRQjRO/HPkn
	ALgsW+/UIM0BdJG5vXWSKVLOj+sO2x6NcjUOeZCVyKayvTDQunawF4AjK+7QhkCEMv2c5SZovQ/
	ligIm7g==
X-Gm-Gg: AZFdTZf8gDcI2JtsNrfFeLE4xowJt2sgx6mDNs57XvTqukK1cPCLm7oyHgLDNAX6cdw
	iVh7vMPVMjPMESKPxa1RMEgYpNq3LREzvh3/sbIXKFwVSwTjb/qQXxsAEs0VEtPWsLG+9yNFq0k
	anV7Nq2sks41A/23AgFO2/6EgVuNL+Za9zuX2ZhvHyCSGWCNR3HKJde8Z+dBgGa+ZPLiK+zS1l9
	TmOejoWJ9AiMmL5UW3JIQXAnhI1b1o7vygVKCMqaxeql8UtlvV6PdjQxWwpAUovSNFVcuAIkgzA
	3MshNcG5Dshd8/3UntNtoDxSqRReWjkY57k43Q5aZqfoyipMpm1kCsGZipZs0ZC1Bj3UG64hvMb
	iOUcZpvpCImyI+pczWb5wwF1nX8eicDUl6EjqK0F1VG0wFaTUk5eVQVcMAd2UsZXHotl45/l5BK
	6o+IzNeIPH3Rq1N8N2Y8Ki75+pSU81DrUHvhK+63SIrJPUlldCKC/QPTzn4WrP4iug9Zvzwpid8
	6h0NlhmLOBUHcXLVgEU4G3R7K0QKipkD51XIb9PFJOMC22FNb/DXjF6BQwieMousZfxH507qvAo
	t9duCIA9wb3WYswYWlCI+SgTTeIbQueo3+JfUZcKJhtygyJPoX0ecwVym9qh1qdI7wJ0ciQ=
X-Received: by 2002:a05:622a:90c:b0:55c:ec48:199d with SMTP id d75a77b69052e-55d76a904a4mr727550501cf.48.1796237369279;
        Wed, 02 Dec 2026 10:49:29 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm343829071cf.9.2026.12.02.10.49.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:49:28 -0800 (PST)
Date: Wed, 2 Dec 2026 13:49:26 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@kernel.org
Subject: Re: [PATCH RESEND] usb: mtu3: keep interrupts disabled in gadget
 completion callbacks
Message-ID: <4d821b60-cc59-4a17-89fd-d9329c2b9384@rowland.harvard.edu>
References: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
 <449e050f-4dab-4403-b507-f20514863b26@rowland.harvard.edu>
 <8c827a28-e424-4a32-8c16-e8389c5c69ce@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <8c827a28-e424-4a32-8c16-e8389c5c69ce@gmail.com>

On Tue, Dec 01, 2026 at 10:44:31PM -0600, Ryan Brue wrote:
> Hi Alan, thanks for the look.
> 
> On 11/30/26 12:18 PM, Alan Stern wrote:
> > This seems like a strange approach.
> > 
> > Yes, interrupts certainly should be disabled when the request's
> > completion routine is called.  But why explicitly disable bottom halves?
> > And besides, doesn't spin_lock_irqsave() disable bottom halves already?
> 
> Not in the sense that matters here. spin_lock_irqsave() turns interrupts
> off, but it leaves softirq_count() at zero, and mtu3_irq() is a threaded
> handler (no primary handler) since 13118959cb1a. So the completion runs in
> task context with interrupts off and neither hardirq_count() nor
> softirq_count() set. netif_rx() checks exactly those two counts, and when
> both are zero it does its own local_bh_disable()/local_bh_enable().
> local_bh_enable() with interrupts disabled is the WARN that 625dd9076e35
> intended to fix:
> 
>   WARNING: kernel/softirq.c:430 at __local_bh_enable_ip+0x17c/0x188
>     netif_rx
>     rx_complete [u_ether]
>     usb_gadget_giveback_request
>     mtu3_req_complete
>     ...
>     mtu3_irq
>     irq_thread_fn

I'm confused.  At the start of __local_bh_enable_ip() in 7.4-rc3 I see:

	WARN_ON_ONCE(in_hardirq());

and preempt.h defines in_hardirq() as:

#define in_hardirq()		(hardirq_count())

So the warning shouldn't fire, since hardirq_count() is zero.  Am I 
looking at the wrong warning?

(Logically the behavior you describe is inconsistent.  There's nothing 
wrong with disabling interrupts while in process context, and there's 
nothing wrong with disabling BHs while in process context with 
interrupts disabled, but then enabling BHs again provokes a warning?  
Even though it's merely restoring the state we entered earlier with no 
indication of a problem?)

Anyway, I see in the kerneldoc for netif_rx() that callers in process 
context must not disable interrupts.  Since u_ether's rx_complete() will 
run with interrupts disabled, we need to leave process context somewhere 
before netif_rx() is called.

> Disabling bottom halves explicitly, outside the irqsave, means netif_rx()
> sees softirq_count() set and leaves BH alone. The NET_RX softirq it raises
> then runs at our local_bh_enable(), after interrupts are back on.

> > Also, why should a networking gadget depend on some particular BH
> > setting when the completion routine runs?  Different UDC drivers will
> > behave in different ways, and the gadget driver has to work with all of
> > them.  The only real guarantee is the one stated in the API, namely,
> > that interrupts will be disabled.  If the gadget wants more, it has to
> > take the additional actions itself.  The UDC driver isn't responsible.
> > 
> > Alan Stern
> 
> I agree that the API only promises interrupts disabled, but I don't think
> u_ether can take those actions itself. Called with interrupts off from task
> context, it can't call netif_rx(), and it can't wrap the call in its own
> local_bh_disable()/local_bh_enable() either, because that hits the same
> assertion. It would have to defer the receive path to a work item or
> similar.

This seems like a huge oversight.  Or is it perhaps an unstated 
assumption in the kernel: Disabling interrupts implies that BHs are also 
disabled?  If that's so then mtu3_irq() shouldn't have to do anything 
special -- when it disables interrupts, BHs should be disabled right 
along with them.  Another symptom of an inconsistency?

Would holding an otherwise unused spinlock around the netif_rx() call in 
rx_complete() avoid the __local_bh_enable_ip() warning?

> The callbacks used to run in hardirq context, where all of this is fine.
> They stopped doing so when mtu3 moved to a threaded handler. For
> force-threaded handlers the IRQ core already brackets the handler with
> local_bh_disable()/local_bh_enable() (irq_forced_thread_fn()) for this
> reason. mtu3 threads its handler voluntarily, so it doesn't get that. dwc3
> had the same problem and fixed it the same way in the controller, in
> 84918a89d6ef ("usb: dwc3: gadget: Let the interrupt handler disable bottom
> halves."), which this follows.
> 
> Also, the BH part is already in mainline: 625dd9076e35 (in v7.4-rc5)
> switched mtu3_irq() to spin_lock_bh(). That made the callbacks run with
> interrupts enabled, which breaks the guarantee you quote: u_serial's console
> callback takes a lock that printk takes with spin_lock_irqsave() on the same
> CPU. This patch only restores interrupts-off and keeps the BH disabling.
> 
> If you'd rather see the gadget side changed instead, I can look at that, but
> mtu3 would still need this fix, since 625dd9076e35 breaks the
> interrupts-disabled guarantee on its own (my bad :|).

Yes, I agree some fix is needed.  It seems very odd that _all_ gadget 
completion handlers should be forced to run with BHs disabled merely 
because one particular gadget has this requirement.  There ought to be a 
way to do what we want without affecting other gadgets.  (The same goes 
for dwc3.)

Alan Stern
