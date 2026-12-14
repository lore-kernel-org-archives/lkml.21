Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230932;
	b=QUQyk/A7cQ80irwzpmwSnc/6i+9u4RUXMNT4gMuJzJVTIIrFhM3ytSrvFd0uHPYjC/7C
	 DrfYWK1tu7RTLIbD/pFhcF3LSLEtcSEU6dLvGGwOVbodHDDXzDKJL/M1xwgKmcePhlPPO
	 c7IBJtvr4ceh82Jkfj4yyLBqAzRdvnz/8Jlx8TohGmq7eaJhPZD3WE0C31dx39PC3KVJG
	 /+DAZ/h7xDTyLx5zLDNbbWxH2p50rPDc6fmC6JqJ3VQObs0a1OTA2JCnPx8J0zFIUGF7w
	 GnkCg0imnjM6Q4SHh44CFoGxUgB4nnTg58MHn9pVKQJ0SxNZOFjJwJtiI+xSehRgL9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230932;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=Krs5RgE+v/xtv6AfbwNxN/MYU5keg6JGGSMGNGwHc9hTSUuuQ1GrBulx5pzmK9CJgyXz
	 3pPf9k+Je4+ATnzPX5MfNbe1Sa+NN4lUaOo7xb+1PnF4HyzqEEsuIx0Fqph2zko9gi9zs
	 7m0XNkUmgiTbs4mN/1yvKMRV4W9ZOk7sqkKwxKY0JB5jsTojQusQLAhhhJifKlzWpnnCa
	 gL22jnmvuuTaZUEL5hUa+mhrjjvwHBIJvhIzNUeGNGmx/CGpMMhN+8YXofSd7ZGrs67Zm
	 cPcmlco7M5/rp+73mZ25NdnbUgshaD9wvDDQFlprUfFST6R5hSf9OjiWonj41aRgXBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AB7606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AB7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 892B768BEB; Mon, 14 Dec 2026 07:48:48 +0100 (CET)
Date: Mon, 14 Dec 2026 07:48:48 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Hannes Reinecke <hare@suse.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet-auth: reject a reply whose C2 equals C1
Message-ID: <20261214064848.GB7653@lst.de>
References: <20261212032430.8917-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261212032430.8917-1-bugs@stellman-greene.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

