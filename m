Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113947;
	b=SLh7nTrksQbk/7Qq138HwAhDckf5KLmh3IbUbqL/sGKhJaKsUVlr78IF7YndqI+xfNNl
	 uLKo7yJ33poixipo3d7cszmMpnfZH1vnNkZ1L1s+9mkCjI3a0w9nGorFiLfpd8P8NTKRb
	 PfwIF9d1gk+iwC3hV7LXuHHN3op83FbXUSjReiXSE2IVv+U1DwR9nOg/F0TvrMQf/Dk/s
	 9zkMGRXl7m7chtTDumxR0CQ+oREsXdolwqz54zK5SgVEcdlSsoaX+3xjRUTV//PjI26p6
	 et5CxmpfGaRMutbyDG4ONJQuMS/udklP9nitECZIw2UN17KvWMDFcM8AvYNL4J0MTzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113947;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=;
	b=aViZcxp3Ie6+/KfcPyZwBqOnfrYzas3dJuiznt4grgt3uDxWiaxVE4VvACGgJD4k5KdY
	 SATnVny9nUQr889d9Zq/alpi31OVJMEUCxbyEX86y/rflgLFCPF2yq3bG811OZZkAw+3x
	 7VkG9yc2CsCItHmkN+ib+5uDd8O9IQm4glI1kKy6T8xODtNt7UgM9XykGINWpnpXHulRM
	 U3GDa9DIByP9vqIYil+VbTMdJKbc367buR+1uFAUvurkdFhYWd9hSd7CP2JH0/MhM6JVf
	 Lip40M7DDzrkO8FeFxOEaALwF2xJkmBnfJ97v2yT/ul7gkZsbtG0vzwhEtxoacBs1Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=RjavHn0Q;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=WMMR94cT;
	arc=none smtp.remote-ip=104.30.16.101
Received: from bg-bab.cloudflare-smtp.net (bg-bab.cloudflare-smtp.net [104.30.16.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BFE606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00BFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=RjavHn0Q;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=WMMR94cT
DKIM2-Signature: i=1; m=1; t=1798113947; d=exposition.systems; mf=PGIxYXVr
	bDZ4cG9xeDVwemlocmlsNmRwam4zcHFwbXd1bWhudjJpMmU1aG55cHphMmtrNnFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5v
	cmc+; s=cf-bounce:rsa-sha256:fZ8VgR3/QMUR7Ta5OfXJpwinmePpLBLbHhDibbRhmyfl
	lMcCd4BV9eG9V9JraiTtJfKo7Ym+qxxiw7ltByB7ri22IWCEja/XN/pNsa4JNkTRDyKeUX1y
	kCv2Qw8fn6cpnCD1y8TbCcSE3GkIAygFJFrOm4mP1TwaR3i5cgz3wuUg2vwK5JTA8cg1FD62
	dRZMiGrHAAofBhRcPiFGRfh0CmdXTI2BHH75+F66pe3NwJgyz9t592zYGmfT/q0pG4TfChym
	g0RdQs2XbAus35Bb4p1oLs0Mqg9P59cYwjxncsJ174BFhWnFLreJ/zzrkjzf6QqXsJ1QmttN
	oMoqmR9ZsA==;
Message-Instance: m=1; h=sha256:f916X79xJnSBnm7ayU8R2J0Zw3dOQ92pOcqtzFSl
	if4=:YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113947; x=1798718747; bh=
	YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=; b=RjavHn0Qr0axK3lztSmxTf0ZzHa
	9bOgOMJf4qw7JGLOY6XHgrItuvaGs4CZ1QpGNu4zeg8ab4nyqbEH1SD+rqrOBbDqpnan1Omum1O
	4qT+G/mK9cmVmcWTf4x5LWsM2PRex3zewxzIka0JZzR1+CzvBesjYT002xH7gg5KkxMP2AZC5yO
	9rm4gxqorRCgmGvbCTS/JHPg21PLYzIIjBC0VW3w0FZ6Xp/RwlVor43rIiJ+iAu+RuMUssthIaD
	m1KWpQvbs5E2bwK+CYbwnZAJPhQ6NerenquWf79k6Gi13fdT562IAvWM1ighUkUzNl/NgPokcOh
	NkU7lfSVTiLRgcA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113947; x=1798718747; bh=
	YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=; b=WMMR94cTK61WpNVkFb4v9udBYkC
	RrdjRfhG47QPZH/l+GflNP1oydEX0rE5ZL7yX/H7DN5933AhOiln+w1FOAVL28vYkZYryOy4Ke1
	FaXDK+99dtEp4LKCixjASG8roh5uw6PkhCf3+XlsplFfSfDpZAYGFYmDzQTMvUifjfqEh52x8S4
	eW1dp6L5NDd5JodKTHRwqfxzUp0D/ByOGp6FubLlWQb1dDaEdyZe7eH8h1wqTQ5sV1X6SS1v+FY
	YxWeC70ZBrj74+/fM+lCCm+4XgZQXSuelmt9eu2JFFUriiEGb3Pzxhz1TruydunsCinP26UrvLk
	q7j6Z0YlxoxWkEg==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <i1tPqTeKr7O7uykl46EZ9IkfI7truRDd2msk@exposition.systems>
Date: Thu, 24 Dec 2026 12:05:43 +0000
Subject: Re: [PATCH 1/3] md/raid5-ppl: fix recovery when the newest PPL ends
 the log
To: sashiko-reviews@lists.linux.dev
Cc: yukuai@fygo.io, song@kernel.org, magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <sashiko-outbox-287170@kernel.org>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
 <QvQPEQoQrHhQqnvYDtqlWwxPVWyVZ3a037iT@exposition.systems>
 <sashiko-outbox-287170@kernel.org>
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

On Thu, 24 Dec 2026 at 09:59:46 +0000, sashiko-bot@kernel.org wrote:
> Can this replay a stale preceding PPL when the newest entry at the end of
> the log is a full-stripe PPL?
[...]
> Changing the while condition to <=3D
> would let the loop read a full-stripe PPL in the final slot before exitin=
g.

Yes, this is right, and it is worse than before the patch. I reproduced
it on md-7.5: with a full stripe PPL in the last 4 KiB, v1 replays the
older PPL, mismatch_cnt is 8 and the array is marked clean. Without the
patch the array resyncs.

Please don't apply this version. v2 will also check the last header.

This reply was drafted with help from an LLM.

Thanks,
Scott

