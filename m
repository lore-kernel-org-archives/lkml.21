Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260842;
	b=iriCdj7At4knQD1w4wh7rRYl9ppN4HYkHAKs8hYZnhccy2Y2LScsnVeBd7q3yOwaNOjH
	 YagaEHQYyFlMUZ1MKRieWwSQhkp7+cfkhRA+miwj1jhQTGXN3ALgENMoS3bRaIWkzOWW+
	 GLjZT4oFDYiy8416io9gspvG7goqT3TeqCIifgsHHV0TwdJ/nFFnD8Y82DU57o0UjPbuF
	 +ujX3RrcwJn5SCc21NRXkWz2iWvFoI8YRPHV2SPHfAOsldVQI+LdX5V/CsepcrTHXinRq
	 KXS7nTJtY4Bf9hauPuHqGCFuST9H6vB1TBhiTSVtdrR0SneuqVdPlz+jMlx2oF3lj6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260842;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=0sJyMsKUfWPiStesG5A9lCmbsIcI33zF+WEUZbLyGJI=;
	b=HgmouRDjpLEodvl32J8saFMszd4gksH6GL4QRaW3CETIWZpMbSISGqAVru20BXJCXMLR
	 Zsq/4rL/gRB46evzGWhjKMRt7tRQ7qrBWhK86oqAx0/JZJz5rgox2HhpGE91H8Lj7dRr7
	 8zFP89La7xsdv87H0Ls/bK5Tp1wcyqNWx62acsCVlr2rORVCTYTxUDUH6mpkuhyBHmIEE
	 745L+xFIV1EBEh0UY6yNWoVVi3KAmRmqyv+3ljGqPfsdsEDJS/KMfgQ7HNOG4N8Mrm52a
	 SzR/lHOm2poVVUUpuHARgOZXH6wEXUD/vc7Rpci3PFynjX5ZY4OV9pn/7RBn8aXZ16w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AE5606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02AE5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5CEFC68C7B; Mon, 14 Dec 2026 16:07:17 +0100 (CET)
Date: Mon, 14 Dec 2026 16:07:17 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
	Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
	Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] nvme-tcp: copy data if splicing it fails
Message-ID: <20261214150717.GA3494@lst.de>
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

So we're not getting the proper networking fix for this?

