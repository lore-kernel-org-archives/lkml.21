Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653217;
	b=UdenPMDv3ODpSGuKHu4m3LK5M89VLXW5QF2+OSabiFSKWB/qo4VUBYc+VUO2V+uHL7JL
	 vQ+J6Y7MhhZdh+WUv7xYew4ZGHDlaDg/KLBJTh3jbrlD00dGZrBqnQaqzlvPrg1Z+ekVF
	 +X/JlEKk6o5VHfGQcJOMeyAy1qJT+l1Jdr9AjLgfQI1ZBDTr6O2TiQ0RFZy2msGmxrC2S
	 6nvXvkU2XOKDNeBEWNyzCa/Rtef8FJrW2QqkA/SWAeD+fFE413+rafVCjGrzYLp2Qt8Mj
	 8j3e9V1wd3DtjSQ931B1v1Y+rapUudeAum0+Ls6MjESylhDotDUbbkEH+WR+oxf3sUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653217;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=OUhlVEBLmYSaPIjqLrCRRUqdU/BPPzToXF/iWLXnz7k=;
	b=tQGsLYTZlnB+1AVzZWwYFFpN/M2zmnsKA8yLVdetPcl1vG0XWbr6WDJIdfUIOco1NvaM
	 4cWN3kXvGfJbuRcbHO4ViZ29Vd+mYwOY6s/0d8MST53pLfvYJ6PZUdl46ixzUKXPIRiVw
	 mgdhSCkSGID31JdgHOQAgRlGaQehHgA10UeYHUJGvnLMq/WlYx9/4gRsdowNAhHzaaTGq
	 ZOJgZW8WRlT3wZyYmptnG0fi3qB5oO1rOImAph/mRz//YRd6d8XxKe7zuG7rAwxkhGEAo
	 14QAgzsErnc493ea6MpR0wc//5D8LzGjuJFGIiygIylFZe0e5VOV5HxOH30UqA8pmzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=000ty.net;
	spf=pass smtp.mailfrom=000ty.net;
	dkim=pass header.d=000ty.net header.i=@000ty.net header.a=rsa-sha256 header.s=protonmail3 header.b=f2HSLJdh;
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7694606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7694606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=000ty.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=000ty.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=000ty.net header.i=@000ty.net header.a=rsa-sha256 header.s=protonmail3 header.b=f2HSLJdh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=000ty.net;
	s=protonmail3; t=1798653214; x=1798912414;
	bh=OUhlVEBLmYSaPIjqLrCRRUqdU/BPPzToXF/iWLXnz7k=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=f2HSLJdhzt33UMFXWuf01MV8jr1RlKAl+GEQyKh9MtBkIA384zxRRh8Lm9aJWeslS
	 iH2/1eGZaE+hDYw+IVz6+e0+R1wikjmnjwUS8SfBYvsfYIual6GujHyhsfyJFxwZyf
	 tYGAPC6QKC3JjMB4ZYQHOJbj/dj4lHhJ+iPJ2OWnZwIredd86aMv6HdS7xnfUca1wV
	 i5lqUh0xPieJVUucN7U5Hs5szoOXOI7Y1RHDitEnN7xscbDp7sjRLGVi90B/9wD9sy
	 aZ6TStxIi1O6yX7dQ0n6cH5S2Vp4OB669z1Y5aum/Ju+GsUd1LRAPwxN/zy218EJYS
	 KeRluFRYtcYNQ==
Date: Wed, 30 Dec 2026 17:53:29 +0000
To: yigitturan29@gmail.com
From: Tamaki Yanagawa <ty@000ty.net>
Cc: netfilter-devel@vger.kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, coreteam@netfilter.org, linux-kernel@vger.kernel.org, ty@000ty.net
Subject: Re: [PATCH nf v2] netfilter: ipset: don't mask the element in place in mtype_test_cidrs()
Message-ID: <20261230175322.329-1-ty@000ty.net>
In-Reply-To: <20261230162257.494841-1-yigitturan29@gmail.com>
References: <20261018052340.29588-1-ty@000ty.net> <20261230162257.494841-1-yigitturan29@gmail.com>
Feedback-ID: 168296199:user:proton
X-Pm-Message-ID: 630cd061e54e3dfa3281124f75ef4ac7d6cf491e
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Yi=C4=9Fit Turan <yigitturan29@gmail.com> wrote:
> The IPSET_NET_COUNT =3D=3D 2 types are affected as well.
> mtype_data_reset_elem() only restores ip[1], so ip[0] stays masked
> across a retry. Your fix covers that too, only the changelog doesn't
> mention it.

You're right, I missed that. I'll mention it in the v3 changelog.

> Would you like to send a v3 yourself? If not, I can post the rebase with
> your authorship and Signed-off-by kept, and the changelog updated for
> the two-net types.

Yes, I'll send v3 myself, rebased on nf main, and Cc you.

Thanks for the rebase, the tests and the reminder,
Tamaki

