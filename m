Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230775;
	b=3eI/K0kqyIOpDjg6FYQdd9DdRKhmWVoZBGvmjHSiboViO/8O5A4O35/zR3AECXNbm0mM
	 +9Z9Mf6O23b+vV1yF5R6n6fLJR1CEdoqMayfkImTpUEXpyeaP5W5ygmcOZjdrPcFI0GZE
	 lRPHBeM26sTTecrRp2yXkRvkzhSrUfUouhlmEawHn1fa3DGDitL4ZvMea+bbHJooA1LWl
	 AmCJ5bm+cBuSLdLNroz/DGn5hzeRWXQhvAC9uIDVsaYHxAarkNn3JHf9zSTBV1TiwURqJ
	 g0daw04aHWLzjMZ/CUSjhgHes00U8t7y4K1kgBqmBML/6hKKnUloNljO8YU0R/NnX7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230775;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=43YzOjLzkmIlmh3wk8OzV5ZWwMwrg0AzHStzikQFN/PTy9qkGyE1fJgQE15KFnl57vm0
	 y1IIIu4zZ8yeUXAYe8z8PblMzVdmxHKvxXcJYr8kGsrPEleDUljcwfR9cuZI7MSkFcYE4
	 nwuCqxCJ9wXtgzzPoENSC8ePMUAWa3Y9ZEVsEmgYO/nZd+EZYAzgPdhsdE46XsWQK1XMX
	 L1pRVaAe9a50QWkHD07l2hZzJAt9AtdSOubMlgMdIVGvB211hNGEE/XBZoW/pBKeW6nwC
	 0yNQlKE2EgE2u7rZHGSqCJSgeM/EfkudTZhtfVoBZ7kuraqPRn3VNU8GPLeWWOgmmNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BAC606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id DE9F868BEB; Mon, 14 Dec 2026 07:46:10 +0100 (CET)
Date: Mon, 14 Dec 2026 07:46:10 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Hannes Reinecke <hare@suse.de>, Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] nvmet: reject TCP ports with TREQ required and no
 TLS
Message-ID: <20261214064610.GB7553@lst.de>
References: <20261212175854.36801-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261212175854.36801-1-bugs@stellman-greene.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
