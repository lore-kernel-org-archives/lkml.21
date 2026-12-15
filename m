Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323567;
	b=n+NTs/3EDBhiQYclS1opHmghsbCymM56urc1vOpqOzRhA/L2eh/u3Fb8rVVrqeI+tDmA
	 SDchjYZ2AUOQNTfkqBND+7/RglMTjEwmDqu1G00Y0xWNJV+6miEkMdpAQ4NP4pWuB3/Py
	 TtMYzQFGagTlCf/DSBlU2NP95yAs1rq5L1iCkAsWu1iHTzRR9Ez8R7V2/6r+yiJkFI67i
	 nDqylBbqmNhivJNASD09S248p9n/886FygRYy8YMoznnYZT7TDLPAUE/XEShcgoLuNbWK
	 aQ4hQBzkybW54uekjM+NVjMuVQiUJebuIOapfBB+6pCXa3xygP4B0ZwMn1XkkfeV+Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323567;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=hKZhbzYAdHaAHG5CjZL5VoVKDJvkQhM6MVB4tEYeyZE=;
	b=Az2ABrKJbe/kEpF5aIdVkz+SH2/CrvUc7xL5697xHA3AVT3yzLy+OH9sQZAD3ysmql9u
	 vCeuYd3RXkK7XeHaGDdKrrv3Wdxk5ZgnGYl/1Pryc5x+6G9N/+c7GN2hTD5iNYfDji1dh
	 EvFhKOLqATRvUU8c238TciljzeUQmb9ukIeRXHtmGdomDv8E4kQdUNRHkDXEq3ep+XbJf
	 88VcJ2YMNvjrh1WLLm3jtKX6DibXYClEDuIrP0qE+pFw8kqNucmcTr47G6vLjVc/qYkKD
	 /OpY1oU9JmbeHxV50cP90n43WUCElboVEfx9TSp24BvittsN72hcq+9fO6OhMJTTnew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A81606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A81606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 83A7368D13; Tue, 15 Dec 2026 09:32:41 +0100 (CET)
Date: Tue, 15 Dec 2026 09:32:40 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
	Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
	Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] nvme-tcp: copy data if splicing it fails
Message-ID: <20261215083240.GC28876@lst.de>
References: <20261214113736.31744-1-mason@kernel.org> <20261214113736.31744-2-mason@kernel.org>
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
In-Reply-To: <20261214113736.31744-2-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

As a bandaid:

Reviewed-by: Christoph Hellwig <hch@lst.de>

