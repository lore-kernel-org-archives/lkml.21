Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763654;
	b=Z1Aa3ya6RXDf9bagDInNliEhxp4kCaIZ4Q3DdB8SPMX4W9iBpvWvarJ8VOzvFSBfTO/T
	 qJy/JA/t+LZ7+p5UtLsl+z0K9zsba+XL38zghURMXk6SPjzQQo2MPKFLOBpcRVVjSXYse
	 L8TJj2dWQ8VizAuuMQCdP3JFfMCFLcnGj4rZkE05LnxcXpQO+ygcIIqndCjSN8X2WPWNH
	 z1OJbLApjCZqEnKhqE4YB9878xN0ZxvSbceKlRLRj3LQSA4wtqFMsBXBg2Yc5qkXfHgo6
	 fOiBOP+tRcPXb1zl/ffnShn1U//eYAQMZPSull83m8gY4NBx81f5eDJdEfreAaN91qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763654;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=OJ2eV6VAk66kHCzElt00MSvJsKjZHjBLFuTpUhtbxRw=;
	b=o77eJqtaDMivIPX6YgegEYwvkDa55tQqQts9AnBvJhYU7oLjMGDImC0tfAnF0tU/zUXG
	 6OfDjRI6npYUhTacvHKPqDl0dtN5xEVC57iFjkFlUa+XXPp0p2QNo1lq5WubMlUbAkFJ3
	 XIA8nIbxKDO/8KkOGya7w50YKVJBtx2TeaKvvImvAEYiZxx58zUYKxJkw4DVWRlJUBFW3
	 H3GD3mLM3wWwETDvsDBltYcy3qQZ9alOwZf7F9GRK13sk0aRDN1Qj7kp3Qiu5Mw3L+2o7
	 GwRkFwDm9P4O4rvPojTD/WwuU/JbfLIPZhs04dPYI4/Pm8azVpN1XaN1S7Y/vfHhsYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=iKMumZ1S;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211BC606A31A;
	Sun, 20 Dec 2026 10:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=iKMumZ1S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=OJ2eV6VAk66kHCzElt00MSvJsKjZHjBLFuTpUhtbxRw=; b=iKMumZ1SzihoDYDBV+/IyaSZFP
	ldORD1Q++jKY27g/or+H5L8/mSJMJyaDT5EmWxMy2VNVPHK++dj1lVLOfEO0fpy6i4yJr/YwWZWGj
	7+n45H4EIorYNIuw4I7EW03VdMQGzAezZDb+Wg8AsUfYj8XcN9wKAmSnVediOFn7PwA0=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfERr-006Dpt-8v; Sun, 20 Dec 2026 11:47:27 +0100
Date: Sun, 20 Dec 2026 11:47:27 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Hanyang Zhou <justiceupholdyqm@gmail.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Luke Howard <lukeh@padl.com>
Subject: Re: [PATCH net-next v3] net: dsa: mv88e6xxx: size ATU snapshot
 buffer and region by num_macs
Message-ID: <1c3a3669-e791-4ba0-a084-1a604152b183@lunn.ch>
References: <CA+TLk-4gFjSZEWAb9qhrpc9G=eio+-io-CD+PCgdzU3AHe=k3Q@mail.gmail.com>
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
In-Reply-To: <CA+TLk-4gFjSZEWAb9qhrpc9G=eio+-io-CD+PCgdzU3AHe=k3Q@mail.gmail.com>

On Sat, Dec 19, 2026 at 10:48:33PM -0600, Hanyang Zhou wrote:
> From: Luke Howard <lukeh@padl.com>
> 
> The ATU devlink region and its snapshot buffer are both sized by the
> number of forwarding databases, but the ATU can hold up to
> mv88e6xxx_num_macs() entries (which is 8192 on the 6352 series).
> 
> Fixes: bfb255428966 ("net: dsa: mv88e6xxx: Add devlink regions")
> Assisted-by: Claude:claude-opus-4-8
> Signed-off-by: Luke Howard <lukeh@padl.com>
> Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>
> ---
> v3: regenerated so the patch survives mail transport intact (the v2 copy
>     arrived with the leading space stripped from blank context lines, which
>     is why it did not apply). The base blob is still 124f986 and the change
>     is byte-identical to v2; there is no code change in this revision.
>     Added the discovery/testing information requested by the patchwork bot.

Still does not apply.

https://patchwork.kernel.org/project/netdevbpf/patch/CA+TLk-4gFjSZEWAb9qhrpc9G=eio+-io-CD+PCgdzU3AHe=k3Q@mail.gmail.com/

Please send it to yourself, and apply it using "git am", which is what
we do.

If you cannot figure out what is corrupting your emails,  maybe look at:

https://b4.docs.kernel.org/en/latest/contributor/send.html

	Andrew
