Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111957;
	b=SKeMxurUwAcyz9rBQEMXK1ioa4kuSKbSZbLPtFrMqOhEVBnOuDtZ8iwKHhUFeKvQ00y2
	 9e2tQe0za1+6p25jxOO4qn6arVb2hN9ZLGAKPiGI+G4u8uUj7iEb6cCBqQiV8noQqO+UU
	 SovQTWltspZyvKWWAyZRPfzui23LLGUqk8ZyvSza+MVz5Au11akaC49KjAgSeXLDiT5dK
	 uchioV72MTFzY192E2oweTiSYbJEr/iu9lavlG9eoq6Th948Uosjh61Sv9mj8qTtIfcfk
	 oZ1yL1MuUjWmrKwqcfCqmCuGer/Yddjhx/ozpJOk/yab57KCJeUqAZGx35/J/88g3Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111957;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=UUCJ2o1dKw2FaWBBuEixs9eQBZRgK16edbYQuIfiBvQieqnZv7Z6+wahIkU0l5vLdOB4
	 rJMcym32IEmwXSfwco04PLxfzctGXdsf1xTCKSJfrcjNIDW5mMgmooVbGNU7OOw6/45gv
	 t3fosLzYZ3onyEUx/yzlpIEZOxxM0VwQXDkXmZ8waKw+uBt/OqpeiTH8l01E4hAWoLLe7
	 MrHXuWS4cZlVNas3pnDH8LKXvMxKMf0UJ+Vsh8LV2U8icXi0W5XPpLIhOXPwlYFvtiaMR
	 jlCy9cRgfQbOZ6bKw+FoyQldMvgKs0sBHWphHUouxlLCMYo8jOMFx7szDaKz8KQFXig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A8D606A31A;
	Tue,  1 Dec 2026 07:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32A8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E33D568AFE; Tue,  1 Dec 2026 08:59:13 +0100 (CET)
Date: Tue, 1 Dec 2026 08:59:13 +0100
From: Christoph Hellwig <hch@lst.de>
To: Luke Macken <luke@phorex.org>
Cc: kbusch@kernel.org, axboe@kernel.dk, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS
 AM6B0
Message-ID: <20261201075913.GB26508@lst.de>
References: <20261130181315.1552287-1-luke@phorex.org>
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
In-Reply-To: <20261130181315.1552287-1-luke@phorex.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

