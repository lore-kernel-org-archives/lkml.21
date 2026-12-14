Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232297;
	b=X+8Al+xO7wTItJxu729dmw5iMPfw+stXWazkUgWlb5Ls83uH9Y6DVWKaSxmdfWst+er4
	 rSymt6/KZfMEp2KycDTR6gB7bXFoYoAM3mqKep23gETMVeDM/nmXXAUxwZvQk8HRt1ZCU
	 BTHwjMK0IjQZX6Mgbx3VKAIC6nf6Oy+0N4jqV8wu0vS3dhyZHzMmpZjmfTkVo1gdlMah9
	 DYj5I2SqDfKdM1sz0ehbidKB1Ddm+IaFsMlIIjx/ab8YFyyB5qgYl51uFyuYXvD9dx2M3
	 Q851z+sc0Y1HbfGhjT0cI2oL9vVzII2K5gzH8zJ0vhuPgQwCaz3yBbPzF/gdTY9xjkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232297;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=eoX66QRtwr5glPTb3ACJL5PvW8Pdlyan9fAtZmTvxW4=;
	b=b1BXIsxnfu7L/BBKZkFPVBCrO6O0TrG3m83aEK14x//UTGgxAOQhiSprMbqXsd459Rix
	 3MAZA2oABv/4dilQ0aof1dUptgkDisoQhpHEVSPJqrBYmOuuZiiC+RVYDHHjXchFQNe8a
	 6vveujVrOXQg4N7817AqzGmcfDkLckOZjn2UfQlkJ+mX7Q6husuHH95BQub12o4RnEls3
	 WOJWS2HkubHKJlWME8CdyLufWzDqsFY05qKck4rNGgx+x9zGmZCXWIATWS39yIsasx4sT
	 vdYoEvZpP/jkdPTHztw7O8kXyK32ndg3TLntprEVZBGKgfQGbmRtjhwrIWznwNFFROA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBEC606A699;
	Mon, 14 Dec 2026 07:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EBEC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E6D6D68BEB; Mon, 14 Dec 2026 08:11:31 +0100 (CET)
Date: Mon, 14 Dec 2026 08:11:31 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Josef Bacik <josef@bacik.io>, Hannes Reinecke <hare@kernel.org>,
	linux-kernel@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Subject: Re: [PATCH 1/3] nvme-tcp: copy data if splicing it fails
Message-ID: <20261214071131.GA8202@lst.de>
References: <20261210192717.31744-1-mason@kernel.org> <20261210192717.31744-2-mason@kernel.org> <20261211064715.GC26950@lst.de> <bb67cee6-3294-4556-82c1-fbba56794847@app.fastmail.com> <1797010051.2.17810.0@kernel.org>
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
In-Reply-To: <1797010051.2.17810.0@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 11, 2026 at 12:43:54PM -0500, Chris Mason wrote:
> On Fri, Dec 11, 2026, at 10:00 AM, Chris Mason wrote:
> > On Fri, Dec 11, 2026, at 1:47 AM, Christoph Hellwig wrote:
> >> I guess until we get this sorted we'll have to live with a fix like
> >> yours, but this really sucks and probably shows up in tons of other
> >> callers as well.
> >
> > I'll do a search for similar problems and see if I can mock up a networking
> > side fix.
> 
> The bots went through the MSG_SPLICE_PAGES callers, and it looks like
> nvme-tcp is the only one that corrupts data.  iscsi_tcp, drbd, siw and
> nfsd drop the connection.  ceph and rds also resend the same page after
> they reconnect, so they hang as long as the folio stays at the limit.
> 
> TCP only needs a few lines to fall back to a copy, and that covers all
> of them:
> 
> https://lore.kernel.org/all/20261211172730.32051-1-mason@kernel.org/
> 
> If netdev takes that, we can drop patch 1/3.
> 
> The mock up below goes on top of the TCP patch.  It does the same for
> UDP, KCM and AF_UNIX.  It also copies pages that fail sendpage_ok(), so
> ceph, drbd and siw can drop their checks.  kTLS still rejects those
> pages, so nvme-tcp has to keep its check.  The downside is that we lose
> the warning when someone sends a freed page.

This would be so nice for all network storage/fs drivers...

