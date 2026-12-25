Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157501;
	b=m+VTt7TL4hvzXFVFo35hp5/5igR1QS/YGp6XQ9YDS7toud4yDOiZ0bYQAci5El0IUV0w
	 o7XxruxlE6G9ED42aVD01E/I3vIDlyizEKLA+/QXKyDTTIERSebyipf4O18WylhZUa/vP
	 pHE0pjY3jwDHQFiT1NU0WJiZSool2ccLQ13NaB6oi6UmftkiMp+TtsFBUgazHocG8IO9Z
	 FR55rwaX3B/KzyP5REqNhXsLA7thL3JS/PUAO9Z9RNxH2ZxjeqiTnfvYqP6fqj0JPGsoH
	 OLfGV286tSoIr31ydQ651n3YrY/DBd4Vn+Fuu88P5xt+d0hd3zs6uBGi0CCKuL43EWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157501;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uzzCpu0oy/qNlOsFpU3Rhxf/OTE/GmL/3GxdUQcR4Y4=;
	b=BPkU55A5JnsC3T2D7FotrXudl8YfzDe1Q7OqRAG79ykbbhzhGIRVUcSJFY6m4Gh/tQFV
	 vaV8WL9OSVp3TQ9GdzO3hatzqxFIVjMw9b9fuY5LI96+tuA1wnAszMp495pS5bpqGHAkC
	 iqisxT8L0FGZKwvZxWdPedZWHC0OqgEfgGYNFY8Ti8gf0130GmkrxWR8pP0o81tvTbI7/
	 vpvUn4cwhKs9WRvfEntaOPJCrGJYKsWDwgWjlDmgXBtzmezqTRq3+4NGZiW4TxFcV59JI
	 fF9KisIaC09wsWkx9b1Ezft5fTHOXDG0GkDZaNVkR/7wuJrMQ/+QVKqvhcABYeM2eXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuyFJU8E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AB4606A31A;
	Fri, 25 Dec 2026 00:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuyFJU8E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 057161F000D9;
	Fri, 25 Dec 2026 00:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157501;
	bh=uzzCpu0oy/qNlOsFpU3Rhxf/OTE/GmL/3GxdUQcR4Y4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NuyFJU8Eex8R6epucpILVyW5i8D2PpomInw3J+8GHWrsKU+NTXCcx7Lgo3Sqipu/6
	 DAwPyEuwahGDLp1ZEkvP2tvXKqTlK9f25EfrNKPiPoC1Z59QymnSi8qZJJgOusXFco
	 QfXl7GCJtdJmypKV/YbvXhVXv39aYru4Z7/GvU+pis0pUaI46KfJh+2uYoSdjvBxfo
	 qOKHHaDlP7YijG6MyJdIfCB3Gg8LUbo8ImyHl2hKsR4nuxqQazIJuj8a2TxUx+uY0S
	 6gCgnSxnVuEevx0duu18S98H1FR+cv2UTdvaD0SbgYAThJxjaReCnCacGHTXrE84H8
	 mV08Ev7KnX5+g==
Date: Thu, 24 Dec 2026 16:11:39 -0800
From: Wei Liu <wei.liu@kernel.org>
To: chunjie.zhu@citrix.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	xen-devel@lists.xenproject.org, jgross@suse.com, jbeulich@aol.com,
	sstabellini@kernel.org, wei.liu@kernel.org, paul@xen.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] MAINTAINERS: xen-netback: update maintainers
Message-ID: <20261225001139.GB3036933@liuwe-devbox-debian-v2.local>
References: <20261224072918.146125-1-chunjie.zhu@citrix.com>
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
In-Reply-To: <20261224072918.146125-1-chunjie.zhu@citrix.com>

On Thu, Dec 24, 2026 at 03:29:18PM +0800, chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> Wei Liu and Paul Durrant are listed as maintainers of the Xen network
> backend driver, but neither of them is active on it any more:
> 
> - Wei Liu confirmed by private email that he no longer works on
>   xen-netback and agreed to be removed.
> 
> - Paul Durrant stated in his QEMU MAINTAINERS patch that he is no
>   longer actively involved in the Xen Project:
>   https://patchew.org/QEMU/20260224112215.83355-1-paul@xen.org/
> 
> Remove both from the XEN NETWORK BACKEND DRIVER entry and add them to
> CREDITS for their work on the driver.
> 
> Thank you both for maintaining xen-netback for so many years.
> 
> Juergen Gross, who has reviewed and fixed xen-netback patches for a
> long time, agreed to take over as maintainer. Add myself as reviewer.
> 
> Link: https://lore.kernel.org/qemu-devel/20260224112215.83355-1-paul@xen.org/
> Link: https://lore.kernel.org/xen-devel/73655b31-46ef-4492-aad0-11302e3c30d8@suse.com/
> Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>

Acked-by: Wei Liu <wei.liu@kernel.org>
