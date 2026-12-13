Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182699;
	b=ZPl1p/JJqb16aVbI7CrJUZOlfmtKbUh87VYiCIFgX2CbQWC4Ge4tbsTRmcu5RLtGj+L6
	 D6xQPX9/42RAh59RiFSDr2wCkxSSjYMbAMOUFKu6xDJSt4kc13PsC4D2MLUiWauBwsTJY
	 CwnB7ob3mdaAkFsiV014ewpMK9Q4MFFiJeOutmwmONerSI/CCRThAJ7lzUu2avZ8jv/m9
	 gyBca4iV0pBgj4VhxccISqZ+kXofHefF5Z6uM8eIcGgsnT8nwWXs51LYttS/Ow5Mxschq
	 VGdaReoDcN5NXUntQ3WElcYEANQo0MwG0tZdJBp5hK+TfR0JR7VBUqIbUP4eDCrZeMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=XqrYnZiwv+AJcjLLFn7ayCD1moi1GWIx5X/xvswXPXc=;
	b=E9iJJ64THR8r8bJBReLVmzqwdEBGOqP1rdIDhUtJZDw6b01y5uEtMc1NOY8Ok07g+Uaw
	 gRCDHTVQ8p44t71XqEk/Hn/QyodejTGCM3NKa9/a5J0iBIE40y4dC1SDd9kHmOkGFynPB
	 i5wGWJMx++KroYb8Yy80JzI2h3IgL5ntEJf2iomMQsHAHhsi5UzRiQbt2TH8My3K6EBsn
	 O99QwQIN2eZU0dsGkJGJsy/fPac8uN75vOTxcfd0D1TgYg9O/jPQuvMP3bfyUNKop8SHw
	 32uatWk10MxosKaCFVbesTsELc+D9NpiTqc4eNllXYySIBt2q61bh9elksGYrOh/XDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ys5a1IWj;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB84606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB84606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ys5a1IWj
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso11212315ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797182698; x=1797787498; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XqrYnZiwv+AJcjLLFn7ayCD1moi1GWIx5X/xvswXPXc=;
        b=ys5a1IWjrgbNN1pnCQnczjCmCuS2xlsfPH0NW5rrWXtLC8OfcDBrMiD5onWxAmH7o2
         loFPm9+kaYywh6Jo/XjWW3LoIDnCkwIpEkBBhvsskRXAGx6t+1DFZpgyOXYhiSlsJoeP
         dcDKxXyNFJrEQj/DgrB+obnPQWOOIIiXFq3Hp0PX5YeY+cDyH/H3du9hv9tFvenH/TY0
         2/c3m1Ct3/z7mGiWeG2aP1N7evz9YFowjNaSo3weF7KQ24vqKRsjF12VRTvswae7ySet
         9fBeW0EZYuv9HuLIQGSf23YVcb9qiTZgsxRMtbx7rT/riQBzXeb7VbKcqCXLkYlhdjzz
         fbcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797182698; x=1797787498;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XqrYnZiwv+AJcjLLFn7ayCD1moi1GWIx5X/xvswXPXc=;
        b=Asjql8DkKiJ3QIA32yAjshdeRNbyLrElD8yGXUNEZgtMuek3xLYvSraAzJI5ytXMaE
         KEC4kO3+y4QgTfhLJ2ND/KOeQmPvgI6CYf2vW7d9MEhRejqQh8N3rCUrCwKWQUWxqZb6
         MruEMvRj2xYMkriBljuNsOXCVBWTwBwbp77wSLWAx9EgzL1TAH8gBDYJjn7WE1yn2JIX
         fNS5lO/j5x2ljXs8UFwE8829JfWNK/jQmwBRszN7yiSbU2HLHI72R+5l4VG+LqDzU8N8
         q82rGFhGVX0EMAR8XOBe1KXF6fWMFpDZX2iOgqANh5lkv94kyYxJZ6pxZ7uVELDaCx9a
         YyYA==
X-Forwarded-Encrypted: i=1; AL+hErGpvPlyYpK3pGFB4nMcp7jeU75bNQXVZCsLq+I28CED0tBvwJiDs371cV6lQAeGOdiK8o585EAlJWbnY1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyO+wgDI2Esiqfy68/swN9enPfGW2Uw0mQHo8wsnLkGH/c+8Qx
	e04ewySVpTB64RWDny0gBFQtnDYy+pW0ChDfrUAemRaUjF/3Ye/KOpGF
X-Gm-Gg: AZFdTZc36XVXc6MaYSSNSfDKkJ+D2HEc8rDjiWc8WrxnLrx3AQy/zKbgmvQr30bW3hC
	UA9gU+lEJg/gPFii28hEozDqJQbOIZl6hZJHNNNPuh9xHw9JuRUoCOm6G8ZMbFmwU99ugOJiBxB
	OSs2hxFZH6/MQEFJRIZ2BmusFJDIAinVXTUXa5vPzehGqoqT4OYuCNhhwmQYh+ZT+Lswv1P22V1
	pS8RFItOFKJsHLdvCRYI4uOSBTBfAv+pKhD/vuT2SNDDfiQ6YFssjFdYAzAud4KT70UhyBWzzQd
	A0yZvtmgURnBE3taZkrYzI/wdS8C/X/72ghuu7B0oH23G/UpMXfNjmliunuOH7rCmVWKu2dSwGP
	ulOHoo1zTNWEs7MTaMyfHKBdgEL9ydapGlOgmIyAVS4cdtVSN09AWeyT3+N33DQxtDBzREdfgRi
	tgyQ0vMimVQ88WY3rOwwVfLCloV805Eg9t6WbCsfeW1lQCDwqpMp8kQXuEEe955rEUJ1NmgrDM6
	1+G3H7ktJ3wQ3k1Cyzjmd8SislahX/SB8HVSCe9p5IqHWfrbuMzXYyNz+WOgIl3uAswTtDppu6u
	bOVeB0Svp5rkXhfdenhrj9LTy6ahqrvgsBn18CTQcOl0q1BeykrN4h0ADMj4G7UPeeKeKXvM2dI
	44lIQuka0t5bBgj+zYVFs2jxSkWaiHlrFRGTGQh+RfiLApN3YbuVfeazCf31IhA==
X-Received: by 2002:a17:903:3885:b0:2f0:3382:cf52 with SMTP id d9443c01a7336-2f4a9296853mr33947175ad.15.1797182697851;
        Sun, 13 Dec 2026 09:24:57 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bba958sm20598525ad.76.2026.12.13.09.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:24:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio
 accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 14 Dec 2026 04:22:32 +1100
Message-Id: <179718255268.388778.6537896078957883212.b4-reply@b4>
To: Lian Wang <lianux.mm@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>, 
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <20261212092649.40485-2-lianux.mm@gmail.com>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
 <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
 <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
 <20261212092649.40485-2-lianux.mm@gmail.com>
X-Mailer: b4 0.16.0

Hi Lian,

On Sat, 12 Dec 2026 17:26:50 +0800 Lian Wang wrote:

> As a short-term fix, I tried clearing PG_idle in FG's existing
> cmpxchg. The bitmap then picked up all 128 pages I read, without
> a separate atomic clear. I can send a small follow-up patch for
> the walker if that would help.

Thanks for testing it. I think the same trick covers my patch too,
since folio_mark_accessed() goes through folio_inc_lru_refs(), and so
does the look-around when there's no walk context. Clearing PG_idle
in the cmpxchg of both helpers would handle all of them in one place,
with 32-bit still needing a separate clear.

If that sounds right, I'd do it as a v2 of my patch with your
Suggested-by. Or we could make it a two-patch series if you'd rather
send the walker part yourself.

Thanks,
Aveline Noir
