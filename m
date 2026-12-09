Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829621;
	b=pZK5whz9iiLb1v1VnyL6oAgfojRq4H/QtUGuYj7XP6PPt4HuI1KPNO2Wgkej+rU71GH8
	 q5DMQbACIExmkfx8L031l3Wr+T0+ZOieZDdy9BYIUFSg4mcpXNdyb3B2uxp/u+RSN/Vfl
	 KiAad8C2y/mN3c5kf1A1mKXhx+dVsycnIuoi9tt/Bh3nhcqGvi2j4lHRnAvcue458f4If
	 nT9G2FwPAjm0xI+K7Jm4qJ3zME6ayBmOpSBp2MQ+gBEJQWjtjYsHgphLGJACtK0uao8bd
	 wbMFiPuXm1cnf6pVrdHV5VeTocn1G2cs6Mo1qc1z7+dmnMtCZXcAc6WQv0N+XneHluw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MvzunbY8WEjIZxYemP1iTILkH3VRCoFMid2p1d/MJLQ=;
	b=muXkjZlIAHRqXXxJnQvRxZaRdAqhGehK4QwcwY3r/U5JkcAggJVJqkSPPJww9X1wH0KF
	 mo7oJ3bXdKh31E6u7poLGyqcVufMcKsp/NAAH1+BJbbYTYqFLEqJc8LaqC3QJd7Ez7oQS
	 MaXhoUgl9Ag7oaR0pMErn3MrO+amqUj1gDdRfcDpMcKQNWLz4X6IiAwaHzlqCoIZhQKNp
	 pQNuHfqQL+Tfyr4SRppLEmGwhlMzf9Is3LfPb55XYJPZa8OrA8nVaA1oyd2uF/dPbm893
	 4GETo59Z3IFZnYaqWYBG1V1N0qIjlKJeTqr5YdlxTAAjiDvELZIKCNy/n2aoJaSD57Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdEM0ZFE;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400CA606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 400CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdEM0ZFE
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5273da69b9so149644366b.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796829620; x=1797434420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MvzunbY8WEjIZxYemP1iTILkH3VRCoFMid2p1d/MJLQ=;
        b=jdEM0ZFEzhJZAs8FRU1OTaizD+KMi5Y78WnOcnv3BcsNgeZipl+7hhrOV6PXl8JUUT
         AN/V4lkb2yJKNf2etgOJvp0QXdZsTM/7q8TRr82w0/C3BpHWQ6o0BvwGuavfjrBXIWYE
         hvX/gjKGuy+zmFGNOqplfSRyc1zyrN3yZKqdgeEs8VKf+yL+HYv6LbNJstDVwghfP3jR
         s4i9aT06v/noGNa5Hvqdfrecwc7kbE+nLCkiSwJCWS1igdEn1govRN/B2YsgcSrmZ8xg
         +2X5mSF3oFpPJaMjCyignW3/cgGtgMkStEqIEzzb2MqvEtEq+Gyj6Dz80W4wPqRhSip8
         u8xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829620; x=1797434420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MvzunbY8WEjIZxYemP1iTILkH3VRCoFMid2p1d/MJLQ=;
        b=Kr3NKdXj6L0KkH3Q56aGGiUmyO9qG6jKYJXa1PQkLZOD7NtfXUaGFEgi7UJmSTMawe
         9Z5sZtKVd0lFyPUJpTpZha3legtGD19mNCaphM3zoKpb0t+Yb1VYtnARqy3n2w10fi+n
         PMcUmQGGkRLbG8Fl1R4iee3ishIwQNQMkNZG6DakSarVYwjGkMuPBPFedRTzfui2II24
         nVNGwbmJVx2hbNhnYGZn8Gl6Gxi8I2P0TDewATKI3e6dF7MwMPfunyLueZxCNjTItV/W
         7JzsNyrg5ENVi6nprmFFuUlHZZr6c30UmZVvnVQu+WO5YOT1f+9FXiCQ+Wx8rfOKwx80
         AOfQ==
X-Forwarded-Encrypted: i=1; AL+hErG/vM/WLQ9iu41driMuNpRCKiR5gW92SXvv6x9ogPyluPi7Hx3K5XblWZ62823Varl3LDYG6mXA4Fgi1B0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXhSaeUPjemqS5FpJ4Gthu+4XHp2R/dsepJz2tQ9xvHSFwe3os
	uepR3hF3P4CVCByXixwi2Ex/BuMIL4ElEi2+pVENW6LiXF+act8Xh+8t
X-Gm-Gg: AZFdTZe8RL8m9nfOmQps487ANDnHMtUApvKTHKe/iyTtMjN4E7LbFhhrUfmJmVEA5f7
	5PcnJEtWJ7OCvCQ9RE6Wu5iDqHcDwaIillitjFCexQ7DD4RBizPRPF2YpwuLlIfP3dWpF/qNtKI
	D1oPDXCrQdYzAr9lAofsiLMISQAZ91eUJbtmjP57rDcymsXFD/ncG1ZWQJydVqgpZYrqMj8dQyw
	NJGcPdKu4glBXPktFgCwPsicfITx6RClomlN7kxg1xDkUZPm/wWTG9fq8GOr27PeI91BnyyzbJS
	dtqo4ndvVXnDd862MVRikWg6P8ORCAjo6cl3qh7QpiqxlRSLizbrXCfJ2TAkIY65jtNHGAxgzON
	ckhCkQC4VOzxEf1IasiQWj0vgx0t3L2FOZgKzk18OdGvrMYAUALUoVIuog/Vp6fLgTksSMxSRZ9
	cTwsyR3aYxn7SYhsnEUFu8iYYw93a8gFgJu3fISVXQbc1Lkf4HGfUTDDtRAOKKKrngI3578DyuJ
	HFpm4gqn4EjIvGXTWZKmHzUmY079pGtW48vDErvqwVkvGJOjJKseOHfAL/On2j9KXggyJDsIqKg
	w88xU/i3fJxxQfI3SEydcXx0iw==
X-Received: by 2002:a17:907:c387:b0:c52:4f3a:bb15 with SMTP id a640c23a62f3a-c55965f20a6mr245529366b.19.1796829619430;
        Wed, 09 Dec 2026 07:20:19 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm91119366b.87.2026.12.09.07.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:20:19 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next 0/2] net: bcm4908_enet: fix filling the RX ring in open()
Date: Wed,  9 Dec 2026 16:20:14 +0100
Message-ID: <20261209152016.3293927-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Two fixes for open() that the cover letter of the RX buffer series, now
in net-next, said would follow [1].

That series went to net-next, so these are sent there as well. Both
bugs are old: the first goes back to when the driver was added, the
second to its switch to build_skb().

Patch 1 makes open() return the error when the RX ring cannot be filled,
instead of going on and enabling the DMA with no descriptor ring set up.

Patch 2 disables BH while open() fills the RX ring, because the buffers
come from napi_alloc_frag().

Tested on an Archer AX6000 with OpenWrt and Linux 6.18.55, with the LAN
going through this driver, whose code differs from net-next with this
series only in one tree-wide change and two test-only module
parameters. With one of them making an RX buffer allocation in open()
fail, each of 10 attempts to bring the interface up failed with ENOMEM
and left no IRQ requested, and the attempt right after each of them,
with that parameter off, brought the interface up with each IRQ
requested once. 20 more down/up cycles brought it up every time, and
TCP ran at 941 Mbit/s in each direction before and after. The kernel
was built without lockdep, so for patch 2 this only shows that nothing
regressed.

[1] https://lore.kernel.org/netdev/20261202095611.156840-1-kudzo51@gmail.com/

Kordian Chmielewski (2):
  net: bcm4908_enet: fail open() when the RX ring cannot be filled
  net: bcm4908_enet: disable BH while open() fills the RX ring

 drivers/net/ethernet/broadcom/bcm4908_enet.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)


base-commit: cfb957f319843eee290c167877e5ea7213de0680
-- 
2.56.1

