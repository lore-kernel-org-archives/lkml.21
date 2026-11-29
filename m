Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923773;
	b=KkqhJBS/UsurbetveTC17RJw7wlB423kNZUvPx1NJdxwU2a0VZfnokrVgBT3KOP7m9KM
	 4eazS5UL7zVyBkeGgKC7gcJroy0fBmYmWxA+1eXlWG7AX/wVWZ2g2Z/zvew8SrJhJ4i+I
	 UGddfuq6BqZir2rHCjOo/EFzeR9m/E4bKgdNogRmSeTRd9Ce41+sbZdx8tEEbtyw0/EsT
	 z0IKhfrVrBALFbead7dS7Tvb8oxkn9bVPqOzNqYp2BuL04pMFreAid+43KTuW0GnfH1NK
	 t4GJQQKPCXk62UGYpnv8fhy5MX10Owl6Cj+RTRDxv2/zzN9ZkUMuN26skovHjFm2cBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sM/MaqqxrURsg+oA7HKMOxrkdlGH0FsWrLr2k23qAUM=;
	b=Ek9/Z7Zi/4hdW4Wdb6ZK6UOWtxu4k4OVqN8P5uvBT/0bojBsrvj4Gu7hjrUkAqaBKezr
	 aR/PfhdEfbqiycqhk5jr//sg2awVuERu6eBxGMvJMuSit9hEXmLWcGS3iJ8/M3QjLliMy
	 DMhj7MvBbFpqiMsyLyNpJ1aoo/FrTWnhKW4fIeH2L6wJnNNI+9kTsqsu4FO/KEN5zUdk6
	 BpkvE6DIAvp8iB4P/NCyXzyAUADj5Z/VFubbzLjThjaemaxLH/K9T+Y1x9c4TTacE5t24
	 bE4wFYtnYVlltm+3RmFllLawRxsvy6WJhEd8Pqd3wwXEHiAueyU7o0Cg+6vstkB1gqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=ZfW4akM2;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE22606A334
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE22606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=ZfW4akM2
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385d8a00598so15414209eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1795923772; x=1796528572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sM/MaqqxrURsg+oA7HKMOxrkdlGH0FsWrLr2k23qAUM=;
        b=ZfW4akM2HFu4zRKYLlzgqRH1c6gPkHDWXJUXWT3DfaM/7lFyyNA94bhUTIAOg3uSoC
         Zk9JrNeg1OIWtIHJe6P9RhKCLmjQmS9bdojepwokeUkKoF96HeUAUyLwCVkNKY/9ZUjR
         7cW2PzAmWyVfy1L02HhShrqqSbzcI6f17bGTie557qLwfOi/7n9DUNDMiU7Z5d1QzvoA
         OEA/xvdmNwdrXU0aJv0EmWyf8geid2k+Fqm0hpRUADW1ta3YJKrZPvNXezhglkJ4WgFl
         3wFwvSSbc1pMhsww5esJ9aMDymK6jGNtJPHex8nvS1tEx6SfLF0IDhDPRJkuoqLRVv1L
         vGaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923772; x=1796528572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sM/MaqqxrURsg+oA7HKMOxrkdlGH0FsWrLr2k23qAUM=;
        b=KcPfEqIxKEMFSctL1rJVuKxOnhc/Ei7fvb4JrPQgsOB/Gp6eeUg2w23xUkNw/km+Uh
         /CvFz5r/CZepd0dQqLHoKtbnPrVfWd3oNgEcv6438aZ6vBYi8v/rTx7KrIVay2IQGC5j
         le5iLfXvq09DNSELiukHIPLPqv4/bXKN7NPT07H90p4FxHrptcO3gbz2F2hhB7dp+12J
         +D1SsUML+T0wn4lRGrGxQ6ia7X2lf3D3vB8AXeQl0EwxKuhU6qrtlCtLJzNciqzMBWlp
         0EzGms2YzUmQcLXlTGKZTJ+Rse5r3uBe1wQCEYebqNz0msNZgNgSRp7DfjM+UkLpwbOx
         1E8w==
X-Forwarded-Encrypted: i=1; AL+hErGVeWxIaM07HHcIBf0/vNfXeZeZIhdWF5M58yx/zyn/wmUaBPhFwGxMgAJkiIF82NacPVet8qQJnXk+Gkw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8S7ZzJXG/y71OZdjxAjRLXXywoeBrr1pg1vzk06sIXq9Q7AP9K
	nJ16VJE4vNSZ4+a1Neby1ALdohbHqXp/OX588TjCMQiw1tih/o/qTNp3QWvC130MRwo=
X-Gm-Gg: AZFdTZcTMsV5Aw2zejYDA7wt1dn783/a2zX79Me8rFX/VnlYidWpvz/CzGBaX4JmFfP
	zkMdNUDT1tVQdR9EU3V5bV0csxN0SAtRCLnbXvZQmgi4d+olPN7pLqQRWoMo5/JSV7trt0TRtKD
	GO/QuBOMN+cvIsbvij0qoWOyvcSqMHe/vHFSk1nzs6HFuuhQjS/lZ50uDlbrq62oxGtvHSo/5R+
	Zp+aIdhvLxe9bGD9Xwni85NRkm4rCDcbW5+8FmFTLvzCnsk+EJmmu/G3z1nFt3NrnBm+qM6MpLq
	lBnVt97aKH91ren14ex6fqwQ/6t+bIR73Nr2d6hFgKbXkEDby+7cVtwIBOsbQ5bqXX/BZ19cwM1
	p78zVHlxzKWrv/l3iL+fbv4Ov2KMXnl70nKCxPEPh7pms6lMgABqVcAd0sRaNM7BpZ7Eu56hXzu
	1vLNs5rLPx3BAFU7yLvdx/ZX6+q3zfi4LWYdOxtBn1a9Q44V0tpswK9IiUHzJslJ9QMzDVY6OA4
	W8EGQrd/gZUCNkXRdFGnOJg6s3fqggvPABi0Lc816vrP1iz8UAYrhKaUuDysj49iSOytVxTlDaL
	ZBDRcTigjOpusJ4/eaF+s0VaAcAtKxb6UySSvAEYTTVQgPRoYimR0ON1FVbhRTpwu92l9AjWoJz
	EDpfFfFuxq9KV+RUrb7tP5ke7aVo=
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr17650999eec.4.1795923772428;
        Sat, 28 Nov 2026 19:42:52 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm72562695eec.25.2026.11.28.19.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:42:51 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	horms@kernel.org
Subject: Re: [PATCH net-next v3 12/12] selftests: net: add amt_gw_v6.sh for the IPv6 netlink attributes
Date: Sun, 29 Nov 2026 03:42:50 +0000
Message-ID: <20261129034250.1826200-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179585932383.3135.977907655234165301@kernel.org>
References: <20261127094703.3025517-13-omar@blockcast.net> <179585932383.3135.977907655234165301@kernel.org>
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

On Sat, 28 Nov 2026 09:48:43 +0000, netdev-bot+sashiko@kernel.org wrote:
> Could this check report a regression in amt_fill_info() as a skip?

Yes. With the exact-length policy, a probe link that was created means
the kernel got IFLA_AMT_DISCOVERY_IP6, so a readback without a colon
could also be amt_fill_info() dropping the attribute, and the script
would skip before test_v6_gateway_roundtrip() could fail on it.

v4 skips only on what an iproute2 that truncates the literal gives,
32.1.13.184 for 2001:db8:a::2. Any other readback that is not an IPv6
address is a FAIL, naming the readback. The nodad comment and the
header's list of what is not covered are corrected as well.

-- 
Omar
