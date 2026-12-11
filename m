Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971371;
	b=f0muaY2UJsdA6P7ifxxQNwPWw9HKm8sBspqBBKnDTQyEmhOtQ3X8trTx7Hk9KM7uT6/h
	 9EVudYORXnyKcYSOnQuyc6jFBXV3aDt3FHbVHwC9xev0DjYG3dnqo89eMkoHkebJ78T56
	 OJrq8xhLH7qyCHPkhyEq0JQrsWVeQg3MzkUkRuEW0eIpPqRgXUfm4IhlgtuW3y0vhmg0j
	 DJnM3vZroxfvSdzCrm6GCADpZbgWYl9eTIWeVSbb5sV00ax4zXP+qcZ8WtmRm+UbBfKcv
	 Vfqh9ejc9HleQf9WyjHDZx8pOdBmw7TMXL2+lLiNW4REav2z3j/3V5AJyjJ8QVpBhwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971371;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=3LsyrrxV9VuNQH4iZebk7SMecc7pLbX8sNLp6CSl4XQZuT49q25H6Q3V9emlO0jnTXTz
	 lfa+j7XkN35iOLXLzSVBYB+8clfMBCl3fWWF2k5eXP+SOPZMaIvWwegEqKeSGxbgRgnrH
	 yCVQYuWiGZUSTboYl6/5ZhxpE5JMUMKAtacjYwDdhabl9FOYCeSH7+3dcN2pKkM7FMHmc
	 xRqCf026qpNQjtrXvASYBa/6hgE0YiNBAEEZkqQRgFQ7E1P/VPMkWGSj0FZHiiJ5KHmLp
	 ugqYg4u13iYJRmIPbHHLtNS2m1kDje1oZn4jmMvZNe42eTGoUot8CiVeT95IURkrIlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9251606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9251606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id ACF1368BEB; Fri, 11 Dec 2026 07:42:47 +0100 (CET)
Date: Fri, 11 Dec 2026 07:42:47 +0100
From: Christoph Hellwig <hch@lst.de>
To: weidongw@illinois.edu
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: read the subsystem pointer before dropping
 nvmet_config_sem
Message-ID: <20261211064247.GB26950@lst.de>
References: <20261210-kbug-l2563-v1-1-74034b0a3e56@illinois.edu>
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
In-Reply-To: <20261210-kbug-l2563-v1-1-74034b0a3e56@illinois.edu>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

