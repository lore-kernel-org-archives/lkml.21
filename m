Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411788;
	b=Ype56goyOBAg82NyWZ1tzdzy45MS4Ty/NZtbO+iIS76BgvHfmPCYTlefLRlJL5NxV2aY
	 OezbYCFHBVH1E+t8jj37XvRtOG1p3cz5gv0ovzGLbVsP3IzJxUr+pSdckt40bi5HpHeqj
	 gmErawK0GJ96R+Ox81G/kHw/mo+Mf0JPGBZjMQN4s5wpb8g8zpG4xFf3WmZlWCWtAwIEU
	 Bb9QcmFF+04zd9bjf8j4LNgp3d15YI1nF2Rf1+gDJl7p9+jXmI/VOGo9dBqkpJlkszNpz
	 bJFOch4tD/E/ibGCYAo3g1R8K9HKovpbo7MX9QusW2Acvm6RxkBPQxs06fi5HuHSN7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411788;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Pu7s3CvoUjHUQcKhXzmpJt1spW/Cqn8ziy2eH+6PzDA=;
	b=FSvLqC8mQ2MoBTSNbK/XpfAI50adKsEIZ3T34clRRCl8QIRyDTU2IjHrL+7LKqMJUIqi
	 IGeJ0wqAktiXMQwwC3BgZY1zAce+EmDm0HlqnmNvkL5joNAGCJjg//R6O28Xqt2PnpnRG
	 wN7LzlFLB7XD+t9EolJCpvgttqbDWps+nenynwU1x8gwjE9rQxh4UUvqXefhbke5rcmTK
	 frtkNeOcgFc3lNyLKm7UTTdLvSHbLrLhvUjVNkm5U2Vhie8xgGrhsjrVVLyC3EhU161oW
	 YR2Yjt2djrB2551O18174ZRBzvkMFjtVSGVhfuoHwzvRfQMEEZfFm33kLCgdhGKDAeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=sS+ymWX+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dYsZX5Kr;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6DC606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D6DC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=sS+ymWX+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dYsZX5Kr
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 8DBE6EC2C6D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:16:26 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Fri, 04 Dec 2026 14:16:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796411786; x=
	1796498186; bh=Pu7s3CvoUjHUQcKhXzmpJt1spW/Cqn8ziy2eH+6PzDA=; b=s
	S+ymWX+BGM7Qz/zsnCUYNYfSGEIUOvpsl6O/Urr7d2ppnDaDDyB7FuErSaXiJkhm
	dU0SrnOUeKaCkGUejIjUMuQPhE+3WdzVWl3e6jOWDJP8MBYWQbGrHprclMKw3Zhm
	v/KB/xpAoyLSaPx27fn1wT6SrKIiBI+0NgPHr6Mz6J8SO4zpJr6zApVPrLWcNkaL
	oUEaulY2ijd69k2daSfQzQRn49WNyLTKAET+Nr3vFxYJL6uoGXIKCgphKwfNj6T9
	Lk8hghiZ8Sai6uI6iIAdnkYd3UysCCt/Uy2MDKHrzmbLewA8QxqMBR3ThavmrUKP
	PdwLArtNz0zpCJAc7PuDg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796411786; x=1796498186; bh=P
	u7s3CvoUjHUQcKhXzmpJt1spW/Cqn8ziy2eH+6PzDA=; b=dYsZX5KrRz/2TfE9u
	RoacTVHvWw2zCQ9uj344i6Lin13AP+bbb959D6IGF9oMLdhWSugiq1l66BGSk+NA
	1Ox7F62D5rOeLF5UAWPNLYGIEaubkzAWrdYkKxEmStvCqZKxWtCwNZtrcqEGd5MF
	LTfInKauHWZHfcewqg/AHh2Y2JAde/yC7ARxdmJ7u/ba9gXr3BaJ83MVqLhwgWyu
	9Cygjn7cBtZ0JwkVkLRc0uCDYWCY1XsNL5fJPPq6Gz3++rrfhFlmvG6c+819qu0s
	IvD4uCrz4cvjoGx/mSsJjoZjC3BM+bTNxdxpye+uo+cqDBvlayLhUAd3MdJMjdLx
	VyciA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796411786; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:LNDXGl0tXQdzLQ5jn+ZqlobAU6b8/Mp0bKL1VB31ocFckh/
	9IfO7x+wS/zotbSGPYUbpREkgdH37yCTJvJtKacbw4Ybwi2jGBu/k9iJcgdlrlbc
	OBBn2pp/+ttRAp6fuSFmGsLNiAzlyGAQ3z6xnCo2L77rWaleuMowo68iomY63n3Z
	VrbY5Za5u0btJms+kn2vREI1qnZjpc+KP9xVFMTppEFj1cxcyebxfyByvfSFu3hw
	YzqkIbY+xe3I/r6m1KssAymiQKUSXI7eEXfFiFbmYSdhe+BCqmX+ue5NYOt2aZKx
	YczLdXErl2IWx9J330feEg+VlrXB0tyEuYQCUoA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2ljEuAzGZerzWs4aB/cwftlLZ5zfASRq9jIHG30v5Ks=:Pu7s3CvoUjHUQcKhXzmpJt1spW/Cqn8ziy2eH+6PzDA=;
X-ME-Sender: <xms:iRETa7k91z3V6vMbXweDjeuaU-J1HAjcJblaPUEenSX9FM4f_PA1rg>
    <xme:iRETa_QzRxw7DHjvPWmrDh8vFW0g9Q68I60veP3eqihegkjWAE7kseEvv9LrtpPzN
    qxtj1Os7L7GvvTWWrwNape795UR4Gs6zGhpluv12DAE9xlpa6RizMTf>
X-ME-Received: <xmr:iRETayVT9UioM15cvbxg5wOq8P58l182908o8Tj59DPw_J8Jj_q5BIEPOS2L0c-z>
X-ME-Proxy-Cause: dmFkZTGeyczMcu2haZvyDaoYicmhbRGkq7hmkvk/aZp2Jt8FbcEoKl31szi0tS/LNu3VHb
    rxHUF1nD7SE7Bmh5qYdn6aEHb8IncCDEW90DmjVLhjNBZulOf5k6jX0/z3YjzoUJarVXcb
    L3brIh8KY2l/IXuFAO47vI7VIHoqH4eXC+D6tPll+Fvwm8Hq9L/W3aSSAKgSuTq5HH1W/r
    frcbR9iIEldYmtLXvmxUDntwfBxmcP/fe2O1kD8FAqALPTWSXB7rdBzqcOLF+WChwrgTKJ
    d5rEeoe5DpYS8+pKJZ/CSy8Xkp3l5afHVdV/M+5DuM55IbAIeXbW+cKKlrlJD2VwAqNAIc
    SVbe+IqQkhuiKDcKBwYe7RAnIRTP7OGeZWdrLr/B8RJwX9nz5dv5loaSftC2jDZp5eSq7M
    95zZU5KyHF/5bgy2JxOddGG2mBQC8jfvs+VX2tsyzkIJHPP3l01ezk/0PlVPq0HzRztCno
    XjwEeDcHpJuOXA/AHcfal6tRxNG+uOIdWN1Nhh6aoGS36Ucw+AhrN/Wxzur/JB29N/R2hL
    pQNzUwJvWn4+El5KO/sG0gPfqUH/wbZfy14hu17AqF9sQyQYQ7u3FwAgjGTKC1vMCnJ9Hh
    NtlWNUhMylowejrkevUccPDIY5dnaWXjJqFkksdreRqELnD409wG8epwyhHQ
X-ME-Proxy: <xmx:iRETa7KLD61NBWr7Rt7I5ZOivgHgWA8nVn5n8Has7zHAIOqEKbD9aA>
    <xmx:iRETa62f3j4Bmll6o-p8BkH0S9Hm9TifVVETs-tS5BVYepfVnJoR2Q>
    <xmx:iRETawJsMDIItUcVi7QJhKtq_TgObiaDjf4fw6aDrygveGXBpRr_5Q>
    <xmx:iRETa9ignYmJBC6mpUDarT7OaAiLxG76dimYR3mtXjyjAfuVBJoOow>
    <xmx:ihETa7iKzOGDGIR2P_xYQZlyRiyb41caI5QwkS0pAPd1yBlm55c890SX>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 14:16:24 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: piyus@iiitd.ac.in
Cc: linkinjeon@kernel.org,
	linux-cifs@vger.kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-kernel@vger.kernel.org,
	kapil@presceralabs.ai,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: compare the passkey lengths in ksmbd_compare_user()
Date: Fri,  4 Dec 2026 13:16:17 -0600
Message-ID: <20261204191617.574966-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204151451.3533017-1-piyus@iiitd.ac.in>
References: <ksmbd-compare-user-passkey.20261204@iiitd.ac.in> <20261204151451.3533017-1-piyus@iiitd.ac.in>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The size check makes the compare safe for every caller, including
ksmbd_krb5_authenticate(). destroy_previous_session() already checks
the passkey sizes the same way before its own memcmp(). A later
cleanup could have it call ksmbd_compare_user() instead.

Reviewed-by: Ian Bridges <icb@fastmail.org>
