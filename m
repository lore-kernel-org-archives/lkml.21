Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653339;
	b=nh0vZePLqVdLXMdcz7e4VNuCtzbeXWWXzetPe2/+lxBzIfb20EOkf7Fl4Rv2bwquBeNx
	 wrtUrmXCNgy5TeTbCXAX/EUxwQmE0LdYpeyyyIpf3W0jN1+7pXKcs4v5DGIej6c+omCq6
	 aU/JgepIyQDvVM59SvGHVodyGsZDpLXVHo6YRu+ZSBzYRH8DJJYSXX/mjI2gdtGOvEHLX
	 NeP2o3rKBQk5ahL+chHpqwSkMo5eGvt5Ww5ngtFatpeY0PYP6aIsxh5jPvdFvhstMlb7o
	 i96JmAb0QsaohvO/LBWUljV0D8PlMBwBaDxGRgMMuXuBwG51P+VYGirH/Tq687vZJtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YsCJ0WN18d1smv8h3o7nsRoXEYqW9bmen4dg5DijdRo=;
	b=hi+7Llt7DAlBv+iavX30gdot9HFOUh2KasEYoiPzQtTb3VwCIfMPvQNnCABK1UsyRJ2f
	 kH2fcsF2hjX8eizPcFeaVDrVsc/gomIIlWeIsMJ5/z27sjxmlm4BpnmVpA17e4nozsPBE
	 rYIoIIZVN/dLodd21qXjb8mKnzusct6glrVs5b5ESEiDsDMoWOgDcP3bS8Ygq9Aoc6xRw
	 mUBvzwLac7I7II84Jgdu/Uw5gRpHYSfsS+Y84PWCag80nq+GmDKotN44Nc8pdP+Aa52LX
	 3NJJxeJpn0h3h58/G0Qw4/kUWziyNsfWWW8/z8Cpb0rJUZoZTS5G8TfFk5S4s2dog3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTMY2tDE;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172E7606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTMY2tDE
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9264e17585dso66173846d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653338; x=1799258138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YsCJ0WN18d1smv8h3o7nsRoXEYqW9bmen4dg5DijdRo=;
        b=lTMY2tDEqf84FD0XtShkGbAjI4jOgwsSpXrHX7iIx6C/XQSN7T+09b0igne6k7z5MV
         mPGlPKER14ZAEi9nAp8GjSaVuIiSs/PysxvvNN2glAGQ0Lq/67uYCtHkZHBakiGRzsL6
         14FTXLvKzykJJrmXp1NHIlyEa++iMYA2p3wte0CQun0NFVtwLk2IaTbxjq0WyG0rECgT
         +IzYnIWVjBBNSDonBk8DK7oyJKJeOedcW5AOsubr+QHcSbYHNvdKCMXm0U8/Kaex6mBM
         Qrze1BHZTM/P/Tn37Z+trDB3pa5b9p8mysyFSYlCp9Xmh5NwOrQpe/w3nWnXmDY9xYGs
         3Qsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653338; x=1799258138;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsCJ0WN18d1smv8h3o7nsRoXEYqW9bmen4dg5DijdRo=;
        b=OBqwjdgNcG0cR+3uUBdA2pLvT7hYf28m7kl8KuEq0sH/KppqgzTuyt1D4SVdonAdii
         UA9wV8/KHSa3oFkSXLM/rVA/IPSWmTKxcESh7ZL9HJ8do35JuRjV3Ewg7HuvRZFnp7Kx
         1aIuRyMVo4pAitRj7Y9fRkt68ISbVYAHx6F8+1sN0VTpfw3t7eLRe8Rz4ZNNntQhohxu
         oT+6zhcM3qg8vONG6CA0C5STw6+IK33+WebEEoP5nsfoSw7h2Stb87MpFQZANvKud8PK
         IGwKoRHTpcdOtL2NgtG1KDvZDuWZDYrbtIEv1bwB4KKXAXkPL9IaTOLlx0EfYnlwtmo1
         J9LA==
X-Forwarded-Encrypted: i=1; AL+hErEdXJOac/csZeSFJpGMKIopNrqtzQWwQSh/yQiSyUmrkKBNtDCukYvKoGy8cCZGpOR1RIDACn2NER7ZmDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQz2CqjtoWSqDTM1P6s1HdaWqU7EcY3luu6zY7xw0QxHmhlvtt
	uunrGRaOYFHTizB7kXsaU5jxvq6tFxQ5frCfiWdwM+s1FTn1YIn6ZhQ8UTggOoKEia5mBw==
X-Gm-Gg: AZFdTZejgnNZ0qzWsGOZyjgHNg6Tv27AehLWEmYK9dYGEAgF6/gQPT+aCF5eWp6ZX7r
	23c6uEGze9HWOu2VHuEEvTG0Lh1VVnt90OqeD1RpVV/JqUvsK/XYZhj9By3ZoMRfZWPGHGhdCgq
	sDWvwNLEi7k5Cgo14sXON/y4j56LjH/6+QAl5rOeM+cUoZrMQD6wTzKTeBKh8g2pIgfbpFCEpC+
	2A3yJu1gLVbI1iVPBOWSM8hDm2RFFjVYNGdnHCOfobsXpyGL4qtn+h6GWpmJeD+edCtYyHnA/Ho
	5G4yN60RcshAI6BKKVm8Ia2iE2G6ZkylHB2AzoYKurouSVSwGYuZQcdn3224p6EvtpC/7JuBTXS
	g7S3f59TyVyALiU4xOLzPULzaxz7WARxHyda588Aakng+UIXgtYO92wKRM8/O6sUZghAYquGO7i
	jNYEDd+zs8sbO6Hm/H7Tge6Q9GOFYxOQRKBObbT/KIkeziecUfYWAFYHzSmzlDnK8Bgm0LNNsq0
	gn4V+HB+FdVWjWtYMI5vlqvSq2KZMcYjaQaWt3uhT2MRMgHKUu4geufNuCa4SlZO1bP88464tfL
	RaYS9Q5LNRtaCa2zc1bnJpFfyoMBQi+m1jvbb/ZWJKKGrG0Gx6q7rmA6XTo5Z4A+AzWt+GCvSTn
	Kj3PBZgg+NWWEKT7vBgtyALi8E9s/ryHZGLfNXbpM/nfrRyCnF0qReIk/0uoZKztAoiH2DgFm9l
	a7R5hn4A==
X-Received: by 2002:a05:6214:2127:b0:926:60e8:fc9 with SMTP id 6a1803df08f44-92660e81030mr339440096d6.33.1798653338122;
        Wed, 30 Dec 2026 09:55:38 -0800 (PST)
Received: from TDC2249933033.e3ze3ego1uxejnquvhlqtxlraf.ux.internal.cloudapp.net ([4.204.69.37])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246eb40b69sm285834646d6.0.2026.12.30.09.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:55:37 -0800 (PST)
From: Ashutosh Desai <ashutoshdesai993@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: John Stultz <jstultz@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] time: Fix jiffies_to_msecs() rounding on 32-bit systems
Date: Wed, 30 Dec 2026 17:55:35 +0000
Message-Id: <20261230175535.1011949-1-ashutoshdesai993@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <8fd5e0a7-0334-48b6-96fd-37f2a0d9f8fe@app.fastmail.com>
References: <20261230022422.933766-1-ashutoshdesai993@gmail.com> <8fd5e0a7-0334-48b6-96fd-37f2a0d9f8fe@app.fastmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 09:42:50AM +0100, Arnd Bergmann wrote:
> Do you see the same problem for HZ=128?

Not the same rounding error. I checked HZ=128, 256 and 1024,
and the multiplier is exact in all three cases.

At HZ=128, RR_TIMESLICE is 12 ticks (93.75 ms), so the initial
readback would be 93 ms and the reset would give 94 ms due to
the different rounding directions.

Thanks,
Ashutosh
