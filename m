Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693991;
	b=ugvYD1lF8stTa+1uTKikT9CHnmbA63dM51yay0ANnh2+1ayNWW2HpOgbrG1VWje7lBXN
	 VYD7GD2HQFzJR8cXti1emI+uWHIth0EGOAbutU01PvaB55Loso5pIdXvbBqYOt94OzawC
	 qhr1zG6KmZcY7b8gzj2mGjOu6iuY+FzDdfbPRC8EsNK/0uEYIw7u0Fsb0Cr8ad9jK/2UP
	 jFqIsXpajAJmruXh8K6bhCA7PgZYsrn4XLQZUi0AbnN+xE5mVQ2fLehheSngzLeTC0D2h
	 KcyHolSkDZ+YCIVr7gB1i9IaD2GwWQDDhaMFw1Icm9JZC8cmn11cXqdws/W+KUFlCxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=24KCI6r7ccZMhEZzv2lCaAbVQIZLD9g/74mUUTsZh18=;
	b=ylEPPseKpuqm6EzqRmgwPWTmo9/HB47w3GoKQTGjuTzK3VE2bR6o+T3PH4j9f0KXIWtz
	 v3GXVQxozHdfmvpzBYMC+zq+/tkYvmml4W9b2IXbS30u/AifZzdMR8r7UyX4r+XKJdJ6J
	 y1g7sfCvvzBJRuQVICs3my2RqpNX67Qv4+Fhc538NnexwOvDWYqv4BHzJLBRRFVqdTOHx
	 rRCMHQJ2lkLmScz1/ouEjQhlDOt2v3zv4rzWeSlXmWT/JzifmE7DMgZT76EJjRHD92bcp
	 fWAIT/T/qAV+uki3Dw7Dpndv6qph8oec6jaPX3nTi8JH9+khUmZ2nU1nh3F41Yne+wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEYD1eO9;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AB9606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0AB9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEYD1eO9
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0621eec70so32169765ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796693990; x=1797298790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=24KCI6r7ccZMhEZzv2lCaAbVQIZLD9g/74mUUTsZh18=;
        b=uEYD1eO97D3fnleo1aC2/I/I0P/akKpL1M3OHfFrZB+wi5lNYaauOx37IDwx7OXKpf
         tN7QzgHV4B6pWr1z3CL/VNfbCzu24uOEXbyX/N32G+5MvmXCSftPOtJ+JVLekF6XOnCt
         Ni94zJO/IpoyhP82eSayn1ncBOGaFsxW2Nmu2ABvy9C0Rl1/0OCXi1BHQGn77dZaQAJ7
         ShWM25SVmWtxpL/JEApAPraI1ERvJp2bHSHmCv/EZpt+OS8FpksFY2k4KA/HfPltXzqt
         jncG3ogjlBOXiyaoy+TlzFdIRNO9Nl6GOWsNgI2ERN2meL2iPmcRxflwT0wF14IWh8TZ
         P6iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796693990; x=1797298790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=24KCI6r7ccZMhEZzv2lCaAbVQIZLD9g/74mUUTsZh18=;
        b=LR80UtyxU+LVp6KmaYoaaZKcWo7m6Le9MAvLbbEKIw0lBwGDxHjWFMIRL+4PEYa/4b
         E7MCB69IU4usw1X5s5Ol+zVZ0dud74GTzeARI/J/IYXa9Szav9/EqoS7W3FukHy9O/p7
         16nHybdee6P8AKYbBFvdSjY9bbeGZ3u+OKII1ECj2wUkJ3puxpx5k+BYXt0sq7SMaaEG
         oxfJe+GNqEJraqM5xwMoZtLqtrcbtHq2Zve3QLvB1x0pQ4YGm39YN1sCuaaAb59ilf/s
         Npxl9dHwXOhWgw2c8QCYw62S2JLbZtGe2JgQwDrQzFB3z0VODbcKQSM5YgTht2gmi+Bv
         QYnA==
X-Forwarded-Encrypted: i=1; AL+hErEE4pNqKwqueCMoHiIP5/hrI9HJapet5gUN+8lAlbQMyz0xJW7y1YVIZC5u0bw0F21r1vQK93Q2rDDY9qs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBRj3T4Lgbg8drVcT0Y6IqgX4MjBlyiHyIWW1wz+ijZIHi2v8Y
	zimyoHxR4t4JqEm46Ta89ppGLbiq9Vae3FDe0VULYvi+aa5WxKRZWAhs
X-Gm-Gg: AZFdTZcghf6rzAtNG6v64+mhsUGC0Yd0AZFUo4ZcBBw+utKsDfOYJ34uxHPh+nF3pbU
	FXmB9yuLPweC/v0QhOet1SOepVnmeh5yMAT5q7FbK9EEIoNp94FWox9LaWLBhuBGxzSf7t50PyX
	2Ct30r2ob0n1MfJU4+t/xocUaQcvyQC25+vvwaksAKlKRpuYjs3NNKG9VP2rJdaggQVZoeHj+r/
	4Ny3WWu1KEmZqa3KkwTUkYzlUoo3zL2f69DUfbbHO/1g6HVZ+JV76vZj+vakt1NIgwRu7uyDSVG
	s08SrU9d/MdTyBZD9L0w0VpvwgJA59X/OYgzz6dN8aTKOVEMiHQisc42HkrufFt47XVlFmiNh2E
	alL+JaS5i8/44wKyCLiqxVuG0R1XAV+kgTmyRXgnCDfKiEo/o86P56qm0d0SqLZlDu31r71WCCi
	M9nYtzBlq92393EF6UzbzO/ZOBvdt6d6i7MRo2JEWKeistUK32gfRtV5bxHT6iU2QprulyDOJGW
	y0fpZsrzv9A31JOTUVINVvj0Pxc5XaicMZ/t/GwWmgYXaQ9HVbKD7TDfNKarnPGU/xV7dJMi4hj
	9Zo+w+jYxJAiCE9DBQ/V4KWhYt8MRci5xz3KjOF7SCAopfPZKaTwGbRWzRXx
X-Received: by 2002:a17:90b:3912:b0:3ab:884b:65a8 with SMTP id 98e67ed59e1d1-3b5e06628a3mr10569322a91.26.1796693989994;
        Mon, 07 Dec 2026 17:39:49 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c9a0sm1489528a91.3.2026.12.07.17.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:39:49 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: daejun7.park@samsung.com,
	Andrew Morton <akpm@linux-foundation.org>,
	Tao Yi <escape@deepseek.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Wilcox <willy@infradead.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/huge_memory: set memcg_data before a split page leaves the folio
Date: Tue,  8 Dec 2026 10:39:33 +0900
Message-ID: <20261208013933.5-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org>
References: <20261104-kpagecgroup-split-v1-1-f70e947fec85@samsung.com> <f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org>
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

On Tue, Dec 01, 2026 at 07:03:13PM +0100, David Hildenbrand (Arm) wrote:
> Daejun,can you take care of this as well?

Sure, I sent a fix:

https://lore.kernel.org/all/20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com/

It sets bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages, so page_cgroup_ino()
and page_owner find no memcg there. It applies on top of this series.

Best regards,
Daejun
