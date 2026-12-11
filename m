Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971719;
	b=o7+iyjRUr7ginwa3M8mjSGA73Pjzb6uSRfUP0zVW1k5kNeGSlS2PgjN67rTcTEk68uhf
	 edLcw2oBxL18rcxajJrJ6dsqSeexePTCxyic3vfbNahjVWkN6KkGR9LIPQsc9peO1Ef/+
	 sZUybqhLLg9FwZOnuIX5oVix5iQ+LkJgvTJ1/7U9BwDg2LxTNzh91DA7IG+6y82cHRJaD
	 LIB3FtujnN8iPA64OoAiwqnTLPciLgNrCfyJSfKmTjM49UPsFOPw66cC8hdVjFwSLba9S
	 3voZF9SscJFAb5kXGJqPdlAssW/VvxCnhXLMvA5EclfMXuc7KOGm+aBSrb2kNFK1iPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971719;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=vaEjE38GtMZPpgu6VEC1S/awC+he/y2Eq1wCPPvqnbk=;
	b=zdM+E77AN3B25Iaz/NxKoSDZF1QxhhcFaOFXgYcuszpJnuJ2Zikc/I0aocIYrdtbq4tu
	 4uk6iJi7ee98uWLjVFVpB2j2BcchErvRHzd3K8GQl1MtWeK5JjeTSDrix1/QyAMN8LVN/
	 l4jeZWfom4m5R2q/26EyT49jfqKrRdl/gLYvf4Y3LLDykQbTHdgY3/Xv7n3Po1ow0LIsF
	 /c9Bv/OQ++JLLn/OHZip8NzoXBKD4pPGb+Bl497nhHB0aW/K/4LMdZeVFxs9rqDF2VTyB
	 j1Yp4dc3sZdXmlNM5vCJbkHo3DRuAt9fUqfOBqnlmpbCUD9S1tzKK1M+2lQ5fRiET5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66A6606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A66A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 4BD3568BEB; Fri, 11 Dec 2026 07:48:35 +0100 (CET)
Date: Fri, 11 Dec 2026 07:48:35 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
	Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
	Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] nvme-tcp: don't splice the header of a PDU with
 data
Message-ID: <20261211064835.GD26950@lst.de>
References: <20261210192717.31744-1-mason@kernel.org> <20261210192717.31744-3-mason@kernel.org>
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
In-Reply-To: <20261210192717.31744-3-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 10, 2026 at 02:43:05PM -0500, Chris Mason wrote:
> nvme-tcp sends a corrupted PDU header if sending the PDU's data fails.
> 
> The header is spliced, so TCP sends it straight from req->pdu. But if
> sending the data fails, the request gets reused, which overwrites the
> header before TCP has sent it:
> 
>     nvme_tcp_try_send()             /* 8 KB write */
>       nvme_tcp_try_send_cmd_pdu()   /* TCP references req->pdu */
>       nvme_tcp_try_send_data()      /* fails after 4 KB */
>       nvme_tcp_fail_request()
>     nvme_tcp_queue_rq()             /* reuses the request for a read */
>       nvme_tcp_setup_cmd_pdu()      /* overwrites req->pdu */
> 
> The controller then parses the write's data as PDUs.
> 
> The fix used here is to let TCP copy the header if data follows it.

Wouldn't the proper fix by to uncork the tcp send queue on a failure?
Not really sure what the right API is for that, unfortunately.

