Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619870;
	b=AEJrqOM1xALuJCZzfvrWMNrKASV3/5mDXbmnP1AFtWaZlkyMi76Ufox0E5+1BFVraaih
	 NtH3Ukl0kyX+dQwKL7OrkCy95NQEjFbkldv16JRWAFAdGPQOqqulCuyDbVzZcoeD9oErL
	 dgYtyKWLCA5tf+PR82QXPnGvEjjNHllN41Du8SsjzNWJxRC8TIK1Hnvw4xt6gPnpjZ9zk
	 LVj8/gtDW8O2uZn6rZ9pSfJubS5ybAjSpx9l/iQkmUFNg3ExXYjS9E6ZhJXJwhz2ZGnQN
	 /V9N6UPjGKdqlDU3fM6TPLUGXs3VuGrI5XZRzTwc+RytUyzJzWtmu9D7XpYT6agVqdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lbQvKwiwXfd8pVMsr8zkq8yjWVphW052x1/5Hgqxc6Y=;
	b=LoqP0FM3HVHCPJ1dhhx0zzfUnfJ7a/R+T55DUd38RAkCClPyu2rYLhwU85uEft0UdExO
	 Luu90LgIzDdxO7XdpFuIt9ddu4iScgadSOmUaYYwDjRovRCyWSZOSOZpTn1PI7MlyAIcn
	 oCFcWhl4FiK9p1sHSFnZaCOYs+XoDT8Bm3+yW1k1cuqltor2WwYCh4JdqEiNmUmtVWK54
	 D5Hf2O6mImOeSYekn5BMDJ1tGAdXU9ux5aPchBScGO4bc/xbNFIWaGaP19NWI1q4HvNmc
	 VgWTaW8yltYJtRQqFJ5sqLTINfc+ptJQcCNjicL+K51FvlcjJIHIzTEKNArLz8RYEJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTI7u3Os;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DF6606A68A
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DF6606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTI7u3Os
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so2510282a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619869; x=1799224669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lbQvKwiwXfd8pVMsr8zkq8yjWVphW052x1/5Hgqxc6Y=;
        b=HTI7u3OshkqaqCacgEQQwhF2fLOWl7HLPEUzFTEWdpvbpYoGYs2gflYqOT4+KJgClJ
         +yiHMR8B5KpBLliQ1gyow0vhNSS5EHCjtSDZxGP1uz+L0oVKZEdJtjlexGuRKUgGzlt3
         BQN3zlBajQBXWfVlZMJ4AxYISLh1S1htYwIoBoOsj9dXTUPxW68CkBc3YfeaK1c6XCNt
         GlaIe8TWwTF0Gef/sSq+2PslvBOzfN9VXvlkC3r51xt5JO+IKhYHq7RwrftZ6PFuw7oY
         VhdTM97GL3RSC8eVgm2+FMM4amehT7UPpeIDHK/jUueh3nUYI9yxy7MlAwxIdc6PLvgi
         bNuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619869; x=1799224669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbQvKwiwXfd8pVMsr8zkq8yjWVphW052x1/5Hgqxc6Y=;
        b=NXk7xvKSph4DQrc1fH7QYQG9k9Tq6ifB3EbPtnVd32XK/qFlvPxRFemzHnRYj2u9wE
         2z6AGlhAwwszJHVA21nGLXhI2l51DHTvGXYbOBxV2H311NnYPSTGy2PjSdphMLvTOyw+
         29bK34WiVahsDiiejbBg8dbLz0f57tFGQFcpPGWXFgZb/G5JTvrrPYctm9KlRnnOt/32
         242ysWerjh5h6xTZHI1vh2wFLxbvdKZZvYnpu746U8ihy8m33tE56nEZfYauWCWpl0/f
         YTQxHmqHad70KOFreiLvDdDazfn55BsHFvCUCekW5iMhdQ86695VhSHPhj7EvsN28gqh
         E9dQ==
X-Forwarded-Encrypted: i=1; AL+hErFMMVOIgniTbixzrVaXRGXCDD4/fRX27SmLFsFRomxkrfOsnVVeoBrgsNceryb1pWy+CaB6o6mEyFEDyE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpoZ2mXA3aiA7Z+dJHS3XXsoZzPqlua6M61XEwDmlSy/Jy53i7
	CWiCxargfw6rjUua2E+96AADc74nGh7b9eAh8UcTKULMRmiSgqKK4b+Q
X-Gm-Gg: AZFdTZfRM8oV8PgU89hIqiLIPG/Er3ReRLg+3P7mQvwNSlQ4K1AZmEdzQCEN1PBh3eE
	TJypkWxfVzoy7Usp796+k0usq2/uCWLKDvwglxEl34rAjShhI5nbm8RwPTNC+BhKfUcLLJXO9Bz
	L7EaeDdS/dlrQJmpyFxDiYI/KTqn57soqeoaZwNuuMb73ZH8vmZAI0pp2suv4Z+hUCTIRtyX2Ud
	Gg53F+m+A8WMZu47erompmDn+/aeX1TX3R2+nMMkA+n9xlj9qcQ2PIEYUKWdypXoTxKq6vLiH57
	hob5TFsa3j0hJGsRM4DFNy9ApaK6rq+VwsLi7KsMipBIQXmVWo/v7Td0HTTGqdBcdLec/Jfngkf
	GrbPQxrsMroSvafb4Detjj/4dOxCChOY3qkU/kzItZE/1jg5CPPcqaoXRdvTIGbDAKP76DKpp54
	h2LMa2lDtoq/Mgq37kcUQmHn/mALoKQ9KgrG1RLaLuJt1Rf9W//5312FF6Ugi/JoP4UniqZygtZ
	ffyjV8wwTEo8DOAk3aOhqC5krhklQK+35C1tO0P8s+N8kfXSutIvLE9oj9FQeF91FrbqAlCcGQx
	kJpWSAsJD1LquUA5FLEpfgAlCLw2jIDVLi1QmU1CadJ7Wdq7XHHZMDbuRe3B1WlzifizwSjaEBu
	zPQiqAw4OWDME5S5xmbwW4Il0KBOaFgNuBH2gDJuxOgqRT4MiidR3SD0y/F6I3eoIzBM6sj2Dov
	YE//sdXnhFVqsYTZjrXad1OcyJY4+w1miQgac=
X-Received: by 2002:a17:90b:4407:b0:3bb:73bb:766b with SMTP id 98e67ed59e1d1-3bbbb7ca330mr19605263a91.65.1798619867558;
        Wed, 30 Dec 2026 00:37:47 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm44463894a91.8.2026.12.30.00.37.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:37:47 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: chris@chrisdown.name,
	baohua@kernel.org
Cc: akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	david@kernel.org,
	ljs@kernel.org,
	riel@surriel.com,
	liam@infradead.org,
	vbabka@kernel.org,
	harry@kernel.org,
	lance.yang@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	minchan@kernel.org,
	oleksandr@natalenko.name,
	bgeffon@google.com,
	steven@liquorix.net,
	suleiman@google.com,
	yuzhao@google.com
Subject: Re: [PATCH 3/3] mm/mglru: wait for a memcg that is changing its generation
Date: Wed, 30 Dec 2026 16:37:37 +0800
Message-ID: <20261230083737.1124155-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <azPtfWob3Yx-uy2K@chrisdown.name>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-4-matthias.goergens@gmail.com> <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com> <azPiyPY3JBbt9Kwk@chrisdown.name> <azPtfWob3Yx-uy2K@chrisdown.name>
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

Hi Chris, hi Barry,

On Tue, 29 Dec 2026, Chris Down wrote:
> Maybe just drop the found check, and always take the lock before the second
> walk?

You're right about the gap, and I'd like to do that in v2, but only at
priority 0, right before reclaim gives up. At higher priorities, reclaim
tries again anyway, so there it would only wait if the walk found no memcg at
all, as in patch 3 as posted. Doing the second walk at every priority took
1.06 times the CPU time without patch 3 in one of my tests.

I tried two versions of the last step under KVM. Both always take the lock:

  A: then walk the next generation, as you suggest
  B: then read memcg_lru.seq again, and walk that generation and the next one

B also finds a memcg that was only moved to another bin of its generation.

My test has a big memcg with memory.low=max next to four small ones, and
Chris's patch 2. All guests also have patches 1 and 2, and 4 vCPUs on one
host CPU. These are the direct reclaims without any progress, per million
(95% confidence intervals in brackets):

                       10 ms delay in every    no delay
                       4th move of the big one
  patch 3 as posted    2208 (1977-2441)        849 (794-907)
  A                     301 (208-400)           32 (22-42)
  B                      73 (36-117)            11 (6-17)

I don't know yet what causes the rest with B.

B isn't free, though. In Chris's case with 8 GB, it reclaimed 0.88 times as
many pages (0.83-0.93) as patch 3 as posted in the same time, and A 0.95
times (0.91-1.00). OOM kills there: 39 of 40 guests without patch 3, and 0 of
120 with each of the three versions. In ordinary loads, I saw no difference
in CPU time for either, to within about 3%.

In loads that can panic, without a delay, 37 of 1080 guests panicked without
patch 3, one with patch 3 as posted, and none with A or B. That one had
plenty of swap free, and I don't know why it happened. In tests where swap
ran out, guests still panicked at times with any of them, as I'd expect.

I'd go with B for v2, because it fails least. But if the 12% matter more to
you, I'm fine with A. What do you think?

Cheers,
Matthias
