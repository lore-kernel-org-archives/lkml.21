Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318128;
	b=T7xxe7XRn7TMfcAur1GXT/Og+/w868Il1gSo7X7vwy5mugq7qH+FRQfFarpTm4xcezP1
	 zE3GhWQWKuIGYEtlMhzH0cW7XauDLVeuFvG71QVTNCFIHxGAoFc8URX853T+Yo2/1Rm0P
	 0STsFmVp9cLPvq+IxKh/3Uug29Zgzr+AVeCCyYrqlTrZCj33r/SSojakj+OiByikgwLkb
	 l2Fq8Ay7BVU8FnAvtGZfPixlitKQrEJJwPW11AQ2w7KlWpyAxhSYYuyDdkMrsfDmV9z7C
	 D8JYYDNUsfemWh1N1RmM7n90D/qFH+Zj7jHpJ3wIGFQ2mymDZ9F8kPlC/ipravoXkZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=oyRr+ITlEkDzpuCDEhEHnP4FBHBN2bzYqfLKnIRAEp4=;
	b=Hf0oVTV0Y7xF2qzwf7cy/mpoWOrokbOpUvaY5d/xXzf5Ztbw19wCnTjEul+TPSMYEf9R
	 XW6YR5PLSPfRnCAQhb93l7W1XaFGNG6q186FgAvtV7dRXBgW2iI6TQ2ZyFLqNJymuCk9H
	 mP08uiasr6vYdSmXs1i1TqZzeKWm24PZ2UXVRO6irN2tC0ygOGgsN9hMeRizruYGjZPnz
	 DAAkRTS++zz0Svq7YOe4wLsM0BtYSaz0mHAubj5Z48SlpJniYV/Yn61bVuiJYTt4b5z9G
	 5tSqHLTd3lDogt7f2lO3LxbInsqXdY7rY7NEH/aEYkOR+05RE4z0apseYwHGF9d8B8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=m9kPqsDB;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D332A606A323
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D332A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=m9kPqsDB
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c598e3634b5so729905066b.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798318121; x=1798922921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oyRr+ITlEkDzpuCDEhEHnP4FBHBN2bzYqfLKnIRAEp4=;
        b=m9kPqsDBJOKGy3+m/DMwj2mTO4hBeeS9yUZvqadsC0YfI3g0lBGgnciGhYJ2qK1Fvo
         OHHbTv/D0/2dAIlo8ZB5nQBap2WurID35YOz6sJh4T0+9uREH6204blcN8ae4/tNNBab
         Lww65hhTIOQojZ6vMWWG1PiFedEhxIVLBjJgB9Rf8UK7R8oR5F86op7fnqKcCoJc253n
         A2IZlEZv1ZQGsLUN6ShLwCQMxdoaOo+f1erjBx5UBEFiAClgCRVf31eJYxBM8GRIAnG5
         HTQZhrTecDeadYvleQ/+jIfWqw6PDXY4BstaAeBZm0Q/NVidA4/OBUi2Ot1ifMNdp78D
         qtWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318121; x=1798922921;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oyRr+ITlEkDzpuCDEhEHnP4FBHBN2bzYqfLKnIRAEp4=;
        b=X32LFW3zHZfjnVQeG9BaQIPz9qKcvCZcwqGoS2hKuwsQMVLAWMyYvj/h2Rll2DzzNY
         2FVhGTYH78lBjlFopiX4ZE0J5s3crRbQgjmS7pk64ghH/yfjDMxdT5mtcyxhIyDPdTSo
         FR8Dpx8OpK4XAV6v1tM7Kr7w+GLcYPIRAGpuq7E/mw+dAqIdx3489L7h+b0/yJJ/lI0u
         HrMoaBTFWhuhsb9S3cFM1P546ZetTK+jkdL19vEpEYnMRtCgSESkYkmGMlgiOwdmDMIL
         KssLZRFq7zslBu6VN9K0KHUao4PzGBII1D9E4w4fXQDj+UFDfMhoTdNxPyEfKLNrGkBH
         HkSw==
X-Forwarded-Encrypted: i=1; AL+hErGeOP/XRwYTcSdoHHbKdMIZtveKr1CiPqfReLhIFNUGtKH0UCrzbWLWBNo6qtBVxJlScVPfcqPV5NnzOZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpfxWrwkeT6hRTR9jtSFF+YC7Jl3NB47oxcvL1nGGJeXV6rTiu
	WzbR2N07KdlDueHP/zcRxpJEOHwWH7tHP5WQa5DnXX7ZwZv7B9AXn2JLk/gkktNGIQ==
X-Gm-Gg: AZFdTZc6VuODB/XTxMC95SALZId3zsKxvJSgaaVMp8xgIfXgWWLKNJk8TfOYFWxup/D
	QTls2Ks34eNfYJFleySxNV/hT7Sos3zqatKmeuEO3GmUnYQksRaRGw/K/I/z3a0Y1/bOPBWOfUH
	xPQL0c0HJ4dNs4/9x8wWyn8Tj956ywUP9goRK9OOyzPbuwI7i5sRiYE5hsIl8dQ5YH5gybyrUy2
	VR/dqYRYObmj7+uKuzfHVkzuwAK6R2O8xo3qzbHauA1DHIUT3LdRQJK4n4vZZ96qEVrqz/FDbz6
	M9vy7A0XZ0QnIhjxoXX50c8Wx3/8nOHKeSb5iHfkCaNFLunE9GQNY1n8hIwd6lmdSd7XohCLeCP
	3Eyu0WiazXDJ5sqIUy4pF3+UymDURnBN1zaykMYkpSiGmSctrgfrR9l56SM/NnH1Cdf1n4xxwQO
	Jta+hxrGBZgLWvU9oio/eIt0Fi8NzD3c+4gzGVQuQepLBnIxRpzfOYVIZlzFbxmKqXdxLqUUKRC
	wERK417WoYXZBo+friexwcC2/MUaYK8fNiloBtR33WF4adS4KbmbCqTZTaQ1o/tVvn/G6YYN3Sc
	eM4o1ksf9y9DNj2KQ2LBWBLiCIq2nkBTn9H6QTVlUfvjHvBJuIUOak6g5FWibTBE703kS7iKNwg
	32vqzlCt2LpukO15hv7pixGcEFjH/KngeSZZkJwwVJ0QNbipfmmM6OWGw6S4g6ofYdcg02/eg1u
	fsIalwBXvhfBFoiHaSeB+fuNRb8kNL86rlR6sAhYIurPTUAfpy4fKVfXGE3sgiHMPkDOjKZSHZe
	yc9WHr/zLl4lvwij0TRKcaeQQaXOBrucGyJ6+Kny3xbplq47LDR47HlSCpnEUulflxAbFn7Rpxk
	mp2/tqCGst0le25ptOjuk7pDQfygUILfHfuAzeTfeEKeWe04XuJbB9NP3Whjjr3pSoMVsqN66NQ
	=
X-Received: by 2002:a17:907:5189:b0:c2e:5efe:f1cb with SMTP id a640c23a62f3a-c59ea7f879cmr961853266b.8.1798318121249;
        Sat, 26 Dec 2026 12:48:41 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3368sm628335966b.38.2026.12.26.12.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:48:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 00/10] wifi: ath11k: cut the per-packet cost of the RX path
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:48:39 +0100
Message-ID: <20261224-12-1233981-julius@bairaktaris.de>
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

On Mon, 07 Dec 2026 08:27:41 +0100, Julius Bairaktaris wrote:
> On a Xiaomi AX3600 (IPQ8074) access point with one HE160 station sending [...]

I withdraw v2. 1/10 syncs a buffer past its end, and 9/10 updates
reo_dst_cont too early. v3 will fix both.

Julius
