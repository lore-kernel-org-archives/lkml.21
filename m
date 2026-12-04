Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372428;
	b=QLr3zCWsB+WE5kC2rTW+SO62/D8cuIHhcvd91fU7JXAw/+1yGoSyucABZD5SOEMcCuiX
	 IXSBLsKPF+OluE2HOk3uzrVh+TzqzTN7X1uUg1NTwGNGsC6foPCoSK508/3MVxO6LcrHw
	 fw/UTkdXAru8s5qr2T+x0ZAM5kYMWZ/b+3xDTjDfvFIc1QTNP/wXuSadt74QCrS07G6oT
	 +gzdNJM7/t3p16WP3odIwrcv844b119AGrsEXInDzz2OO1oGUp4snU2UoNjOeE2pguB0Q
	 nkFjDNv81Kz/E6a04cCAdRZorbhDRjmuEF8kQXbilFzaYPgtgLmL1tTvdJBLQap7SJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372428;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=nwglk8mTdtkiWfz6VYFRpbaenTX8eBGit/1hAtF0OD16csF5dV0yo99vugHCF8GzfCIm
	 uFVE7KxG2wWjSaHqMDRUtX59eDbQ1WP8RmhDQVM4Bj9k1CMmsoxTieuPND024an0ySXxS
	 gEyxcuvVpatCPMac+746kw1L/qS875332VWVzRxMioiVmyYZ5uQbUJBaCZd+7RxGwrDZW
	 U3C1KcblEwDY77756jOPk72q2BY/6Q1pjw3pdFMLabgB5+7PRb0btAE6pGVsgSLggt1nn
	 6KbdQlB+8n2lWjPcnv1KV0M06j5BH4+Nsy6BmOPnih0k09U79rIZOzWIpy1UoAEeIKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F0D606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F0D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0C89168B05; Fri,  4 Dec 2026 09:20:23 +0100 (CET)
Date: Fri, 4 Dec 2026 09:20:23 +0100
From: Christoph Hellwig <hch@lst.de>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme: handle the compat submit-I/O command without
 copying tail padding
Message-ID: <20261204082023.GB17125@lst.de>
References: <179635028452.74470.12081064276340771080@163.com>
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
In-Reply-To: <179635028452.74470.12081064276340771080@163.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

