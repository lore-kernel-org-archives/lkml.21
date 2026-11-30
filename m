Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062736;
	b=jwgnWC20b5Oqplq72db7QJ8IRPF1RKv6jLgwleiE+Bk2y4Ysy0XULBcdT8LZ8/3Le0D9
	 ozR4gFzi8EiWX9pjljCQwqXp1SU2MHGrXS/48AeFYKNDEiy/81dneOpZte7NgSxDPBxwN
	 780RAJjVYXUT1FJKjBGUcGMrVODbzlicPFIWII4LG/fbJKGV7i7B0HIb7EJGh5MusuwTo
	 /LCZolVhZ6Y6zbGLw15yiUYrt3lWDt1kFlrAzom/lXbB6ghJ+jRCwVhpFTOiQkVQyxhl0
	 CUTJ/XIX/MT25R+ct6pkhbdrBYlc/gPAl6ChANCv/ITQQ7zSMEpNaYhY7OSi39JqVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7+c4RZ3vo8SO9X0pxJ3700Gf0HIyv2WXo1wwgC9UlHE=;
	b=uQQBdDwqrXxcJftxEq2b7NSIo5toXaMm1n9VDTtnRYvZ2bta14pAvZiv8OSpXmX4tNqL
	 2cQ06G3epx8DtlL7vWyzCbetTAuGi8jgcmPuhE7C4JMmE14BuAxBipN6AQnsYo4w+LQQt
	 eF930RTa06tBteibwR+bDb+UC3hTLGgxdF98LO6YWW9vNW18zJsSGEEDCWr+y44d3c5L1
	 iBgd9XUFIOtLMrr+7cInr7fPM3NiwDcJdLZOeveGPYNcxGDLy1/h5yL4wn6A5T4kp+c3N
	 eUjyHXibQeXgKxo+pv0g+joknINwjToOI8aNjz5vBAJqlCSZAhSOSVd3ZGs8n7XFINg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=hWPFj72e;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD09D606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD09D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=hWPFj72e
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-74ab99038afso6966162137.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796062735; x=1796667535; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7+c4RZ3vo8SO9X0pxJ3700Gf0HIyv2WXo1wwgC9UlHE=;
        b=hWPFj72eNeH78Ils/u3HWR0xJ2ItlVvX7SVGvfsKZLbE9kCTUYrgKZyqmknxDPgm8p
         HvANAvA2c/gDgve0dmF3/a7ztYXXBkZsQI21vmZ0je4P8z2zUFZChp/QLM+lEU2wPS+1
         b88G3m/y5L//K3olf8LgTmzzcCmga1sSfqMdJFhJcBuI3mV8GveBFUB8Fp/FfwbWdIqX
         J3DZKFWIClKRs5fHbgHFpQc/wDpc0jFpiovBqXg0vxO6z8+Txce8sydqxpDvEITDBAm+
         DU1BkhTsNOvGHALMCDvso0ioq97kzYS5yUrAfVw5r63ql7gLE3MJraWJIAhQRj9NXN4x
         WSFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062735; x=1796667535;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7+c4RZ3vo8SO9X0pxJ3700Gf0HIyv2WXo1wwgC9UlHE=;
        b=CdZj1ZHuwkiv5yly37Kl7D2J4DG1n5ilNg263GgtcHNej6mbt0ztvSpJFT3LhTXbxF
         bFjIZ+XabtoXn1cMq99aUoFkjPkBMGMVXEhDRQcjQ37/Cphvu1aiJ1+yK5Oi8KC47ot6
         PGFbDPwEJE/IDR+xZ1hY0n481EBPWyPdCp5O+2MgR9XD8O6bHsrl89uFBfaN8DOvSwaj
         0h7HP9ScuxD/YCmmcnezkEK98081LB5I+Pv4nkDx3sgdDPGOE/S6wcBzpwurPSJAkvGI
         AJDNGdtxId4S2j+xZBtCEfKbT3b2T1TvzTq0wkkQdbm5JhSEBdeEhIJmksNdnY8APCJ+
         nx1w==
X-Forwarded-Encrypted: i=1; AL+hErGd+akPZYvsr6g3b6ursADRlcw8bJv5HCeVpMGCKw23hg9rRvyRwWEDaxmNYNZFa2E7duxA0d93bt1VWaM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Gz2j+Y08Dfc8AWhpcHdsaJVYYCC5aIn8j9dYf/xjZIoQocAI3
	zUgj6KDt3tp/awKAhB+KXbAe9P4D2HzsSOR3pCSc47Qa41uJAj/znOXsyxYggYvPUQ==
X-Gm-Gg: AZFdTZeWcEaljj80HY1bwTwyvqoAWfeAAK7cCSGV2+CcYCXh5umj9glYLC5LiYQZePE
	x6l2sPstwp6e09aanjpgOuYrNqy1ZvY2OEtAOvhcJ18E3hUorZkjJb9IZOGWh+pLw1VjsC0jhFl
	b63pIO7ppWmd5RaYvJAMMq+n6tER1NtxCZXfIBAAxX+mUi0BvnDeg8b5yPM/I6Dc8KSePOKFoBV
	CQS8q0zWZdZ6T9g6d99su/QcU3jTqP7StqTTiKLA9tVbt1q7qrzL9yneSEZ6cp1TlN3iTTE6r28
	Y9DX9k71N/359/7BXTxx3AlugiRm7pJTMwsvq69FI0YU878WN8SjCkGzcfD6UUZlJhyFpZcxWMP
	MM+Ne+FszKYm+uM5aWz872vwriKCfWh0oknekeDn2D2h7+TgV/lYHNT+nmoFxyEmInMvSi/jid7
	omShRJgMVugdaJCUhAPSqWZTI+WzegoY7g9uJ4+6bGqCKgO0Fa8TZqK27FG6xFAKgb3hy+eImCd
	d+KSJWwfzvQBDN4382dAVJR/U72i3OnMkfnApZDSF6ASAFHs0G8Dfu1nBa035QtbJnZWn+yG/sO
	ilKZe49bsA/adlD7OM1W5DheClFKUnntIYmORlHAOCJLpNQLTk2cqRBV1rRIIpPo9UrkCSdGkM5
	zFMCdQPB69QYaEUALWg==
X-Received: by 2002:a05:6102:580a:b0:7ce:6289:314 with SMTP id ada2fe7eead31-7d7393fd96emr22462589137.14.1796062734302;
        Mon, 30 Nov 2026 10:18:54 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921347a0b6bsm297000166d6.1.2026.11.30.10.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:18:53 -0800 (PST)
Date: Mon, 30 Nov 2026 13:18:52 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@kernel.org
Subject: Re: [PATCH RESEND] usb: mtu3: keep interrupts disabled in gadget
 completion callbacks
Message-ID: <449e050f-4dab-4403-b507-f20514863b26@rowland.harvard.edu>
References: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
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
In-Reply-To: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>

On Mon, Nov 30, 2026 at 10:48:56AM -0600, Ryan Brue wrote:
> Commit 625dd9076e35 ("usb: mtu3: don't run gadget completion callbacks
> with interrupts disabled") made the threaded mtu3_irq() take mtu->lock
> with spin_lock_bh(). mtu3_req_complete() drops the lock with a plain
> spin_unlock() around usb_gadget_giveback_request(), so the gadget
> function's completion callback now runs with interrupts enabled.
> 
> That breaks the gadget API, struct usb_request's @complete "will always
> be called with interrupts disabled". u_serial's console relies on it:
> gs_console_complete_out() takes cons->lock with spin_lock(), and
> gs_console_write() takes the same lock with spin_lock_irqsave() from
> printk, which can then interrupt the callback on the same CPU while it
> holds the lock.
> 
> Keep spin_lock_irqsave() in mtu3_irq() and disable bottom halves around
> it instead, as dwc3 does in commit 84918a89d6ef ("usb: dwc3: gadget: Let
> the interrupt handler disable bottom halves."). netif_rx() then finds
> softirqs disabled and leaves them alone, the completion callbacks run
> with interrupts disabled again, and the softirq netif_rx() raises runs
> at local_bh_enable(), once the lock is dropped and interrupts are on.

This seems like a strange approach.

Yes, interrupts certainly should be disabled when the request's 
completion routine is called.  But why explicitly disable bottom halves?  
And besides, doesn't spin_lock_irqsave() disable bottom halves already?

Also, why should a networking gadget depend on some particular BH 
setting when the completion routine runs?  Different UDC drivers will 
behave in different ways, and the gadget driver has to work with all of 
them.  The only real guarantee is the one stated in the API, namely, 
that interrupts will be disabled.  If the gadget wants more, it has to 
take the additional actions itself.  The UDC driver isn't responsible.

Alan Stern
