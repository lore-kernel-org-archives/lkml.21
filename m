Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723840;
	b=hHAc2yMmc6BtcP/9+O6WNCNGotkwSZjATiOzSMvlniDjW7fygVGTKdkJddgJoGpULD7n
	 LI8Pieu4b/zQ7JRD/qc3GSdI1g++pDfaRzgfWFhiwHvw6Xq0IeqgP/QhFUInrfDEK5CQu
	 EhO9McwZpMLbIsX+NyYRVE+NLDBJSQQRF7MLAGFEodvFwXl/CY0Ec2FtY7XLvZlHeuSoy
	 TcLgC4EfPYJTW0SfxN7AVHeZ4oPca1kUUpVm1Z5hJoc9JjMoaYicTbHlh1jt2ebAB8QFt
	 ru0ofCed9rnWTnSZnkG8ziZWF39ALCygIFMV5cYs4oPTTXozWtVFnQWC+OPjv2TuFTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723840;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eIXbFa/8clIse8Qg2KaBaEWYTTZob4+ODpIw7Qa0wxI=;
	b=KQux0MQp4rX9eDZInjwzh0O/kdzKjA5wFVZRf0KA7qDXJXUkcJe17jUQHnek5r7/zbZJ
	 XBXqA23G/zjNCYNzjPR/B+SlwPPSQexGo/gLGyRJKRIEvWwZVWjyVb9lD/IxeHmUJljx3
	 84N8yjKAjt8JFbbKrVoefSuXCyDTC0/+6CKvqkWmdsbKKiwqOow4Bc6x+yUHcBUCtn6SI
	 c3x2YHD11NG/kz1kOxe1lpCE2G8aRL+nZ1huVZ/zt4j8RNPs1khwwPuOietDeuFEZKErg
	 hr3BMzEPplWed7/wpQBmDQrVL4s9StfqPewWDBmmjKpy84EfBO4vBw8wSiI9BFESbQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhXb9eY2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E5E606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhXb9eY2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DFE81F0092B;
	Tue,  8 Dec 2026 09:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723840;
	bh=eIXbFa/8clIse8Qg2KaBaEWYTTZob4+ODpIw7Qa0wxI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YhXb9eY2K4LeQcRtAsyYcygpcy4WHXlgqORklxl07G3HKcaF6dRBkuBP+yD+QvdjM
	 FUggK1lf1J/w57gr5LjT0JX4ejYOO6bvYGohPSImE3bhDMMmX76mQzj/syQNkMoKuu
	 oOC8PVdZ4ruXcGvugRmKZBbBXWfSusy8qKlGVlwo3oonNOllaXEImQvwtFnr0FoEiv
	 8dxaTlaXc2Qhc9v+wVvW50UdsFYPRpdUupoy2qQFsoQgFw4vSLOy8kP5UhQN5TUAJm
	 U70Gvtj2GKoF4IssXj8GH1oCib0W5CgDGpN/RTkqT2sTSesxhl7k30zL8EDcjBTqmh
	 E2yZBCBxo7bMw==
Date: Tue, 8 Dec 2026 09:57:12 +0000
From: Lee Jones <lee@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: linux-kernel@vger.kernel.org,
	Krzysztof =?iso-8859-1?Q?Wilczy=B4nski?= <kwilczynski@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Daniel Wagner <dwagner@suse.de>, Hannes Reinecke <hare@suse.de>,
	James Smart <jsmart2021@gmail.com>,
	Jay Freyensee <james_p_freyensee@linux.intel.com>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Thumshirn <jthumshirn@suse.de>,
	Justin Tee <justin.tee@broadcom.com>,
	Keith Busch <kbusch@kernel.org>, Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org,
	Logan Gunthorpe <logang@deltatee.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Matthew Wilcox <willy@infradead.org>,
	Maurizio Lombardi <mlombard@redhat.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Omkar Kulkarni <okulkarni@marvell.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Prabhakar Kushwaha <pkushwaha@marvell.com>,
	Rick Wertenbroek <rick.wertenbroek@gmail.com>,
	Sagi Grimberg <sagi@grimberg.me>, Shai Malin <smalin@marvell.com>
Subject: Re: [PATCH 00/10] nvme: Fix 10 critical bugs across NVMe target and
 host drivers
Message-ID: <20261208095712.GP12361@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
 <20261208095056.GA2933@lst.de>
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
In-Reply-To: <20261208095056.GA2933@lst.de>

On Tue, 08 Dec 2026, Christoph Hellwig wrote:

> On Mon, Dec 07, 2026 at 02:53:20PM +0000, Lee Jones wrote:
> > These issues were reported by Sashiko.
> 
> Thanks for the fixes!
> 
> > 
> > This series addresses ten critical issues across NVMe target (PCI EPF,
> 
> But honestly, compared to various actually critical bugs this is just
> run of the mill bugs.  I wish we could stop the alarmism a bit.

Sorry, didn't mean to sound alarmist, just descriptive.

These are reports that Sashiko reports as "Critical".

Suggest this just go in as for-next as usual.

-- 
Lee Jones
