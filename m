Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499804;
	b=FqDdR5QfZMJQw9d+ADqhf305p5YnBNPiNLcBcrYQoxCJpFYeL8Croq1SHprmg4mASshz
	 t8dZM/lFvKmQmFPSqi9iO8BqEDowGMyE5pmdDu7b5NgGIRIpVNV3xPv7VRGlm+JQBaiTe
	 IE6LXvWv9TlzgVKwAqHc37NNCcp96aMKWUl8Cm7Frqt4KcJCYwvh7qwzcCC7AofXoELUA
	 jkSHxxoJZZlqFQy/n0UNbpXjgeeGZpaHFqEsC4Pibemd2L8BKdzz9nMs38sh3Nc9i2GK1
	 Zj6hoM2g6hP2jcwlchKBylHfE+5QX14Rw5zFYdwEq9LGee93ZcQewsiivjaNxIucYlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499804;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xqbT81ze5sOQk8NURKONrZWN0gH5hnFnRc+Pnz6/5To=;
	b=ttKnymZ9CDiD6CauTNPV51hC1wwt1ReBDbJ5MtgFA7DvOJqWtFfbotSKV3aKUoOJkuuU
	 ZPn2onW0s5x4pfU6Y8NL/snvDKABMAPLW3857R77+DOPSkBUQyYgPS9PgYYXksFGh5C02
	 1gSgaMi2uD66NGxK5F6AT4FGfbT8vax2wGzp4xeupL3KXcz4SonkPS9mBsw+MQzV5ShkU
	 IB+AFKKPl0U3WSousTmFHLurXUhb5CevAg+zSIbmfpLIP0xNBAZY++gGq9iOlkYiDiVoR
	 z0bn9EqHX2WoAlEGjQ7vefNKlBOMbBNB98mwdZ3DJ5mcUEX6bAs3uzW8UeKp/BhZo9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xk4D2tLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC508606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xk4D2tLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C13C01F000DA;
	Mon, 28 Dec 2026 23:16:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499804;
	bh=xqbT81ze5sOQk8NURKONrZWN0gH5hnFnRc+Pnz6/5To=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xk4D2tLrFjMFsWxcVT7tSW5crNIU2+LqE3Si6SFy1bwwymbSfFq8SJKCevM0CT30C
	 Qobj+D2gX1jkzTVAozKlzaANSldS22VaFvHZEOnbXCK3P5Yyc617mqQmcJPQcHWCfh
	 8dRRCbaxDosyYbNr/AkdiNQSHPjFrfibNFQcuxdNLDpmQpS/oJoya1nC/Q5oetSznQ
	 hptJ+/sGxKDGkJ1l79GscH95UZPc4PXA9RN69F9qoN6JXowC9TbAL6LT+4CRl2Mk70
	 K/ZSesRXwGPKnGACdBAz7l7HJ5MNU2eKa5Jt6MW3rP9Jz87oqDv50iPoHQlMvl+qxg
	 nbzAbmPplV5KQ==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 0E5E3198003A;
	Mon, 28 Dec 2026 18:16:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 28 Dec 2026 18:16:42 -0500
X-ME-Sender: <xms:2O0ya_mxaUuxJqJoEsF8L7LD3c-Lvu_YpdJwyMbbGbVTEtExuzolyw>
    <xme:2O0ya_P8UlJGOnYaJFaHIEiKv31-T_Qrid95bwJCdbFqQJU3Lx3BpyZ6u0PfaL_y1
    CQQq7839YeoPKu5diPNQFWjMt7cbIik3uTk9sXOpCoeCgcUf0CNhug>
X-ME-Received: <xmr:2O0ya6GWV8mMPMXq3RlWvW61NDMkSPmiG7CW_DatQT3ZWsdqYdqu47cH1Q>
X-ME-Proxy-Cause: dmFkZTGxNQdyCkEJQM/EFYyFZTwPVt6EJE67drwqIKStue9DexxqRZ/pIk1e8pAYMpmg4f
    nyquYXai8+E2PB4gDdOn33yLAUInN8FK7l1qOwkdOKfkbem0gjgRbTp6kWSsG140UPHz9I
    2xCijpFUpoOg5YE+3rwNAHBd1fAqf2hl7JUhKxJuvA+xTrpzGaAmkl6Y1fVmGliDNEAB5m
    8vvSZU4pA0/QS7Zualo2vlZgANnlAqM7W5KuyS+8+NP/PVWRT3LLNto9l+tqBm0ClYpAiH
    KPvE/T1hr1UXa3eNcg1u7G7/uLCWvFHWmIhNZ2exUwcHw5vP3+AYQO90IxmjEWIW0+gQAs
    TEj4lR9m5eXIWpVdeaFKZb63++RbWxwWdiaC4lPeUUyDc6e3OHHBfiMi3DNNk0pSmupPJP
    D8Pz7qVKkO/i9004PaqXzM782Rj+lC1qY0Cc+Bbb5+VnYgxKtDgCX8SAF2m0joirrXNORU
    IP174GJrutcWyulCh0N0VkHsMhAxnkgfpgykkXHHi81SWzFENFUpN3yKAkNmzKYcRrWTEb
    jmjKngPzXsGsICfgyZv2j83c6YV6sYmxVt2d9F0HZM7s7ZWyA8hsFx8bEOvvGlY/QGE1LE
    UwvB6JoeAt5Cx++1i0Noaru8+NpJTuRWOAbASu8YLWWgSjhut3/zkM+l82iw
X-ME-Proxy: <xmx:2O0ya1vdQG0THZei-EK-vT5xSK60YHg6ncPu4RzZK2mSKj3kO7OU6Q>
    <xmx:2O0ya6ShKHIC94McKWGkfFVY_Ra8j46_fV9jsfhpkV9YwE5Fg5ZJdg>
    <xmx:2O0ya_NOHXM7MxwynfSRXEh44nV7qYpMpsReZz4N0aKVCeTM1nAmQA>
    <xmx:2O0ya470l26Uw6wfgArUWCXlc4Qz1d6t3Bo2tQxsl5zUYBKkEUsu6g>
    <xmx:2O0ya6Un_WY6Bs_6G2NrKk47WxsdCGlMv_S2WSzeGR7di4iKzwYGFKyS>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 18:16:40 -0500 (EST)
Date: Mon, 28 Dec 2026 15:16:39 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Jiaming Zhang <r772577952@gmail.com>
Cc: David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm: annotate data race on compound_info in folio_flags
 helpers
Message-ID: <azLtoUDlhRWUNc5V@shutemov.name>
References: <20261227101045.1829312-1-r772577952@gmail.com>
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
In-Reply-To: <20261227101045.1829312-1-r772577952@gmail.com>

On Sun, Dec 27, 2026 at 06:10:45PM +0800, Jiaming Zhang wrote:
> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
> index 0da1f1ec2e23..5a3e2bf256f2 100644
> --- a/include/linux/page-flags.h
> +++ b/include/linux/page-flags.h
> @@ -342,7 +342,11 @@ static const unsigned long *const_folio_flags(const struct folio *folio,
>  {
>  	const struct page *page = &folio->page;
>  
> -	VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);
> +	/*
> +	 * compound_info shares storage with folio->lru.next, which LRU paths
> +	 * update concurrently. Bit 0 stays clear for all non-tail pages.
> +	 */
> +	VM_BUG_ON_PGFLAGS(data_race(page->compound_info) & 1, page);
>  	VM_BUG_ON_PGFLAGS(n > 0 && !test_bit(PG_head, &page->flags.f), page);
>  	return &page[n].flags.f;
>  }

Wouldn't READ_ONCE() be a better fit? That's what the other lockless
readers of compound_info use.

Actually, I think we can go back to PageTail() here. It was open-coded in
4de22b2a6a74 because of page_is_fake_head(), which is gone since
32c440d67e6c ("mm: drop fake head checks"). PageTail() is now just
READ_ONCE(page->compound_info) & 1.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
