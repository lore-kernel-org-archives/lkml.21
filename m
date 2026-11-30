Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050013;
	b=VpbJOeBvNgxwT5oYUlfpjwHrtV0+bif4p+IUoLToubkS8fq5g3lB+lflp6MBzjd2eWxV
	 J4KW1Mle6rkjn86DR+OVPRS9BExQ4w7BerIUuIWDTKScAccECcsfhJUhEFs0RFZDJCSOi
	 b0vdzyiVIhCumBnP+KT1D7S7xoOP6InK0/YCZ+sQyuA9MzryiesdebYLQz+QTFe7HeSDB
	 nue3nf4HWY7MSJMI8QHvcJFi79xm8TlSyFnwvSf3XuGN2IIFMWSUKLc9nLXSpaim8yqlp
	 xa04lY85EsC4B7QNtn481d4qSE3Z67JP9PibgNZdeBlNQd8Oaf73LNQnxZH2Sc3BiOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050013;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=5za4R+t3t16e+8mlsAKSeTJ06HoPzpFXxpI6gHY26C0=;
	b=phAd4mx05by14mVulMQTXtxRsklBByTQfZOstxj+BXb5/ggW7FbXUn+1AwPqVG1uE2wj
	 lt7Ekd/tMYsEz94z5mYPxPYhF3cowIMDBTsyyUo3qOu1a3fwt7Om8nYyvmYiaf8i3+ltw
	 IOJJaaWHnSVhSg9d6K3mymrKlsmioR3/Gz0cyJJCJSK71Ugu4xp49y4mmbZ6D84PdMVc2
	 D1w4AQ/YlMSHsfDROJxSR9058I1OkJjg5UmoB+CccymPVbLgQpHYKKlsT9iRm65/FHKaN
	 pQmuo2/vre3fQn6Nb458C2jYDHoOhtzA9LD0W9ygqVv0ZhVJAlvSZ8M2NUK7h14Dm4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UyiB30/q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482A2606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyiB30/q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 399481F00899;
	Mon, 30 Nov 2026 14:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050012;
	bh=5za4R+t3t16e+8mlsAKSeTJ06HoPzpFXxpI6gHY26C0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=UyiB30/qaMO8LSHeJ4EQcrcXju9DzkGC2rwX7ak/8K8vNKMcThBgUxYol95qu6Zrf
	 S8qQoe2oiJzNdYXoIWZ9QJb/t80Jo+3pt5p5NBNpqyTzv3G7C3znk65Qy25SM9uz6m
	 SCWoXNCO02Itr7WtdyBxoEjXk02evqh+hCwdO/7/WUGzZS/8xXvLAGXPq4CXKVAI5+
	 6wf3EHafY8iP5Bm2AIwnngmDZSChOB3FCkpz8m5H7+7/rZ/Kc+H6LmsQr6NUz4T26c
	 /Ee/1Ssuc6yt5cFqbTtmnuar2NkVYgaMInVY+8tgNIteEyzP6cpZGu5I2ZSpGCuUq+
	 GYKZ1nXeIk+iQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 74AABF40066;
	Mon, 30 Nov 2026 09:46:51 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Mon, 30 Nov 2026 09:46:51 -0500
X-ME-Sender: <xms:W4wNa2roYOoEFfgjnQujz6SuBXquKtBhL2AOksq30ZSKlw1slgTnAQ>
    <xme:W4wNa_cEWeUGDM2tVLdS_nk31hnSC4C8YHsUL9qRLZpkTiJDyEIcTEPT1vTs2LPCY
    S6Pvf4ZZCMFGfAqPj8DM4dak9XlfolBTwdXV2-mzb_4OEeoBvgcdiw>
X-ME-Proxy-Cause: dmFkZTEixtSeC7kG0mBkiRBjx+JWHPpTPixO3P6rtdFHJhyPYGsUgxhvfAZD0LTAqsNmvg
    O8AGujcRvO4Ftd1UtDG6k8HODzBNJ4zf2QdDuNHSwOPK/8xwMI5+ovyE6HlVQWVtFIo0It
    SJ6/2BSu+7bIcWpb2qyRFMkqhtpaMp65uyt0IRlyiZQrTOk5sfH5lJYlGWn621A1kIKZ14
    yu/Kwyqrg0dZ5qCbiqsdgk6rtq1CxSBsr1uSgsbyOuxcm4nao0fSPQiJABhQx74ZVfA1T7
    vY3mpI6xkd0iY1BrGhz1OfTPeZ4TuOZSj2S7L+ZpIxVexS8k/RqCbfA93KTZd+MGV+FzAv
    5F8PFnJpgUoE1QgizGS71S2uvAzPd76ObwxQjCs750TUd5WmNZNNuuM0NFKWEBz9rZj7rB
    /6i3iNc9Sqq1jfdOu2+j1g4kGTqCZqi7WKh9eu2Q40ld8JmZrqRYOR2IuJSSPI6eoLheYX
    zD2ELArwTJsBMx3cIPBeb40r0zRLxTsNbuFTmOjPYwU30uAH5/WOgbzQNIgOTIGKmI/fgP
    4c0Vk1ORMyvB+vAlMiAIiqGFojlA5ReVyNMM5ZVVNUSBCwAQlmV9Qex4g9mp3SiyVdgOoO
    FM8c/Mmyf8F80h6bTcGutByNUp+YLW8D5jOOv8Qpa3PSrdJwsWGyVrPoYskQ
X-ME-Proxy: <xmx:W4wNa9NZ2_-hyH0o647lONaZ2q6Wq76cYoNQ8gO4YtaIQBWwTafU7A>
    <xmx:W4wNayPVasoofWYVmV6VPWxOjI0JTetQ-VPBH-ux7JUnzgVFvwWoBw>
    <xmx:W4wNa-gNguzMGl1ZPRnfR7zgP2NydcJIktnz-3eRi5wIVJp3ETDtQw>
    <xmx:W4wNa_vJbRzFDPBzysZ2a40_lsZqhJHUZeOZjCTVm95TAgpbWgOz1Q>
    <xmx:W4wNa0RWT-OiOpX-uax7h5QPuJfdhHwEscd-cOOPDpEOz4xaivQ5Ains>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 43807780070; Mon, 30 Nov 2026 09:46:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AeNcNqMWlwgg
Date: Mon, 30 Nov 2026 09:46:31 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>,
 "Jeff Layton" <jlayton@kernel.org>
Cc: "Amir Goldstein" <amir73il@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <f02d66aa-ed16-42e7-a462-aa3d048b28e3@app.fastmail.com>
In-Reply-To: <20261129014104.57284-1-ndokutovich@gmail.com>
References: <20261129014104.57284-1-ndokutovich@gmail.com>
Subject: Re: [PATCH] exportfs: name open_by_handle_at(2) in the kernel-doc
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sat, Nov 28, 2026, at 8:41 PM, Nikolai Dokutovich wrote:
> The comment on struct export_operations mentions open_by_handle(2), but
> the system call is open_by_handle_at(2).  The same comment block already
> uses the right name for @permission and @open, and so does the commit
> that introduced this line (a39162f77f49).
>
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Reviewed-by: Chuck Lever <cel@kernel.org>


-- 
Chuck Lever
