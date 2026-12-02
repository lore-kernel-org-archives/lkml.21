Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228254;
	b=JdpoyMe/7GIWqmSL4bbgIslwGlfblWh7aghvUJXirmcUeo8zeQsvUs2F0rcd+WaL8san
	 rh+PrcjIMiS7dsCp/dn98uJB3AdInZTxi1Z1Z6oINLpRX+eBzWQxEIC2TXu9F/qP+kv11
	 dbdSM+SfDM91QkPUz8A0cKn2UYEAeOnFegCpZ7lV1isZfIHf1uOUvw0LUygCf1/XSh3tL
	 0KEJEx/IhU2LQAHrxlLRVZslLsz1rgYquNXJq4wAWnKlmqjPKM6aJ68Sw/cWHAdtvENNj
	 f/kQGX3wi6GtaKeUE9e1MBHmvw3SI6mX5O/MhSQhPKARDWyawSD1eBydiTx4jt78S6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228254;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=x5otJK8R9+Fx9TdEg+4O81fcAleVHEWaTfH+Hjj6pPU=;
	b=ySc9s6C5mmxF0RtVwxkFK3tDh80zNUvZaO88YKGAh8Dy2m1qcpJ+g89NR81w5vuJeSlQ
	 sgDCtfcVl2fsNy/b1JbDXes2qpHcFbju+OIG14u+V0kIATXMPAoWFkNUEpdAli8xf9tSe
	 CJHCYL5Y7U/91eThL9wPcYBzK4vMPRRAsBw+ytCnmTaZ0Fas5fXv+sfrJ1JUJtksJc92Z
	 +Fw/n9ZAqRvGT5noFiERvlumgw2zQCLypLDJjUsdln3Ym2yvTImZm79heiN5I4wP3Jf9L
	 2A390cXI8xFEcBTx1/jDcazT387epQdF1BKnfR0UcXYtbYreCeRjKLj/pIIjS+4FAng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAC8606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBAC8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3AC7968BFE; Wed,  2 Dec 2026 17:17:30 +0100 (CET)
Date: Wed, 2 Dec 2026 17:17:30 +0100
From: Christoph Hellwig <hch@lst.de>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: hch@lst.de, Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v15 00/10] migrate ocfs2 DIO from buffer_head to
 iomap
Message-ID: <20261202161730.GB4462@lst.de>
References: <20261202143507.1754776-1-joseph.qi@linux.alibaba.com>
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
In-Reply-To: <20261202143507.1754776-1-joseph.qi@linux.alibaba.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Not really an expert on the ocfs2 side, but the iomap interaction
looks good to me.  Thanks a lot to both of you!
