Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914054;
	b=ZRgNXbHL3vBVKSITw8Y69Zlx3dMfho9dyCJlUTUfJOIuMlgpXxID/JomQOx5YWYl/ZO1
	 yqP0noX4pcz2vQEMwa9KtfcgIE3T1lKZrOBmM8TZ8DFSGSRLdsqsOzHeaBzQw8aZaF+75
	 9EYg0VG4xq9kssalkKO8ZuTtU/wBtHFtHR/mLFajw7dEaIs4cKoFLFsRCH23hfbQ3M7So
	 PrQf8K1HYaK7Klm4I9fB2jq++nAD9KLiK9aN8y5FN37FGjXFYo2b8oYVK4LXcsvf5+hY3
	 uhY70N92AZ/X+jiWEJN8rIDws4Xv1Ap7glNV78pZTiG8vN2Jb/LOck50wrCgOc0qPKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914054;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=Ar7JLk53KgL0/aX6fMUBlIqClct7HIpGKv/0dHR/HMAK49CXdohgI5XOBFERF2+0jlWU
	 VwhQV5JyGQiaPM2Gd9uze3/sphogqn1s4mydU22pWt032kYD9SMZPZ7NbtXalXDEGyqhH
	 iKC02ufZvxIpk0fFJcceZmcAcy4OCWNzglZJEr/AOBgKOQG2x4ZpdF8EF7WkRZe1g57+X
	 te/AJln397Lb4PTFIDc0EyYE7BilyXP6mWA6yhmgYi7nrTcQA0U2IY9JPtaYL0XivjT+P
	 mDIImL2k22xoJv8I0yD57GznfJYUJMychugIv1DoW8JsklF6HDQof3RpTsU1l8l4xNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1C3606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1077768D0E; Thu, 10 Dec 2026 15:47:29 +0100 (CET)
Date: Thu, 10 Dec 2026 15:47:28 +0100
From: Christoph Hellwig <hch@lst.de>
To: luob87709@gmail.com
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, Hannes Reinecke <hare@suse.de>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: serialize ctrl->sqs access to fix UAF in debugfs
Message-ID: <20261210144728.GB6070@lst.de>
References: <20261210073533.497-1-luob87709@gmail.com>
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
In-Reply-To: <20261210073533.497-1-luob87709@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
