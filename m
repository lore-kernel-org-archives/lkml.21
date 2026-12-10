Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922065;
	b=vZquhDydQmtRKSKKSUe0zzTjZQtxSnIMUB0qw1t+0g+t02/jXkrXSaGEqQfZG37kevl1
	 hQwXqsAPnW6lEIbzCjuHHbKsuc82DEDO9cvl8Da6LYTDwfmVcNwAkqtieMVJWnXDfdFkq
	 7WMn7DHdrrUWpdYWjs6epgbc/IIJYahUDk1wGqZXBpJt+1soVzBaH4OD2n1ah6lnp6BMu
	 ySk5wR/o6qDuHC9ZknmTn131i83jlVEkeoX2i8o4sMTBzCwMAMvJk7zHQ6uRqwNvALdQD
	 QyX4NnwRQSCAdALWw5niHI+MVoBOA5xhBO6e/9kxkZB9khu5oyPEmT5u9elCNeEISfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3a2SnGHUWhVEvVzxy8kz/RKXoVVTI9DYypbBjL3QRRg=;
	b=X7+2oC8hrG84LH6+W1frczlbwyF95j7qFmSqKlPmlTkpbPwNlsh7Nh3UKdT39bh9DwPc
	 JWFsPzOekj4gxQPD+TmbyKxYdITV8F9xK/pBGapIwKSEW28yeS/xCCRSuNMauP2TMkq/7
	 7RlnEKhZihg7hw1KZiYCq4kzukyVKAyI3OZ/jsHF4Wpo+/werm3amrGeJ437EpxvPEWDL
	 MJQc6vHAot8aJ31MnF71YrA2RRfq79Kh5r+TfjgvCCIvjydNNtYME99nZryQ/rOHJpUlD
	 DYNe0JtTe2m8jyMEczKGEXgKL7YuDUVaYxQuBYTLGAsbV3Rps+Q6+KZpHKkZ8CrWqQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=QezoPeEn;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54758606A681
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54758606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=QezoPeEn
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so264265e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796922064; x=1797526864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3a2SnGHUWhVEvVzxy8kz/RKXoVVTI9DYypbBjL3QRRg=;
        b=QezoPeEnawx8QQjmpIy9wsreOQr7nvAYlQqSbemO8tUtruh1H6kAwJoGqRrMD/OXkH
         0v5rWP6OqmWWExQ2UpVxOisV81efHAbBLdxS1cDFJpOsB/FrB4xZKVrPGK+5a/qHyX4B
         XB1LJ84/ai3MIQljBntMtjhvre//D1Oy3lcBpPhxqdrBpRM5ClnzGa46xPcdY9jF/pf5
         Wxr59IqdKHvX3poaQoTsV8TuMBOLszSpOJGl9P2Cn6uVmJylC/ZZTmbGK2aQFkF6kzei
         pGTTp21gNYyBQL8MiuMdcdFpu2UXlGCYUg+HiWSQehNhOdCh+wJ4GfJeDwPIMJ/GwNUX
         abPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922064; x=1797526864;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3a2SnGHUWhVEvVzxy8kz/RKXoVVTI9DYypbBjL3QRRg=;
        b=mfUiMEdpGrV1E0Yb+GJwyz9spylUgGZHmDEg51zFhs5LNREOKYmx8jz7Nq+OHmvE10
         kAY3ZPKTjdIIHJe1REoOvtGjKxgP2pz4QI2sIZCDKSoiz9IVynDmSVdY1dx1sL/8RU0y
         QDVBF+0LSweQGnISLfdJNpHqkyGlMcNnNgSULz6orXQshN3JtfGBxkhoamP630SFDuxj
         Kh967dDtz9UcJdDIxVX/pTOMgcdDQRPKBPlttxUX3qETrKxI+Tj56lj+LbKEW0GR9/vM
         G9+dvZUiAt85T1N37AZ2dczO5sKavzCS1WDSb4DA+B+vkCnNdJmRH4TwBeXpmJZ6h3s9
         rxgw==
X-Forwarded-Encrypted: i=1; AL+hErF/vTe13F8s6Hjg8X6ILU0fuD4NCd90YCuh1Dk4IJhyXd+Bw5dowdBXIPOz+1ZK5OyuzKFwtqet32ya4TY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9G9Fv6SnT3vV3zjs85ZzH+A1FGGS9nZRZR/nHdbmrdYTZ5O6vH
	rKZUag4P129arWosOUIEgTCukyBfdKsU423d/z4jOPATE8NgtqnvYnUAV54I/tGP7Lc=
X-Gm-Gg: AZFdTZdzKxp3aCXFcAQR1yZpoS7GUY81zPcrtSCuPMi7KrK6z0VAO6WF0yGXd9ElokH
	kqqm9oBpax6uJlUNC5T/rL78fH1+PnGBTuew7qo17a4Y/zVrw4k2vFAHIueXhsy5O6g8ULOQRVH
	pvuZbhyKT51WJxxCrZhprM8xlQyMFskAbR25Vie9R1BmvmW7BJoB1sT4HruFe25BImsfI4AhwQx
	rLrS8OOKhOCVmD4UtGnv2VbncTRyP8070N5Zk1ewdRyURA4vBqe8K6Hv6dt8bPyCEGrpj5FbWoq
	mamU7PLTUTXaYoguc+T4Sqormz3W35XPft+YeUHg5ygFo5Ms59W0GBFcB22z+NOUZsUgQO7lx33
	cllCrhce5Do863QdezdqWElz2ZtM6u/Xr4RG6VX2+mamysO6q2iOMjtgVj9VARyrzrjZGIN5xYv
	1di2pSUQHPjU7cfgcgJ3ekyDDELOql68CIJe3b1dgjGZ/iv//OeOIZBoMvgwPbt7AQJd2w1R5rI
	gnXKGfX9a5rjVlILiyV7onHP3LCTxN3Ll2FKQFU/Hi7/GpjmMb28NLms73xhD4tcZcQAcRTiSy3
	d63x9MD9ofrpDn3M4QVi0iTKlYFzB4TFIG47OxcXuzT/7ps=
X-Received: by 2002:a05:600c:1da2:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bc277f0b4dmr575665e9.0.1796922063710;
        Thu, 10 Dec 2026 09:01:03 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:26c8::3dd:4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm13827405f8f.21.2026.12.10.09.01.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 09:01:03 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: Naman Gulati <namangulati@google.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev
Subject: Re: [PATCH net] veth: check NETIF_F_GRO in dev->features instead of wanted_features
Date: Thu, 10 Dec 2026 17:00:59 +0000
Message-ID: <20261210170059.7170-1-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210164812.3232-1-tianyi@cloudflare.com>
References: <20261210010619.2951903-1-namangulati@google.com> <20261210164812.3232-1-tianyi@cloudflare.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 04:48:12PM +0000, Tianyi Gao wrote:
> This does not apply to stable trees before v6.9. They lack d7db7775ea2e
> ("net: veth: do not manipulate GRO when using XDP") and need a different
> fix.

Sorry, this is wrong. d7db7775ea2e is in 6.6.y, 6.1.y and 5.15.y as
8c1901e75ccc, d343a618bc3c and f85c87a80328. This patch applies cleanly
to 6.6.y. On 6.1.y and 5.15.y it conflicts only in the xdp_features
code from v6.3, and dropping those changes is enough.
