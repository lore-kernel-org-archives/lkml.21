Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795927817;
	b=37bN362h938F84tYMHQ4QH4SLxTdqD1oWKEqxLnTOWxVOqh5/aLj17xUurKeigpZhZpB
	 +DcElnsJuCKrDUvGO5NjJlyQMnSKm7HkEE937Q8Ncgbt/V7Fi0hCuXKpkqdgVJEBvYVqN
	 eIuV/mfm+satlCIbHlqPeqrhfFZgsMH72PcNGfdLwlqyXZ4kgU2qvnkMfaTZCgHbmk65q
	 gjxE4v3unosj3Bf4LACVzDa2ocXw/qaSpZ6exah3In6EcWs2AA/eaLIYvTBMbPo/b+AbY
	 163ZVkhN73uG2/+u489N5mipOJpcWVQr5/0RMyZX1YENQ1Bp9xtI4v3gZ/n9B40DDHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gbrXwQs8XUqOqQsXAOf+RdWxjtot3nXgdtzKGTEtFjM=;
	b=40SRFEGU6mEB9OcaxRjqZ1PSdeYc6kB99xBkDr7g11QRCZgJ8iO8Onbz/dA+k4SfGR01
	 WzEsXFgR63hYQWCTBVC/Y89f6bzUvdyfEvjW4jITjpCFBKNvxX21WNx2DvyQLOYpkOXIu
	 irdPyF1bn8bfX1LTpNWZ9YrBLkN7/h21dSWrzKQtxysrwopfCUmnAz3w6beQaUGH4QZeN
	 zlI0zIPgb3i26efALCnKty5J/blfe//mpJl/VhKTw0d9BC5ZynPeuAa3i5j9cX9xunwXZ
	 c+xhb8U3OCmirCU0oHLnaLIYEUvZJA5/v7uZ5Oj4tecLMoKEklCabJfRXdLbTmQfNyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=dr8hvMRH;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAEB5606A326
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAEB5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=dr8hvMRH
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-386c71feeeaso6089257eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795927816; x=1796532616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gbrXwQs8XUqOqQsXAOf+RdWxjtot3nXgdtzKGTEtFjM=;
        b=dr8hvMRHaeJ1tD4ucU92fQXz0+lTkkvbt+HoYwjVvFlbbCTjs0BX3gZMJ0fdi1E4wA
         pZkKUpfb54yfUxRDm2wyHiSANoME+8lmHUv4pbCzYmuTkz+TodnJmnpm05zO3mZg6Ffd
         X0Vi7bCpXUkSoPK6ISePPjLt2mhrwQ0pwusTRZFOLG2spxMv2NcoCaK8d7IjId7zXAZJ
         tryQ4xJsy2paUPQDzvtgfyTyZgQpi3NW5qgrwHej5rywH9MDSJ9TC8ZVaYLuu+hk+l0k
         PwSsmWJHhM1bepYHT4s84H2YAI4MijNXuORE44XPyGG9U926eUmW4rI5yMkDtAnhCoTx
         xnlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795927816; x=1796532616;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gbrXwQs8XUqOqQsXAOf+RdWxjtot3nXgdtzKGTEtFjM=;
        b=wmel8+NQNdbGf4jld5j15cX3YNm0vhH9h0816oJFF+UVHax0lzjV3lxinKQxM/Cgcx
         rcGNnW9u1NApxgk3dzdFABaUzdU3riuXZewXBE2Fm+c+I+o1Wdm97CKAV9bWNuwIT5Kl
         0B8lBgwSZepG41OjYTELqNn5TT3liwIXGcq5ioKLWUvKGJDeXR2oG1S1kRzu2gaTt55P
         ZJfD5KXs7k6vmXXvX46iqESnqi+GG4fR3vZgUb/ga+XeE5d6hnYByIWldE0dPAKI1jaE
         lQyfw2d9egxS8+KZoVDFAlQaV4LHpnWXRNDe6NWrML+Dsz6ToFTgcEbTWeWIBl9U5bqp
         u7Og==
X-Forwarded-Encrypted: i=1; AL+hErFfFvNdOE2tqRk9yt5pMXfOccdWHCbnGXibGGTQeSRy+iqoMScGW3/0OvkicPC7GBdCkJWa455rEVfUscM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mUFYDagz2fcvtUp5SzPjflxFrc7b9l00Fr6iZyD3kwTCg730b
	bU0QGX34N13NUjMl1uS+lIW+eFRna9jjFWaV1TYxyqtxzekvWIrSTLhLZINv+A6m1doAt0w5fv+
	hQt+16WQmYTtIAlepe7lrDADP5HNtKNfYlUDOCnLrd9+IB26fPFhe
X-Gm-Gg: AZFdTZfYuqv5FSRDerywILpGSY+ORs34l4P61EiVWcSmYq6GefGi9n1PhWlwcnNSib9
	83O6QZ067Igw6Pvr+/6Nr6AFYr82yPXZEsXGrPJPpliMqQNoGZ3SWHP6x/JJbecdYUSAm2ds2ht
	d7MiA+DCYPA7iO9YtgbqlMyTNPA4R14UNiMVj4FoOxNEnaUKWMvaF8SpAjnZJaln9fBSNVKkPXB
	qlmBHTe+5EbWK+YhkMEbqpySySeSkAv43dauNtT3NdxXeuIbIsCUbRshUlIXIafI68w8YpXIBXK
	0Dh0W1IZ+a8wuZBm1iC8C3H1kWD2kappFsEvCZoJzM6+i0pPmTfj/nJEwfZwpmp02HBryerLMHV
	BPWYNsesRDmx2qIiz+Q6Am8BOLQU=
X-Received: by 2002:a05:7301:160c:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38571419d38mr27216705eec.32.1795927815999;
        Sat, 28 Nov 2026 20:50:15 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38566dd1e87sm4856399eec.11.2026.11.28.20.50.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 20:50:15 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ipsec 0/3] xfrm: iptfs: fix the outer packet size arithmetic
Date: Sat, 28 Nov 2026 21:50:08 -0700
Message-ID: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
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

Three bugs in how IP-TFS sizes its outer packets:

1/3 the inner MTU wraps around when the SA's overhead exceeds the path
    MTU; with ESP offload an unprivileged user can panic the kernel.
2/3 ESP pads the IP-TFS header that the inner MTU leaves out, so full
    outer packets of AES-CBC SAs exceed the MTU and are dropped.
3/3 pkt_size leaves out ESP's padding, trailer and ICV, and is not
    converted again when the SA is migrated.

All three were found by an AI code review agent and reproduced on
ipsec master in KVM guests; each patch says how it was tested. 1/3 was
reported privately to the IPsec maintainers and security@kernel.org on
2026-11-20. A selftest for all three follows once 1/3 is in the
stable trees.

Andrii Tereshchenko

Andrii Tereshchenko (3):
  xfrm: iptfs: don't let the inner MTU wrap around
  xfrm: iptfs: count the IP-TFS header in the ESP padding
  xfrm: iptfs: keep outer packets within pkt_size

 net/xfrm/xfrm_iptfs.c | 50 +++++++++++++++++++++++++++----------------
 1 file changed, 32 insertions(+), 18 deletions(-)


base-commit: 1213df0bc5993e479706c5eba5830243d778f164
-- 
2.53.0

