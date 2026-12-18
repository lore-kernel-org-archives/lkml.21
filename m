Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589373;
	b=phUP99uHYtdNICJqmUPBgAzV0c4ZcG/kk3i9d5xkyYMcZ5LjBnhQybMiPzgcnbQGRurF
	 hHNOqwGdt7DM8DHSP96R/tDq96+lfqjCbLvY92RjUBTjCcpTm14G6kf9QDP9wOIOljIBE
	 I1k1pcz53tHfk5bRnHCpz8+n4tJW+4lr+J00IRzZ0YOCBXF/a9drGNBY4cKyo79DCpVSh
	 NunHYpAa07c2K8lNosgqF80GS/OSKvHBJE0UHeqREF5ob9ErW9OZsTJwDsxWIoW+gGjFb
	 a6PXH/Z8rju+Phv81x0slbmtLNe9hqi2wjEqAf57Yuo22eTqJvXZjHZ+S8P0azhgmJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L7P4pPFAXLga6tOJPiYzYKLRKJniaP8CFcVBQk6qWwE=;
	b=EtgSobaf/9aRYvFLlt23WZitg0lTbA5NlNNoBgjBWZqSaZ7yaFqF0EqO7jsl1sm4YPsx
	 bmsAPUWLBjk34JNmj2IWY85PJe5T0Vg3t8fs9RM8NplisLyAs8+yhgQi5+VvjhW/kQOVS
	 aPapxFDDGi/Qa3YuRRgjfpLPgkbbWn7rw3kpP3YDVS7ThwV+O1Qjy473dkxhh1pecQtOa
	 l3kvUpo0Ai++vKCDomH/Te/zBmIoSp72M3vQ/bQXauPNgNxi/c1l4kcb21bTaUdR9v3Hj
	 0EjFf41eSWVRpLjQA11ozHanJpE8D+bmJlD+8X2sRZYvs+t+htXL5RytSmgEu/UZiTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oK7ghoVr;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5645A606A6B6
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5645A606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oK7ghoVr
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1832450a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589372; x=1798194172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L7P4pPFAXLga6tOJPiYzYKLRKJniaP8CFcVBQk6qWwE=;
        b=oK7ghoVrP/OxmTGde8Uc8pY56RbG5I45lQsSdXrEzjGy0e1gznZnhbQgUf1kt32Rwb
         y9whTt8jzStWm/jfygzQusdohR8IU6P3YHH2C56jLEln95ejXFew0i9Ypc66PN4i6AAV
         ZuxjQyYQHnZsKfpD9iDJ8ILRoGIFvEONTppQmsM9kQbP9DHlEZMrFTyFT9xyhpjgm4zL
         jkNWguLO3GS7ypsTj12EOcrUypNAjkd1vz11l+W7zyL8CXNnk5U6JqW7dHeEPvpgQRoS
         pnZq7CCy0bbAk3OoE5S+/zp9gsFYk7PJqqIn5XaYJ/Hqx2AR9LD3PgLKvk8RFKazVyXX
         pRvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589372; x=1798194172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L7P4pPFAXLga6tOJPiYzYKLRKJniaP8CFcVBQk6qWwE=;
        b=jN34qEi1JziOsdHwCc+g+IcOmD1MPFubhFwZqwKpcyNHFYTrw/xGIAbNzHg5veBybk
         IUz1TpBVareAt3DqrKWFPCa87ppxQXlg9ZPvjPUIeuWipOyCguA0fZHEAv9NeHDrUXqw
         k69x/BWRgdv6t/+1phWN/SLZ9RAyqrIzwgVyWXMHbg1YVNT2BylNpqRhUp/k+ncs2CKe
         7pgSiDToPad9bgHxLfZ4BQ7g9jqgSYxyqeyKfDT1YNjR2po0aTEvJXRT1OMlWyEZTL7Q
         a/2mPzNQAJmZUyYD7WUZFIT2Bu2fc2716WngrLfLb1eNNc01GgbaPr9VGu9FwQUCiA18
         sU0w==
X-Forwarded-Encrypted: i=1; AL+hErH0uAIRQbd/yb02wGAudTM3YCENM0Hgx7p1HkjX2ES4Pbeuy5+VxBWmprhl5Yqqzl7ckuTQHre9sIOXbwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFFB5Yk/EvOEXRd3woLocQs6xmV/pc+E8DB1zCLHLFgoBv9R+t
	GxbfiyaFEfjBsPNuvqZ27/OJ6aWeBPrXqqXq1Ko2Hh1a8tCiEzXq0+zR5usApQLH7Q==
X-Gm-Gg: AZFdTZf1UFG9ohFLgQMb3sflQE3jg+4O0hxHtcUtSSQnpC7PJSUAArLpnjaV+8aW8Tj
	OmxHN4fdxNw+I+AfbbO3ty1ypKGETAKoPtwP2m/NMPGRleDN5Q9t0AzKzBizRA1jzPNLmmHkjDv
	ob6JEOJzU9vlh6t7HZUzIbvkqMnvy8Vo8FUSFlnXjnEQc1HWtbIpi7GS7D62rIkXAHFfSDgkrBB
	Ag+rCWduqYy9+DZqgR6ipoCVrB39e0Q/g29riDvsZyGDw70qg02dkz7LAPUM0uuuG0hdzBt0tM+
	vn2gpuDM89tMKVhIaNS3fCDWMSLq9VPM+uL3Vl/5ucL/RjxE3/ZGEO1SP6xfsfDAMZqPZqafh/C
	lQpr1BqhvULFUvRosDxLsr4MvvLMTlhB6zW4xMkxDI6QKR5EvoF9dLGIUPhUohRE2D4tp30tB3X
	bhsWUWiwacGjYaoTP/joFCip2ijLja6YcwUPFHZ4Wciru3sBmAS3VIawpy28BRRO5J5Lor+fD+j
	GDz/KVaf6xVW3n9US4EDG85vqCa9IpHCoSjMGXZAsixU2GW090TGgtTdY3cZUJGl57msUVSHBbr
	3+ncKEX3eYuzjsLUxDB44t08MSZc2lTF4yuidzAuzNco9YzHciszDuY/uXTvJi7oLNlnyb6KcBj
	yfM4hXet7Xh4K6HfWOzv/Jl1WVE4JZsHnAzTtO5Dl9t/sciRZBM/H7vp5s1J5ONQTei6MYYshdv
	kJeBQwyVK1twpFCP7UhXQeMW0E4yUOkNYyUt9m8q2CR4NLzJx0mUIVIkNB1M/BtfcAZcvqcEIhN
	xFqhsBYcwQV9h0IuKmvG3i4IHqC6ih/0hD/cn4iB0c8slIi8LDgSWUn7DnL7qprv+W/Vvz4HQf5
	s2FSxdRTYzDuMmlMIJI6XgHIlSlrvVXhqac=
X-Received: by 2002:a05:6402:4442:b0:6bb:ea98:5111 with SMTP id 4fb4d7f45d1cf-6cb36342934mr2718855a12.28.1797589371673;
        Fri, 18 Dec 2026 02:22:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3891592a12.21.2026.12.18.02.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:51 -0800 (PST)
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
Subject: [PATCH ipsec-next v3 0/2] xfrm: set the inner transport header in BEET mode
Date: Fri, 18 Dec 2026 11:22:50 +0100
Message-ID: <cover.1797588978.git.julius@bairaktaris.de>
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
two new cases fail without patch 1 in 3 of 3 runs (237 to 599 packets
dropped on s1's egress) and pass with it in 3 of 3; the ten existing
xfrm_state.sh cases pass with it. On a kernel without the ESP offload
types the v2 cases passed without patch 1 (3 of 3 runs); they now skip.

The inner transport header comes from skb_transport_offset(), as in
transport and tunnel mode. For forwarded IPv6 with a Destination Options
or Routing header that offset is the extension header, which plain IPv6
forwarding hands to qdisc_pkt_len_segs_init() and
skb_gso_validate_network_len() as well; that is for a core fix, outside
this series. The segmentation of a BEET packet walks the inner headers
itself and does not read this offset.

I used Claude (Anthropic) to help write these patches.

Changes in v3:
- Patch 1: Fixes: f1bd7d659ef0 back; forwarded BEET TCP GSO worked until
  7fb4c1967011 (Sashiko)
- Patch 2: load the ESP offload module of each case before its SAs are
  added and skip with a reason when it is not available, since an SA
  takes the offload type only when it is added; print a reason when
  socat is missing; stop the listener when the sender failed; remove
  the temporary file in cleanup() (Sashiko)
v2: https://lore.kernel.org/all/cover.1797092914.git.julius@bairaktaris.de/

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
 tools/testing/selftests/net/xfrm_state.sh | 85 ++++++++++++++++++++++-
 3 files changed, 94 insertions(+), 1 deletion(-)


base-commit: 4d12fa4df5c15cebc587644e84b8f972874e66f1
-- 
2.53.0

