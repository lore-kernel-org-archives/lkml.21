Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283326;
	b=rpAFQWNvNxHLr4EN5/iiEBHbCKlCJfAlknv0RV9b249qVkH84P/w5xBkc7Cs0d0l3Lft
	 e8yvOlt0XGdIZ3VkhEjeEHvZpdUJAwzMElScQ++CpZ0PwC2kdGeeoN4k+qj1hU1I+p281
	 30225B378V804IK5kMxi41Frv5ES7RvqXc33qavHXfpxkJlpwudRG3o7cqbl2cWqoX6Qq
	 j+EiIxSgQCx11cEWomXtMZDdpuN/owyO5OcL/fASnwc17NxLvx/63ijdNKcOdSeHzX/7E
	 LNvA8B1MBTAdyywjgDQcse6aP67CT9+YBykkxHdGfXJDTzW+X9qNg0//PKQYm+fh/yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XOUgku/7D67aogmxfwaS1sFs0Eek79ayZKUmBT4CAJ8=;
	b=LfIbuioDZok8424ZNvfWu+zpzcE+8cCoVTjkK5j/rftPTdvYYQ5BU5UDAn2X9rAlX+Lq
	 9TjMjDDL46Dy2MoQ1TIuetkPF0GF0yxE/kN+rhCMdCdXLgYVvexTDAtNQ3CMOJkLKHoEW
	 ew49QDXVjUnWehUsJghDwJqYiQvHnibWDCFXH5YbHSQRxLDKPv8TO/VugzVGNWLDEXuzI
	 f6ZOXhPz3+W8ACeltLIItPCt/bG7eywTE/PmmN6vFCgdnO7Mlm9dIqPc0l4IcQTCAXFHw
	 xChkDxjCXxWFFhmmV8+8cVe/lXJJO1f4Fy9N9OgvcMag7TwSNUoo6ExnzK8O0L5xQ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Ls5zNjes;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E7B606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14E7B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Ls5zNjes
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so5567807eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797283325; x=1797888125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XOUgku/7D67aogmxfwaS1sFs0Eek79ayZKUmBT4CAJ8=;
        b=Ls5zNjesloRHBbFUv8a/L+0o+mBUl5O4pTURV0+paBCPG48qE7sd1FbFFE2/EXfoOU
         bPM8+ebZG6XGyioJUQ8zuYCn5OQjecKXHaNDeNJpV8mw3w2uFGshM7VQlKa9ug4gjJnv
         vqqO1Hm1bb8C58u55S4gRYhfm+yGW0/Wh06n7liVH1R6yUhnpT/3VeG25eG7oe8KC8Ms
         /x+ReEnRzmpf4o8QEZqdaiEnbOL+nM/ygLBuCsVL4suho2QD40yIHjGzaPanZQP4FTdd
         yqnCbAYi+opA6yISMqPNnEvSbjKtWcHPnUklCOXZEpIhlZ9/57BMFg6daMsQ51gFGtoR
         OYPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283325; x=1797888125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XOUgku/7D67aogmxfwaS1sFs0Eek79ayZKUmBT4CAJ8=;
        b=FiRiN6bxfmOQTsd82ASTspXjriU5ZDXUA2WTi8OBBdrxINstpY5xDhr5RitRTNJDnw
         E5AXXTMk5OZOhmJTaSMVYNCx12utd4Cb4gpTG7it47A0cepTeNMgfjGdFeLnRbLxgzcC
         PTBJZPpjh92Sr4qhexEPPeNyHQpumHySwtEvDc2u8xbp42yuF05iORyp1YVOz5E1dKCT
         yYmMzri0cjak0D3ODi2YIyjeyGnk/OndLJeo3EFJ/fAs3dIm1ZXZYZPDb0+R7u+AIijS
         2tnRsdwnxKS7gTQ26ls2Y+7Yq1k6nrNfWg/b8K7qnu3Ip/OBSPxJTLg1OiaCmJEs72M5
         1JYg==
X-Forwarded-Encrypted: i=1; AL+hErEcjRuh2IblHcWXwzpsLQnYb3KefM+zDO7Q/6MYylad7F4sAPZbHQdZJqGW5jvdA7L1sjEOEXUXrRXMOz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGscwWgQhU/bOqsYNJCVcwz/QFJmemLv3Wd6baRuaOss7hSUTwb
	NoadLK9Fln1A7CGzAZP8a0jBHeBwJygRjNO1+jOLA6csxS1HRY0VxRaaVXzRJdQ6SVg=
X-Gm-Gg: AZFdTZewAqrLIYSs5Y/LCB5mDdJqPAWPw29AjqB5DmfXVXvQlnLLuIAC9EzYg0zwq2S
	YxkSUHFiirqXfGs2XNcUH6Oa+CGyjqptagK7x/E6gVyfpKaIMmVYZxtNsXjt1PdD38Y3EfQPEgz
	bW4gbyuVggDbUspcZ561DyftwdUbWVYAhlbL1dVEMVxnNnQgokOZAV2NUy4y/TMSVJQwww7EM4X
	sKNfpunF8ANp6DVU/efIa1dE/Cn2nvepUfwCdIqAEBqMhMKoo9JOqPK5ig+Fp8uNeFz8WEpScQi
	TT0gKKgbeuJxk8H37lOw7Qg+ltXvHioYr6sDNhlq5ty3aJpoV7ldmA0dNJxnK5Os4zN6FERslFm
	X/HLTDHP+Dv9jm03l2Kq+FJkEs19x9Wf9u1EOyO4OFHwSgV8+W8io/IY+FLhAQlno6m8Lcmr8zp
	k//ZwmqBdG/eZzKKdqUvp+9mXpmaGttLQV64X0VFchFFAJy6o+525gNcJbSNUCu6rSDnAqEKld2
	Las0pIZfAmBdwMSwrCgfb/nCDHvT3TOJfUSgmx+fXDaaHC3Sek1NN3EMT5KyT5r22GOri0PYHt5
	LiXqHKlha8WpaYAtuqxR2EAjWYIN56l6/Zi3MYx1ABnpBcijCXhDbyqAjNJ4skY/dsWgpoPpjyb
	yETqh4/Tzt7CcR0z513kRGemBMNI=
X-Received: by 2002:a05:7300:b505:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-389f63c86d1mr9909263eec.17.1797283324834;
        Mon, 14 Dec 2026 13:22:04 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm33359968eec.4.2026.12.14.13.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:22:04 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	willemb@google.com
Subject: Re: [PATCH net-next v6 07/12] amt: send the AMT gateway control plane over IPv6
Date: Mon, 14 Dec 2026 21:22:01 +0000
Message-ID: <20261214212202.1962680-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179627240022.3146.8274048803110548214@kernel.org>
References: <20261202043200.286260-8-omar@blockcast.net> <179627240022.3146.8274048803110548214@kernel.org>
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

On Thu, 03 Dec 2026 04:33:20 +0000, netdev-bot+sashiko@kernel.org wrote:

This is deliberate, and 2/12's message says so: control messages pass no
netdev, so they stay out of tx_packets and tx_bytes as for IPv4, and a
drop after the hand-off to IPv6 output is not counted in tx_errors.
udp_tunnel6_xmit_skb() returns void, so amt_send_ctrl_v6() cannot count
it itself; the only way is to pass amt->dev, which would also count every
Discovery and Request as a transmitted packet. A lost Discovery or
Request is retried, so I would leave it.

v7 adds a comment at the call and no code change.
