Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049738;
	b=AwdbZrSlIwgtW6DJ/fjDzBGtINFvj3WArQjL6raVGRUqX4u7bF2/sji9kInSpddDwMdJ
	 pFtNciO0LeI5aVgf7TbYnOfAiiFFV/hB77RnMeHK4rIh8PdzX9SIY2xoYyo3VtGodlB+F
	 1LedlElPOZ6Y8e82IxTLs75bh/0hOX2gwHtLz4ae3+vj6TNtn1sS/41s7a+4lrQCYCkxr
	 FRmTbphe+lwBbBRseKtClK3CT+x1eAxBHWdSshvmI06BVBuMekXdH4ssfaojJfyo9GX7y
	 IKFR0jXTJlA8qsvcxAx2e2Umfb+DAZa7y80BOXtnRMZlV71ZTOtGVAI3p6ajcgQt2Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=sM9uwE1EY5xsC6+GzgDv0VLEyjY1QzeLhojVMKZYwpc=;
	b=u9ddOrYzdFD8ETn0KzwfMKTQGxIg8fGHHqvEFptniL96dTTfwc2SXjZmjx9bcjqquBVv
	 kNY9/yfIWGA9DiKgOrTUROdc6Ov2OErz/mS1Pq/zvK2tpTMevIJS2yCXdqBUwq0DXCmP/
	 1mJ6xxdKeekliLoMJKJXMOUOWx7F+uX5lue6mJKBSTslav+wWhSL5+/NYiAPF8o5cSa2X
	 KbovuhZyI0ilk2K20Ut4krxJj+dFkM38Ld1qVmNkmzs+WBqtNotoRIYhaqsrbBtRv87Jo
	 WtotUxh6elA3MdRpAkpbthzxWYTeh9YQ7vsiAnRDGgq8Ixj6e4ThgJDmh4IxkRme6fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="K/dESkz8";
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F97606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F97606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K/dESkz8
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so216982085a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796049737; x=1796654537; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sM9uwE1EY5xsC6+GzgDv0VLEyjY1QzeLhojVMKZYwpc=;
        b=K/dESkz8m/4rUysFKeVY6Moohh1JKdkdKVAcwgUBnqUi5zvPwdKLHgGB+5OeoKQCA/
         bzJqLqEtdITEkPF9dVPd+BOTmx178Pq1Y6zFKgu00ycj7exjUcmqqR717x/FFMf/m9Cy
         q8R+oYRh/tpqSQOFHtb9n6fN2pCcNVAO63YynLOuFm3MX6fbzXb5OfyewnTF07MUwLXK
         kTZslWh7KkqNaJw1Y4GLj+/YrzH+8roTlI9or6O2oHZ6Z7LxfA+IhzcsQz3RuhqGCNAS
         9WlkL8FXUy2OxXe3YRKtzV6fDuo8+afzQ1NFxzpgZVx9SnYZ5ZxkcE9BifVdYwBXqf1E
         CCNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049737; x=1796654537;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sM9uwE1EY5xsC6+GzgDv0VLEyjY1QzeLhojVMKZYwpc=;
        b=DP/Ls6c0OV0F3ucEIg+0Wv7vHVITwr2MaTEscFvqs1AxSqGyhuZNE9y4cS4o+Qwcvd
         HgZZTHWLjWt9wPqgzgHD6Sh+VbQivD2khCaoQFC/YN3ZRdo8kWq4ayaJQsjDw5wZGQGa
         kRJIPLJG1MmzyFFYvjOMBwYUZKbw/Xd/vDM9RTFm04CzBfnD1rhAvOFME6gnx+xmBg+D
         sWIFHv9PyVVDVB/S/5fJw+lBRSwI4OL1EJiK9M4TwmwZh1v3Z62pDLetHF4FShRKX7hS
         NbGyO+ChxtejhYNutzWOF2m6P4B/8IEPeNjNyGfITeblWX/FO/Jd2ynZjkpOi+LZIq8e
         n0dw==
X-Forwarded-Encrypted: i=1; AL+hErGHGdBZK+7vl16Nr0xPgo+JMQkmHuQch1HnGfjjnwv+4y3eoMp0LPPN/j3aNySwI/n4ON9m9KR+GjrM/n0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OwvJ/2HB9Gij4jprGTBbqQG72qSXbADhVIKL4I9AibeXHVPn/
	GnzNaAV7DWKJrXN3tyfvYUzgLbQWw7PSzvll6+KR0tqmd0Bkzb6ytT0r0R8LYxHaAZyg843pFql
	6motY/UXMpQ==
X-Received: from qkcbk10-n1.prod.google.com ([2002:a05:620a:72ca:10b0:945:fedd:e5df])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4443:b0:949:7c8c:54c7
 with SMTP id af79cd13be357-949bab7e84dmr6299979085a.72.1796049735977; Mon, 30
 Nov 2026 06:42:15 -0800 (PST)
Date: Mon, 30 Nov 2026 09:42:15 -0500
In-Reply-To: <20261126-skb_refcount_overflow-v2-0-a6f600a5634a@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126-skb_refcount_overflow-v2-0-a6f600a5634a@kernel.org>
Message-ID: <willemb.135c84bda1f65@google.com>
Subject: Re: [PATCH net v2 0/4] net: skbuff: limit pagecache folio refcount
From: willemb@google.com
To: "David Hildenbrand (Arm)" <david@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Stanislav Fomichev <sdf.kernel@gmail.com>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Song Liu <songliubraving@fb.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Pedro Falcato <pfalcato@suse.de>, Chuck Lever <cel@kernel.org>, 
	Jeff Layton <jlayton@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

David Hildenbrand (Arm) wrote:
> Hi,

> This is v2 of the remaining folio refcount overflow fixes that should go
> through the net tree, ideally soon. They address the known cases where
> networking can still overflow the folio refcount by taking unbounded
> references.

> The series is based on Linus' tree, which includes the MM prerequisite
> c6c9a4c1c9a16 ("mm: limit pagecache folio refcount when splicing into
> pipes") that adds the refcount limit checks to try_get_page().

> More details in [1], but in essence:

> There are ways to overflow the folio refcount and cause trouble either
> by letting it go negative or letting it go all the way back to 0.

> This is particularly easy with large pagecache folios, where page table
> mappings can "easily" create many references. The MM changes limit
> references from page tables, GUP and pipes, and leave some headroom for
> races, other bounded refcount users etc.

> However, skbs can easily multiply folio references, so any such skb path
> that can take unbounded folio references must also obey the new limits: we
> must use try_get_page() to obtain an additional folio reference and handle
> failures accordingly.

> Patch #1 introduces skb_frag_try_ref() and skb_frags_try_ref() and uses
> them when copying skb frag references. Patch #2 covers rearranging
> frags. Patches #3 and #4 cover splicing pages into skbs and splicing data
> from sockets into pipes.

> We use existing failure paths where possible. Socket splicing returns
> the bytes already spliced, or -EFAULT if no data could be spliced because
> try_get_page() failed.

> Net paths that take folio references that I don't touch because the
> references are either bounded or the paths are not relevant in practice:

>   - skb_split(): each reference needs a new socket-charged skb.
>   - IP-TFS reassembly: each reference needs a new inner skb.
>   - io_uring zerocopy send: each piece is charged >= 4 KiB of TCP memory.
>   - kTLS software splicing: only transfers references from the pipe.
>   - kTLS device offload: pushing the record fails in skb_append_pagefrags()
>     (patch #3), so a socket can exceed the limit by about one record.
>   - AF_XDP zerocopy TX, nfsd splice reads, sockmap / sk_msg, espintcp:
>     bounded, or require privileges / special setups.
>   - Other driver-specific paths: not looked into for now, as I can neither
>     test them nor see if they actually trigger unbounded references.
>   - page_pool and net_iov frags: not pagecache pages.

> The original refcount overflow problem was reported by Anthropic; we
> knew that it was possible in theory, but didn't expect to have easy ways
> to trigger it. After fixing the splice issue, I used AI to identify
> other unbounded folio refcount users, and it flagged various skb-related
> paths. I made it actually reproduce unbounded references. These patches
> address the paths that were actually reproduced.

> I ran tests before and after applying the changes, using a kernel with
> reduced folio refcount limits. These tests focused on exercising the new
> error paths and checking that the refcount limits were respected.

> These tests covered AF_PACKET, nft dup, NFQUEUE, software GSO
> segmentation, TCP receive coalescing with dropped ACKs, and socket
> splicing.

> I also ran the following networking selftests successfully:

>   - net:tls
>   - net:udp_splice_checksum
>   - net:udpgso.sh
>   - net:msg_zerocopy.sh

> If there are any further tests I can run, please let me know; help with
> testing would be appreciated as well, as I only have access to limited
> hardware and have limited net experience in general.

> [1]  
> https://lore.kernel.org/linux-mm/20261112-refcount_overflow_stable-v4-0-ad3deef0bd23@kernel.org/

> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> Changes in v2:
> - "net: skbuff: limit folio refcount when copying skb frag references"
>    - Fix skb_zerocopy() kernel-doc indentation
> - "net: skbuff: limit folio refcount when splicing pages into skbs"
>    - Mention nfsd connection teardown in the description
> - "net: skbuff: limit folio refcount when splicing from sockets"
>    - Propagate the error through an "err" pointer
>    - Document the skb_splice_bits() return value
>    - Update the description accordingly
>    - Drop Pedro's Ack
> - Extend the cover letter
> - The GVE issue sashiko reported has already been fixed in commit
>    3946899dbeac ("gve: fix RX page refcount overflow from INT_MAX
>    pagecnt_bias").
> - Link to v1:  
> https://patch.msgid.link/20261118-skb_refcount_overflow-v1-0-5551b4954c3f@kernel.org

> ---
> David Hildenbrand (Arm) (4):
>        net: skbuff: limit folio refcount when copying skb frag references
>        net: skbuff: limit folio refcount when rearranging skb frags
>        net: skbuff: limit folio refcount when splicing pages into skbs
>        net: skbuff: limit folio refcount when splicing from sockets

>   include/linux/skbuff_ref.h |  53 ++++++++++++++++++++
>   net/core/skbuff.c          | 117  
> +++++++++++++++++++++++++++++----------------
>   net/ipv4/tcp_output.c      |   8 ++--
>   3 files changed, 134 insertions(+), 44 deletions(-)
> ---
> base-commit: 63fdb511c27afcebce797e3db580b3534ddfa639
> change-id: 20261117-skb_refcount_overflow-75a0034e469e

> Best regards,
> --
> David Hildenbrand (Arm) <david@kernel.org>

For the series:

Reviewed-by: Willem de Bruijn <willemb@google.com>

Thanks, David. Btw, definitely no expectation that all sashiko low
severity comments get a response, let alone are addressed.

The series has a merge conflict. Just figuring out how to best
handle that, but an LGTM in the meantime.
