Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067623;
	b=wQjyMkJO+ez4kVIwKVLWhqH4HvURFmaYkEJoKs4mn9ch/btDVxwLoXhuHVb9w0HtoVZH
	 +80PKuEMK/SG5+jfBW59tL5YMhA+VFLKec3NNB2OwPl35Z75KoxYgvO2M687sheTL5T3j
	 fgXszrdwVTcydRQ/GAsWuLuBbESMAPSwXNgJ0C/Ag3U6AxGHzqarXoldTNswxCbS4XWbu
	 ygpxfYcI/frN5f5WeFwjL6KNAxhelOVqIHlYCag+8XchTJzIUMg8bPojunrWvrQA/GGmi
	 bhJufDIMqKiNimJ2/ShMJmgSD4XvLSU6UWzQhRaN6mgfpeAHabISE/1dgt1XURno97w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=t26g/UdAl2h1LReUrup7Xr4G5JiZQ74GlWVdMbD3qcU=;
	b=uj9YRSaus1KqRkr7ap19G8nsyUYXwqQL72mmtlAtFSK+8CjnE+QMpy3p13dLCkGtM9rB
	 n+RMOY+ZIzfrSmbd6JaCG5EchSsWOEuzNi2SqmvuW5hvGh4+VKY78Kwh93/ookJF6tBB5
	 36wm0VWekBLZ1YNsuM1vO1cHULUXq8CdWqMmSHCX33xsw/+/XQfHp10Bgl6rWq2YPgOKc
	 96UEj1Q79u2eMr3bE7As+NPHN797KgLBUCa9QI6Tjl99OKYxqU3YzuUuedZ7l/4y1DcW2
	 32BaYW2JlaOSsNOMC2kvzEVXKOd7Gk6L06IwnT2Iaguc54Ko59qXA+/lof8SeTh5qRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hejKI6xr;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43173606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43173606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hejKI6xr
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f05bc71e01so10364235ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797067622; x=1797672422; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t26g/UdAl2h1LReUrup7Xr4G5JiZQ74GlWVdMbD3qcU=;
        b=hejKI6xr7AsSDj7Y35dCVVOTHv6AxsFkrFfQPIyaLoSzkCVdC9bplckGODhVqHcUt+
         x8KqyC4VyaulBaydwCunJcwhCDV+yHpOM0JGEo+1hDuaaZYok1oc1LIqZlRWearexx3g
         gMAcu8wH21W9PuXIu24t1sCdPEfbL4DNKVUdx+bT9pp6eHgz5T5bR1MHtriPIFl9TskX
         +wzzU7O3JwT8PBJy+o/fvoWnLFodo06X8OsEfubeHq1Muogj4eRhJOVKZFTm4gujqNQ/
         tEueSDeINiY50w7FsnHok0ODTkq/zRzoQQjrZSGMboAmsrTh8W4ZziUgZSRXaMLZ9aiX
         UmCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797067622; x=1797672422;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t26g/UdAl2h1LReUrup7Xr4G5JiZQ74GlWVdMbD3qcU=;
        b=JxBBuV2gvGJTsPZ7gxuBXh9Bg7E0V85tEkUC5MCkbRpRnsbwFd8RcDbhHOSrceaWS4
         TWByaeBBR09l53BOFM1QnDNtonQdaOeuBJY4VyrOTy6/8PRF+pbCAfgazlVMmPEOcPaj
         5NMMvwhvea9+VoB+ka2VuSwA1TUAjV1LFKGUD++gMIKIMh68jrarg4kknETyo0saclvA
         xEdCP//BcGiK38sHSmmkuyHlgdQsjlfpvCj+fvYbbdM0g3wsZAfn6dcOELCyYMprNB7f
         GPRudaRRFRpDJ9p1jblspQO+cg3bJG6R+mt/EPnJdT1pTH+Itk/kgnYXi6VEggg8WBMT
         te9Q==
X-Forwarded-Encrypted: i=1; AL+hErGWQWVdrgJf7crIMc179B8wKGxbiS5YQALJiWAUfxCwubW5ZDeQbbKMj509qeIX1O5gGl3E/WEvhl09DRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu910+RFgWzjR6AiYgXLx7512ceCuFrrVUYNnM7+CWGJt3HK25
	PYJ68Dxw0Ptl/VVFBZkVkARaG/COO25YOynVCd0AU/IYvkKgsNe6e/W6
X-Gm-Gg: AZFdTZcGwge6RasgzEm5kyFnjdojwuU9XlXvchNE5Ary6CT1lImEhI/i9YXCF7I5vL8
	Bbo9NYNwhrbOf4M9KvBn5VDpTWpk5xgwXCjXISJp+9kzOUbjHQI8Ho8His+c6siKJmuY7JXSos7
	lX9Hl5ApjHQVK0+s0Rra7POuBv+qnByODvIUIfHztM4aCSE0jyReDLNMsTegdCthrigD/5fka13
	SpKbTVIRVVDR94d0qge8rxyeOZgqKabrxO+7NBbrcw61soDXiv/0HwMzJOHcobDZBU2Ar5BCJ9g
	i9Uvh8/eOo+33rlLmO9wbwd27s+RDno+k5aYH+GHtcVzZHAVKKKKA1lVIetr6LHzPrFD5EDjYwy
	L0rSPCdAMaPehxT2d0r+5z5i8CgqYl9595UxFXA3+fMfdZidA2gOhn6cr0YCOeMa89xL4vqLWRk
	rlWKz1vURz1fSowWs/Drx8JPiPPdEg0ALr+fYbRECNQ03D/toIw/tfbnpGANaA7BMTgZz316sJc
	ZLLZ/ZVqYKscCVv1j8ku9AxtpzZrPZ1+jVgs0rr44GEr/iSLnVZVW0AngWQiCt0G9lOon8SGO09
	RbIPiO7e2MQgFf0s20Uoh6fmSJ++IpmGTMuVM+3F+rkGwBRLggD2ww747OXJt5XW2ENwk3PPWEW
	PpyuWRrw=
X-Received: by 2002:a17:903:4b2b:b0:2f3:e984:8a12 with SMTP id d9443c01a7336-2f4a94f2111mr3994495ad.47.1797067622532;
        Sat, 12 Dec 2026 01:27:02 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.13])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ade703bcsm2242515ad.56.2026.12.12.01.26.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 01:27:02 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Kairui Song <ryncsn@gmail.com>,
	Aveline Noir <jm5905938@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Qi Zheng <qi.zheng@linux.dev>,
	Wei Xu <weixugc@google.com>,
	damon@lists.linux.dev,
	Suleiman Souhlal <suleiman@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Yu Zhao <yuzhao@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	linux-mm@kvack.org,
	"Liam R. Howlett" <liam@infradead.org>,
	SJ Park <sj@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-kernel@vger.kernel.org,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Vlastimil Babka <vbabka@kernel.org>,
	Barry Song <baohua@kernel.org>
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
Date: Sat, 12 Dec 2026 17:26:50 +0800
Message-ID: <20261212092649.40485-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com> <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org> <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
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

Hi Kairui and Aveline,

On Fri, 11 Dec 2026 02:27:03 +0800, Kairui Song wrote:
> Hi, Aveline, I think we might still have missed the page table walking
> part?

Yes, I reproduced this. The walker cleared the PTE young bit but
left PG_idle set, so the idle bitmap missed the access.

As a short-term fix, I tried clearing PG_idle in FG's existing
cmpxchg. The bitmap then picked up all 128 pages I read, without
a separate atomic clear. I can send a small follow-up patch for
the walker if that would help.

> I'm thinking that with FG, will we be able to simply get rid of the
> idle bit, set idle will be just a folio_inc_lru_refs with a special
> flag as parameter (lazy promote that folio directly), just an idea,
> will that work?

Longer term, I think using FG to free up the idle bit is an elegant
idea. Kairui, if you're short on time, we'd be happy to help with
the implementation. We can also review and test a prototype once
you have one.

Thanks,
Lian
