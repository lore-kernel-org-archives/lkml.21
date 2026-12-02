Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193333;
	b=iDoquvRYvSMizmkibzXEDXAnOE5JGtATs/xGd1BNLGTJHloRnC3tDo79ccjgXC5PHqea
	 oIWwwGNywDR3evDGXiZJTcMqCtvddC61GnrGr9JPUBSq9dM/UhCLNUaixGW6doZZCBXrd
	 IZ1pxy2CJqZURTpUawaG8nWz5vNlgHlIkWPw7TsT0H6CE5Lkjv66ejelW5jqCOM0aL80K
	 dkdiZ9hu8c+OMeI8E6s3+A3WALtDiJ1RLaRbznHkyE47q6AOKkHZu2l+pSXrW0lf9WhrQ
	 JMEs2jzqkZAeJhSeI0Jc+gUU89VIEs06tCbLWY7ULQm90IJI0f+mpW6adic36/gf9LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193333;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=aglGNqG6MFFkb1TyUze+c8YrHnxJz3nKFMcFdbfIa302oXzc2AJ/Mfo6p9yI1cIns1hS
	 XhL5fMMC6W0IXyqKZF8VK65YvluYhYS1VXduhK4RZJfirJ3m7IEWRkMTPK4Vrnp+scL2b
	 1RgiFwsaxVbXctCtBIHal9nrAoPRPfof9cvzZ4AB1kZk481bggm5ctddtKUGEs5waxOP/
	 JFU3tTlbhCu8J0gSS7NKtjfYtEoWqXv5mFPhuHaOaflvz5wSfPTyiipBr/Nvlx3pV0R6t
	 ljWNth+kVeSAnYwFNp5+9epkh9qZYO18cI8gNknrQmBEZfATIdxT/lbqtDGVBjuLO8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E219B606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E219B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3109668C4E; Wed,  2 Dec 2026 07:35:29 +0100 (CET)
Date: Wed, 2 Dec 2026 07:35:28 +0100
From: Christoph Hellwig <hch@lst.de>
To: Artem Novak <artem122novak@gmail.com>
Cc: linux-nvme@lists.infradead.org, kbusch@kernel.org, axboe@kernel.dk,
	sagi@grimberg.me, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme-pci: add missing newline to pci-dmabuf.h
Message-ID: <20261202063528.GB3336@lst.de>
References: <20261201090812.23236-1-artem122novak@gmail.com>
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
In-Reply-To: <20261201090812.23236-1-artem122novak@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

