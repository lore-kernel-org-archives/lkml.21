Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122792;
	b=SDZqrXWQ7U4yy71y2fOGQ1OfOI5nWU+eupKXsWpOheTEgwRT/rmIkqh5VGOysXT/k9YG
	 0/jUdpLDiki1l21asl+85ZHvFFi1docv3WZy3jXP94VV51m3eTbSIYc/wn86F4AtFD7lA
	 kLOYw9AuFJa1FG7kXreHIvjIFpvv5rkGxhSzlNUd3X7ejaUEcFPspkS0j8JDcQAWj7nRx
	 flgU8f4O8M9ZvyPpIUSrSSqEXWuG5q9024xNp4D/Y3mSleV4gAkQVDMiQJoQ81NbWZ7vc
	 FrnSxhvABMCX4Yk09o45gYCvX3seEioN9GLrZUGMSuzEmIaeRDiwXGq1jAFzvBV2iUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122792;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2dL2DjvfymO74JX6TvST7jQ/bDxa0gQLANoxGm1kDKU=;
	b=Sm81/CbAcyRqk8N2Vv8HMKy0DyRa4rC5I4hF1wDHuLlNFhgEz0erltHIMt8CziiEVUW5
	 7qeDOojFnrAvptZTBkprKgpYVgG/oa1nx2ilAu0/Dn/GcnSW7CZe6ApbRSJjXmVXfaekp
	 fgGrb00/pceWilFpnBnUA4WMnJbZfYitdM5PTEOT9igZ3QGMMf0DQtpfs1HFTaP+Fl7X3
	 Rdyg6YwBzRlpOZS5TsdRfyhKCRa90Q46/mRSeVoQyNcsNKXEewnrBgQPa5SKQs1JvbWB8
	 5xKjODdJfA7RRzglfSC5t0CdG3pJWSBI4JyZREALd9JD4hQK0qKFYE0JHezZLUIFHuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNqAshv1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F88D606A31A;
	Tue,  1 Dec 2026 10:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNqAshv1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BC351F00893;
	Tue,  1 Dec 2026 10:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122791;
	bh=2dL2DjvfymO74JX6TvST7jQ/bDxa0gQLANoxGm1kDKU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nNqAshv1Lq1NUlwFmEHVwAeikPpThS1TnaHbi2LaP3wIdjmLoGyDOuZo7XtOIQTto
	 FXAWPNcjk4uAHAsNGBEUlUR52suzp/04yVn0wpZ8IoN5XnK9kjOmL5sRgEbOXxFPvo
	 I6pBf8Apjq5a6M1voi5uBGnbpDcNJvN0ZpzXoF7+K0rrq4nQ3rpxSLL28CEaUTthJ+
	 0IfizVCNP5omrxruGCZ+X74YYvWv/d8sxKcE/CfDTkxJaAcNY1WxalZf3h+78RPl1i
	 KsYkLll7zhPs6OSt4W7Keza/gK+EQayr/erTUeOBVyL3QeDNVhhDboSnSMma4TAilZ
	 IeSTmFtfODorw==
Date: Tue, 1 Dec 2026 10:59:46 +0000
From: Simon Horman <horms@kernel.org>
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>, David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	open list <linux-kernel@vger.kernel.org>,
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: Re: [PATCH net v4 02/10] net: au1000: clear all-multicast mode when
 restoring hash filtering
Message-ID: <20261201105946.GP804035@horms.kernel.org>
References: <20261121004809.1690280-1-f.fainelli@gmail.com>
 <20261121004809.1690280-3-f.fainelli@gmail.com>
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
In-Reply-To: <20261121004809.1690280-3-f.fainelli@gmail.com>

On Fri, Nov 20, 2026 at 04:48:01PM -0800, Florian Fainelli wrote:
> MAC_PASS_ALL_MULTI remains set after IFF_ALLMULTI is cleared or the
> multicast list shrinks below the filter limit. Clear it when programming
> the selective multicast hash so unwanted multicast traffic is filtered
> again.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>

Reviewed-by: Simon Horman <horms@kernel.org>

