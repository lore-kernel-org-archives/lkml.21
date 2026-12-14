Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230909;
	b=sENeuZLqdxW0FO+Kw3yuIrtzL6dKEVP/Ic6nxFqe1XQocjwKU86uS30HZEySNZ6cSKRP
	 NRimy8GkgDeHqGQePMcXV+qfDa1V299XcDMfL8+RJYPjciQVjeZoeGCEXiEsdQfpcdOje
	 ltv6m70hvVzukLexSlWdba/HEREsp/u6uFhR0S8whBxH/Y9/kvUhW5kUJiv/SKzWZkdfc
	 XtYVrRg/JdLgfWt5pDWVh0XUuSMql8YHFmhvTlKQYxomWtdqnTzinFn/dTAwGNa1eyGkw
	 dPDjO/MK4Ezb6zo8wfK7n17okjRVv/X6pz5frnd8aEnqEUUtQ0jgDwYEDq3401PC6PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230909;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=yIK2nPJhV7MBlNIB/QIvBz1vpuXBcHyqix3xJ9SwC0WuS1JTnbzY67AwMP+95KKLCXPv
	 5RbgwaKrsv16qjTms4jG3L5HmH30AQ31WqRfIoIXYFcSqoox6BKw26VXvnzUKimpUWJaU
	 UpIjo2bGAH1fJpQYSwPwGLKha1OfYgRg/xOn3Qy3cnyKpNAqLlP2uhQPqrE9mEqYYdO1N
	 UD/DLJ7Ciod4FzUvvpR1k2dlrUUPZ7RyNBuavAeJ/Eg0QOtBZrImSpLk1NdQcVju6CJL+
	 01b7C39oXMC5Qh66tf2lBwSeQX9ImsejUie8qW921JYp6hkXvpp6jIV1vkByicL09/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB07606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 68EBF68BEB; Mon, 14 Dec 2026 07:48:25 +0100 (CET)
Date: Mon, 14 Dec 2026 07:48:25 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Guixin Liu <kanie@linux.alibaba.com>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: check Flush data length before skipping
 write-through flush
Message-ID: <20261214064825.GA7653@lst.de>
References: <20261212032427.8896-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261212032427.8896-1-bugs@stellman-greene.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

