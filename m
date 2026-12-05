Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513213;
	b=hJwgIwv6eMtQWf3yNT6sLwznAyrHIMqLaipghPGmfe3aLv4oEwfFMbWrzzXnC7yur3/K
	 HnZ8t1n7hPoGojwugwkOlwlJaMnsYOXjb7z6ZR5IV7GFuxde8DlhvcvLgYD7NnB6BeNQl
	 PYM9HfT1KVB/9HL1b/a6KtcXXM18c7DL6xj4YK6Z2E7XWN1bHXFp7aeEMG1t6je+iaLJ0
	 Zd3YphKQyaej8Q9HGcpYChzDX8mz+BloESopUvrPvjl4KpcodcHIcF/Ib3V8mYPxbPndM
	 i/aThZ0XN1IHW6e8aSHTcqR8YXASqpoTsyGFc0NWp438aqtLawClPFWkRl+hkVl+BPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513213;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fps/sOJTD1FNteE1k2m+qlpyA0XdfaUKs5oQBv8P4Pw=;
	b=T/7hKV2AgVwicCEJeWvzL/uCTsn6Osjuzapn57W63OTNSV0YLE/BbIm+dpdFFerojojr
	 xf1TurXTjnojm6c+jgk9Z3+sFTHoxXhboC6mAgXVBww+wx3e62QR4Pw42JB551oou7g5m
	 80dZFS1mdPhB5oCUIYPokIZmwaYmunABveN7ORpwhXgZP1aNFeVjQsn9yjF8MWnBdvr9/
	 /P3V+kinAh3cQqQqNS9LrdjMO/4JuYjfvbpCod7JnN2vxE2/QZrBDf1UZ5csErmPv4RJL
	 pltPnuS1rb/tRupYTYpQ1BxCZ1Hvy8JdU0X3gaCiMjNQdJGhNh7M5c6sJe3rSxjZ61A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=temperror header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Bfpx8mlH;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KfunYzCO;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4979E606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 23:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4979E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Bfpx8mlH;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KfunYzCO
DKIM2-Signature: i=1; m=1; t=1796513207; d=talkjune.com; mf=PGIxYXVqeXZi
	ankzNmtybWxqN3YyNHBlM2htdWtyNHdxY2w0aHFvYmJzNm80Y3ZhbHF6ZGFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:OR4sg7cXvqrp+RKkM7lhloZofjvx1mIui2fmxioOTHTIn4N8PNPd
	kPS74JlbeP84hW/w2Iia0K3sayEEuy4HZIO6CXQ0KQVmGQ0mU+f6sHrSVSomdQLuD4T0UwfE
	SFrH5kgS/mPtg5cExKTmu6vYJ6z8jb/RwVo0Z+s9jyoosa3gunR9ICXFuBsrOnM3Kb8UASXn
	kYC72JhaHt5KLEZZu+M5V2XDshcH3aoNc9VOuf1HI/UyP/gxS7T3xvrg9bYbzDpZf3+/c6Fi
	Tuc7MeritFAa1ydKtKu+HOWRYiQ5nA6MfPMENvTWkF8XId6JsxEovuVWYPExl6iZI9kgO+n9
	+g==;
Message-Instance: m=1; h=sha256:nUhZoZjwTsqYQoePVhJlXbPUXU6MvSOzqdAHVfQT
	FC4=:P5rE5YbEy66g2Mp3AVAVBWhUnQsD1R6zGnBLOIw+Kt0=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513207; x=1797118007; bh=
	Fps/sOJTD1FNteE1k2m+qlpyA0XdfaUKs5oQBv8P4Pw=; b=Bfpx8mlHsd0VwN5w8IbdVLo3z47
	dQJDsxL683F3gGnyOIuvPOIJ2H7tUbKeYI2vQZ5LXSep5Qt1E0ONuwW2keLcy9QdZ/f8bIC27KO
	fMUfAdhdcLyAkrHhMstMhK0klgd7I2MPsGhj02HImkQkb6KXGtshFZivkig8EheXom2EV4Vmz7r
	kgn6vXoVp8xiKEmYCm0qo0n65HLjGJ2u6J87VIUtWUa4HyQBTjFwLVIsofpZlVUjPV22XqZW9BG
	3Fw8GRRGjtWbQOVVk2pgkRzn22W5BkeRDGPdhRBlgOXmp/T7b+at4V1XKh8MDraXpDqSzeQA0z6
	HmIerHG7fXkEaeQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513207; x=1797118007; bh=
	Fps/sOJTD1FNteE1k2m+qlpyA0XdfaUKs5oQBv8P4Pw=; b=KfunYzCOivgXm0hMUE4T9GX0dXX
	GQaLSpJT8FcPMm9NzEgoOQ0XzEW5+jE2RBJnvI59Y0ZaP6wBWNbIO4LBhR3MqFYlyRwL8IOOGw0
	YqKY/3wIN/ncB0TvzCDVppGAH783AZYIi2/3PDLq5qtfbieQcjovTujh5y0UX+A72tJedtpKiuH
	Fznv3uNtxj4luNiFMf/lS+zRbgM8f93TgluzE5XxSkaURbg5NlUwBWlaIHCf6RWovWUWd6vyHkU
	+LpXJM3FRFoEH1sZQb9/TmZTZ1DgvNAfHXdgwtJP7C0WckIiqxObvdtu5sUqCo2z26HlPFfjbX3
	iIkX0icSdLVftfw==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <nm3jUvJ9U7WV1h7pVtfQiSQ2fqS6LivuHHpH@talkjune.com>
Date: Sat, 05 Dec 2026 23:26:42 +0000
Subject: Re: [PATCH 0/3] coda: check and serialize Venus replies
To: "Jan Harkes" <jaharkes@cs.cmu.edu>, "Christian Brauner" <brauner@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261205232047.fpt2h26fsn4oamli@cs.cmu.edu>
References: <4tunabGBgBhPxJPJjae4oObi5JWoQRidatkh@talkjune.com>
 <20261205232047.fpt2h26fsn4oamli@cs.cmu.edu>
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
Content-Transfer-Encoding: 7bit

Hi Jan,

Thanks for the review and the details on both points.

I will send a v2 that:
- Reframes patches 1 and 2 as defensive checks against a buggy or short
  reply from Venus and drops the security and Cc: stable language from
  both.
- Fixes patch 3's changelog to describe the actual signal-interrupt
  window (after the request is unlinked from vc_processing and before
  CODA_REQ_WRITE is set, leading to a double list_del() oops or a UAF
  when list debugging is enabled with BUG_ON_DATA_CORRUPTION=n), drops
  the inaccurate timeout/post-CODA_REQ_WRITE wording, and notes the
  vc_mutex/mmap_lock lockdep relationship with copy_from_user().

Best,
Mar

