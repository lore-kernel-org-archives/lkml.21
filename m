Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914168;
	b=sakw9YsXk4avNFiMNNPRaltwa0HaJTwwZAg24VNIqi6I92jF3CV4rrfK9yo3jQiUaB7J
	 m53xnALywmCk6Ws5mCM56AyiC5j0O6CcF/BXPod7Ntc84zgvMP2fMJ9bEZ6/Mp3wyYouK
	 a2rNWPfeqqRkTwPfL5FdOPBGTPAK4Fe2icg3E9GR+tlBDUT7kV5a10p0OJcQc7uMqRK2m
	 MJFNQwHD50jmvZNI1wo7+ygsuhOIADlMOk20iqoNoed5HMZhMV6YBXNpFFAMNYpXbUZzY
	 6RpzIJpEcpj2kvbQsWLW0UY36/W1R0j+iIs48qHKBTJ3My0HINgjEVy+SajPoNjkq2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914168;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=OJgIHlILGaAVHzNLkeaJxlOG/4xj/GSbJ5JRXj9I0PE=;
	b=3KNgGz6KRk3pwYWoxXAA/BYy6uX430H8m9XtEs/a4kYp1i83Q3HzSpp8jzxdmm0Ehq3A
	 lma3jBGW/dlf8iOuGB3CS7RsDj3zVidUMS/LFCH9cwbi16/0WFYWEvXu2AjdhdcX6+PCi
	 G+JT/7Z6LwUEoNmtfW9FUuXU7j7eSD9Mg3CcQ/e5TTDzUMvbUcTN5r4VnhImZXQSlKhCQ
	 MYZVVws1jTnfOkCDErQj97r42kVJr3Pwy79w0f+/CVsqlCvSvKbwq5+usIvJi3zmIFuYx
	 esGV2W3vAImvZ8BBMHQNwqIsnFPfSfdyM3QsbSypNgvamn2749MaOKkmB2ocMsjRDng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2EB606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E2EB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id F1AC868D0E; Thu, 10 Dec 2026 15:49:24 +0100 (CET)
Date: Thu, 10 Dec 2026 15:49:24 +0100
From: Christoph Hellwig <hch@lst.de>
To: shao.mingyin@zte.com.cn
Cc: kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@kernel.org
Subject: Re: [PATCH] nvmet: reject an overflowing SLBA in the bdev I/O
 commands
Message-ID: <20261210144924.GD6070@lst.de>
References: <20261209221813508XoToKpfkxOEERQV7rRXNq@zte.com.cn>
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
In-Reply-To: <20261209221813508XoToKpfkxOEERQV7rRXNq@zte.com.cn>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks sensible, but please take a look at the sashiko comments.
The first one is real, the second one probably doesnt matter, but it
might not hurt to explain why in the commit log.

