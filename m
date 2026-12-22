Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950237;
	b=Ezs1wDkOFripZ+NL+VpOFXDJMreH0anjbV9Tjc+04RrGdZ+WnIWDqVRCeopDmhI0fK4P
	 NZF2W1locOhKqm0DEIOEmoWg++POOgacfBI70xYNZ/eh1O4S9uh4a94Y1vnyrDhjyubaf
	 4GmotJTgW/ghhvfzP/NjXPZ5bdAtAz7S+Q+qwnas3l25Zd3bJrhsNqYUb+Eab4MoT34co
	 XZOktPATFoahANvKqfTuXVs0F5wbX0PW2dA9h+nURKH9IbCNdUlEn/ey989ghVjYrBmk4
	 kioiuVTMt5f/A03ujnEqe1xCXutRxN/ZrhSxym5oIs5frPr8EMGrUpLJFUYYXIxNCFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qm6yin/Yyy17xvcfZlSHvB+YmqQ7R+Zk84iq1dGGlh0=;
	b=3mbZx6Fxy5/igopnCGuceTrSlhUKN1wXj11uSGqP7UAqxyNF3H8PdoLwSc/DVdxG6K3U
	 LYSW+icFGFXtHEwnx9bJ6Aq8Ze5lR2SRTyXcb8JSzvUwypYd3ByPCF1ho/kYKuNugzTBw
	 fuJLr19nwhD9xt4eK7B3OnirHmfGK3Wibqj20fkULQ/1GZgrg5QfqjCRC93PuE53d96b7
	 +uKJez7Lm4yOL0Zz61QxZov47TBGN6v+GPdyMUc5KZtXn0i+b2uX4MQY248IAGahRSF6i
	 FGuJO+zSXbO6ILzpEADxzU7TuAChf7gzJCo62zKmTR5wFAmy3y74NkUltiE2BwVQIDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+ThHY2H;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9364B606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9364B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+ThHY2H
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so1775267eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950236; x=1798555036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qm6yin/Yyy17xvcfZlSHvB+YmqQ7R+Zk84iq1dGGlh0=;
        b=s+ThHY2HVNyNXscz2nfeHllAfrvJXS7jVL8NRwrlm7t/43V5iVfMV6JUfOgIcasJcN
         bvafx5M2FGkQjrPtvMkquXeDRbHm7m71rNu6fjd3r7jHWayWxtD0V71/xOoFb74lcirh
         AUbfLIr8CRPzcFdFjfxvy22fxZZGdODLhYkyquNeKZ39uA9RstPkLnZ7gxqdzcFVBIBz
         NTqXPctb4WLup/k+skTgiQduzrhRPmKTuUn9CJZ/fYWLa74iiC0oeR7PTXhN4kU8iLju
         t5JBf8TG7ZRXpuerZLLJHMsid5j75c+6/Y8uPKJTZTTdS0UmCqO1tmwUQazD30v8IBXh
         N4dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950236; x=1798555036;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qm6yin/Yyy17xvcfZlSHvB+YmqQ7R+Zk84iq1dGGlh0=;
        b=RqcN7qqafK/TLv4iCyUdx8TrSTAHTNYD4QRq8oByW7zUGxQI1cCGRvGEunVUKHTcca
         ByhioxDtMnVI9MtxERdNZ4gPB8iF87ouvM8de1Tg6b9SC7ePrLdRuZSyOLxNHh0i8Diu
         36hUO18WvJmC4z/uKxyzeYZ+jVnetzUbzkjrHUOXx23r0CGOrgcA7VNG1AALQIHHBWPI
         JXZusIXHc7986C5LL+kYKQSwk+rdBUwZnyhkUnFTQsWGnUUaSbXqdL5Uilvsmokwt8il
         CRCx5FG58o8j2ZkOYjxBnKAt/L6Jas+5bp6/x+aJ6kdwdQlFzUMzSmBcqg+CC5unltp7
         JB4w==
X-Forwarded-Encrypted: i=1; AL+hErHyz/1MKxhHzujuw69a88oRfVsM5dctPh7va7zjAX3pLX971lOGfDagKk8OQjkUTEbQKN/sLI8yElG5HLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQvS0LCraGTuJMoRfbv+ZGQmD82HT7hxVapMe4VI0I+/rmvabG
	WHVTvb9E29nScVvipl9RSfFlUH1EID0iSjApBVpcGcgLpGdxTFIadUsx
X-Gm-Gg: AZFdTZcsAKSIAXr+pQZLXdxeGt0UE+4FM4kd2MlfuhWeDmzhz1jcj/v48AMJKc4WpL5
	xYF5WRWdwHwM59BjtiKKxgPsq7HoiD0zMnficV0aRDMW97H/JKWGkKKoLfZp7lv7sCIyQxFWuBL
	04WRg6bCHtEqBzDkhlksBxHtLZJFeBnbr4bMGs3eD976MUqOnyXDRQTJZ6d71cwQCpDI4pG2pDH
	LB6FRSRoF7d2TnJQko45N73WKjc2jvbH4wbb18cJGszTtJnr9xiHXbQR41JZyuxBj7u+7l43Zpx
	VCerC/aww/GxcRMybAeRsR6x2dd8SgbniF4eFsSlAnaBVfMDIt5gmwXigBT/xdDCSNw529nfTAF
	TEX3wnwagJvOhSiAmrVjKoVw2WanNnYOQfXmr/mvInhLnt1bx1RCoL0vXdQ0osXLZGknSyfQGaQ
	KwRtCZaYtJ0WMrOMSOGP6XLdAoPZGiXEx5yCND7Zh12Kn7EtslZx0BOtB5TlKv32qvrQEVOg99x
	uSBQHT5VOUrgvMkjb0nX/X9Fw6ANPqF7sydIgRKwBgy9+liyUA96XgjX7NEU2/e2eJfg9b4JdO5
	txWxTSxRi/q5/Ii3p8gRSp0JSEv/HajT5przQRScy2tHFJab1QNzbypHN4Yq86BUEvn4i8vLFD3
	OHEE=
X-Received: by 2002:a05:7300:f691:b0:36a:1709:458 with SMTP id 5a478bee46e88-38b27aa842cmr3171311eec.27.1797950235294;
        Tue, 22 Dec 2026 06:37:15 -0800 (PST)
Received: from tom-linux.semidrive.cc ([2407:cdc0:8303:1403::b7fb:32f8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm27590418eec.4.2026.12.22.06.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:37:14 -0800 (PST)
From: tom <tom.fw8687@gmail.com>
To: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Andy Whitcroft <apw@shadowen.org>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tom <tom.fw8687@gmail.com>
Subject: [PATCH 0/2] hugetlb: fix UFFDIO_COPY vs mmap() reservation race
Date: Tue, 22 Dec 2026 22:36:46 +0800
Message-Id: <20261222143648.13115-1-tom.fw8687@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series fixes a reservation loss bug in hugetlb when a failing
UFFDIO_COPY into a shared VM_NORESERVE mapping races with a concurrent
mmap(MAP_SHARED) on the same file, and adds a selftest reproducer.

Patch 1 skips the initial real folio allocation for shared VM_NORESERVE
mappings on the UFFDIO_COPY missing-page path so resv_map is not mutated
and later rolled back under fault/inode locks. Patch 2 adds
hugetlb_uffd_resv_race under selftests/mm.

Tested on aarch64 with 2 free hugepages over 200000 iterations.

tom (2):
  mm/hugetlb: fix reservation loss when UFFDIO_COPY races with mmap()
  selftests/mm: add hugetlb UFFDIO_COPY vs mmap() reservation race test

 mm/hugetlb.c                                  |  25 +++
 tools/testing/selftests/mm/Makefile           |   1 +
 .../selftests/mm/hugetlb_uffd_resv_race.c     | 188 ++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh     |   1 +
 4 files changed, 215 insertions(+)
 create mode 100644 tools/testing/selftests/mm/hugetlb_uffd_resv_race.c

-- 
2.34.1

