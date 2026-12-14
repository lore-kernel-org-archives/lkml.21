Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230723;
	b=zDTqboJCGdgJNJQtHbawoVfqf52X6WPtx5tFBVUpd3V86TA4Ce8VQ8xLedsUYWxJXx5m
	 70868TQMfyFO6Ib9ngClYGzR3P8JdO4Jh7YroAVpAjeUywso1/rwtF51t5jkQc5TuH0Xi
	 mCrcNlg9bq/KSvKyASknal50HiaulwB4SgOjzbvzar1NUsC53DLxr8i+CrHEGZ4afsIvU
	 GCEfLR0RKzKWUUExaovTmeB/YIFJMg8UY8Rs/1VVqi2PzARW3m55ZAfeWFHb2vR+7ooUW
	 EbpoUfdg+6/1OPDNigI8d3Z6EdpjjW70y8mu4e/JV/I63RDOOOVb59wIs3Zqn3/p1nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230723;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=ege7ilSuxq7L4+vBIjOwZ38g/EgosQteguobKPUG3P7rHHwonXhhxyekqq3BN+bhWzoY
	 u1gHnhr8u2LhuOXYNFHdY/Gk6Zp6wLb9WOuJQ83QD/7cT50RBEpi0U8zAkOYm9qQBYMs9
	 yoSmc1vUe0C1QbMXHM6J9pdlttkNVqEvEstV/bHannEFZpUxCAxvB0wsARuMI4O1nwutH
	 wvgEHHsBGI4GkvEBHJ0/npg0WcQjOthYXW2vKGgcTjGqJi7TaGaR4KD+BqZPXgC4Wwt+M
	 2eqPxfq3zwfhl1dH0aGKbHy8PalaYOg7prQcvt3bkc/ouGcMca2LJlsCBLAsQdyt4Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82C9606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D82C9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 6FA1868BEB; Mon, 14 Dec 2026 07:45:19 +0100 (CET)
Date: Mon, 14 Dec 2026 07:45:18 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: pci-epf: cap queue IDs to the allocated queues
Message-ID: <20261214064518.GA7553@lst.de>
References: <20261211184454.74089-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261211184454.74089-1-bugs@stellman-greene.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

