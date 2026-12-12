Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093001;
	b=Lw+husKllq4c2fvOtGNHh9+aAgMsdDutEXZgp2VhGUPu7p1bXv3KKd1OdsErGGXdW3ki
	 au9cXFaxCFj31XDivHrVvusrx2Ypy2LjZIt1AS/UZTOzdG98na13c4Th85gkeLHWD1Y62
	 9xwPhqqIguYp/cMLVllFFs3qAYtmC/05sI4sp6rn//s4veCIf/njNZ4seWnWF13XHHSHI
	 kpiPTQ/7GqH8iXMUvk+MM+kKoqivUaPhdzCPmEsUKKCTUKZV00jXxqRSfJP+sby7y64eD
	 hNNrHq1oFj9h851zteFPsqXrp1TYxj/5txU71z0kmaJG5+Kke1uu/rNcvZJPHMEnqjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OhGe4E6OR0dhFn/9jfR9q9ShELFw33ApsgB71fGZMpE=;
	b=3XuKG9+4eMhZxIXsYq4cpIWHTZiJb+Oz7NkFWTWQk2v8juqdZlOOgUxWFyjGsHq9z28W
	 8G0qMO/sWs+edDNxi/wBUltDJNszAuzDco1s+t6W/6lonpvnGJHuZP6kh2DmaVIQrQj5g
	 GPlqRlSFPp+WQ9r+t8UUtf7Yo6ZkY7H7JthhgDekyb79WAsF9H1DpiwhKNLSKudsoab1O
	 kj3VDN6313cHTzcn17rhS8OJptvt238xGlvU1IYD8sAo1lq+SbsHXH4e5a1In+AIMZCI+
	 R/Cmube/4X4X7pfSeFCToTya+m3EsqTFRSaZ1X/Y1Hd/s2T82iA5QsAMi2sc5BoiLog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QgNj2gv2;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF94C606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF94C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QgNj2gv2
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55410acdb0so277676866b.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797092999; x=1797697799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OhGe4E6OR0dhFn/9jfR9q9ShELFw33ApsgB71fGZMpE=;
        b=QgNj2gv2TuKDXCju5YKM/t3TlhJPoi04pIFyqWkQ7U8WQ7M2O4JQsSWyfAK4vn5y54
         t88Rq6c7exNTVDe3taeM4uE1eExFlCyvp3D49Pu9lhcHb3DLb0GXZveeYhfwWBek9PS7
         2nZ1ybdDmI4voYQ+HSu2pMbnO9a+dJRgsSm9SEtCYSGro9dlxzDlt2dg+DY1Jk/HUoUs
         wwE+HP6Ny1g/CbvRah0IEMF+zEO+1K3zqu0INjDVS9f7JBuqIwMqFOiwjF8A3kKMuZ4e
         RicojKRIgok3fbtPW1T1ZRK3vrqP4VAjHnKwehDzeMRBpVM1pIyAMFpcYd+T3qghOL5g
         wLyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092999; x=1797697799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OhGe4E6OR0dhFn/9jfR9q9ShELFw33ApsgB71fGZMpE=;
        b=EWUbhHizNzQRIUzjWUvyWxudIET7ZQaaicsaDF7SOSkjrutzNBvYtUYZ2uFpHXF5h2
         xcL50bYilFHaFBSMywVvqElI9b2GYv1UGXA/F0s3NwC36daX6otWEUHID3+TH6iu1Rjz
         ijM5wihA8wjCAoY5i7MM63oOLqXk+pE9n2+fPcFYNYEzhF3SXV6xCq5bgPeaawtINgkY
         rDJBgcwXEOTCTbAR/IgJYVcMBDVt53etLiNbv5FLRLqhlmDMKQXBVGypoSDQ2o4W8sM5
         3UpF8F3ZdrHJvvGeseA1I9y6PQ4tHkYXkWhj5H4ORSm759J04W/o6CwnQgKVOpKP8UvF
         N5Zw==
X-Forwarded-Encrypted: i=1; AL+hErFNNdJlyNsRvpUjbktLciC3wYpXQwMvDp50v9KdVOBXQRdaWHrfxMkW/mIvDm+5+00Wgqo1hAbAz28vNWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7YGtTaP2WX6FxKEXo+opR0vrmivZCKx3Ay6d4jpxcmRdW3Bl7
	bShLU7WWeNLovEOvI0UfakfL65uLEpPiEHmCosgClnThxmVm8n0d18aYW5hYR86qWJzKTlrZ5JW
	LW5I02gNM
X-Gm-Gg: AZFdTZeWdy45ly1AGnGv/Eq04vQUA+6kkoOJxqShJwDjZ4zi9dwXwrH5TEuZVp+Gyr4
	L5AnK8YD30cQeUAPcDTQhSsIaChJg2tocHLDYQlKvfjCYomVKXWTOrsLr36yR/VvbkFaOwc8mpW
	7p1g9RXNC2yNXPP04ieuErcE1hUEOLcMy9BplDiGKEfsp1t3NTZ+0io2HQavFe+ZRSQ+mtcRQxU
	P6tYBzfkLd+8Pw4tBpY8kJOHkZspuEQzjxT25APmXqjsK2bThqWP+ZHKUfG3mjZpQO2zf//8X05
	L/4+Zj3yNlaApV3Pp6qmBQsM83FLJVM52etceR+bH1Geig3TxO+2IdH3kaidhgJydKgXXm19DmQ
	Gu2+fRvNHJ5U+7uDwDhblxgqcAM+t/Kw5kSZ6K6GBe8TOenZesx0KqvovIdtsP9n0G1zfesHIrh
	9DAqBHOai7t0ubldthfkQz+e5jezVA6PWiDd/tBteoeBae9qY4Vd5TfQr6b+7YN3mcS1oivJr/3
	oecs4Uhw54Qwc+NaJ4HKCjTc2L1DS+VCud/v/DL54B558sp9dvAjj2mO65M9CpSbJSiUdFO3SYw
	1GLHusrU/+5dF3AbFXUU9nnT+hdCxN2N9Mp2BzTLVDp8WVLBPYc//UEZ280gqe9KlsVL8TF1pl8
	6rr+ln4olfwt9s9Zsl/KF3Zj7DlEBYBTyjM9Ay6AJthYIxZSWO8WG1iH+oFogXd5WuNdsTFUYng
	QLmnJcT4hJSuRyiEt1orLNpvpahjH5PGqwOEs2uyhYroyYqb0zMUyt/prFLL8mg6XW4nNeKP67z
	cUMQv1rwfKPzps4JymOgS9MUqCmYEcCkRI+t4tqjv4thmeZedJ4hcP7Ij0VxURgdVqNgbA6FfNz
	JPaZSZ9I/qU=
X-Received: by 2002:a17:907:1c89:b0:c55:699c:f193 with SMTP id a640c23a62f3a-c55f3c22cc9mr82814766b.48.1797092999391;
        Sat, 12 Dec 2026 08:29:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55f07459a3sm63919166b.5.2026.12.12.08.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:29:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Ilan Tayari <ilant@mellanox.com>,
	Antony Antony <antony@phenome.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v2 0/2] xfrm: set the inner transport header in BEET mode
Date: Sat, 12 Dec 2026 17:29:51 +0100
Message-ID: <cover.1797092914.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

A BEET SA drops every forwarded TCP GSO packet that takes the ESP GSO
path, with an offload device and also in software once esp4_offload or
esp6_offload is registered: the BEET encap functions leave
inner_transport_header unset and qdisc_pkt_len_segs_init() drops the
packet as SKB_DROP_REASON_SKB_BAD_GSO. Patch 1 saves the inner
transport header in BEET mode as transport mode does. Patch 2 adds
IPv4 and IPv6 cases for it to xfrm_state.sh, without an offload device.

Found while chasing GSO drops on forwarded tunnel traffic. In QEMU on
ipsec-next 4d12fa4df5c1, with tools/testing/selftests/net/config, the
two new cases fail without patch 1 in 3 of 3 runs (180 to 413 packets
dropped on s1's egress) and pass with it in 3 of 3; the ten existing
xfrm_state.sh cases pass on both kernels.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- target ipsec-next instead of ipsec: the bug was reproduced in QEMU
  only, not on a real setup; the Fixes: tag is gone and the message
  names f1bd7d659ef0 instead
- add the xfrm_state.sh cases (Antony Antony)
- name 7fb4c1967011 in the commit message as the commit since which
  the packets are dropped (Sashiko)
v1: https://lore.kernel.org/all/20261206230503.627379-1-julius@bairaktaris.de/

Julius Bairaktaris (2):
  xfrm: set the inner transport header in BEET mode
  selftests: net: xfrm_state: test TCP GSO forwarded into a BEET SA

 net/xfrm/xfrm_output.c                    |  8 +++
 tools/testing/selftests/net/config        |  2 +
 tools/testing/selftests/net/xfrm_state.sh | 70 ++++++++++++++++++++++-
 3 files changed, 79 insertions(+), 1 deletion(-)


base-commit: 4d12fa4df5c15cebc587644e84b8f972874e66f1
-- 
2.53.0

