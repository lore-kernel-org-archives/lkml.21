Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613596;
	b=V7q751tRC2dKnNA/0DQMgMmLA7NjkTDwL6uqzWBQfPSlLg31Z2HgEWIqzZQjBaKcU3YW
	 i528dOwtmEhGdfrpkn3RJdNQSgYhBvfsfRf8YQp0mmzFXjFT8jsI1TcDeQ7OZxLMfAgZa
	 A2NRBSE4E50p1f0+aMFTcRyGyxwAa9uesR7uMLVFjNf+tbhVOM2IH7KXhEfzJIVbMp2Lz
	 wSyJMrfsNV3xETjoCVc0Bv+MTm+A+sYma6dL7jrOb0hhLRRYqQ7Hrd//9D2RWV+bJjXRH
	 tKMccTBLEiQAaODY7F7E0jfz7umC+e7N7v4SGunF0c4jIHdk67CCfER7mSi4pqtpG+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b5AayyQ7d3t6rqHXDh9Z5PzmnjgDkhTbE4Eyr7gZRQo=;
	b=y+YkYmzTsk+cDegQNr5vmLWzaeLBAn894nGVhQnuM1iznTG3kqqCr00PfYwmETmCNd1F
	 tWKlsEHK/dNyAkBkccqRZk1RIXY4KDcNdRtidC3Lf2j8eMFhxPDr+THcb79boGQFJdjaW
	 Lep9TdAyTMgf/Hy0fi7yQRGZ2dwSyxK5fZJBBmFke/cfa+uRRFlHiaxEMX/LHjAc1TLVs
	 X0QoOuSSYAZ6G3m8r5HQV+IkOE5KhcX+cX9iDMW9/lxkm4GfwzqhREnIbWkVHOb1/jLAI
	 YoEk+JI1pVZxGF8y2skeyrZb5m2PcPH/KY8rbIgYXh0vrx9DtCjYthLbLT9bgmKEY7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=bedIR8lZ;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC5A606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC5A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=bedIR8lZ
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1906422a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796613595; x=1797218395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b5AayyQ7d3t6rqHXDh9Z5PzmnjgDkhTbE4Eyr7gZRQo=;
        b=bedIR8lZf7R7r5bFnjmmYP+yZ+0TlTgabhrEDma1j+lik8s5T1vxda5qBuTjpKffDp
         GJCMCZSFd7jigh0dh+iqVdIRFmh6x9/0l7qdmIrvSYxzk4MsmSgY5KeRiPXLRBJ3jrJU
         FzoUo70nqSXeSd80luKAKXPF2q1mcIqwg9CVEw4sw8WlIzVoe4JpE7cd/7u0g15NUKQ9
         lcBa83pJfOMmjMwymN+H1U06kKikCXtbZalAx0dFEczeFQq81FsbPJGWqKRjBMO6mL/2
         CzeqIwOarDe1IK0hilTadWCE1kIG9bQCkzxrN4gBIXEkaa1HWl1XY3tElp8W8CiUDvct
         ojuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613595; x=1797218395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b5AayyQ7d3t6rqHXDh9Z5PzmnjgDkhTbE4Eyr7gZRQo=;
        b=VLHe2rWldYz2EYiWrWUxgSrxxayH7EypUajt766hf83LNiROQ+/fRJesPQuGmjLeWz
         GbjOy8iWUU9AgsHDq0OWXDlIuCu8UKmb2CNTcnXwnJOGrlU60wxRl9rI/tDuqeCxN2uZ
         j6IgovJ3wUmkg83NC/FIkJ2wyCEkRPPyhkJsYREpf0chNchvRwkOqVDQlxI7B04u5QJs
         935ehoDIuvDDPDAcrK5960/EiIBN+qkWBoj/2SfWpE0LGz6/oj2rDJBHSSNaAoen58KR
         VMvCNt5XLc7xQpD12wGhmhZnLV0Csxv1Yvgl1dOXrt/RmNGZh04lgYuCADfiyLP9y7LP
         /qpA==
X-Forwarded-Encrypted: i=1; AL+hErHIVtzAhPt5lQdBcpK9ZzR5lG8jmIih9rB+pVTz7iXQaheippZ7/b7ChvHc2JdT6eCrnagnyiT2AVq1qaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg95O7XoccMVADyBNMBssS7TtDvIBCK65y9/E6xige8Z8FsGks
	xgxcjvJPsdmAHLhP1MjTYN8QtrHGvUbn7xnTaUVg72pjBV/3GrxZFp3e8XOQItzh1fJZvfRb237
	T9W25nFIhudbQiyI3gdeXcExr/irspyG20mH8qLXj1LQtlnDv/VBh
X-Gm-Gg: AZFdTZcIcpgKEIugXZZbWhJr8UTG+AMIIVezT4KWwuQXcegJSHtnF7gmWJHjsHgltHx
	KpvK7w4GaDetBcCNkj3PTvH+kCHNXfIsM5VTiZ8RQIx619Ao5WiEOEtY4Y9FoBmPsY2oW0C0UdJ
	Ut0D+0CytVobBH6GLAAg3PA93XfL4o8Sy0vmyRw/amRlyvPkSGQIvs9k/ingUrcZhVpggz2Vigr
	EqwwKW83jgbSlJINvM50pu8dtmoId68t2QK0TpXTbFshMLFLB5GVXAGIsZutNb1AXQLYGr+yH6V
	t1bkoi1+i/drz3o7ycTvVIGhwrIZn3CpdJTSVU9nMp9HnZPE0vxljT60y77dFkUyPDVZ+xJ+zUH
	8q0uSyAJNnptMzPekMsh4G3fEbug=
X-Received: by 2002:a17:90b:1d45:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b5e0652b31mr8285290a91.26.1796613595086;
        Sun, 06 Dec 2026 19:19:55 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b616610855sm2057858a91.1.2026.12.06.19.19.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 19:19:55 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec 3/3] xfrm: iptfs: keep outer packets within pkt_size
Date: Sun,  6 Dec 2026 20:19:54 -0700
Message-ID: <0351b770-db21-4ad0-b06b-48dd6bb21fff@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179601434315.3146.14435933528551398228@kernel.org>
References: <d72476bc-56b1-4d0a-8e1b-e21107a51564@mid.andrii.net> <179601434315.3146.14435933528551398228@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Sashiko (netdev AI review) wrote:
> This check only runs when the SA is created, against the header_len the
> SA has at that point. Is it also needed on the migration path, given that
> the new comment in iptfs_get_cur_pmtu() says migration can change
> header_len?
[...]
> Take AES-GCM as an example. On IPv4 the overhead is 52 bytes with 4-byte
> alignment, so iptfs_user_init() accepts a pkt_size of 60 to 79. After
> migration to IPv6 the overhead becomes 72. __iptfs_get_inner_mtu(x,
> pkt_size) then returns 0, and iptfs_get_cur_pmtu() returns
> min(pmtu, 0) = 0. UDP encap adds 8 bytes and opens a similar window.
[...]
> Could the pkt_size check be repeated in the clone path of
> iptfs_init_state() after __iptfs_init_state() recomputes header_len, so
> that such a migration fails instead of creating an SA that drops all
> traffic?

Yes, it is needed there, and the example is right (from the code; I
have not run it yet). A migration clones the SA with its pkt_size and
sets header_len again for the new family and encapsulation, and
nothing checks the one against the other. When pkt_size then leaves no
room for data, iptfs_get_cur_pmtu() returns 0 and the migrated SA
sends no data: without dont-frag, iptfs_output_queued() drops every
packet, and with dont-frag iptfs_is_too_big() turns each one away and
reports an MTU of 0. Before this patch such an SA, without dont-frag,
kept sending, in outer packets larger than pkt_size.

It takes a pkt_size less than 20 bytes above the smallest one the SA
accepts, for a move from IPv4 to IPv6, so it is a corner case, but the
series should not add it. In v2 the clone path of iptfs_init_state()
repeats the check after __iptfs_init_state(), and such a migration
fails, as creating the SA with that pkt_size on the new family does.

Andrii Tereshchenko

pw-bot: changes-requested
