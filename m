Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971334;
	b=Xq/rg8gkEW1W3GmWqPaoET4AiqmgXY1mWRvuin1Gm4kCOrkXjVpcvhmvmIqQy1Lh5teG
	 4OTDaStrg+AhRu7EyLYHowh0/FLLxQ8GYw3wa1FRn/lzAejrcveN1SzqGVVf/CkpFJQXY
	 O+2eN27QNSvevyhwrYh+4Z1f0mBNVtTG4I7uq+zzLFzy5+6nGKXd5suRKr7EM21C59zml
	 3Ht9lxARq/2ApregRjcltjD6GEn6tiFlykAUOlEKNRmoHHaqvHuhXcIY7d1lId1awHiE5
	 gUD/pIy43a1X/i18xFclI4DVzQOUPmEpwf7wQZuPG6fROZMZ1UK4K8AE2rApxgZ0Bgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971334;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=ZDOfmNNstjHWeuAew3/2FbaZlcwDjOv7cf4tEEBRZWBk7I1lV/LUcPq3MDxM0aPhR0kG
	 9XxBpztFU24F+lsoOIABMp97VOunWtJWyTSBJUcbCYrtqpsYgYFlkP9EFV4+Eogx6nRhu
	 kDbRcvHjt+QdJ4WmGRqNxVQ+5mVknYa6mOuU2r8Fl+VbJxRbo3N0MfUwaJN6awawiCHmm
	 II36+VfyeFcgEWSINwTA9jQnSmX17jm0Zhi03NwEn2fV7ckX90+A4jzTSAlJNQl2P188J
	 zKuH4xiXly489p98O75V0UxJeefDTGnJCN2tKH/9+3azsrYoDO7aAKxCtle3rbnxQvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B034606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B034606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id D885368BEB; Fri, 11 Dec 2026 07:42:08 +0100 (CET)
Date: Fri, 11 Dec 2026 07:42:08 +0100
From: Christoph Hellwig <hch@lst.de>
To: luob87709@gmail.com
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] nvmet: fix passthru reference lifecycle and locking
 races
Message-ID: <20261211064208.GA26950@lst.de>
References: <20261211035746.500-1-luob87709@gmail.com>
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
In-Reply-To: <20261211035746.500-1-luob87709@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

