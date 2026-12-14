Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230992;
	b=vDWo3P0WT9+7GVU5TC49fw3id1sPI4zVpCtHMQ+hPyJk/72PRzk2hrqTQwog17Xwfg95
	 Iix2iMOR+9UsvGUFtLw1HTV8ZaEDjg9PGGK9z4OBZKO0/rd2863JF/9xdsTKM3Kf9cKn1
	 B7Yu639KzewxOMHtWML63gk0JjNXy7E2lkAA+cMq3IPLGDNgB+8FMlw8qhBPAWJtpIxJk
	 g8FjZ5CqUAOoTMUWICURyT9g35xuE9EtKt1zN3pjp+Ja9vNbngUluNgca19cXeOh0te2S
	 oHZzLXn8I3zVKVX/L5x97RtchIiR5xuZeqHZjUCY56u6ZaCnfVegjyHF23go4bUpK9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230992;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=s27sZXVsvk6mNhiEvbMRVNm9zY2RPar0RRaNSF8AOvkavfzfhzzV2CH3jgd0x+fiaVvk
	 SixreGdTXAjUSNps1OLm6gUquWVrsH9Bc5ZMnagf0WSiLO92foss3QJrGTApLiil/K3Dg
	 mCjzyaMAeY26jTcYGo0L/sJO8v+OhDuDlFj+1QcWf+w7J6VPjB8AfXlVQINT2beiBM7ZC
	 TpEsqRLS2QUwiy9qqp3FWiz5TDv/ze+Rzv+PA2HAv1Neif3+tOcKAWCEM5kW/t2jlIZEe
	 7aAq7aXtUSuNeyEQnR26R9JfUlNdLNsX98B2I7WJLL3BpKQ9UPVAO9pVkEe8JD3KrTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F58606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8766A68BEB; Mon, 14 Dec 2026 07:49:48 +0100 (CET)
Date: Mon, 14 Dec 2026 07:49:48 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Hannes Reinecke <hare@suse.de>, Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: reject TCP ports with TREQ required and no TLS
Message-ID: <20261214064948.GD7653@lst.de>
References: <20261212032433.8960-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261212032433.8960-1-bugs@stellman-greene.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
