Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232171;
	b=OlprWDqPtoDmSutjd3m8hLauqSsKi27SvQkBNuyCXluKlRw+5rdCUvKZw473z9VAkEo9
	 k5uqeZ2bM/stiswe0bKEEw0kMfNB5E68O+hFcicU0A8M5CIt7bmyAvtBcgCN0fMTsokd9
	 UtOCxJ1zTC0KCKNHONwgKWofvnxh3Uf96vO6PVAiMnrXpM3FReecyoffZ+fje3VzoiUt2
	 ZXxbhEXsdYE2yfTw3PLe15dWqASyZpI7o9yO42MxKcV0YdlHVyh24hFuQkfvhQEG+hoRt
	 91N0ri3i/qDVdqtxUEAFlmGu74fDyJ+PIeKnPXvGjbfA6lbaSyud2xOHm+UAwz12hCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232171;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=uO/7lLJfQA92IeW6A0CmsP2AkiqS+D9abvBrq5TVSuc=;
	b=QUrbk0HtirneQnDSNivK3TsEjb6gCha18obBhWHdzUQz8MRPKofwmgHmQ/l8ID5eFpBC
	 UAdhp9ofEjAosJAwZLwY35ZWa1W2gT6VInG+hfarGK4xo1QWQAnyGqo3+VIhqB8P+j8td
	 xSpACWkqvrJiWkYbIwFnVNuO203m9UZwMWX1D6RuX1uUuRfSIbzDgWQbAuEwiNBbYzUFs
	 NFzUlxDPJjHra01a6b4nadC4CA5iJ9arxqonq+g0nFQ2yh49dexagoSfRZHqCDcysKXcz
	 bjKrssAyT6B2YzE8YpI6/oHU+uwWTy0JQtcXSOSGCLkcWBM/2zjpZqTOBYUtxozNeYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50724606A31D;
	Mon, 14 Dec 2026 07:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50724606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 372E968BEB; Mon, 14 Dec 2026 08:09:27 +0100 (CET)
Date: Mon, 14 Dec 2026 08:09:27 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Hildenbrand <david@kernel.org>, netdev@vger.kernel.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>, Pedro Falcato <pfalcato@suse.de>,
	Christoph Hellwig <hch@lst.de>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] tcp: fall back to a copy at the folio refcount
 limit
Message-ID: <20261214070927.GB8167@lst.de>
References: <20261211172730.32051-1-mason@kernel.org>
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
In-Reply-To: <20261211172730.32051-1-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Yes, I think this is much better than dealing with very unexpected
errors in the callers:

Acked-by: Christoph Hellwig <hch@lst.de>

