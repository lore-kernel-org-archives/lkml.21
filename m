Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098202;
	b=D3R/x6sXSRAovmDLQuRjcApgZYgiz6p1gBQk0f7Y2n4Y+NSYrZAg4LZWPmh6aPc6NKJE
	 owUj86fALU9fOncKS+JQtPYWQeaHyDjfrDLLb+W9Ufv00CkhiTN+2mRYZtlwTKBH8AYOh
	 +VN5/kZ2T9eEPDTpZh385G2jV6yDhcl8T/KkJd0hHr5EHq4woQkRctM+16+/17RiGr3oJ
	 Y/Q8MUxf2f+aFHslckybqJLU9+qc3dokKX9emMD6wBJQQrWyQT5o859MdxowxmlZk7Tgp
	 FJlp40gTSk7Feq5vIrS6Fm3gjF1hp2TfW/HHijNM+t1wdrq23cF+mvyV49cgI8kiIeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098202;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ucjkB59fDnecqo8LBaTj59mkInEV7mqHNRkJo1bD/kY=;
	b=vhwJjfoCxcO0klX+edgXL2+NVL3nw3FGhewGhi9ozz3oPSWPZbQbeIAmxmCqI2wGZUuk
	 3kpFKBbnSIsQSWN3rNONgCir6GfGW3SfdLGqtVI6VE3xnJn/gDcb6Qfg0cgVDjxWFTfU3
	 rO6cM4IOS7xmZHYlePAY35/TrddBFT5mWxvlyrzNhfs9HborytoOhVQtYplIDkx545eAS
	 Gw8yLg3xWM2NktfKjhOskOFwpgsuQQZl6bva8ACJQdp29HJOwgq9w0Qxl/6H/FIlrOi3B
	 yip7QmL7/ZGCxxNxvjqwndR9HCF/ksS/c6aBp/rDKYy2XdA3+D1y7sg5ybcIFqyiULg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNVirJag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D20606A31A;
	Sat, 12 Dec 2026 17:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNVirJag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 357F51F00936;
	Sat, 12 Dec 2026 17:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797098202;
	bh=ucjkB59fDnecqo8LBaTj59mkInEV7mqHNRkJo1bD/kY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HNVirJag3BsvIaJW++f1SDpUGNgI2cG4Zi8LkYaZZGYsc4fUtZzyk/qfGeLI3IJJT
	 vehwhDhvsLUOKQ0fFy2YQlO8HAhJNYNWTr2s4GXtn296EOGCcuhTS20kxcvOBgwDaw
	 txUf6HByuqH5c8sIZfBzyFm3xgaxOHrsZM7mG82LVpR0MTnmHf7XEaXm572b9bCh/u
	 lHmYXlAGD0bLrI1g6Asau6MrerVj+8qH5a8GKLsNPwOq3eEPqH5aaBdkb0Jw1Ul+Wq
	 tC3iqW8GlmoU0Nmm440mfQm4fjpfalFBpCcNOgg4bpMIG5ui/72/D/b4KKVqsNkH0a
	 ekOh+pfFgwiLw==
Message-ID: <96ae628c-b418-491e-889b-823df441445f@kernel.org>
Date: Sat, 12 Dec 2026 18:56:33 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] tcp: fall back to a copy at the folio refcount limit
To: Chris Mason <mason@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Neal Cardwell <ncardwell@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, netdev@vger.kernel.org
Cc: Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>,
 Pedro Falcato <pfalcato@suse.de>, Christoph Hellwig <hch@lst.de>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261211172730.32051-1-mason@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261211172730.32051-1-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 18:42, Chris Mason wrote:
> nvme-tcp corrupts data on disk when writing a page that has reached the
> folio refcount limit.
> 
> TCP can't take a reference on such a page, so sendmsg(MSG_SPLICE_PAGES)
> fails with -EFAULT, even though a copy would work. nvme-tcp then gives
> up in the middle of a PDU, and the target takes the next PDUs for the
> rest of the data. Other senders, such as iscsi_tcp and libceph, drop the
> connection.
> 
> skb_splice_from_iter() has no socket to allocate from or wait on, so the
> fix used here is to switch to TCP's existing copy path. Zerocopy TLS
> offload still gets the error, which it needs to limit its own page
> references.
> 
> nvme-tcp mishandles other send errors the same way, and that needs a
> separate fix.
> 
> Found by LLM code inspection, and confirmed with LLM generated
> reproducers on an unmodified kernel. Fixed by LLM, and tested with
> the reproducers and existing kernel selftests.
> 
> Fixes: 7cdb6670b716 ("net: skbuff: limit folio refcount when splicing pages into skbs")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> David Hildenbrand wanted to fail here instead of copying [1], but that was
> before nvme-tcp came up.  

Ack.

I posted fixes for nvme-tcp, and Christoph would
> rather have this part in the networking core [2].
> 
> UDP, KCM and AF_UNIX still fail at the limit.  Their callers only report
> the error, lose a datagram or stop using the socket, so I left them out
> of this fix.  skb_segment() can also still fail on pages that were
> already spliced.

Soon this "failing the limit" is hopefully theoretical again :)

-- 
Cheers,

David
