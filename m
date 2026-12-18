Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584190;
	b=JP5szrw/twdOnixkJOtHHf0mBtTNXVQAmesqOfjGyZLnw0cJwOnUXP/o+olJ+puqGJGa
	 YcpI+7GE/bd9nEdYbVHtB4xWkh0UNKeFFvGtveeaPRIkDXDFsYy7Fw9AoAG/UnQYS+mXl
	 bDSik3pZjx308VOqw2AWVArKObTrz8+VG8FdmTVg4zcQXLZbEXnBw7d/mhWMyp0sWd3cG
	 lWr1TNMEPafxl5yTAMUO7qccEnlzkALQN9VT1L/yHs9cFBBKcyCEpf009qQpEuz6pytuB
	 1mwF+dTbmSnw9kzA65xTRiQWXsUTuvXTtc7Y6x46YUAbGzgEGOS3+QLKxFqShv3Lg4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584190;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=QZj4gkpQZeBELM0FF3pmdc5mPqq8N9HJruenrydPsDdaiEHHS/IRbPDhrL7tmQCa9PYS
	 Slk/oI4oWB8OaAG1Uuk+Hg6RoLi8RBlPKM1yJRCUs4gqH8IZ3vLy9BppD8NzA6VATTpDW
	 /UZwYrd0wCuB9dNGaHJLlsjPDi223xPhl4vS/z3ztALM40OuT9JBNUYwal3RsVJAw3gdT
	 3V39wJTRV3YDN7gn9qp0Uka0hk7uU00Y378O6bissD0+8dE57eDHHdKaSaN3O3Xdq0qQj
	 cgaT7noQsewqlvKBaMDDxY/CaNhGpWvpOly9uy8HcDXbQrJhSrTXzlwlWpO/5JIiUzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0FD606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7E2A968D4F; Fri, 18 Dec 2026 09:56:26 +0100 (CET)
Date: Fri, 18 Dec 2026 09:56:26 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: pci-epf: complete commands on the SQ's bound CQ
Message-ID: <20261218085626.GD13020@lst.de>
References: <20261216151916.84147-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261216151916.84147-1-bugs@stellman-greene.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
