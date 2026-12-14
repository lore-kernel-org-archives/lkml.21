Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230856;
	b=LLmbj7TMofhWcW4A+nsv7KVDgH4+1HIvCFhEtnRfmyUDJj5vu6D69uBp4UelIZF8Ssic
	 b4/rOmnedVtfQG0g9pwekIdMBYax1zQGsCk9Ld9G5jMowJNdq8fVFupVS54inM4fPNF1c
	 8dm2nHL2Jfh6DkJl6puDUBzZImlCMap3lKTaL+bcvBlpqesLHyHBWwKl5tUrker2BNhdt
	 NxolwKzuelSrq3zO5AUrWKqD26TekIsId7B3Bj21+6YB8qyZry7esNzWC3GioK1Io+hTf
	 BWMStkeO37wyPOFL4bNW8edseebAkdVekD+VEeTcxSrLYh0Rhmqvv6O2UwXgDL+j0qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230856;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=+q4u9Ix2SZxLdqV/xGvzTVlwsvJjY4R0GvwYyvFU+7M=;
	b=uDvZSHHbibIOrbxZAGQjERxMUMWD7vAiu+dFnKuwYbc/uLLw0Yl4FkPR+So5CHQgASuC
	 X0IiQJcdS5LPXH2wCyCqRrFIRFJbmVtB3vDze2qQpf83CsSYNQ4hvDDWvs9K3lDpPWktH
	 vAbIwgaY+U5kjva79b7h9uL2R0dXWYSnJ99jO+MLkgEmGRUrUzLxavwrQWDrJyGJpSKyI
	 yz9Fg0UwM199yePkAUts5QQEdoEMHNsfoZoxlDcFyYjvtxchJ3883caY4bPmSvca5rX45
	 e+kzF3xLuQmwgkLF8HxJkwNpbYI/D3vvnGH6YbZhcgiiDjrs7SasLS8KhTmqalvVfkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363C8606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 363C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8C0F668BEB; Mon, 14 Dec 2026 07:47:32 +0100 (CET)
Date: Mon, 14 Dec 2026 07:47:32 +0100
From: Christoph Hellwig <hch@lst.de>
To: shao.mingyin@zte.com.cn
Cc: kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@kernel.org
Subject: Re: [PATCH v2] nvmet: reject an overflowing SLBA in the bdev I/O
 commands
Message-ID: <20261214064732.GA7604@lst.de>
References: <20261212160321829IiLzJZHW7tIxAKQaoFeF_@zte.com.cn>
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
In-Reply-To: <20261212160321829IiLzJZHW7tIxAKQaoFeF_@zte.com.cn>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

and thanks for sharind the code instead of duplicating it.

