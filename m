Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924200;
	b=lTdNsyduTk9KpZd7jgiYTzM7l3hROr3sO1nUOP2Y+lzx4n2RRmEhpTMkbSSVDqLf6uTn
	 pA1BPkcx37H4hwv+MA1FI0E8o5JzFWtL0ekpiNEPghxuop2LqNOW+3aN5jLha9dtsX8G0
	 d4iVimzqu5zawf8irzUwuv22l/4c8TPAz+De4Mat1gieSDMBnWWevVibr2UANaT4YCU/g
	 3LOsYao6zgMuopKbCmZv5JV5eRoM/EVT2ZAOGWqCsS+r6ZktlWDF3zAlKrYnotW9OfCl8
	 ipNM6qdjr5XH4dUV5C3IGsM5EPlhPYuuSHqrOA9go61D8SXqVynerB5S3/JLXxMibsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924200;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=N8UnI7x8jErTN4DTnMaLeic7hUP6DbeGQkAYxtyM327DCnR33Rhvd8t0UY1F7H42oaMo
	 cmRXKEVelbyWDW2Q0UerafpPXBgn32QEWPFLuYRNLKzxUYy71mriFTfkeCT9CHqsCYcgc
	 hQEG3ofKjqVXX/uRZiN9KmBsP8Bo9NU0sXzhRTO3L4x4PsOonYFteMxW9LsOhv3/+Emy+
	 fZdLBTjDlC8a+LZnjVpdDdbVofDB2a1VBilThpu+/BkjMs+YN340AC+XjjoEYtDV8czpA
	 5D0NkkF2xmAy48zmLPHc2IAIsvv50ouZHGfKcih6F4jg47rgH3luGViiQ9QhTuj7LrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DD7606A689
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DD7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 2FE4968D1C; Tue, 22 Dec 2026 08:23:15 +0100 (CET)
Date: Tue, 22 Dec 2026 08:23:15 +0100
From: Christoph Hellwig <hch@lst.de>
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Cc: kbusch@kernel.org, hch@lst.de, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14] nvme-tcp: stop a queue that never went live
Message-ID: <20261222072315.GA8812@lst.de>
References: <20261218115619.1417516-1-yhlee@isslab.korea.ac.kr>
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
In-Reply-To: <20261218115619.1417516-1-yhlee@isslab.korea.ac.kr>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

