Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157812;
	b=x5s09Jc4EHT0lmmemXtBfwq0YsiVbAum9/btypbUEhh2i3hzPLYxMq0ihIb3xzN5UXKD
	 5vUdFYkPjvFe6gCjSaUKkB5eSRAffX5ajAPdqoqjvCdOo/77GB0zILm+Kc69ePOiHjXQI
	 W9t9X9OEB6g3eii3nEeID8Ycnsg1tBDWEwwtbPy02T3aVcykKELavycVq15QCvYsRpqjz
	 4GKWohSClQJmuBitYjq7ewqzbOZzfb8FsUxj1+M35vi3/km44Nd880XiDgYJjwdykRenw
	 OkHubzUifUB74Bsz4CW8n9lfKlJOFPb2/sl+P/fmpNqfofIui2+9uY6M1MGG+cvnl8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=v4KcyPY5XAG5BjvdlzVX0s4nmKXQpLWrWpC+SZsKscY=;
	b=WxUJ5TVMwMwUlGIRgdRQGRcB40mjlIG43hfdeBTuXY30WHjH7lMPcEehtndFT3NWLpJ+
	 Zad62d3vABO/3VB9RvoHs39T3K1UblA3Q9/PbUPHBqK5+kHnqanAQKL/LsToj+iBoXX+z
	 f2WPTpbAvLJzNYCAxC5pYXwYSAc3EoXqaPHjKVU9XhhDRtP9m5+JnAYrRaI3D/njPF/N2
	 sQvw5aILH/dRb3MeI+9juSF71AlNSC6NT761vK2rYX/ub6qbKNgMfReuFsXq3d3nXvTc6
	 6oJJ2FtOyNVUYToNRfKMJ+EG5GCelo1IJyzqVZZEboOcLfN5YAjmrchjGBfF+yJTtZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="jtcz/P8N";
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C51606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C51606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=jtcz/P8N
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921318b2eb8so151584616d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796157811; x=1796762611; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v4KcyPY5XAG5BjvdlzVX0s4nmKXQpLWrWpC+SZsKscY=;
        b=jtcz/P8NwCwR7e4uQ6OLPcnXQitEoQmJnPcKkIAJXBTZlS1DcB4YxKu3xfGwieL8gz
         DqB9hduRY3XaYt5eaYc0zZjuikgGXkDFdEI8x7SkFL/oQCJ0vyCo3oK5KZwwak0hp2gH
         VyKOAz/ge5dsQQ4PrUlM4LIPB0f5CHhnFfG9dLhvyleUBy68To/6jkE2Qp6h0lMreLMj
         ve4iOkoCe4oQE4zI4Z1bIPGzELryyuHdpAwb51j46uhGEdPn8NjZJdm9I52WajLX4isx
         bY8LwT0sdJaXr9vbGYX43l9b5w6TNmn6boAB2nMq/xTdzMWhK7rAkYpx/nFjMrgz0+p2
         dSfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157811; x=1796762611;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4KcyPY5XAG5BjvdlzVX0s4nmKXQpLWrWpC+SZsKscY=;
        b=w1Df/yyLQMWNEO7iVI1wLrk5jZtlCXWavtPEG3UQ8oDcb4xYWGkJyUSQnX+mQwX65l
         dIA7dYiQQk+SioiIVuikdeMds3KedXApcWKjUVMRNergeD4raEEaop0vxPguWAzyhbq4
         KiqWgGsXlpBlT81/zLpt/ARbt0G2PYuxCQ7FXOszu4MQA7G8gvyznBgU8FRD4s8fRUoQ
         1TEGcvpZwtfq5yfCWyFSWqqkx2cTP1dLXoRcxkj2Lu8wo4R+ag6nbiKoxpf9PwEhtced
         Yjy1gW9l3iIg7ZdQEn38M7qf06p43GS+ZcYSOU0FhdtPQ1mTK/Cs9tqVYRgrpieT/sGL
         ZaZA==
X-Forwarded-Encrypted: i=1; AL+hErHCTw+Ou3AafJ/S4FG5mHSgcBWg893Sutafgr2+7Z1JQouW75d8E19zMJ8/3n1W9I46cJg1EZdRMDMWfWI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/Sq30QlpEQNU11d3pDG0GoH/HOSaZgKHOPsxVwuCFWU/M5PCR
	6o+XLA89fatQC5hJAdpCvIuYCytSD3NV2EH1ifTnNVWej2Lw/oT2w5/dIKvWS/pytQ==
X-Gm-Gg: AZFdTZfK3CmAgNyQyCY+FpqUq9I1xOnoXk1HHz+NpmdPeX6Z1uxQTKkBLT21s2WHHXF
	+YNBUzh/kvYmMc0LL4EWXZD3HCimn7zXKUbq9AHylrT/xYgjs1up/kU+LRbMmir3OZzodPNgOLY
	8mhM8OW4MebCQJ8v+m+EWpFfqEcyWtk/BVN1wj5w+Y3/PbpBq1URUaBOM/EEr0vaVQ3EsCWarp2
	V9tKR+V/hVApKqGTBSe1FzLx8FEUVRnuI6KWenlJU7lb1J1IBaI7fHPum9LI0cyG3pGNXF4SJwC
	7x6NFoC7pa9dzDprOgqxoEPTDVF+XKVzKNQ/ECARSYS1BbTa4PSXTmgWBn14+pxuzvDAQHGcLKP
	PNKVyTagDjmgShNwCtdYmxokAqj7TAtAT3n4nSAfaqWvP6a46Ofi++1zb2v0HU8LkNhgCF1L3pq
	Avf3oNbAqt4cDkjciiN9h0wISgzpQW+O4hHs2p01f4Gfn6KDouX+OtVR3/OzMJ2FAGla7AbqUax
	xEKe3tgAMMjj8o9Pjodn/f5kVE5YFqppN6u92mwgMrZ7ROM14uKHWUOwso7GJhd9PWDxPb25Gpe
	9vUw5kJhxiDEk8LJrhcWTHE38PUX
X-Received: by 2002:a05:6214:d84:b0:921:3446:7a2e with SMTP id 6a1803df08f44-92134a39cabmr711173636d6.16.1796157810614;
        Tue, 01 Dec 2026 12:43:30 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d383asm331217736d6.22.2026.12.01.12.43.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:43:30 -0800 (PST)
Date: Tue, 1 Dec 2026 15:43:27 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Artem Dinaburg <artem@trailofbits.com>
Cc: mathias.nyman@intel.com, gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: xhci: reject bulk transfers beyond mapped
 scatterlists
Message-ID: <c6093548-fa5e-4869-8847-68f00eae4607@rowland.harvard.edu>
References: <20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com>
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
In-Reply-To: <20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com>

On Tue, Dec 01, 2026 at 03:24:40PM -0500, Artem Dinaburg wrote:
> A bulk or interrupt URB can request more bytes than its mapped
> scatterlist covers. count_sg_trbs_needed() counts only the mapped
> entries, but xhci_queue_bulk_tx() queues TRBs until the requested length
> is reached. After the final entry it continues from the last DMA address
> and length, so the controller transfers data outside the mapping.
> 
> A USB device can cause this mismatch.
> 
> Reject the mismatch in the existing counting pass, before
> prepare_transfer() changes the ring. This also rejects an SG URB with no
> mapped entries.

Why are you trying to fix this by modifying the xhci-hcd driver?  In 
theory the same thing could happen to any HCD.

This possible error should be handled in the USB core, in 
usb_submit_urb().  That routine already has a section specifically for 
checking transfers that use scatter-gather; it's the perfect place to 
add your check.

Alan Stern
