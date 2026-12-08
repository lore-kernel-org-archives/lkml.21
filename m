Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723464;
	b=SXsK+UVCyWHfDZcc7WkrTXtj43cPSwjuhs0155BVHqc2sBF1yqj38jdVNr4Hq3Y9+tmY
	 URxd9DOBuJKltI0e+H/aMEQKciG3752i7lbOCd/XX7WN8zX1yKHdDoK787DI66q+aTeKZ
	 IqZQS9Q95ZprbEaZApbv4dtl/XkcUZXQiWHp2vpmrix2W6oXsusZ1kNemZprjwAlae3Yn
	 4NVzmDdMbbnMgmjjWHFvntdbE3a7IuwehGuSi8lgahp1VzhkmjdBRsUa0wSq46uOo7UkX
	 +RAf5AfXwFTt863Y7IDndqg59fLI7mfg/C/nrLybmjDdzQcyuB9SGSJPCAmI2epRYyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723464;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ub9Psgx0jGlgK2Cy6/k1JW2dfcR23DHCc/JAhKii030=;
	b=0asV3GT8dNwfFRQ4tbCX9c6dDfKPmfPIgVs/Y0q1PvkCLkc425c4AHrpj3TYsEDJ0d8n
	 ULH+n+twtSSnZ23bjbMCfQB1As/ULUUn7MWlczkB4fB9K6PX1zGH0hdJXkJS/gkjxg/O8
	 EzYhNKPZdWIvqBtsu7OKo68iyUg1M0fuhE6VeB9y2JuPF/yZOwbsEDtill7UqrUd09rl4
	 X7p4VUQEvhRhkaU5JqH1fayaUyUyBvmMK/ZA66pfH0CiDa6YNTkirlKoTi5ejJK2cmoPK
	 rWyuaZ4hsemoEKT/005G5leb9G3/aFSjju7H61KbjEoxzeIeC/TbYt7Y1fDGbmvYrtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FA9606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30FA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1ED1768D07; Tue,  8 Dec 2026 10:50:57 +0100 (CET)
Date: Tue, 8 Dec 2026 10:50:56 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>, Christoph Hellwig <hch@lst.de>,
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
Subject: Re: [PATCH 00/10] nvme: Fix 10 critical bugs across NVMe target
 and host drivers
Message-ID: <20261208095056.GA2933@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org>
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
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 02:53:20PM +0000, Lee Jones wrote:
> These issues were reported by Sashiko.

Thanks for the fixes!

> 
> This series addresses ten critical issues across NVMe target (PCI EPF,

But honestly, compared to various actually critical bugs this is just
run of the mill bugs.  I wish we could stop the alarmism a bit.

