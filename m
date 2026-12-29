Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566733;
	b=zVHnwp/G3G/qi7+VykVluTuNi9OwkPsUxlBdjstiYv+87RdwpGQHAVqRMyo0niTWguJB
	 MsgHR/n+zpnZwJN5EP2yfHvUKcOxyE5cgUKjfODBronAC9Xxn1zu18bznFvywD4yYwzIa
	 ZUEuS6AxpgC3eRWTk1RKhAac5WZZ3YX2d3zeSJhWbWFSL+NXFOVxOq71soW57a4UsCuR+
	 2cJZqONfdcA9BWV5z8ZzedTvzOkXq/W8LK2+ZkS602HibIxoexkqsN3JtURD4VAP1Bv9W
	 pO4E1K3ZC0NJnv6FfNkFoTGwyR7lsReIYqASexDfw/k3s+jG2LJzac0IlPIrbl4zO+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566733;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=67MI4Da0u7Nx57KNewzqzRe/NqaJ6gTTTeYL8hIUCzI=;
	b=VDGxDQZp8grh1QvelRe5L+X7GcrBzZZ+6nUmqUV1B/MZo9XU1ZnwoOO2yT+x/vjL8wXt
	 CuENp1nogIroPsMAbN7Uivi6ICOmhIJX2DS8fVFhnIcaCCVqgE3ZFQqQw9+VxguvnZTlJ
	 G4d7A6rTtlnBgVgoV9YL4y0JJAIRr03Lw3kDk73w6ypWtUV2F8XAGKpDFoty3Qvg6bGvk
	 MPXY7uhZfONRY+HoXdtCjES6gBl9AMYfTEErnJ9t11uTbMaP6wfg4550wlKQgRicjQ82L
	 MjxHWAbfni67nVlDn5WhiaFgTMkaCRbc/CwwlIaTJHjtMYLwxokF+oRiSh9Z22y8nQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=oebKkA5K;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E81606A31F;
	Tue, 29 Dec 2026 17:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=oebKkA5K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=67MI4Da0u7Nx57KNewzqzRe/NqaJ6gTTTeYL8hIUCzI=; b=oebKkA5KMJHgI7WrCLemTKDVPX
	JusPLpRqp8nBok4u4x1Vhmg0YDnU2jWUwUYJB/IDvCuPNpRfD5cIO4e6mvrIgxFpGGX+7H9iUrbsV
	hS2d/TK8ELd4LtQvdhT4UncDSAGPY2bKqx2bI63jnbzhKsyRjM/0R/u+3Ut0D1KR3mXk=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xibMg-007UX1-8y; Tue, 29 Dec 2026 18:52:02 +0100
Date: Tue, 29 Dec 2026 18:52:02 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Taiqi Ding <yinshibai114@gmail.com>
Cc: Chas Williams <3chas3@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-atm-general@lists.sourceforge.net, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+3e1326ade397154a22f2@syzkaller.appspotmail.com
Subject: Re: [PATCH net] atm: copy device type name in __alloc_atm_dev()
Message-ID: <79124a08-a94e-4c23-9b0d-ee88b9b867c3@lunn.ch>
References: <179836415049.27068.6011191152364476713@gmail.com>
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
In-Reply-To: <179836415049.27068.6011191152364476713@gmail.com>

On Sun, Dec 27, 2026 at 05:35:50PM +0800, Taiqi Ding wrote:
> __alloc_atm_dev() stores the caller-provided type pointer directly into
> dev->type without copying it. However, usbatm_atm_init() passes
> instance->driver_name, which is embedded inside the heap-allocated
> struct usbatm_data.

What is the life time of driver->driver_name?

     Andrew
