Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917651;
	b=cceJSQrrHo8LmnDsbxlt0bYpPNPQmy1/bqZOpmCo08T5cC7OfWgnLjGqyPQhvESx44Zd
	 m9J+Rl40x7JtFZYFETFufvlpkA9iXDbFsrOWjgk7+uuD/EBb3koWxiIDD5kvfP2TyYnHu
	 LJOuY6lWwYUbJcbPUCH2t1IFG0KB3WSF5iKnjYtI+owsiZtmZQX6iDl2cK6Lq+vEMu+M3
	 aZYR3oVIuXvx0a234iRR7ifzf7zxY3v6TWtC6DYxwizvYGNHGV3Ia4bR6hLA0tKiXVD6g
	 YhHCoeoX2/D1IirL7acDPr7e6mxO04Nqig7JsmSduynHKNuYx2numVSe5xF0SpzvtDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mC4miDRqORXgPltcL2Pm1GxX5KE0Ol1zj7I0GbueoZc=;
	b=niedtx2qD9OLS+yqA7gidfniDinYrCChWfjUFuFalktQ8ceQa2hd0t7BSBQeIZjzd5ta
	 ARwHt9eWRzd5RxXR0aH/D/cmXCKImdQWWBTgvCHoIiisaRKjDuNdYsdTKRXbqrQ6oIG3z
	 BkXWxGPwPh6HNiGvVnj1hu3Yb6NDjRYhdy4OM0IoRepUr09QKM4yF0OAqWUFRP+qZgCKD
	 nObRJIWya81wvF5DyeEZ38FNpXgeF7um42+m5ztEhScj4SWL+i8s9nZO6SAUakK4XBcdU
	 wbB8yXDnG7UroB97+1cBralVNzo7jC7cuT5LQSC4KEQmFgWQ0SQdVVgrpq2LcqkXhUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=fk+7V8kY;
	arc=none smtp.remote-ip=209.85.222.228
Received: from mail-qk1-f228.google.com (mail-qk1-f228.google.com [209.85.222.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4CF606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4CF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=fk+7V8kY
Received: by mail-qk1-f228.google.com with SMTP id af79cd13be357-9496317b730so1077003985a.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795917650; x=1796522450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mC4miDRqORXgPltcL2Pm1GxX5KE0Ol1zj7I0GbueoZc=;
        b=fk+7V8kYig8RnRc2W1oTnEAXMsbZHNz6YSuf5dlho4ie4r/lv980q9VeAABMXwvdnX
         gQFegpE64M1d53IXpQPY+WYT7gi57yquEk1U+lwVQ25Yau10k0MJ98Bzcz8UXydVqGka
         CVEd/q53wPBpsakSIUasHihz5EzND2CXDC22ZPH2xgekko3LnNYowZfffgzV693c/CZu
         3+i+jYxGf/UJYczmxcVnqVEoEWq2q71xjE2LgG5JmBi436ZABhQpiwY7gQctCZ+8+qdj
         BeZn5WO2cTaSV09SVwXkgCRKg0eE7AKAofchSbtySM9/ygObiREHbfC/9TIfPmRO15Sc
         JoDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795917650; x=1796522450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mC4miDRqORXgPltcL2Pm1GxX5KE0Ol1zj7I0GbueoZc=;
        b=g2Rmnrz9vjc0ocd67WC/KIa9xyzPZoewIWBv2HNu6Rq3QTcEuwgobh7n0KoFHucHnS
         l1vt/IgfW+wrsJmPmqhWI7SqRhp9ckiOtc5AN1h5jvfjlKIh2ywFMPYD9itZN+D2QMi9
         piEl9CmaPOgmOX4ohBs/KG8zd4zKDnHGVoN6mQWGPnrwg21hFdwFoJUmSlnPwDXtyviF
         Xht9YSnoEteybigWP1DIp+j5d5e5Yfdq9Q8YussS90yrecP3nqKFamnUMt73rX557FXy
         IvnONCu2WKzeQrMww+/i5qVIZGNj7WrY3aFtBc6py1DwEaN5f9OSnlKiyFoM5SEU/FJf
         a+PA==
X-Forwarded-Encrypted: i=1; AL+hErEc7PTIfTMvVYri//DQfYTKnNdDFc683qtTQCDC0tY9j/e+unxaMAyMxEu4FEPhOvckxLs84A8bjmXaxSc=@vger.kernel.org
X-Gm-Message-State: APuU4Z//rZO/oB2Gd8Xfp0E3Y9BtYaeUB9DUheYEFMnMdEZqs24hk6dZ
	npJ6HhBjJGuJOdvmhrR6KadU5MT+Cop786PDFmcBydHIYd6cpQuLEJmF7kyKGEdEOcl/vqGDtHm
	yxF547z7gaCYaPGeJh81bXAJm70ySl3F8UZSzMdjkAsChEnmgzV/Y
X-Gm-Gg: AZFdTZfgXv2Su54HGVWFb3LeKFq+vyIeWYRbavMAk5WzmPALVojSddLJu4bhiGFDnri
	s1LI3ZtBM4XNBWgkROTstyXaVB5lWy5kJhJ3BdYSdBFjTYfjE3r/pgwfuPl6HK0kJzWMIKSiX0N
	nGeFp0/hoXds5fWEk6LkQ39nTGyoWTJMH0mC9U8B+HaK3KKIg8+R9w7NwWIbtI/hyzDDfw8J31l
	EJcb2/Lv+Ka75oJcDLWOi0QxnTFDd3Vy8XY6dzRd7AeNGBgEGOXlIvZHm0PRba1q130NJxxHLN3
	rwCtAgFXa7HHH25WXBXgc6CwUDAenLgMahaHgUGOL2BeDA7WSUvuerid6RNJ/9Mi7mt5Ctkf3wL
	Pa991HAmuCTpepqc4DixRTSP6BFI=
X-Received: by 2002:a05:620a:3185:b0:93e:94a4:a97d with SMTP id af79cd13be357-949ba683204mr5328846785a.0.1795917650121;
        Sat, 28 Nov 2026 18:00:50 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb3de1c9sm246959985a.17.2026.11.28.18.00.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 18:00:50 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrii Tereshchenko <opensource@andrii.net>
Subject: [PATCH ipsec 0/2] xfrm: iptfs: charge shared fragments to the inner packet's truesize
Date: Sat, 28 Nov 2026 19:00:42 -0700
Message-ID: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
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

1/2 makes the inner packets that share the outer packet's page fragments
pay for them in truesize. Without it, any sender whose large packets
cross the tunnel can trip a WARN in skb_try_coalesce() on the receiver,
and receive queues hold more than they are charged for. 2/2 adds a
selftest.

Andrii Tereshchenko (2):
  xfrm: iptfs: charge shared fragments to the inner packet's truesize
  selftests: net: test the truesize of IP-TFS inner packets

 MAINTAINERS                                   |   1 +
 net/xfrm/xfrm_iptfs.c                         |   8 +
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   2 +
 tools/testing/selftests/net/config            |   2 +
 .../selftests/net/xfrm_iptfs_truesize.c       | 297 ++++++++++++++++++
 .../selftests/net/xfrm_iptfs_truesize.sh      | 135 ++++++++
 7 files changed, 446 insertions(+)
 create mode 100644 tools/testing/selftests/net/xfrm_iptfs_truesize.c
 create mode 100755 tools/testing/selftests/net/xfrm_iptfs_truesize.sh


base-commit: 1213df0bc5993e479706c5eba5830243d778f164
-- 
2.53.0

