Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797677884;
	b=A3IgkmReutb/IRn1MXIf+G3j5fp+vI3qoT9HwAkhkpfCPE/7fDX1QMTGRhQUabiinOW4
	 V++AZKI9XdajqOm839/CU6wIWYrptNAklc1Jsnehs58oEnu08UbpD+7nkZT4HpPQklb//
	 A7QEnTDokv/t9cYmWS/NfSffOo6B3ucjVLxkrH5CxtsbZK/u7KEtMKaOGKxDR80i+Y9BO
	 NSf/uv1vw7cTu/+MrfNF+JRVJ2tcZxOyFDkSV3+NXqiIqbnAtiTOcqI6FwQ1ePR4SYRQs
	 YyLt7Utcdj77zffIPUEXxW4ceKnt+rdCawhw2BwtQkSBFCQqh5o2OXSWEnourpv13vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677884;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=JLSMi2aGOiamlopAfMOim/GuaCJU+LfwgkVh3DF1IQY=;
	b=krp3ff21LoB0WWyTUBxV7JAJ+7umJU8uYfaSjhTj8QJJCEEntJ+mWsWmonkO/HIbt/5S
	 FgY5rSIu/Wk4KPP1/OiXrFccsbHnsobeQAqjln7jYaXmUlrrLS6tkzYNpr6UuIVoiBTjB
	 i6+NugpdKgw6UidQ56rN50IV9apke/WAo+n1FXvFFZhbwih5pyV5ZZDM5pNcLuPxLN6jN
	 B9oPnEEU/VeursWAR9cbWbkNsql7XDIpoSQBZDM/Pdif4HRCCO81XEfnjifkEpgt59oV5
	 kVbI7DggIsNnbeJEXVPITxZsZ525xRW9yHR11Ia2kwZJGqzesyK3D+yzfffHx3sKxVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=B4uuUQ3m;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F247F606A32F;
	Sat, 19 Dec 2026 10:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F247F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=B4uuUQ3m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=JLSMi2aGOiamlopAfMOim/GuaCJU+LfwgkVh3DF1IQY=; b=B4uuUQ3moq38ONrzcOyU5gLJqI
	v0Wp0TPJ/sgTB9SzPs3sEB0Pw3+d8CPFS9o8TxqJXw4CNOkZ9MrymY6/Iy7xEaHfAFna+iEZA6oQa
	h7PnTQ3MKO/b8GVgM2jjUa7oeDNvlc2VLzFNwfINnQVMbNaD4q6k2oAYjfpCeLzKTE1U=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xes8H-0063u7-Ny; Sat, 19 Dec 2026 11:57:45 +0100
Date: Sat, 19 Dec 2026 11:57:45 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "William A. Kennington III" <william@wkennington.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 10/13] net: ftgmac100: Fix rtnl_lock deadlock and
 serialize reset paths
Message-ID: <f9ddc8c7-5c8f-48b0-9575-4c72a0638a7a@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com>
 <20261218085656.3904602-11-william@wkennington.com>
 <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
 <20261219070142.2228413-1-william@wkennington.com>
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
In-Reply-To: <20261219070142.2228413-1-william@wkennington.com>

On Sat, Dec 19, 2026 at 07:01:42AM +0000, William A. Kennington III wrote:
> On Fri, Dec 18, 2026 at 02:00:59PM +0100, Andrew Lunn wrote:
> > I don't know this driver too well.
> >
> > Why are we in this mess in the first place? Is the driver structured
> > wrongly? Rather than adding more locks, would it be better to fix the
> > structure of the driver?
> 
> Yeah... this definitely is a mess and adding more locks is not helping.
> Let me do a bigger fixup of this and send it in v2.

We are about to enter the merge window. Maybe split off the patches
which are not controversial, and submit them for merging. A big
rewrite as you suggest is net-next material, so will need to wait for
the next cycle.

    Andrew
