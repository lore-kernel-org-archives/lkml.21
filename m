Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917458;
	b=eNdMEXejuy4168UYHTaCcNVIG5GKpM5fnHfoXsyVs9h+34sriGji5Ntb9mRl4jzDXBwx
	 Ta4mHLBQOsALi999B/PSICVYxRhHgzuFaIwjr3z2Z9SGRhhPG1Ghw4ZLJDhzgQsMiNyKj
	 D7vwmdtpMU4GLeNXzjQUx0GYfzZ35nX31LYqk5/IoxMDYdvf0+0JgWvyB0TMp1Cmc77RB
	 X9t8wMkMbBTOrfCssYDJc/pZH+DIV7vqccDm5yDCvDXvMCBPPkpg8rZpXEztlFjVNubYm
	 6BTTkVSci/lRLh/JmtWsOFzp5S/ksHR7+G0TzEcwofVZP7CBS8fU36sz6+Bgn7nHUcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fs8EY3+yLEY6gGzEpd4xpgxKlgcfYSkffWBZmccRW8M=;
	b=AF7M39rPDmPOa5NI6D6LQoHR/iWwiXOaDIaPnSeswDBlQs63FWnO3n9yUjouenVTPK9S
	 VQkDLAjajI4eUWTV+YNiPrEml+zVzKyY3hgyQL+hpliOCxEAJNAdyEykB676n4OvgAybE
	 ko+OOo3DczKqy1OGnLgYv2codxWFjaYxaSKn/Vp/F23BVL9IJIFrIURgTGNEZaHZSxssS
	 qlGgB9nSoRgKM5u8CH5R055WMXKPRFGKSG8ctPDvat6zT2jmOAr8BVq8AWyWLBYqHPhhc
	 SrHqVBkWJhBL2c+IdVzyiu2J1Oj7y0dAQF9CtnH8cjeWs0ZC8XA94zt9TZWBWw0cxQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=O24EQcMs;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91F1606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91F1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=O24EQcMs
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9497a167a6aso122424785a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:44:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796917457; x=1797522257; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fs8EY3+yLEY6gGzEpd4xpgxKlgcfYSkffWBZmccRW8M=;
        b=O24EQcMs9PZlY77kyFJa0ejtJibTdW0gIYII9ewiHEy5ZX1omjn73ZheNSrcq4x3Zl
         khTzzbWJOOLeMN4M/JapLILWjLJCrVLuRouJZ83oEOuWHfh25jx1WyL8fKr4Ef6et+RZ
         L8Tk4KV6e2cSxfKXemg5wZtFAH1cVWm/a0UTLUOYGPbCJqiZEuX9NUSWKB+GvqO2oR/l
         LHkJrEA6wR7uFQiluhF/4iPSxusqvpEbqmV6a9Y84cDK+RletWYFcgApHcc3FS8HJqrb
         Y1N4dYxfsfRgaA6P85bd1lXLLsny+oOHBNqbhAWPNPUoBhrXUqM5Y693HR0AhLuRHxNS
         3k+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917457; x=1797522257;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fs8EY3+yLEY6gGzEpd4xpgxKlgcfYSkffWBZmccRW8M=;
        b=k/6Evt6jtPbqmC4VRDRcPhEziCLr2SDfv2cZiJItQs5wP0z1emuaUT04s9xX59nudM
         qc1S0+BgntlD1vNZm8aqqxdiLGU7AV2wNbr1+7h3qKRsydtOsvj9JWbGDbCgca+sYmfw
         LjUqdscyjLOFK9IURhDlmnhsmAXGmd6zj0RLKC6uvh+DOuBNUYNMIqvc7IDUCEFR6pg2
         6UdreQfZaBCL4IlnZ0AyLCTAa2TKy3OKigqis8LkTqIPj5LvvOukKoPMMzAsFRILvZct
         wbZv/MQjHamfMucqZf1L8FvVPISLgH1s7Ukl8T08ARrmW3VURZsl6hK54kOk93GUpLie
         uCZg==
X-Forwarded-Encrypted: i=1; AL+hErFXssZVS535P+woCf53dOAQ2JCLEMujZAsXJeKJFpWD4zR8XaJlzNooBhGj8odCOW0uNUz+37bu62+t+ag=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HMvRsWxDXKt0pxldaGYd8vHpvc12tr/ZE+sWw0LqMdbrssiWt
	VOEciSsIYjsOU2TgO7XoVP/udU9fI9ekh2dMRx3H1kfz1J2ppqqKKCPnUclx48vQj4s=
X-Gm-Gg: AZFdTZe+d5LScXbFHUaUpu2AsQ1VOWUmRlVLyk0uLALmGA2gYdK4AGZ9vwQZgQKJ2h4
	osdnEzb5nBNDDB4XadhalaObyCswnWFLIYAZLcUu0PC81686+8lGgh91Tpm7pkyDrj3PRddWgqU
	L4SIn48uz/UWXF3uCt9KtemHgRnbcYLmDx8YUVS40O8HDd5pdVRAi4aWPzSUEYq8KgYPM3kEg/u
	MQYl7A6lJ+GMXqWPOAV1B3l4jB+yARGVBYAWu5dCPv8FFmwqIMOgmshEC4iLA4eeFaBjs4tf8E5
	bNct3QeLfo7X3Flc7Cqvz1EM7urBcXPdcGGXQSPYGAigdRK7TCBrI98SmatFd+PvUYT2jK+7rd9
	fF3BFy74eciSqQYAgTx/HnNSC03BknjXfHgqXbRc3kDACyVRTvlXJxFHjKC4DHYwRJb61vKP3aS
	WgxUsraERCbuNeX9oepN6ONsBvoe461hSrglD4O2vRcL7iCjk8jRqVi4kbTzhPNwVzVfKQmmUnG
	u2Rd+cTZWUXd7wXrBm6Z1rql2cm2RDcJG0gb13UUWPzv4F7VyUk0Da9nEU1PdX14S6O5JRqxVYm
	GELNUxHCGSOTstThufzyEw1YmrpC0XyMGMIHa8MeDhr3+pq2M4ovUXsHGCFeeVQQ8JtDj2amjNK
	J+IH/HFVTTQ==
X-Received: by 2002:a05:620a:1b9b:b0:949:70c5:c0ce with SMTP id af79cd13be357-94ad2dfe83emr500251085a.19.1796917456830;
        Thu, 10 Dec 2026 07:44:16 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43fb515sm463667485a.14.2026.12.10.07.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:44:16 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbgJb-0000000AF5A-2GVK;
	Thu, 10 Dec 2026 11:44:15 -0400
Date: Thu, 10 Dec 2026 11:44:15 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: mkalderon@marvell.com, leon@kernel.org, ariel.elior@marvell.com,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
	ram.amrani@cavium.com, rajesh.borundia@cavium.com,
	dledford@redhat.com
Subject: Re: [PATCH] RDMA/qedr: Fix potential double free during PBL
 allocation
Message-ID: <20261210154415.GC1855835@ziepe.ca>
References: <20261210151728.429266-1-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261210151728.429266-1-liguangshuo@mail.sdu.edu.cn>

On Thu, Dec 10, 2026 at 11:17:28PM +0800, Guangshuo Li wrote:
> A failed PBL page allocation frees earlier pages explicitly and then
> calls qedr_free_pbl(), which frees those same non-NULL entries again.
> 
> Use only the common cleanup, which already skips unallocated entries.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: a7efd7773e31 ("qedr: Add support for PD,PKEY and CQ verbs")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/infiniband/hw/qedr/verbs.c | 4 ----
>  1 file changed, 4 deletions(-)

Lee beat you too it:

commit 4b3d0b1d36e7a56e6fe2275b3f282e9462cad0d2
Author: Lee Jones <lee@kernel.org>
Date:   Mon Dec 7 11:51:05 2026 +0000

    RDMA/qedr: Fix double dma_free_coherent() in qedr_alloc_pbl_tbl()
    
    On DMA allocation failure in qedr_alloc_pbl_tbl(), the error path frees
    each already-allocated PBL page without clearing pbl_table[i].va and
    then calls qedr_free_pbl(), which frees every non-NULL pbl_table[i].va
    entry a second time.


Jason
