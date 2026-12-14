Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232337;
	b=AtBDcJEKZkVCvL+IAlfIx6jI0AMISNlmCTciNjDgExi3YEseySll70pVwb6mQOTVj8bo
	 z3G7hrhel2xXeDzqW12qM1K8AynpuRG91sYaoh7RPcUwYNtIiVOiWVO/5sHC6jFixwCRk
	 6UlKnJO88wGD/G+Jvv2B0NtroQj1gmrKKBpVOaKHm0cxLGbFOyN6G5lddK8XHt9fZFB7+
	 HBvzBlZjlBNtlgU9Ma16SEWfBn2rqA+Ix3iXYaKZvXD+HxlyP0VDJXUI7J/D4jeQNDrU8
	 LIN6a2yCvQuaEFePZ9L7DEja47RDaWjnVnusg5RdkecTyMl/QfYuDxXZowVrLmGojyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232337;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ffQq0xjrc0/1zOCaTfxCffsP8Q1lYIp96HtOyRtg/sM=;
	b=yyh0vh0sWwuta2+gErZy+i4KsEnIghGv2zEyYFLKquyfDPvbuuT+mg3OKgUSryELyUm6
	 CcKRzRyZrP0VYwKQiFmp16sDgdOcUJkYE+m02mw8WJHtcd0gFu7fcEfPu+4okkjK/q1W3
	 w8Onl54cG+OiPMwIVsqi6ZEcBWDZyEBbuNYr6tvPGzNfJg7L+8Q2l8AGvnEs1wt2uB9EE
	 Isgmi5ncTOCeyWmSG4H9svLKWg6apkIbcmmnhZ3IA+ZHvS2gsZM1BldzKnDxDQDw1ZB5d
	 l6ZvRcAluwM/uQX716RNC5CTntElQKnfJq07aI6KPSL6yEMJD0Qo97HVA88UL6S56UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A120606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A120606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id BF89F68BEB; Mon, 14 Dec 2026 08:12:13 +0100 (CET)
Date: Mon, 14 Dec 2026 08:12:13 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Hannes Reinecke <hare@suse.de>, Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>, Christoph Hellwig <hch@lst.de>,
	Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
	David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
	Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] nvme-tcp: don't splice the header of a PDU with
 data
Message-ID: <20261214071213.GB8202@lst.de>
References: <20261210192717.31744-1-mason@kernel.org> <20261210192717.31744-3-mason@kernel.org> <4025a21a-c22c-4146-9dc8-e8f9e3e4dcf0@suse.de> <1796989184.1.8630.0@kernel.org> <1797007693.1.15706.0@kernel.org>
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
In-Reply-To: <1797007693.1.15706.0@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 11, 2026 at 12:44:46PM -0500, Chris Mason wrote:
> On Fri, Dec 11, 2026, at 10:06 AM, Chris Mason wrote:
> > Only the header gets copied.  The data goes out from
> > nvme_tcp_try_send_data() with its own msghdr, and that's still spliced.
> >
> > I don't love this part, I can send claude back to Christoph's idea and
> > see if it can come up with a better patch.
> 
> The bots tried two versions that only kick in after a failure, and it
> looks like the copy is still better.
> 
> Leaving the request for error recovery does get the socket uncorked
> first.  But the header still got overwritten when packets were delayed,
> and if the controller is connecting or being deleted, the request sits
> there until it times out.
> 
> Swapping in a spare pdu does keep the header intact, but it's more code
> and a page per queue.  It also only helps when the send itself fails.
> If a reset cancels an inline write, its header can get overwritten the
> same way, and the copy covers that too.
> 
> The copy is at most 76 bytes per pdu, and we already do it for every
> H2CData header except the last one.

Ok, I guess we can / have to live with the copy:

Reviewed-by: Christoph Hellwig <hch@lst.de>

