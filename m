Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589381;
	b=qvOS2N87lAUPSDNqS+UlVfMjjCNTKuK668ONpS66hBS5soyPpRiZc9gF5PG+8nh0sphd
	 jKKZ6L4S4yBOWQAAha8ZxSjcvYozmvzmsZwmAvTXrPwEAsm2a03XKqH11QvNvQyl7nJX8
	 p0e1FDhzNVPAPQhLZOeME05p6FKCjqQCxQjse7kbpXkBxbkdpB2w8tkgiMi7jS3hn66h6
	 fffG/C0vbkoyOMxewTBX6t40nJ1OQDFOST3jde5lb4Wzr/4IUH5zF3GqxarjA+0DRbx4d
	 +FU6bwY+d3NBoILcq/QHJbpRxyWqSPVjzBYmuIyj3A4qW8ZLrYvEHGqe4J4O3lsK56w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pTgu8uUbZkXeADKEE9OBq4don55Vwn9/Snm++gz0ymc=;
	b=yA5hNpxm6JKrH86WBubPBD88MRJmmhoRlnu4e09ItDZs9Vw/lOLDYQpElfxXSAohag4Z
	 uJsgz4YSaU6shsY7GTIRNtz2BSjHOvSilmooldj2l4OyRSrD3kGu1VD9ggmIrlIprI4Wk
	 IJAWDz7PC9IjUt8XpV7nXw0Ajz8vaq7d8xkfeLW2CPJ2JwD3K8Jco8AaDpZ59NgmMVr89
	 trgPKS9EqVj78CLRUn94xoj9ZDiQlbK2lpYRrPu/bh7nK47oxLmGf4GVT2kOxj5+H8auW
	 E7qZ5vmo2liGrGHc56+kid+2xFvCDyc+2B9WvOp8bAbBzxKO3P3pJoEW6lQWkOA62Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Cgymmx51;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F88606A68B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6F88606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Cgymmx51
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so2544570a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589379; x=1798194179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTgu8uUbZkXeADKEE9OBq4don55Vwn9/Snm++gz0ymc=;
        b=Cgymmx51Z7mq/rouhrrS4cwaLFtr17G4C53IuE7ueknTQPNSiPRsoM+FPOpyWycXTp
         +gpEwr1pYqU4B7JybLEH911SpNijrYn8BvgqetDby6iytmChzAXmlYtNGM/GUkoAPk9h
         O5Mo/ZZOtsVf9AAEdXwboW6kcegAF7X9aBUr7A8bdKFDhwZ2tebC+LEHEuL3a1QJVxKv
         3yxWBZQx7vTfAciW5f2BXwqw3amGGy4esIWbxa2pMZuZLnTX9I4PdtH7bA2RTWgkSlAm
         GP/23GWSKAIpHgWhrTaNsAnAXNBgM7Yfa9uAnezbukeOtYZXOVhzWWembuanJy9BjSjS
         5HyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589379; x=1798194179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTgu8uUbZkXeADKEE9OBq4don55Vwn9/Snm++gz0ymc=;
        b=ZAPCEwUwGM+3D4j72KIZJ4+04iTvlOoTvNbJcYwucn+qegYoIUnEzUmScdYhs6A9AV
         cxBEudsoXgtzvDCVF6C1+jiA54eR7wgLp5XblwIY//M20dvOZILoMdU9F1LikoiFhFqd
         Au9kg+GQbdSen8JVDkHzsodCkelHZf16AAU0dizrvuAQPsMYGxrcAdroJc3R++4JsJwQ
         V219q0100rRAxd1b6PUuiUmsf6J6q19oJY2vq3g6Bpv/U/Usdmdf9IMcKNlITxMtPCV0
         rXVd6qY+ZU2KQaUyUxNHx9yxvb+cDD9ErhP8ECe7npLAGoMQSeSlhdm4/sy6gByhqt+2
         rUMA==
X-Forwarded-Encrypted: i=1; AL+hErEbHwS08vQqPKa9SYCGnTB08ekC2cpkDF7QEDpATwddCHUQyHsiDyznf3zyjCG6iuD2kct1naqw61P6Kck=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq8rP4Cj5BBwFY8DYq3TQNubdmCuWoegSz17OHfCmKkcqJqZJm
	uO3LYWybPNzIYJlohBXdTHkOJh3AuoS+vgkPFV0+gen3sWGK6Me9Evzb9H/iIsWdlbCdJOxfGdx
	dQD82G4um
X-Gm-Gg: AZFdTZcpB2doC/TBs1SMPhxVL8OFrmxyZuNFA45uK8JmCy9W48F3xKkbRr3riHyLJLA
	0IiQRiY40uO3M1GKHD7jtkeY/uMiFd5nwzR5MSdddGfpXk4tM2qsZOz1QiUYU7LLj+0lWJsjPbg
	ua6STPmdrv9abyTk4caCSYus4G+wtEIxBescXLKfbopoQgTDkUdWHlPbuiEv1/sL1k48GJBu1sm
	Pgihtp4vGw9wh5U2Ib4pq6XJmPMkOlQ88fLtp9teiGykl+egM7PLBmnLjB869wjYiIlQtNFSyad
	xuGtQyPh7xJaZLesn/GNwwVKsuV98DKAkXh8wXdJrStxD3lchoYTwrtiGzLgMbVN6dLrheXBvU/
	2pIz8f9F15JnsqtXipTV44R4bLkGUqNgBdZbA0PahNMONrEyxcai6RtQC/634+pZFyfsb9KdtuL
	N9CF2EiOhN8ft3O0uTN13nZrTjNKY65NubgeEdoZUpjDswdtqvWr+4WVEGUvq5PrEAQ2UvJH2vG
	gbC33HXc7j0pP01ri21GWYZlAmUmwRIPN+7CrPQP5CZYxZd9M7mk8RxFWvtTHmU30JLumBME3NN
	CoE/fHW/cPS+KT42nkKis8K0wYyW0vJ+wDDlSf4BDHNmHicQimCkEOgNIA7/YJyacXTOq/4Q2X0
	Zf3BpQ35Ic3jid+6UnRTlaU+nnMsG2DPa2g2JNjrb9Vlvs6Z/UwQAB/7Rz2gmioRp6AZCVeOeix
	awIE22kQVza3KglI/0Q6Aly6IzEq2WEazV/h3Bl85dcC96eniU+nQ/dl1DlUkeYRxYjSlMd42j5
	wBQnxqw6LtW9scHU+K0WPAJ8GTQ8WiExCweByWzRLceyjFtC5ucaLh4VyiFs34P3ycRoyD0SgJZ
	qstI5nAmywH2rOCFH97ZqjEqxNtgHMDv37yXsW0ro/pyKCL3WMPJP9qr2A==
X-Received: by 2002:a05:6402:3514:b0:6ba:3738:aa76 with SMTP id 4fb4d7f45d1cf-6cb3576d1a2mr2942346a12.28.1797589379106;
        Fri, 18 Dec 2026 02:22:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm1587666a12.11.2026.12.18.02.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:57 -0800 (PST)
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
Subject: [PATCH net-next v4 0/2] net: dsa: tag_8021q: undo failed VLAN adds and a failed register
Date: Fri, 18 Dec 2026 11:22:56 +0100
Message-ID: <20261218102258.3270851-1-julius@bairaktaris.de>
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
dsa_loop given the tag_8021q ops and test-only error injection. v4
changes comments and the message of patch 1 only, the code is v3's.
With v3 on net-next 82560a7ce5dd, 3 runs per case, all pass:

- setup of port 2 fails: the write to dsa/tagging fails and rmmod is
  clean (without the series, on net 6902a2bb708, an oops in
  dsa_switch_tag_8021q_vlan_del());
- register fails at the CPU-port add for user port 1: every VLAN the
  driver added is deleted again;
- a bridge join fails at the CPU-port add of the bridge VLAN: no VLAN
  is left behind, and the user port is not touched, so its PVID stays
  its standalone VLAN.

Changes in v4:
- Patch 1: the comments in dsa_switch_tag_8021q_vlan_add() and
  dsa_switch_tag_8021q_vlan_del() and the message say what the order
  covers: the ports of one switch; switches notified before the failing
  one keep the VLAN, which dsa_tree_notify() and dsa_broadcast() do not
  undo. The delete comment no longer calls the CPU and DSA port walk
  reversed (Sashiko).
- Rebased onto net-next d3b2e59b37b1.
- v3: https://lore.kernel.org/netdev/20261212155523.2509590-1-julius@bairaktaris.de/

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

 net/dsa/tag_8021q.c | 67 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 48 insertions(+), 19 deletions(-)


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.53.0

