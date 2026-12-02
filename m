Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208537;
	b=WlbYdpSXkBZ1ROjQCj0Mjcierjehz3/P8TxzCcfB1hBo7AG1jM2ZljeaS6FAzdGRnneD
	 AxRL3U6wVfxPF9cKAAOj9OUR3htDBBa5lO8avwjfsJARBgVkB+THOe64pUZOjmVf9rPtQ
	 OQtCznhCsqVsB8ZVjItprjI+sECMAVGR8JOk3tL77aaWegQn91gl77l30Aq6Gp78eP4n5
	 CA3Q7udEOFW2Nxnu7ihMpKnq2fxT9KWvrnkanEwYR+AOiC3FRrp/yHyz8CLzy7YoH/AGc
	 rEjnW7e1v5FY0AssBWbL86GEn7CHQ6nXnZOIJpuFzEGIMTbSehTcVTXp17SHnlERA7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208537;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=t9ZtO4cxW0VIT6JYv+Or1+yZsHvXL03snUXNSp4izqs=;
	b=dmFUU7jEHWI6zLBG3qbFnM8g3fx4ND5Y8N0Vgcg3Gk2ediTyuu6pRZP+c/1CN+iAV7Vt
	 8QzwjKzalxjWxeUzbc604tPDHNgE480e16K1EmkeGh+g0eY4HPVg7pdc+Adgwln7lwadZ
	 UhyOSqdB79QKpvYKovM7QVvzKAuT1HC8NAJKoprCFsoUZrpLlh9tXiA3t8bB5YkCiqV/C
	 +RJ7/jfpKrzWAf4c9zU+zu6CNvGeTvICOocLBZcJHAzKeSd9eecrvbmNuB7aL6DApYUGM
	 4dywLD71AkeIj4jdVAVqIbGL4W8PprKihXf8Qe4qIVwlZouYF6B0Zw62cOJA240EZbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=KC265lzu;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62520606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62520606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=KC265lzu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=t9ZtO4cxW0VIT6JYv+Or1+yZsHvXL03snUXNSp4izqs=; t=1796208537; x=1797072537; 
	b=KC265lzuOJh9lya6fcXrVcAuarc1RaPnffmC75tWLbhHAh9vB/PPj4ZovEeC3o0MtNsM+a+fLPe
	oxXRfJbtBvFBl2nVABUi8WLKJbNsOFuZ6x/M+GeJ+Uh8Gz+bRfuf8SWs2e8n4WC9Au41HBYtUS1qV
	bKt3/CRTTrp4cgIHZ82qA1bbYz9w87J/cdSMkgizE8jPDPOZrxbEkZtLBcaOlGAVmWhiknnyq8vkg
	QZ/JJQPSaeMMYqdi+aw6aX4sLVtQ4vouw0auPC6EmRaH/oMX6oiuC1sQHxTOfCIw4NUFmzCYmRsai
	rfRKP57AxQdiyhL2bSrYjaG2qoJ8+PAKfsiA==;
Received: from [167.220.238.83] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xYhtN-00DDJr-Gg;
	Wed, 02 Dec 2026 05:48:54 -0500
Date: Wed, 2 Dec 2026 16:18:45 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: jassisinghbrar@gmail.com, michal.simek@amd.com, tanmay.shah@amd.com,
	saeed.nowshadi@amd.com, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com, tejas.patel@xilinx.com,
	rajan.vaja@xilinx.com, abhyuday.godhasara@xilinx.com,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH v2 2/2] soc: xilinx: Fix event manager CPU hotplug state
 cleanup
Message-ID: <aw_3jX3VFxe4PzsY@csail.mit.edu>
References: <20261130094513.2454356-1-ptsm@linux.microsoft.com>
 <20261130094513.2454356-3-ptsm@linux.microsoft.com>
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
In-Reply-To: <20261130094513.2454356-3-ptsm@linux.microsoft.com>

On Mon, Nov 30, 2026 at 01:45:13AM -0800, Prasanna Kumar T S M wrote:
> On driver removal, the event manager removes the CPUHP_AP_ONLINE_DYN
> CPU hotplug state instead of its actual state. This can leave the event
> manager callbacks dangling. Use the actual CPU hotplug state during
> driver removal.
> 
> Hotplug registration failures are also ignored, allowing probe to
> succeed without the callbacks needed to enable event interrupts on
> CPUs brought online later.
> 
> This is found by code inspection.
> 

Same minor nit in the changelog for this line as for patch 1/2, but the patch
looks good to me otherwise.

> Fixes: c7fdb2404f66 ("drivers: soc: xilinx: add xilinx event management driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Reviewed-by: Jay Buddhabhatti <jay.buddhabhatti@amd.com>

Reviewed-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

Regards,
Srivatsa
