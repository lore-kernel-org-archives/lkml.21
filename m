Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971642;
	b=U+F6v7nNFVjt0UogvCtifKpm9/oB+zvNk8Fw1HdoPcAzLet/JelPUd4YRC8nt86RsZTU
	 ziO6IpXHley4ZBQ+C7VTSbzmwUzSfcn/AMxWi3tF7qxOJ/5A/SPjaJvN+17Ihd+FSDwsi
	 tWjUKvTsLrc2rItVxDu7fEcsDBxxM4wZ/H4F6Uusk1qv2vWUrfgRMxhTdNbGhXGKcJUOA
	 EW769RcHOV5+DlS9Oe1/ec8sGTJZZIOHgqHZEz/CIdTaVCWTzbuWZFaDWoYKtrs8i27u4
	 gTEy0K+tVQjLtEG9zUsvNhQ6K5rNaCZ3ZNsZgEGQMKhO5IWgv8g303Z26RI4WWL5pSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971642;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=TZcRTqg2JQUDtHTvfJuqSNy3miTjYViHijPWkEKD+o4=;
	b=AfvnuLfY1uJnvXZzQF7fGMNVedTR/s5DfCA3NH6B5X6bg5FwKiFX7qpu+GhEKTBPN1R5
	 gQvucJ012gD7crhqqMMMlmO8VGoxVXDHlClj9sGXQFUNf1cAY+9XrQEc0mTaxcA2IurDm
	 IHD3wXVB1mvamMj5ynSL4+psD9F/+wG/uZ4uGpcpdZAABAhwFt//aefzu5Q52lbejn7xK
	 0xG/r3EKwuEAv3Mu76ph3t5msRlsqUkZFSOXHnfVKcZdn0O8VuUV/rD3OWS4pgf6mbM50
	 ZdZoOSgKWJIeIdOy6K9f7ZyQCn8O4JBdfdHqL4yHHSs6+pwEJ1eu3QxOVlP29Ov6MNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F5C606A31D;
	Fri, 11 Dec 2026 06:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id AE4F068BEB; Fri, 11 Dec 2026 07:47:15 +0100 (CET)
Date: Fri, 11 Dec 2026 07:47:15 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
	Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
	Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Subject: Re: [PATCH 1/3] nvme-tcp: copy data if splicing it fails
Message-ID: <20261211064715.GC26950@lst.de>
References: <20261210192717.31744-1-mason@kernel.org> <20261210192717.31744-2-mason@kernel.org>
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
In-Reply-To: <20261210192717.31744-2-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 10, 2026 at 02:43:02PM -0500, Chris Mason wrote:
> nvme-tcp corrupts data on disk when writing a page that has reached the
> folio refcount limit.
> 
> TCP refuses to splice such a page, so nvme-tcp sends the PDU header but
> not the data:
> 
>     nvme_tcp_try_send()
>       nvme_tcp_try_send_cmd_pdu()   /* sends the header */
>       nvme_tcp_try_send_data()
>         tcp_sendmsg()
>           skb_splice_from_iter()    /* -EFAULT */
>       nvme_tcp_fail_request()
> 

>  		bvec_set_page(&bvec, page, len, offset);
>  		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, len);
>  		ret = sock_sendmsg(queue->sock, &msg);
> +		if (unlikely(ret == -EFAULT && !copy)) {
> +			/* TCP can't take a page reference, so copy the data */
> +			copy = true;
> +			continue;

Meh.  We really need to fix this shit in the networking core.

The callers literatelly do not give a f**k if the underlying code does
zero copy or not.  We just need a notification through say
kiocb->ki_complete when it's done.  This whole mess of networking core
randomly refusing operations for no good reason just creates masses of
boilerplate code and bugs in the callers.

I guess until we get this sorted we'll have to live with a fix like
yours, but this really sucks and probably shows up in tons of other
callers as well.


Reviewed-by: Christoph Hellwig <hch@lst.de>
