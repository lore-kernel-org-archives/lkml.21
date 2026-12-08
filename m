Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758079;
	b=NcBJFOsI4bKEVhl0X8ALcwGkburT9X4OK4uqhg9j08PJaY4iu3f4e7y+67UO5NpwVGm3
	 K9A9AojZkL5aSc744XWJ+PxnzoKLRfYIj3bPFHwE5mqNA9g8yO01VaPIYoCgqSfGuCt+C
	 5JiCeYdw4WEmX8w0lVWQXwYmwDU5aUkXXVVnHRfdBXetl9aFnyzvkz8sKo8WwHwFgpPGP
	 742YDUjyo6K8VdV4ZN2qRqx2Vyb2CTDxhQBGHFYe3HDNhgY3WbAbPyGRLj3zoTG/MLE6L
	 YxmR/DeGdMy2BJwCKqShzsHm3qnkq2bYmUqvR7OIXJle3Xgmi9qwU7NCZ6xkOKcqzlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+XWawrtxRxwgv05+LXBjtmkwgftHOKjWTA7+2fww0Mo=;
	b=upFsKA8gxSMI2OymQ8Deoi3yMrwBtb1wPi/S7r+SIrJu6wbB8SyGjBrutuCuPhy3Ezsr
	 CqL5FwSj7kK7d3GLGqiQwZNqlcW7neRLk1zrfRaAbYX+2XMbBlKDX9YcuyXgu3s9ol4ZB
	 tzfzQdJg0HsrDGb+IaG9zjFcx6Hqh8J0asiYxxERKDSKCstrinlsjQ1eShqNWes0JG98Q
	 MFipiRSdpvpza7tnEKJfXWmsM4j0TMckOkqLsUXXHH4rOJ+EGdMhD2dW1D0fAL7YgXl0P
	 QJgo7zRrO9A8fODW2L2eec3uc4ufWKWgtzHCHxS4xmsivjJ786cJocf36p5pCLeiELA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="k1G+d1/M";
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E07606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E07606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k1G+d1/M
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ba5fccc4aso2504231cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796758078; x=1797362878; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+XWawrtxRxwgv05+LXBjtmkwgftHOKjWTA7+2fww0Mo=;
        b=k1G+d1/MkBAKiNdQRECVeJxZX571DUZmRTGCMAF3LA4QU70VQ+Ptln6iaEBk3i5UyM
         MhA1apF/dJF/HtNTwwP9YCkDn5/c/bhmMVyYNuHobALZFILyTI3Rc/DMazf+j+liAjel
         HJ30ZPeKRFbmJXzN0jRz1gvGOu4vmolaHn1oXYntgmNvNjdOzHdQPuRudEYG7lXT8dXw
         SYZDjqUk4MW+2ZEGUlIvtwS/L0fI9HYBtYR9n9bWQtDQ6JvRL2N9a2Oj4HJ79b3qg7nE
         aGO/yQEN4lGgdC5LMt9f9ryKs8NWMt4L/YOf/KRmpwJS6C8XrF0HqmrOrs23mTH6xeAm
         VpWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758078; x=1797362878;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+XWawrtxRxwgv05+LXBjtmkwgftHOKjWTA7+2fww0Mo=;
        b=1iHy5MVekb5BCEm1Mqu8Dxa3j4dZi0QKIq801iQrbGdc/TBnZQ3R1jQYqkBIwfTDZk
         9J6sPeCxeA2MpxlwrL3m7ujHDQ6Taurs2ySY3WtySgFfMveULaQSGGbZhLGPcM91RxA7
         P1qZe6eQtRXCKBl+PS57w7vfMEmeaschfawEz8iie7p2Yky+MqlNn7BpL2m790YC+Q5D
         hs1LTo6LEZXtQC/DyM8wHpYmIgvKjrYl2bQDU7cWYGvA025+VOyFs2zcSkml2f9IfelA
         XzU8nGXU8biSY2aEbViptkxwcWVA0KE6w4p+sqwJPULq0SmrV4f3JV5hOaFyq3z2N2V2
         /+LQ==
X-Forwarded-Encrypted: i=1; AL+hErEbuNOYq3uYMxv+dKY/UFhsy5gJgB6FKTiEhNKZqYJjoF9xrfhooscQfYXd56krUBWmVegZowTTIfc1af8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vX8QTHhkz4ztJaIfI86tomH7HvoWJwaeznd37/A+Zorv89DRa
	A1pP+50OLpeXeGrsdIDd3HEkFsHEa6R0KaMMpQV2TlaAI/OyHyq5IhDIKrunBHXXSEL3Ux2MHia
	6/E4hsUqB2w==
X-Received: from qtbl1-n1.prod.google.com ([2002:a05:622b:81:10b0:53c:eb57:5678])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:114f:b0:535:a5f7:d588
 with SMTP id d75a77b69052e-55e7da918eemr735601cf.66.1796758077446; Tue, 08
 Dec 2026 11:27:57 -0800 (PST)
Date: Tue, 08 Dec 2026 14:27:56 -0500
In-Reply-To: <20261208151932.2667279-1-tmenninger@everpuredata.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208144734.GA1087364@shredder> <20261208151932.2667279-1-tmenninger@everpuredata.com>
Message-ID: <willemb.22d3f02dc0ed1@google.com>
Subject: Re: [PATCH v2 1/3] ipv6: Use the selected nexthop for source address selection
From: Willem de Bruijn <willemb@google.com>
To: Tim Menninger <tmenninger@everpuredata.com>, idosch@nvidia.com
Cc: leon@kernel.org, jgg@ziepe.ca, bharat@chelsio.com, dsahern@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, shuah@kernel.org, slingappa@everpuredata.com, 
	rpatil@everpuredata.com, linux-rdma@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Tim Menninger wrote:
> Hi Ido,
> 
> > I have a patchset that solves related problems with nexthop objects and
> > it can solve this problem as a follow-up. My preference would be for you
> > to send the RDMA patch to the RDMA tree - unless the RDMA maintainers
> > prefer to wait - while I solve these problems in net-next (these aren't
> > regressions, always broken).
> 
> That sounds good. I'll drop this patch and the selftest, and send v3
> with only the RDMA patch, pointing at this message for the IPv6 part.
> The selftest in 2/3 is yours to take if it's useful for the follow-up.

And please clearly include the target tree on that series
