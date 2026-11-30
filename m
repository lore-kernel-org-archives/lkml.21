Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052051;
	b=ecV5CyKJgy1Y/CTTkuf38V0JFUfUyvFFKk/VBExzvMZbPJMAS59UoNDJKCMVRCMWtJkM
	 KY7iqFZQr/qGYmxXgeSJyf+xdNPhSbKOUO+Mnm9SiQT+a4TLMA5CQoY0N7+pstXjgNcJ1
	 VgWiXyLkZGAJ2wj6nCRXJbD4TKvGrvlfiwKrH+r5TrldL127X4weiTsW1QHw1M3sXxkGP
	 tfylpA3Ko0O71Rrfp8lUgnHrqDb77o+OFHALBE6Xu7WgA0RYQNi0w43lKFgMJndiCQKyT
	 yR/aJoVZ9cyrx+4D8FS0o2YzK07sU6d4jUUqW0zJhxSbqLaLvhQ9QoYdbol/N/s9JWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052051;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yB+XW1ADlAClOXfUC5laJCM8SovjYRGaLRnrJgLAsuI=;
	b=fnIg2EqlK5mU3jPIEsnLXPY7lxZNRUNjgGIsw9WEzZ62TMR+TgDDTDpgupZEM5BcmLGo
	 gq1qDAw1wCIqBbqv4fzyMFwg2wjEPz3aIV5fCFjg+5jnjPHHzMjhrtC8nOPbYJq8ZACHT
	 yRZeaH9miGC5Q0r+hMBc0VOgdkRusLjedSMw35hppwZL+Jy7w/Ewr1iYyOiJmBEjm0RnJ
	 Mf0XBVyrXMVio6w8J3B2FP0WpkBbjVeD/iPk2cZnibmjZePd0ctW1AXj1qd5dQl0K36jz
	 PAnkcvkd488tshbWpUZPrHCJVd4No+Q2GJj/jaIFz5t9GUn2I+MEBHB0ymi493opP2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyFs1FJA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C4F8B606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyFs1FJA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 33F7D1F00899;
	Mon, 30 Nov 2026 15:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052051;
	bh=yB+XW1ADlAClOXfUC5laJCM8SovjYRGaLRnrJgLAsuI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lyFs1FJALq8p4WYLbF2D7T1hsq+9L4n/2VcLFn+cXTpa+2Md5ypcn+39+r08lfRph
	 hDGHKC82A2idQ+Xz3BdEnRUbOwRQtbXTMw1A4CVFJXn/5b6FsU93INXV+R2huUjO6E
	 nE+h/k0taUP5oHKu7lwmXTtQAtuEoSTSOMRILqjxKk+eTjXGixy+/HIjzRddahN9w1
	 3YSykmYnAKD7TxEb6mXIA0Wfz62F5fnzt/FnW5n2lnfxUOKaFLZYd/9NIsoucfweL0
	 BMWyOnLpxK408FFaDW2xsH9s0QXgPdFLi50MnSs060yJThEMtTgn1oSeqZ0hrwMbw6
	 ZEG3ltTDlrRUg==
Date: Mon, 30 Nov 2026 16:20:47 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Michael Walle <mwalle@kernel.org>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Michael Walle <michael@walle.cc>, 
	Linus Walleij <linusw@kernel.org>, Khouloud Touil <ktouil@baylibre.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Paul Cercueil <paul@crapouillou.net>, 
	linux-kernel@vger.kernel.org, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v3 05/11] nvmem: reference cell entries independently of
 their provider list
Message-ID: <7e5gsznzxfxoshy3cpimcev6lbzwbz5nzinlytk263vw45dc4q@sycydknmrvq7>
References: <20261120-submit-nvmem-provider-lifetime-v1-v3-0-523610652402@gmail.com>
 <20261120-submit-nvmem-provider-lifetime-v1-v3-5-523610652402@gmail.com>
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
In-Reply-To: <20261120-submit-nvmem-provider-lifetime-v1-v3-5-523610652402@gmail.com>

On Fri, Nov 20, 2026 at 01:08:35PM -0700, James Hilliard wrote:
> Cell handles currently borrow entries from the provider list. Give each
> list entry a reference and acquire another during lookup, before releasing
> nvmem_mutex. Return that reference when the consumer releases its handle
> or handle allocation fails.
> 
> This separates cell metadata lifetime from list membership, so a cell can
> be unpublished while existing consumers retain its description.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
