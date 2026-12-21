Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850151;
	b=ZQNfj9LvcT3RMgyoJOxwUwaqyK4bfKeFfS5G0n1302Ct7AsF9YhmE0TEubGsF3QyN8ST
	 BXGUsSMf+LsIO13B4utiGxpZ2TXQkZ8lisM3yzTDQd39Q6qO2RIIB9NHKc5aB8fwysvpm
	 BuFQTwV+7W8G41jU+HT1ct54Iq31F4XOqVK21x4pcfqTPRRCmtP8AFstqKJOn3I4fheJj
	 Gu8JWVopPYynxy9kWe2RAFSnv+QfszNvBOedddVIk9UvEGtTRAng4w5ELM5hcBrj2vc1h
	 /QClbQ6KbtmvA8Y2Ny6mRj6WDVK8DCJad7D8dWNbKeWe9IxpKXqMRmaE1vzgQvPcigw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850151;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=taaax4TvrnkU+8on39LyUt30nojaIBFaZlvqES1Z0hY=;
	b=LqsKEmdzibwhC3lGostP7vKn2F296mx/eNiOp6vsWxn73z3ljnCesMdlcqc5/SgWkIWJ
	 nutnMkCiF9vKCQVxwXSJHYQerdtwjZynwcJr/MZoL/9Up8tOhlZMflScYJqAK/ZEvh3MP
	 t28lkwq+EVgCOJpI+kyCOmFS9kwrn5GmAe7lhvFAc5tB09JMVuSAoPTk5ni+LPKPJXPgj
	 BoU/PFixRYRFffN439aXtpPaHhWwb7wx8Q0x9nQHGrbbJu9piXiqpt+3cgEbRENvL7cZf
	 lPQMg7UPyWwbQ4AyGNtkGX5D3qEq259sRo1s+TCSij2zKZIa76RplHnlnQwYhHy61OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=53dcg6eC;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E171B606A31A;
	Mon, 21 Dec 2026 10:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E171B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=53dcg6eC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=taaax4TvrnkU+8on39LyUt30nojaIBFaZlvqES1Z0hY=; t=1797850150; x=1799059750; 
	b=53dcg6eC7lT3OY2poY6MHpzm0KjnsHRsioJdqvpsY4Sp/wKkKefBCYpI3v2ahj+gsffYbHF0oPi
	QDiZSZXw0tHlnN1oGbMliQMukaqtrOerFVx2doilIXpwA6fQTsTSpgZk1/P1x5sFAdUfK2J3tS3Ni
	xiazLUu8Bo68JORnGNmHOUReKXQy5TCu69EsF7CGq0OFyqnxf0r/pDqrGwhohqoO7rjY3fwcR8ShS
	1XgpCwzTWj3789WQd8pFCG1DvmsKo7JqYMcvy6xTmCT9E9zy1XzWpGxTBm65JaJLh5elsNt37Knbq
	utvDyxykGZ52K3nv39w1dY1P0n09Oyj0onEA==;
Date: Mon, 21 Dec 2026 11:48:58 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Bitterblue Smith <rtl8821cerfe2@gmail.com>, Jes Sorensen
 <Jes.Sorensen@gmail.com>, "linux-wireless@vger.kernel.org"
 <linux-wireless@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "hns@goldelico.com" <hns@goldelico.com>
Subject: Re: [PATCH RFC 0/7] wifi: rtl8xxxu: add SDIO support
Message-ID: <20261221114858.615b981b@kemnade.info>
In-Reply-To: <ce3f126c631347ac8d9e2e29c4b5fea5@realtek.com>
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
	<86fef26c-dc51-4f2a-907d-142e7a7d9754@gmail.com>
	<20261214223048.73385bef@kemnade.info>
	<8248c901-0e3e-42be-a0b1-937673f849d2@gmail.com>
	<20261215094438.5e24f6f9@kemnade.info>
	<ce3f126c631347ac8d9e2e29c4b5fea5@realtek.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 01:24:37 +0000
Ping-Ke Shih <pkshih@realtek.com> wrote:

> Andreas Kemnade <andreas@kemnade.info> wrote:
> > On Tue, 15 Dec 2026 00:43:39 +0200
> > Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
> >   
> > > On 14/12/2026 23:30, Andreas Kemnade wrote:  
> > > > On Mon, 14 Dec 2026 20:06:51 +0200
> > > > Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
> > > >  
> > > >> On 14/12/2026 18:04, Andreas Kemnade wrote:  
> > > >>> Most of the code can be reused to support SDIO cards with the same
> > > >>> chip but having s in the end to indicate SDIO instead of u for USB.
> > > >>> There are several SDIO chips which are only supported by out-of-tree
> > > >>> drivers. This driver seems to be the most promising place to add them.
> > > >>>
> > > >>> As an information source was
> > > >>> https://github.com/jwrdegoede/rtl8189ES_linux.git
> > > >>> used. Testing was done with the Kobo Clara HD. containing
> > > >>> a 8189F. In the the above-mentioned driver it is treated as equal
> > > >>> to the 8188F. Tested was association with a WPA3 accesspoint and an
> > > >>> unencrypted access point, iperf in both directions, system upgrade,
> > > >>> pings with differnt payloads.
> > > >>>
> > > >>> A RTL8188EU stick was used for regression testing, Performance
> > > >>> was comparable.
> > > >>>
> > > >>> Regarding firmware: On the Kobo Clara HD the linux-firmware file
> > > >>> rtlwifi/rtl8188fufw.bin was used. No hint about using different firmware
> > > >>> on USB vs SDIO variants was found in the above-mentioned source.
> > > >>>
> > > >>> Development process:
> > > >>> Initial implementation was done using ChatGPT under the author's
> > > >>> supervision, pointing it to the above-mentioned driver, the commits
> > > >>> reviewed, After that some manual bugfixing and rework was done. Final
> > > >>> commit messages were written without such assistance.
> > > >>>
> > > >>> This is RFC, before any further cleanup I would like to know whether I
> > > >>> am on the right track and SDIO is generally accepted in this driver.  
> > > >>
> > > >> rtw88 is a better driver and RTL8188F is pretty similar to other chips
> > > >> it already supports (RTL8703B, RTL8723B).
> > > >>  
> > > > I had my head into 8188f.c, so I am practically producing derived work
> > > > of it. rtw88 files have BSD/GPL dual licensing. Is there any policy
> > > > requiring that for new files there?  
> > >
> > > I don't remember, but all the files contributed by community members
> > > have the same dual license as the other files.
> > >  
> > The point is, BSD allows binary-only redistribution, so if I take GPL
> > code from the rtl8xxxu driver and put it under Dual BSD/GPL and then
> > someone to reuse it under BSD-only License and then only binaries get
> > redistributed.
> > So then we have the a GPL violation.
> > The only clean way out would be to have permission from all major
> > copyright holders in that rtl8xxxu driver.
> > Even the above-mentioned driver which is a deriviate of the vendor
> > driver, is GPL v2.  
> 
> I think we can mark new files to rtw88 as BSD/GPL dual license. This is
> the policy Realtek wants. 
> 
You do not address my legal concerns. 

I for myself do not object against BSD/GPL dual license. But I cannot say
so regarding the rights of others involved. In my understanding everyone
whose code ends into the final patch must agree or have compatible licenses.

In this case it might be just code from Realtek involved, so it might be
a simple issue. 

Regards,
Andreas
