Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193077;
	b=dH0qtYmu8ZIx+VZ10Hi1sXE1R9WbupNzXBlvfYXgp7evhpRdLikgrSU28D0peJlVmSfu
	 8tfbe5PNMxu8OZqpZtjYN1po9td5aM2ddIQ4okxhaR1Js7Wk+t+FAIwhEY1rGkdQUnWZ7
	 EsW9iO8r8ZNx9hNk/lyoWVlS0vVBwm+x09OnKacUaDc3pPxsv8+8xR/JgvWY21gSrstGe
	 EUehXM/kNB4ZOqC/wrLvR+O6ffEMfnK3XRjpqqek/XvAUHQ7MDT16KeL0otzoP3WJRnV1
	 O1d+gAJJuzPK5u5C24nFuD7dAdL2Qsook5Z2/VMuGpJ9Sc4hKz154uovkOylyavaz1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193077;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=QWJuFiex63Kn3i2fmwI3hTMaybZ6WfGR7d58xGCfkYX8HnhGswQLTgwhLvsawT0jUKNX
	 PKwnqIEOeq0b8vl8Bq1Q4OhFVkKDG3RsAD2xQhH/vNUe3IxSCYxtl/XQNygfCm5kiMcKC
	 jLjYuD/7eR/PCqqVTngXm6WNphgUwKE+abpit4gv7Qv5V6ZDa0SKnOUKtofAjG9nI1SYa
	 SkvMTzLIq0+EDl+f0rZlEgTvUaJNsXKxRFZ4d5kOAlzU7ebouK+BPoCJ3+xahgu/xyyt9
	 ztidfkS27iKtQZnCpDniuHXeD9dPOcKRr5iBdWYKi1MNq4ruRvYxkClHBFIgdUzq6sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359FC606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 359FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 60DE468BFE; Wed,  2 Dec 2026 07:31:13 +0100 (CET)
Date: Wed, 2 Dec 2026 07:31:13 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: use scnprintf() in the passthru device_path show
Message-ID: <20261202063112.GB3125@lst.de>
References: <20261201110448.893469-1-rongh7426@gmail.com>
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
In-Reply-To: <20261201110448.893469-1-rongh7426@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

