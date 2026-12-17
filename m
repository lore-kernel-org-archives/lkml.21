Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489316;
	b=l7LbT4+qfWtbf/+eLfdLBr2dvxMe+doCh3Ci5Lleu8yWltxSMuZwQ8DhYYrhhuWplRkd
	 r20q7eUtbX8OSa8txVS8oLXV1OYSDRYDpa9pVU+QICceUKvOM5W/ySo7d+yKmYNs53A6E
	 wGNWrNkKTqEm6Hck018bLvRQMg/eceppn1rcuT0K9Oq2b1vWVEybmPWcJrNr2OebIpSXR
	 n9IkRxarpovQq4vaTIc5rTMad/EYPdIjhPmKnNbLsF5983r5JgU68+xS12QBSA7p4zt+F
	 BBLw7vDB7hA7NlkQorbL8jdHXxfP8hk0+pt2myCX9Ce5CAF/G2EibDt4YIzefa7lhNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489316;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=u9nwdL4HxTo2QquakblGDJvqUCv5WPgnogdr6p9LAsM=;
	b=DQNcfVIjwuEVKkjnz2YCIg1XS/ee9h6x73ixSMWGIZEmKOB4YY3uP1ZPUBIwA+v0g5jC
	 9xOaYI/5dnBgVKk2OlKx+tvTXIl6+23FsSDabzbPATwFVQsguZQKRhzsOrU+8f8wU1NMp
	 OBXcgBWuYAe2eSoulX86aLwZ7ouL0V3fuPXRxPN5mZTQnYwbGmNHk/NQAivQpSrW7QE6Y
	 zOJVB+JM7oKqrN23aMaiTddOGNo+aigFIcpFwKN2Q7aRV9WcGUJ6x1kgZCKIW+m5jl4Td
	 niGrwYIdoFmSoKD7/G5RWakmYV5dFmdaKQSvcTvEJAaxgnn+s8FqhExZSf1s6gqDG/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ddXKRF18;
	arc=none smtp.remote-ip=91.218.175.51
Received: from mta0.migadu.com (out-51.mta0.migadu.com [91.218.175.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04821606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04821606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ddXKRF18
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=u9nwdL4HxTo2QquakblGDJvqUCv5WPgnogdr6p9LAsM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797489313; v=1; x=1798094113;
 b=ddXKRF18o/6arP0PyW7xWqRVpOObJP0nySc98LQrl3+q4bc/EJJ3OPM08UM6gwYPyUdjMjJ+
 vlP2JwJ1yEbaEh4wsWGFilK2vA4OxDQyB1/5xtZp+BbIg2rOP5rn3TrJk3a6qK68LiNuz45/kYX
 Yx1Er5qv/g6OUlvM9TAr33Co=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e951989d497cf85f;
	Thu, 17 Dec 2026 06:35:12 +0000
X-Mizu-Trace-ID: e951989d497cf85f
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 2/3] dax/bus: fix device name leak in
 __devm_create_dev_dax() error paths
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
Date: Thu, 17 Dec 2026 14:34:58 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 nvdimm@lists.linux.dev,
 linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 linuxppc-dev@lists.ozlabs.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D3CEC3AF-C5D9-422A-9952-768D03817352@linux.dev>
References: <cover.1797170921.git.ritesh.list@gmail.com>
 <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 13, 2026, at 23:07, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> __devm_create_dev_dax() calls device_initialize() and dev_set_name()
> before it allocates the initial range, the pgmap copy and the =
dax_device.
> When one of those three steps fails, the err_range, err_pgmap and
> err_alloc_dax exits free the dev_dax with kfree(). The name that
> dev_set_name() allocated belongs to the embedded kobject and is only
> freed when the last reference is dropped with put_device(), so it is
> leaked.
>=20
> While at it, let's improve the error handling and route every failure =
to
> err_put, after the device_initialize() is called.
>=20
> Fixes: c2f3011ee697 ("device-dax: add an allocation interface for =
device-dax instances")
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

