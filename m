Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411807;
	b=sf+3AwqBU7OJfGvRc9adnNWrX53/ZCTSGzdxUjhhba2rdnmQgbovRuI7ETZxoqcTUwPw
	 P1MWNurKmK5Sdm80KyzgBMgL4hb3TxKX4YTk9VWLGICsld1GMoX4PgOp/xK1ROQ4WGyt4
	 n62o+OUUHOE2BFR4he6u80d9m9xEJIcV7GttB37QQ5EQB9miF0H80YToPP+Ndn18JyW1L
	 BNactvruOM8N6pdNEb/wFpXRqTkdx/zS/d4vqTWssgjesPp5mgMqcntwVctalABEy+rJx
	 MBbP83F97mi2KyyETsIFABfS6OHZJrP9J8TVvbOJReKQmIHt+ifrIoD8WEWrdOdYXdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411807;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=AXpsNrvfsp6BPXElwTz14Tj/BzFVdel8KD9S+kshoWU=;
	b=2AG6lRtnWXV33MX+ipGg1baAxMNCXSAhJepuCHPJoBW2MhWAKwsEf40jHcwtHmV/y2uN
	 +4zmTSikzU78ecMQeaw/yhTfW9S6g8S6o+lwcITHTkT6QYkcFb2O6CLsaX4wGoO4up/i9
	 qv6yp3RpvMJwFC+UbO4m+4j31DF86dyBvwW7AjFb+uC3wnbXmjo3dRjbzR4NBSmQqJlFD
	 jgzn5MRxm7K49Ip+UvxVxQyxZzbx0ZXdDoI3eICiKdlZJJ+1BjCtEeUSIe8RRLDYkLP4y
	 SmdHYRUy1Ly3oD6Rv3F0djZTZ/ws/ogg/UFCJPw5tEX10xgRiCgLK+mvo9ChUjwdbuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=rzHMzFSF;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD456606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD456606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=rzHMzFSF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=AXpsNrvfsp6BPXElwTz14Tj/BzFVdel8KD9S+kshoWU=; b=rzHMzFSFFAdVO+4juhCpwPZf0A
	NwB8GW7Ao1gNeUidkhxJA6e5zJjpF6bxKG66RKCOKN8S8nynLxO9mhX47uoUQN65SwwzqoyrGeAcp
	Xej6aJyzChF9jRk56zLDeTPI2xvAiwVg14SJzPt8X0r2mM54M+JeMZVwoA3qu5O0MubY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZYls-003ILB-4O; Fri, 04 Dec 2026 20:16:40 +0100
Date: Fri, 4 Dec 2026 20:16:40 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] soc: dove: fix OF node leaks in dove_init_pmu()
Message-ID: <03978b55-4d87-4436-b0f1-6943408571ba@lunn.ch>
References: <20261130033828.1607-1-zhaofeng2@cmss.chinamobile.com>
 <20261201015950.949-1-zhaofeng2@cmss.chinamobile.com>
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
In-Reply-To: <20261201015950.949-1-zhaofeng2@cmss.chinamobile.com>

On Tue, Dec 01, 2026 at 09:59:49AM +0800, zhaofeng2 wrote:
> From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
> 
> dove_init_pmu() takes two OF node references: np_pmu via
> of_find_compatible_node() and domains_node via of_get_child_by_name().
> On success np_pmu is transferred to the long-lived pmu_data
> (pmu->of_node), but several paths leak references:
> 
> - missing domains node: np_pmu is leaked;
> - pmu allocation failure: np_pmu and domains_node are leaked;
> - of_iomap() failure: both are leaked (pmu is freed, dropping the
>   only holder of the np_pmu reference);
> - success: domains_node is never released after the child-node
>   loop.
> 
> Drop the references on all these paths.  The np_pmu reference on the
> success path stays with pmu->of_node, which lives for the lifetime
> of the system.
> 
> Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
