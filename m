Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609148;
	b=SOu3N3PAPCg9sY6girpgkhAdkg1v6fbSNMa2APC1JNeJb7fkX5ifgzmlXS7eZS7RHSiA
	 i1IxKqjyg54ScnXroXUYjEOvkgXKjHmrpuceTM3toCldZA0iqVEWe6gJZ/bow0BpGKZHC
	 otf9S5kGjySesLaMSNyFPSao88W+CnLpcZ+8nhe991JB20mlqkDC305bv0/x81kbW8Vdq
	 BUar3eH75LP812ZQSdfalcYOZhyzOpchEsB3bvou09rJwMI3Irz720x+QgVtwdyzw/4wk
	 MzJD20o5ydeciz/+m6TFxpr5ZplSAwTgSx36JQnv9ND0V6A4R7X2SgXdBxFhrWEfpJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609148;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tPdzQue/sTnxlHBAU61pbQEegJ9P/z3eJsjYvDADumA=;
	b=Co7TkcvuTP5e7n0VctMOiEwL4Tb7tizCDF/UozLUWMcaJ52CaHLGdi2eTkKpPqBuGepP
	 k3Z3KMZah2YBFN5VPo2Qg2tblTcyC4Y8lVLXUCYxdnC4wVILyXWqe3vKgMQnOayiU5yoQ
	 ID92r6kVcXZBTrRN9Dec0Q7XM4XWsqBZpv6mJlRaby3jnac+hH2v33G0NUdDV/6kmtn/A
	 wByriamIfY7D6FIoWZiSDQwjiR9hc8OCTaTWvLUuGhH/RBSflYhOdw+imi87Vmw2eixA5
	 Pq4H3+4XLSOth5MxDqs0zgpwdjKOAZUdLWkCXuzRE5C2Ef7Pcf2U0w/LP30tU0Ggb5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="eadZ6dN/";
	arc=none smtp.remote-ip=91.218.175.181
Received: from mta0.migadu.com (out-181.mta0.migadu.com [91.218.175.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC69D606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC69D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eadZ6dN/
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UCcKobCqZnk1y/TUjrE31MdxBBvc2rHPM4MAOW3MsRg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796609145; v=1; x=1797213945;
 b=eadZ6dN/qtEyIwt9HklulG5Jp9qMj1S2NQOltaKexeQN9k5NF+40D/mVe2RZ9rHYJijuXdFF
 L5P0nMH9IyVf2e78ZAuwzf65uFFeLEzel6u/zOQ+IQGv5sn93DuO5iINOtBHvro9NkrweZ+U4rC
 DakfN3DdYd5WY0f1RJd261Kg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 3176793f7e6fa17e;
	Mon, 07 Dec 2026 02:05:30 +0000
X-Mizu-Trace-ID: 3176793f7e6fa17e
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 10:05:23 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: willemb@google.com
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] bonding: roll back fail_over_mac if enslave
 fails
Message-ID: <axYUY945vHPLgELv@fedora>
References: <20261124-bond_fail_over_mac-v1-1-9caee319331f@kylinos.cn>
 <willemb.21a10875e7797@google.com>
 <axDjUdZzsi5OisBe@fedora>
 <willemb.320cec3759115@google.com>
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
In-Reply-To: <willemb.320cec3759115@google.com>

On Fri, Dec 04, 2026 at 12:03:00AM -0500, willemb@google.com wrote:
> > >     When respinning, please fold the discovery context and the
> > WireGuard +
> > > XDP
> > >     reproducer from your reply to Paolo into the commit message (per
> > sinfo),
> > >     and consider adding:
> > >
> > >       Fixes: 3915c1e8634a ("bonding: Add "follow" option to
> > fail_over_mac")
> > >
> > >     Also if targeting net-next.
> 
> > Sometimes I'm a little confused whether the small/corner fix should be
> > target
> > to net or next. Usually we post all fix to net. But last time I was told
> > to post none critical, small fix to net-next.
> 
> Understood. It's a bit of a gray area. That is the guidance. So the
> current target is good.
> 
> I only meant to add that even when redirecting a less critical fix to
> net-next, it's still fine to document the Fixes.

Thanks, it's clear to me now.

Regards
Hangbin
