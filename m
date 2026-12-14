Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230647;
	b=w3J6RmIljmnA0FwNwpIUzkg0QmxHqxyOqb8lAqyEvb4MUyhdDX1qt0Fnk8eUN9xIizPs
	 geAK3Zc3aHIXn9z1bb13nDu2YkHI3+aLisgVsF3O5KNm8vPzfoZlH6t1wm5eOypo/jsGs
	 s/y8bOGzp7AIEjiQBBA/ZzLSV06bRkTGtIoofDM3pUzFAI/y7Blm81EcJLkKrVroMN3XI
	 MS8lczvC83EbkuaKIhK6Ufc0FJ4VfswU3pGiOhhA94hHsV7EY7iwm0ziGk22+QsZKdU8U
	 MiZHfE1cyLdihn1gYF/J7c7Ikg43NrJ+njCkImeX8To6rmVzgMj4cAGzk61Xw53LzXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230647;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=eeI4fqS7gwdv+UkdPhau5XR21hHjydbCXonACRXPhwk=;
	b=KWMQ4xiaF0jyCeioQ9WcCO3MEFFJgqdvLOoEJWwddvUA7qMx59f3kfODwUEwZKdHqLz6
	 WrKwi0qkLpy1g3Sc8LEZasDEnesdqKP38X7j2Yxyw64c9fvDQEbPxt9p6f6aD8B6AH7Du
	 QI/7+LGhmp+C/FsSgAYXfXCsMHsQJeIgf/IFzM5ueVNZ/30y+zesZvVFXyQxqJC95dIOi
	 hL4l2Mmr2MIEQEt4tnh1+Tq4XS2JALvjzWC5CvcJ7a8AvA722Oxnzub0RXw7ZTbQWaXej
	 CKmv4bKipktDLBeif9bUudMXPe039KRcQnOPYbAxjh0J0GWBXPhNZvDB9YPQhhMNR3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2861606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2861606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3469F68BEB; Mon, 14 Dec 2026 07:44:02 +0100 (CET)
Date: Mon, 14 Dec 2026 07:44:02 +0100
From: Christoph Hellwig <hch@lst.de>
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Cc: kbusch@kernel.org, hch@lst.de, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v13] nvme-tcp: stop a queue that never went live
Message-ID: <20261214064402.GA7523@lst.de>
References: <20261212145611.420840-1-yhlee@isslab.korea.ac.kr>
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
In-Reply-To: <20261212145611.420840-1-yhlee@isslab.korea.ac.kr>
User-Agent: Mutt/1.5.17 (2007-11-01)

The change looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

We probably want to cut the commit log to be more useful, though
and it would be great it you could start writing your commit logs
in a more coarse style.

