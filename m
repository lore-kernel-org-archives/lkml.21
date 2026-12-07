Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649295;
	b=HU5yChJ2EWW5ZHOpTDe3Ox/DbqJ+LK9ZvSt3h2jQGEhtKc2QeLCm47nEnluhYuBaE6dl
	 tVFbtkWJZmFJ+7VJW4mfBbncJVPnCqV6txaG4xPS12QtSGdrd61Gb+fPGE1lTzOq9Zs+e
	 W6ZnZCRFKkiRgjnumsulJco0jNHkWjUYwBU9/D2NhRmIg3GNbgOATmbSwVPX1oysUqlDS
	 bHMKiaRYvzMgseY/B4WQ5Hc6gGGbqDDNSwCMtr3SZvcVRZWislUUrV7UzjaKue3rhMOVk
	 C2ojqOUigVFDeMZK0qUdgy+S3KjceIG+Rb/DcBm0tj3ZfXYdgu6dvy0Hw70wNlSnLCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649295;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Qo5jUMIsWnac5hT5Jknng/d7SEgWSLqMZrr6aHPQ/qk=;
	b=4kxadovMVyzoEFNAuCBMrDRZQKGDcxiPm2fTEMNOGFlXzstLzdp2CmcNC+fcJQbXTKsT
	 oP7kckqIvivwXCWw0EIcoWLgy/SFEzadGH/EexaF9lb2tVcge4SbLF2GRqXe35bnGRewq
	 GfWtDe8xAJdSSCXxseR4lpzAjdw8VP8dvcmRe01TEU+ZRL+MsEA+TihVRWzi4DHVBVvXF
	 s3DzHuUvO1ZuqKKzf3EtGo4wGOMARUx5yhl2wbqCHNs8YPZ3U2W0ZOzpFJPPOpr0ti6Lh
	 GHhf1QjgYFXYOPvtGXBWzj0u0CkdkV17XS4CYpyAtNIrm/i6sJTjYc9Y3otivieja7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=USRucCfu;
	arc=none smtp.remote-ip=91.218.175.2
Received: from mta0.migadu.com (out-2.mta0.migadu.com [91.218.175.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B2A606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=USRucCfu
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7OOhWYD31O7zEbjSAhmAjabGEWX839X1W3untSeKS4g=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796649292; v=1; x=1797254092;
 b=USRucCfuZjIBfRj+M2HJ10LHGflGBdGblktPZp7ekQe/bdWS6cEpYufm+hHE4oZh86n0KQhZ
 DAroDo5iYnxF4PDNJKzRKsm4Oac5Zifplfm1Q+F6/bqU1NKBdfDvndEIC1a4GbxNdt7GftgC0au
 fBVXWeF0JKAroymSVNopGrcWo/j3zyip0lnM2cC9xBYctXXqSweKW+Zd7H0sjZ/NJRZmJswL834
 cKvqqeLfDF8ZwvWDqnStU2QYkuGF89Bi3+qg3uEdlKkZ8E6pPJYpLVtNnsmmLnHX6qduHDg79bo
 1b30d+u4NrYjjkFZATYhT2kocpV3k8RvwMThgQ523x7mw==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2d88d62e5d23dce3;
	Mon, 07 Dec 2026 13:14:52 +0000
X-Mizu-Trace-ID: 2d88d62e5d23dce3
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 21:14:45 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Bruce Song <xiongwei.song@linux.dev>
Cc: Boqun Feng <boqun@kernel.org>, alexs@kernel.org, si.yanteng@linux.dev,
	dzm91@hust.edu.cn, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, paulmck@kernel.org,
	linux-doc@vger.kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] docs/zh_CN: Add RCU/whatisRCU.rst Chinese
 translation
Message-ID: <axaxRRiGkNrivAEB@wyuan.org>
References: <20261126132802.6627-1-xiongwei.song@linux.dev>
 <20261126132802.6627-3-xiongwei.song@linux.dev>
 <axL7XucP1RB7eOAR@tardis.local>
 <f604be9c-829c-403c-a6de-53bbbf4a7da4@linux.dev>
 <axZaronCRlHyYms3@wyuan.org>
 <b52d9a07-0781-4d8a-a849-2654abd11b5d@linux.dev>
 <axavUfM1wwneirw5@wyuan.org>
 <30e8fd1a-e4a7-4b6c-bedb-7dd6104c0a2d@linux.dev>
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
In-Reply-To: <30e8fd1a-e4a7-4b6c-bedb-7dd6104c0a2d@linux.dev>

On Mon, Dec 07, 2026 at 09:11:08PM +0800, Bruce Song wrote:
> 
> 
> On 12/7/2026 9:06 PM, Weijie Yuan wrote:
> > On Mon, Dec 07, 2026 at 08:57:56PM +0800, Bruce Song wrote:
> > 
> > > > By the way, please remove the following part below while at it, see
> > > > commit 644fa4ac4115 ("docs/zh_CN: remove Translator field in header
> > > > template") as per guidance from Jon Corbet.
> > > 
> > > Thank you for sharing this. But I can't find the commit number from
> > > upstream, am I missing somthing?
> > 
> > Ah, it's temporarily only in Alex's tree now:
> > 
> > https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git/commit/?h=docs-next&id=644fa4ac41156cd9724363974bd96f8040dbdd67
> > 
> > We try to make the Chinese-doc related work be based on Alex's tree,
> > to prevent conflicts. Because we usually pass them to Jon Corbet every
> > merge window. So there's some delay compared with mainline, but I think
> > linux-next would include those newly added commits in Alex's tree
> > regularly.
> 
> Thank you for the help, Waijie. I will take your suggestion in the next
> version.

Appreciated, thanks!

