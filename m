Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676702;
	b=eFdOGogblETytSTK1Rtk2QE+5ZNMBuFQ60pbJqVsFvuwBZIQQYu+lXj2N2Dr729gW2cO
	 U9LAR6xGnUtuFNuTlZLJfxelpHf9SVjE9OuP3xZrJx/UNe7CB4X6vV6v0BF+DA16HBHUG
	 vWSZNH81S/pIOzVqkjTnfnKVq8jnjxiZvU6bjpwaw/aiyGWvsx3UiEf2KQ/24zndV45yc
	 tG+5quOdnng4CeJNN3iS+iwGTexp/ySRcMSTocXErPvm+dBPTT8URsSxwH8BN2DxOQggI
	 pRdXX+/lAvcF/qI4ty4MqtFJF3J5oXQeEkntz7Ela34zVMhVWDsFnuPgvyOA/dHjsew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676702;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fqb5POeDEkQuxNolGdBKdojo8IeNdCkbCtGAgYrjb4c=;
	b=HIn8JRISSBrbW1kxd2M4s2nVPkxwglLqrDiu1lY+3hqFgcWFJzcvEsyslxZnJYpCb0+F
	 2KRAMunwtd8oaGA56+2fWtwEeQiOiRCHaSyZXoTPA6gCSqb+4NkNfRdi/9UrkLSDq2AMy
	 GVQghEi5QVeUVAoKpmnB6rjXkcths6uSPNkESKjBZ23z3WDwaAQJY/5ddw1fjEzCKoUjj
	 kZDq3UuhJx48JyUDsjIW/zaDuuS4aovthGBQv9tGxoMexLxjqwlccN5uCTkdBwJaQuwVf
	 oOYL3P6AvJlD552BuaERMIySc315tbOUj2YdMsvThQoA47uMAu3Z1m76Qz8TFhXL0xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=UF8ZGcjm;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=SJNWjidp;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FC4606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1FC4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=UF8ZGcjm;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=SJNWjidp
DKIM2-Signature: i=1; m=1; t=1796676701; d=talkjune.com; mf=PGIxYXVqMnhq
	bHh1aHp5YWNlNHFreXNlejRuaXlqa3Jtb2J5eG51Yzd2YmkzNDJqYXl6c3FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:ItjrkwYSHPmnQ+XBJVZVULfX+M1bdSUv3TiJwAr51O5/T2kFKDwx
	Roohch4jmsOYj8ET7atcU0JiT0O8XChwfUwyq/sZDxb3SA9D9MX6Q3zc5zj3CqiaUEFQiTn7
	sWzVphZx4FE0+ST8k7/aC/pOI9AIYZARR9Ei/tso8h4POVAegPDkLKM5sj8KsxvLSPiGjTXL
	U1lppBoCT6DEvYHitFGR3yPaOqSCkFfgcau0I7qRChnPFT3ko++O1i/v+9Sh85uTmyRI79NL
	VDvPnDFCmntJ8wttQiqXuZA/BV62oQIJfzObBto5kSw4IpIGXZnbR0lpWiEbROOijccAxpD5
	jw==;
Message-Instance: m=1; h=sha256:t82wpcnAlfJbM7exQcA3FxJ4n+nlEqlp3IK2YsJB
	9+A=:fqb5POeDEkQuxNolGdBKdojo8IeNdCkbCtGAgYrjb4c=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796676701; x=1797281501; bh=
	fqb5POeDEkQuxNolGdBKdojo8IeNdCkbCtGAgYrjb4c=; b=UF8ZGcjmiDJvvdp4EEClUn70WjJ
	v8yf/YMnowPasN4hrS0ZsmzEP/PTKl0pkqnIR0+G+l3Zi5+iMOjag5pov+UDM+gz7is3BFf+EaN
	EMDls6n52VBvZoZqORC9bG3MqdUivRh+FzNYC7U8z5n/c2KIfQKTR5a4mc/UJTemz7jtRcm1Na/
	dXdWgBx7rQ3JrZb3ECI44rkE2z9n102tUoq3N0PDM0/ZHYUfq4FLyrjcnJj0TzvwLvoMNKx0Jhl
	rFPNYJIO6YdGiiMi72j95UUYva3Wp4HOI7e4UnqyknivBXWj/nxjsdnA915qJKnOaF2bePrwDnh
	IaepvnqSGcdZdDQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796676701; x=1797281501; bh=
	fqb5POeDEkQuxNolGdBKdojo8IeNdCkbCtGAgYrjb4c=; b=SJNWjidpGRnQlVxNlRqTTgvjINg
	4EM0aIOZuzcVwB/PFxKrqCMl2CLNh6ZlX755r6DuZfG4XYVv25+bMT+dma9CTOx3KhMYiWNCRME
	ilmvm3i2j4eGFW8oXjjQcOqdBtd/whIPqx4X+umPQyt59y6QPK+j17xaf7oSEIOHPBRuBi+EpEy
	PWRQvukROKSDjr168caDkrzyILJi2Bv1bRdMAmhOL1NiTzX+0aQt7sUFRRoZ6bnEy2MZRmuZ350
	y0J24estBrN2kqVRIQHlSMPaetoxxdXVLMarGfljqJcDzPeB+hSJDQXoPm0GRY8zEeJsjrKCM4K
	qmNYgrkmEeKKjBA==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <IDPGGBvy3PcrAMkK2XCMWRL0XVkpVzy3fSOa@talkjune.com>
Date: Mon, 07 Dec 2026 20:51:39 +0000
Subject: Re: [PATCH 0/3] hfs: fix writes to b-tree nodes larger than a page
To: "Viacheslav Dubeyko" <slava@dubeyko.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjnu@talkjune.com>
 <e2914a3111777fbc7cabd6e4aa9ddb68f0418017.camel@dubeyko.com>
 <13C30uJftWBGcsLXeedCzRVIfMjV8yaRbGM4@talkjune.com>
 <e8e2a29dbdfd93c7ad01f0ea1fe262567c97a0cd.camel@dubeyko.com>
In-Reply-To: <e8e2a29dbdfd93c7ad01f0ea1fe262567c97a0cd.camel@dubeyko.com>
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

On Mon, 2026-12-07 at 20:35 +0000, Viacheslav Dubeyko wrote:
> I'd like to have the KUnit tests. So, please send the patch.

Sent as a standalone patch on hfs/for-next (also applies cleanly on top of
the v2 node-size patch):

https://lore.kernel.org/linux-fsdevel/tRHvNuoAiBLt3aKUarIP1sTwJoGpSBPJHRtP@=
talkjune.com/

Thanks,
Mar

