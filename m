Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111915;
	b=pR9VDFJbknW4XL4HV7SeCZblsP54GhRc42lhQ2pU2UgcMeNFWGDrQmYB916eWbjW1IDA
	 68UcP2EQxaTzlvriGUdxGLsxV+1W8f1Pv9ze+fjLWhQ239stKrhBZQza+Ha/hkJyspTyv
	 extoCKxDrxfmNlc8JozsJ601wUTmjPl7+0GL6wB2rvZTGSvjQV/++Mu9A50teG8AeS0uc
	 KzCRTB3UJArX2sMmay4gZEgRdjkHu18nmAhK3a3uiAcoJ2p5b0KCirDVM/L0ag25nEgTo
	 wLbF11Icj4QEhcoI8FwTgpNlcxG6wTwExvU0Vtglh6kE/KPDCAnKjg8/5BtgQ94/pCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111915;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=ptt+gQhWst3ElQCVy0djHF4goyvitUe2YbTCHyTAF5bWwPOOOlxISa6rWCC97STpF4Eb
	 492aY1XkR27IgYkS5NcV67Uemv+aEre1sAd++GuVt7qfUjLYcWUOl+NdQmLbX1/E3ZWNk
	 8UzThDpNEcAunJVQKsMgE3R4ZQdogyS0gmcARmfZQfNIW4ZU3ZnoTmFK14FhoyuT5+KvI
	 hOshhxMOOQ3yDIgWho2y7DcMAeZF35udNpNsLox1pXkPGXmxscVlRKdzwdXZtOiDrjvJb
	 TCfcvOY3m9RWOp8JHOGKuOThu88blvOYPOhAG+b4xtA6LMUL9Ip/bVkwWaOLsc6htUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1702C606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1702C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 66C4368AFE; Tue,  1 Dec 2026 08:58:29 +0100 (CET)
Date: Tue, 1 Dec 2026 08:58:29 +0100
From: Christoph Hellwig <hch@lst.de>
To: Bilal Hashim <AeeSec@126.com>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Sagi Grimberg <sagi@grimberg.me>,
	Pavel Begunkov <asml.silence@gmail.com>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme-pci: validate dmabuf size and sg_table bounds in
 nvme_dma_buf_io_map()
Message-ID: <20261201075829.GA26508@lst.de>
References: <179610715173.42980.4278125034253504647@126.com>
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
In-Reply-To: <179610715173.42980.4278125034253504647@126.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
