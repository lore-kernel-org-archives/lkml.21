Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323271;
	b=WMXvyseiCsR07YYsORwv3PnqO/JZ9bk1iP3HneUSpdsc26MR7U7KgoGEVii6OB9xKM6n
	 svMjev3uzgAsh68NP6Xsf/37oG/mQvN23s5y9PWhMLPOk34sL3EUIz2m6ZsAKVNsMY9B0
	 LhB6g6xIAyQLMcRzARJXt1mVGvS8i69Azfvzkr/d2VFVYvpYnSHsgDZPj+jMKPFUmODAr
	 Uir3smV1xo4Cz9dGgtdAPX5Riu7GuUYfCdI6AtHkyPBmUOj3UZ/bqKi07YPCOT4NWxqi6
	 wBMa0XzeEb+Vqf2ymoF1AwycA+jOgR+/BDMxbVvobxYRgdWbVZiKcT/bsVCsrvsvqXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323271;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=Si1ab71BQFTjSjBOLHunlImPYj898b5JYcR5F2fYfLPizzf/CrGSdPUW/werZIsrvqUZ
	 3tu/oX7BBcZvVxjSl2pF7d11L33HNVMYWpbSrCfXdK0xrujLSVLcs0+zqqPmnLselGS9B
	 aqie5MS8KEY5jnRuxIto7heO4IHDkS3dClBnj7xKIPF6JvcSHvSsBXR3dbIZF8m9Gu9Ti
	 8bk7JbkehSAmLExWs8SzplOS9u8DcluTC1oaPITgFR+6LIfN5AEwtc30CCxE6ex8Ppye/
	 OF15ueYEFeN8I/YpcAyA82y+CbpsRCB0K3PT4iyj01OQeE/nlJ/wZaD2UoOOvuOqR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41270606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41270606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id DCE6368D13; Tue, 15 Dec 2026 09:27:46 +0100 (CET)
Date: Tue, 15 Dec 2026 09:27:46 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
	Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
	Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] nvme-tcp: stop sending after a truncated PDU
Message-ID: <20261215082746.GB28876@lst.de>
References: <20261214113736.31744-1-mason@kernel.org> <20261214113736.31744-4-mason@kernel.org>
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
In-Reply-To: <20261214113736.31744-4-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

