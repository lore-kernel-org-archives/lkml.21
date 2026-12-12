Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090926;
	b=D9uQpDCYyNEpeIXYH4nqNLl+ry8qzpxIPPvYR29sNIrNQF4WHiktBZrc70xUyUcW0Xh4
	 6AF/8lEe69TPLSDd9xbhAGDZ9DTffwbvwrx7l1LzzgilIq1oL7bqThWo8MqLRbJzvb83t
	 CBzCRScSmaFekXitaHbpM9xVtwqadejLSpY8sVxrEwxNuNmjA17GRqZdaVLngWOEBuTL8
	 AKLxpdRYdyRZ/hqogEzS/WsAENKiWJcJgoInw8A8xFv3WRfZGYgqGs1WCqRPxwNYWZ56E
	 2TgrxX7FI8ck5Wsd41fS1Wx+6dMcb/90mZ6UOwBlfWQSrrJUEPsk0TOzubczAZo7rUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xJgoRsSDciKGTQLqHyRAoRjmVD2oHzXea/TKZpGzJao=;
	b=gL5OeSZ1PuiZSLtVYuaBZ2/3Gw6gN3pb8EvLoAoF9JttD1t/bFrcBFMzYQO1t86Tc4ZC
	 P/PriwgJ1fnwimp714l7dYRfp5IjiRdA84Wa7i+PuUOaPOSkMte6dmkWEipVid3Kc42ng
	 Yrdt1wkN5cYuZRahlMj7uvx3RA1vuAQyiuJNiqgZUmual8v0VRmJW7JvQu81U5C+t51jn
	 EG3TwlAji7D460dytdXCkWnwxyfvwR103PBmi73oTkIKXmzGvj0pMuYroPITOxlMN/eDj
	 t2++/5gN+CDPb6uxBOXaWcAtQcBA0wGcaGmnB3rN9fslACH93yIUxBhx7IR3q3tXZJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DC3RKLiQ;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FB7606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1FB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DC3RKLiQ
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55e81a4f7aso154893066b.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797090924; x=1797695724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJgoRsSDciKGTQLqHyRAoRjmVD2oHzXea/TKZpGzJao=;
        b=DC3RKLiQAVFM2qGLlcTw7MU5pIkiBlLxWzc0nT5cu+iolngfOr05BxV8f1g9JEdg0W
         ZX8QJYFg7cJMJhuVg0nr8NtaGYoK08jSLaAKu7rAdN/BCnhDV14eaE8IBwJsQ5RPm9Fr
         6YUwCEVIZAD0XiHDpWtwUIl6V9quQo8ZxaLdjuDUa28JW1RULRwliDnqDicFvGo8StFR
         lOM5+H83izD9/LgpckkCjPjnxNBzMiW6+PY1eLG6ytxgDTclx2aQOe2fF4mcITBITwBj
         qT8/qVZHjY46Xx+U8YUEOKJnxMl5HmfwINrDTKCcG7GkxgLMiNwPIdBm9+59xFHnafXF
         QKOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090924; x=1797695724;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJgoRsSDciKGTQLqHyRAoRjmVD2oHzXea/TKZpGzJao=;
        b=Nh41LjbEey+lHEl6ThQxOHbCSNnTpC4ZFTcZr0s1Ix87kgSvU3AWcg7WNiHC8V/xpP
         Dcsuo5I72uxt5GWkCgmCYUyxFG1gd62TFY1e7Q9gqPEPLL0ZJJ4GEIkS6W1C4O6Ucp6J
         Dd+NwJm6E8sVqEJsHwRm58MBLXnRVtxUnmPvDQw15pVAtPJ+tD0RaQde9iadL3E9G45l
         YBfDN5VQg87xBxgRcgeNd1ynxvq2gLHarN44xb/FSg59TXTZzCNpVjNhVToeSnimmSq5
         YpkjdFI5CLp8VTum4a4V7XGrq1GZPvfkTudEGZhjsOSJY6sWJUBBjxbG3Y4mH5wn6qC/
         l3Xw==
X-Forwarded-Encrypted: i=1; AL+hErECsqC+huiMr+FWs0S4WwYE6EsRFujxVP5xjTZFJ59PfNoNFkt3qYHqAGBbz/mqh4JBiflx9Yty645nYNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1L4irSOSZyPIrRqrjy9EE1IRY+4FDn6nwLIuMKfZY2vTyQh+S
	cw5BcyhBuZ+Kwn0enPGTRfgtCFc5VYoSkpoqU/6d9NdgCLe4V5ZPe3H7BGpdydC2tQ==
X-Gm-Gg: AZFdTZd3mg+R30kNbLTtBw7I90jNjZJZMISqGdGWxQVormqMmXT4RR2c2K46ZqP/sgr
	Y3cdKEyCGiUDspGLkXq3SVMmOEO8BaSnfGsVk0wy0Z8+3s1CUlVqKeeC8cxpeiZGy7gPb6zARNW
	k7RHH49CG4yNBuRihRVMpz6JNlgwhu8ee6+I0c8Si8ABL9FJIidhEJrkpZQb5Wi2oDd3WmUx2fX
	7kvJxAoQAMUZKlI7e9QIJKqLrWKLEM3ybAyESVOe5JwUOPEcsaBIzR3WijrERpprDnFaIhdlIk9
	IsWLFXOJL9AAFmeaWhdX1KxUfxK5UPAcuvbxmonRh3zQnaHNYtJpuYsqr3YV6Di45KXfU4SJxQF
	MRbBos4H+4npw80k5eT8Mx6ibHz0EW1jVuZD2hpmJLS+JZMGg2jU9UM5mq7cQ86AAo+zPzb0XOR
	UV2XzHg+/qVKmJSwRUev0wGyhPUrdl8u9+bmABTbCRkFBJkLPrhrXKuuxTxS89ueU+7jEQ8bTR0
	j2ndIL+e3vT9uuTY4+VpkGOD604TzTbtBJkZqCyWWMItlUAvDqqm22c34OE7FCj1J64cpPpdM8S
	pN9ELAm4JNoLmRodwInBMo8jXYl34bpkqTDX5jw4N4O5U/hBTbwkVTJ+vpiNnQiO9X4KikCvBG4
	l7tkjp09bp1og2T3OQye0nUI3kfmYv0EmXfjfQ1ZXCnkrYKF7jalmzKMBci+jl6AE7JTZWY+C1n
	ap5L6Md5q4bCYwS4e8rl6RELcCj/m+CbFVxBthS2G/9QhFI2dbP+0uLzzGkERgtV6oyJUyYf0fa
	BZJpiQNpTdfSdBpDgeI1yGMlG6jB6QWH7VESVfKJhHRlQzPpnU4JtZ76GKLnUQxcO5fEQTh6sSf
	w8/2Aksqv04=
X-Received: by 2002:a17:907:394d:b0:c55:9a54:405a with SMTP id a640c23a62f3a-c55f39d70e3mr79973566b.40.1797090924235;
        Sat, 12 Dec 2026 07:55:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc93f2sm200308866b.81.2026.12.12.07.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:55:23 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 0/2] net: dsa: tag_8021q: undo failed VLAN adds and a failed register
Date: Sat, 12 Dec 2026 16:55:21 +0100
Message-ID: <20261212155523.2509590-1-julius@bairaktaris.de>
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

dsa_tag_8021q_register() leaves ds->tag_8021q_ctx pointing at a freed
context when setting up a port fails, and keeps the VLANs of the ports
set up before that one. Patch 2 fixes this.

dsa_switch_tag_8021q_vlan_add() returns on the first error without
undoing the ports of the switch it already programmed, also when a
bridge join fails. Patch 1 adds the VLAN to the CPU and DSA ports
before the user port and undoes them on an error, for every caller;
patch 2 relies on it.

The register bug was found by an LLM review (Claude), the rest by the
reviews of v1 and v2. They were reproduced in QEMU (x86_64, KASAN) with
dsa_loop given the tag_8021q ops and test-only error injection, so this
version goes to net-next. On net-next 82560a7ce5dd with the series, 3
runs per case, all pass:

- setup of port 2 fails: the write to dsa/tagging fails and rmmod is
  clean (without the series, on net 6902a2bb708, an oops in
  dsa_switch_tag_8021q_vlan_del());
- register fails at the CPU-port add for user port 1: every VLAN the
  driver added is deleted again;
- a bridge join fails at the CPU-port add of the bridge VLAN: no VLAN
  is left behind, and the user port is not touched, so its PVID stays
  its standalone VLAN.

Changes in v3:
- Patch 1: CPU and DSA ports first, user port last, so that a failure
  never deletes the VLAN from the user port, whose earlier PVID sja1105
  and vsc73xx do not restore (Sashiko).
- Patch 2: message says the failing port leaves nothing behind on its
  own switch.
- net-next instead of net, without Fixes tags.
- v2: https://lore.kernel.org/netdev/20261206083139.1730290-1-julius@bairaktaris.de/

Changes in v2:
- New patch 1: undo the partial add in dsa_switch_tag_8021q_vlan_add()
  (Sashiko, Willem de Bruijn).
- Patch 2: err_free comment corrected, mt7628 named (Sashiko).
- v1: https://lore.kernel.org/netdev/20261128185520.852955-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch
  net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register()
    fails

 net/dsa/tag_8021q.c | 68 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 49 insertions(+), 19 deletions(-)


base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.53.0

