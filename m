Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300673;
	b=qhi2fe87z2ypcFkB6jm/BMDAr9YIsKYGq5K9Gnzb3HwoYjg7db8wf1BYWs3onb5A+Pc+
	 W9QH4CI9ekL0WisBmJtyNTbf/pwVy9C9YojRyirXCGOC0mcoXOmjSNqS95s86MuIICd9R
	 Pl9ij6md11czT9EaBvS9CXAd2vHlT2o0vxp4Arrxg961hQ3TzEJf9G5yV0loEs6nnsz4L
	 mDsr60D2VdcvbbSS9KHP0Hcq3Ym3zinQj66g+51fJchadBqgr6qB68Rl4dTKurQ/If5Vu
	 8giFL2C1LF0/2X4wJqPABvaEi8gappW0uyFoSi9vvJDUWY7fyaWs/xXFpzW5aRgHZtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300673;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=2QHXFFB81cEs7z0TucekuaNxMS8PiFGIJKDZBjCcLoo=;
	b=uU6aoIirq+APPc9OsglC9hwHe9ja5FlkgXB8dDNkjSFvq//JnmLO8sS9pzbi/R0hk0cD
	 8XMWJp4AdcOgdxENt4+lk0WeR543F/I5dhCk2nWCUC/JDd75l8YO6XlY77oNMVBCXlJ7u
	 gcvKcSqg1PqNTer8gONRhuAMkuv/ai1Q8JPPePri5TF1E0zTVauWdU07LSWQrezoDi6re
	 DcKc7/gv55NNehAViimyvhasBCvtzyyKeWECW2ZrWMAXksLUAvHPANb1U+iC/IA5Uf/ab
	 o39cX+RxItbjcXi3UEvSWVFsVOl32tkM8uioGs4ilhQ6IJuJnPbMCBcKics0hwjArqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=HH172kjw;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27648606A31D;
	Tue, 15 Dec 2026 02:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27648606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=HH172kjw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=2QHXFFB81cEs7z0TucekuaNxMS8PiFGIJKDZBjCcLoo=; b=HH
	172kjwu/QbpFgNKZUEpJ2pqDX0uo/pVcQ25JJ2uGHCvXw4YX+AQ7Y95P3KmpSNPv+dA5JBThMQWV3
	ZFWfVGWQfonM+7u9GgWGO2yQcHyp8H3Bt99km6p1b3GhHapHvJnwINPcIf0wPiE8I6O6zwa3MQojR
	EXgyQkqzwXznALY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdI0U-005C8v-Vv; Tue, 15 Dec 2026 03:11:10 +0100
Date: Tue, 15 Dec 2026 03:11:10 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Luke Howard <lukeh@padl.com>
Cc: Uphold Justice <justiceupholdyqm@gmail.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Vladimir Oltean <olteanv@gmail.com>
Subject: Re: mv88e6xxx: ATU devlink region snapshot can write past its table
 (code-level, no hardware test)
Message-ID: <20e878b5-9297-43cd-a729-5cfda3e32f9b@lunn.ch>
References: <CA+TLk-5MrC+X3tWFv==HGMkd61uYSSTA4CXBCYBoJrXbpCUm_A@mail.gmail.com>
 <E1DDD85E-4029-4633-8837-8E87D177827C@padl.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <E1DDD85E-4029-4633-8837-8E87D177827C@padl.com>

On Tue, Dec 15, 2026 at 12:44:48PM +1100, Luke Howard wrote:
> See also previously submitted patch:
> 
> https://lists.openwall.net/netdev/2026/07/03/134
> 
> > On 14 Dec 2026, at 4:41 pm, Uphold Justice <justiceupholdyqm@gmail.com> wrote:
> > 
> > Hi,
> > 
> > mv88e6xxx_region_atu_snapshot() allocates the ATU devlink region table
> > by the number of FID databases, but the FID walk writes one entry per
> > ATU entry:
> > 
> >    table = kzalloc_objs(struct mv88e6xxx_devlink_atu_entry,
> >                         mv88e6xxx_num_databases(chip));
> >    ...
> >    table[*count].fid = fid;
> >    ...
> >    (*count)++;

Hi Luke

Since this is just a bug report, without a patch, it is likely to just
get ignored.

Feel free to repost your fix.

     Andrew
