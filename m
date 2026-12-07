Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649240;
	b=eBxc67tkXvuHWeM1fHi0NGtY5zkicHnyc5tbqDWIBDUtJ4B7pzZU6Kci4DPkn6U/XnX6
	 OLCuY7rdUDfPiHOliaZFkHGC40syEC1vBcdCKRxn8GNfGYyTL4l8DwXcfctfpXnCJKofZ
	 mRzzTIru+MtWoNIaMH6QAv1CHS7jEEfeh3GA1542/udsLe3BPOpyLMdYwcPws4SDQnk/2
	 ehGVyKuJqEZNXAyulM3yeOKWk/5ODDUJ3L5ZpxS7gmrjn/ZPydozTHKUzU8NTNuBrbytS
	 tjaZO+4eq/gZlZIusuceaxUW3z0fZHIN+cnNJONuQD25C2biWwfSSRuMIuvKbDTmRSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649240;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LqHy8sHH4GYEWpghlqu9aVURmFSyG8npBdZVLfiK8P8=;
	b=oKO9daO9Ox0Vans0aPjwLOXp3cRKlMCZN3+6qKjgfw2C6PvZgTYLmym1BVpeO0+XBMQ8
	 bxvLF4oz1oVvi5LhwQE4/NH3sT5fkCAMA6hOzCjvb4cB/ZRBjSQBQ5V50ybLo58UDoAK9
	 hyjOpARXZtBdscXLyfmjTW3gaHxi7CAHYJQSz4Mhvv8Ixz98Dn/ggSbNALHBkYrtgJ0OL
	 q6occ3ZBwb72Qj+6gGTrKFUfQ4LZP/qmtfZ/EYF/VZBEFWQd2uaP0Hxcsw+9AuM/36WQ1
	 tkbTcDo+d1GTGYenr8onw92kxRpUpBM0PLZ06YU5N21heWuZVlPqSY1zQ0wmsXDHjIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=JiigGNzr;
	arc=none smtp.remote-ip=91.218.175.243
Received: from mta0.migadu.com (out-243.mta0.migadu.com [91.218.175.243])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39314606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39314606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=JiigGNzr
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7ADIrx1wqab5cECGvEnxY0R5RQxU0ySBEhP2GHSJuNo=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796649238; v=1; x=1797254038;
 b=JiigGNzrBHcuEng+B5mesUQ+BK5viFQNmCvIpCukrovMP0GbVwgzhKSyEmKCdCOEnV65IAsH
 XeNllu1J0fkCxmazlgyKEAJsJq4ozx+bB6qoj/5Of8mNImkMQQ35b120ZvpqXQ8I5IMaHxA280p
 3QBFtN77+fTrEPnFdRj5TGCNsK0JApVw6u6Y+MmGmiqbxepajlWKsQ87spXN+xZS1dJRioLTBXo
 y0djPIm+wGa/TTGSdqCOf9k+ZzFGsvpa2DXMXXrO2k6oMKswW+NOcPm7ThQPWNQ/CT5SxkHsSDH
 AYalfXPnOxpZ0e2eK3Oin1ZVf5UYyoWSfUTo4zUzIiBUA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 46e9ae6212b02730;
	Mon, 07 Dec 2026 13:13:58 +0000
X-Mizu-Trace-ID: 46e9ae6212b02730
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 21:13:54 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Bruce Song <xiongwei.song@linux.dev>
Cc: Boqun Feng <boqun@kernel.org>, alexs@kernel.org, si.yanteng@linux.dev,
	dzm91@hust.edu.cn, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, paulmck@kernel.org,
	linux-doc@vger.kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] docs/zh_CN: Add RCU/whatisRCU.rst Chinese
 translation
Message-ID: <axaxEihGVnbdaSfF@wyuan.org>
References: <20261126132802.6627-1-xiongwei.song@linux.dev>
 <20261126132802.6627-3-xiongwei.song@linux.dev>
 <axL7XucP1RB7eOAR@tardis.local>
 <f604be9c-829c-403c-a6de-53bbbf4a7da4@linux.dev>
 <axZaronCRlHyYms3@wyuan.org>
 <b52d9a07-0781-4d8a-a849-2654abd11b5d@linux.dev>
 <axavUfM1wwneirw5@wyuan.org>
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
In-Reply-To: <axavUfM1wwneirw5@wyuan.org>

On Mon, Dec 07, 2026 at 09:06:29PM +0800, Weijie Yuan wrote:
> On Mon, Dec 07, 2026 at 08:57:56PM +0800, Bruce Song wrote:
> 
> > > By the way, please remove the following part below while at it, see
> > > commit 644fa4ac4115 ("docs/zh_CN: remove Translator field in header
> > > template") as per guidance from Jon Corbet.
> > 
> > Thank you for sharing this. But I can't find the commit number from
> > upstream, am I missing somthing?
> 
> Ah, it's temporarily only in Alex's tree now:
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git/commit/?h=docs-next&id=644fa4ac41156cd9724363974bd96f8040dbdd67
> 
> We try to make the Chinese-doc related work be based on Alex's tree,
> to prevent conflicts. Because we usually pass them to Jon Corbet every
> merge window. So there's some delay compared with mainline, but I think
> linux-next would include those newly added commits in Alex's tree
> regularly.

Ah, okay, just checked, alexs/linux.git is not in the Next/Trees list of
linux-next, so please refer to Alex's tree as the base.

Thanks.
