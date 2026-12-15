Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323133;
	b=IW+T1eLQU9sfsgF/71OnCX6qXzxtKoX0WlqoXS4OQJ+o7C7KzrGCdnIXDZ4u2kJc7vcN
	 hoBDq52xt2LMurJo9uu61VHiASFkJoa0PepNe1fyuSeYNZIlip30Hu2FxZ3VQCX+Q6iK0
	 s55AN5HSIlsunPrWwM4h73zjt9H0V1WVnHW2a4/YqkpoZ2+e1QHJ5gqbkiPyHzR2qB2R8
	 IE92tshEDOPzDlgUnAg4/sBVwPHqQxn4jJqDvyMzIqSRAPPst4v8CuWyQor+elQDH/gJh
	 tUW4x67Upfu2vYJ78WbR0Csg3vToErRij4GoQfxJ+kMXi8dIwBxo/cxDX6OD1KOiuTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323133;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=wBpI2IG+rKjvAx2dVKC5NdxcX8ukGehV8FC2Qk+WNiI=;
	b=LaWycDIc9A35pvCCxGPwbjHGhh/ImsQLVa03FOOLLg5ODTd69JeSR+6GME5cEbBu5lQM
	 4tIU45U+cF5U/V5sqju4oX71sPkT+07sy2SaSkOiVZi7FTayxK5AnwN3emtXjjKAZ3+vw
	 pp7FyOgeRIoGn4SkVSxtM9N5nGlljTeXf9If2obgy4DGskaAQPh4L32dXMIYHaasaCk2b
	 0URKe0VII3yaq1MXwG8lxrL9kFBS0ykb+a0NWZE9K3KRdSM8a2BY/skZqLP1/CxucKJMn
	 wlpBiln1TDOmqyAJ+RMSnoBjiXNWDrL6NZ64DlZUtSEXy/1f0x+U1G6WZbUpJF6RFZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3BE606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B3BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0F51A68D13; Tue, 15 Dec 2026 09:25:28 +0100 (CET)
Date: Tue, 15 Dec 2026 09:25:27 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Josef Bacik <josef@bacik.io>, Hannes Reinecke <hare@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] nvme-tcp: copy data if splicing it fails
Message-ID: <20261215082527.GA28876@lst.de>
References: <20261214113736.31744-1-mason@kernel.org> <20261214113736.31744-2-mason@kernel.org> <20261214150717.GA3494@lst.de> <7968d151-1981-4b2a-8fce-66b0f2260252@app.fastmail.com>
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
In-Reply-To: <7968d151-1981-4b2a-8fce-66b0f2260252@app.fastmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 14, 2026 at 10:37:31AM -0500, Chris Mason wrote:
> On Mon, Dec 14, 2026, at 10:07 AM, Christoph Hellwig wrote:
> > So we're not getting the proper networking fix for this?
> 
> Maybe I misunderstood, I thought you wanted this form first and the networking one as a fixup.  I'm happy to send only the networking bits.

I was hoping to get it fixed in the correct place - networking.
But I guess we can carry this as a bandaid for now. *sad noise*

> 
> -chris
---end quoted text---
