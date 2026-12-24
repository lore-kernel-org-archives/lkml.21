Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113964;
	b=glOycVyO2w44rSjTaN5/YzBTCM90b/cfdbcWkWYqTQvHylotiqFQoWKv4KkC3hzNVPVg
	 FNLfvhk5HmzmammQHOhHKxA/lO44m7ZwoXyqRjFTFXNGHQZ223dsORjZlNW1LChXfK+/G
	 OQfdtgZFDtSmvfS/UErmeBXW74cmDRTIXEsVWDAY/3W2xBD4W7/StJZrvlN+KIcb/jjmF
	 dgLOmduJh/GmCXMgV+KbcIP1GYrqK6PrU6/HyO+jlvNM3gtt2u+2+kIslPYW3pj9U5BJK
	 qsKT9RtkseU7gSwmNgkXVoZB38OJgEuc6gTT36pTImCWxRcNljX5rbWHdEhiEk1KQUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113964;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/6iNkIpogltO8Aa3CLb1THt/ij9Lmm01RmlIzSK8470=;
	b=cmg/oGuauWkFghB4NWqqxGD8cuXZyDh2NyMq72iSQfnrtki2sQRyPkmGAHcaz06l6j/r
	 /HQhbVPf+jDA/gF1P5bLP9kTRk5XQFGKe2PWBnd/fdZHxh+SIf5DEqsmd3zhKdy8ry1s9
	 Qp50UsnAI42zRWPgNSzJQXEw6a4iggN/M8rxMUSgxoHKcL6rre3g+YevyBici5c08d+Ka
	 UCLvPD/0umQLwrdXdnAx7ePolVjI96ldrkzdQGZhQGdfBwRgxT+eqckwXMnDQjbArdDEu
	 9E2c2IuGCFGgpsUsJYsw38xEmwZKkl0ET/H9ibfh+1HQ0WOvBRshmsxG4qmR4X9suug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=dpfF7O6f;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=YrxsAgJV;
	arc=none smtp.remote-ip=104.30.16.91
Received: from bg-jb.cloudflare-smtp.net (bg-jb.cloudflare-smtp.net [104.30.16.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B5C606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=dpfF7O6f;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=YrxsAgJV
DKIM2-Signature: i=1; m=1; t=1798113963; d=exposition.systems; mf=PGIxYXVr
	bHo0ZXQ3bTdnenR0NnZkN3J0bjM1emE3ZjNhZGVsem5hZmhtZTdnbmc3cHBxbWFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5v
	cmc+; s=cf-bounce:rsa-sha256:Doeuf9f6HkpqlO/BNdUg9UoKvxZBAAsb3C46i73cRq10
	L/kTmgRh9JtXGlFhNy2jQcyzDyD1+CZfyY9iZSs3DhZAjVQF6rmxUPj16tGYl/K+SZMJMxUv
	Juzx7tj6I8wMwV2MCG2QHl4acgtFUOePB6x/J8eHbIBihIjXmxjyWIcKcouV8N7f9rFUnzVc
	VnFGCEi2ICGWZGLrc4XPtYfb3LyudhlFojQQ9ZTWYrIAi2pQ6ONK707wr/0CptHWkBrIFmyt
	ye7QMwjRt68EvfTLt9XCoOrBKZP5uFITZ66SVFkzbZw8fUCLJbPA0/R9fB6weyQqig4uRyfQ
	shGA7bxl9A==;
Message-Instance: m=1; h=sha256:WnNqS3RanW0rE9asR5ZwYIYQxlacqsNUSXLcaVJK
	Vi8=:/6iNkIpogltO8Aa3CLb1THt/ij9Lmm01RmlIzSK8470=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113963; x=1798718763; bh=
	/6iNkIpogltO8Aa3CLb1THt/ij9Lmm01RmlIzSK8470=; b=dpfF7O6fHzbgvtYD8u8MqD0qtla
	nRPD4PkQ73SEDuSZXydgwRv8We6xR3lljClp5i7f1dr7kxwMmT6uIg5IuDjJFd629giOdHy5xDe
	0oxVoA2ad0UMPBTcGT5Mqhp3UT1eCEhah9HaULdd/813yT+t1ZdyaD19s6BBmaBuGAlJTiX57Lq
	uiMpZJOVbJgctcUsf47C0aZzhLUES/zAzmz/YtCi7ARuBtMvaTuKRyi2KYybzKlTUD0putPrZDc
	RVK4ShqpAXVaTj3OlUnOUBr+L9W6U/H/QQUnFt9Kutzd0JwigkeSm1+Y91Di3ltX3QaEzGm/CJv
	TN2h5BjQ+kIbS2w==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113963; x=1798718763; bh=
	/6iNkIpogltO8Aa3CLb1THt/ij9Lmm01RmlIzSK8470=; b=YrxsAgJVqaiLs/YEMK50JHLg+Fc
	qchd3Sb33iRcX3VjKO7U+HYRhabyfacF8Gli3qlLKVHryuZ9YT2uz0xC9yTexcOkmHKnGY/6I8S
	Yz+NL//bTTtRZ3cTgnhUzTaHHTP9S4/9GNPlMTD6mRuFcEYDsYPrRjbdnULUSVSbTJMBbnUQ/Ub
	EfMYuvrdSiWi82wuBiLmgH/A+wG0Oh0dLOB31qWRhQiadqNc1cPrDUmrMH7wJRVntu+OjDM0WwM
	aKw4h0hdF0yoYD5nQ4zPcJ8XDs0sj55wmytT+juOiVNdrt4VA8PTh+AgS+7oXkosQhJUiDXvsSV
	OY0735bDRlwmgXA==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <f7izbKZ5OUhQiQoNfQxIRIYXB3HhuuSCgVSX@exposition.systems>
Date: Thu, 24 Dec 2026 12:06:02 +0000
Subject: Re: [PATCH 2/3] md/raid5-ppl: don't start the array if the old PPLs
 can't be cleared
To: sashiko-reviews@lists.linux.dev
Cc: yukuai@fygo.io, song@kernel.org, magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <sashiko-outbox-287171@kernel.org>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
 <zSxzljnPcVdnzkWJ7ZAitNKafG8h0vTa0Cro@exposition.systems>
 <sashiko-outbox-287171@kernel.org>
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

On Thu, 24 Dec 2026 at 10:01:39 +0000, sashiko-bot@kernel.org wrote:
> Can this break starting a RAID5-PPL array when a member device is read-on=
ly?

Yes. I reproduced it on md-7.5: with the disks set read-only by blockdev
--setro, "mdadm --assemble --readonly" works without this patch and fails
with it.

I will drop this patch in v2. It only helps after a failed write, and
that is not worth breaking this case.

This reply was drafted with help from an LLM.

Thanks,
Scott

