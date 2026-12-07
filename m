Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665971;
	b=4Z4U4/Aa1x/8hAYKFDxgtcbwzzhdC9sZ7w1pz/elRpuVWrJ47ZShqgH34SnQhsX8uJ9U
	 FiBCoETqzSeKWKs21nAfmNdFk+Z3gr4+9W15qK8p92qEDvW71u2PLoN2+HFlKmjbIvIow
	 r3Dq5ebPJunc97KcnHatWG52FXM2ETdGMoyfRK6saV8ZQPa366fPYcbqInoyepGHQ8X+4
	 e8LLZ6Uz8GWonTHkJKi459YSpqolymEgD+CHEhmxk2HBwRB64EBYyYgYfnma57RjAb7Jn
	 eHM/xpS7TZcwIdOVNOdO1Y8YkAkH39Ej5r+N2sDk5yFN9+kiAUJKXLNpJ0F/Ox46Xmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
	b=3j2QoZpbrSr4lAjDwWCGHCOyFnlkcjfdWcP2fjgpDBId2O00l1lMvv3ARj/TaDuF73DN
	 lsdCyqQZuxJMgKUEAHUxGh3TTOWMCjYuKl6viZbK5YirF/yDynpDmAfgSHMjGx0o68YTp
	 /FP2bLGXE+NJ6YX3jwgNofKioEUML3DaKjC083eBcuSSX0Cp4jfAEqhh7Pn/0nLhgTUhb
	 N+oueroMwzwVvilpjw+krtl9xoXhYuCq51ieizp3N2ILAt2SJvQ0skcXiVa2DpQ8Wkha1
	 2HnSYJo6ON0QSADxUVA8WbMYrTgaDrk/5nmKySUtTOHxydVn6CzNeFbDVWf2dOn77Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ITlOlmds;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C610606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C610606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ITlOlmds
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53644b28706so62116701cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796665970; x=1797270770; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
        b=ITlOlmdsgKcACJk+fsJmEb4EgMGxbjES58pOBVYAJDlJAysKI24GQTBdp5UhNFyaOS
         6SWxWLJI3jusX2ZV1gdRXbi7nejWzqIR4goZRtZe/aPiEwZOW6IbWkePeS1sfOCGcAmw
         67yxxdAa1fPzUjgznSNUv/jUVsSxbV8nHMciOQFWjIa3OfH1F41jkX7/ApsonxJfY2lO
         SHwjHs1+O98SoTVE3213TOvWeUYZ6I9C9sAhrLelp4PdEmCuVMfAicl0jaWvd6nk9LNH
         ED11HwYQr0RkgLbmFTKRE7uxe2yLZ6w/VK1H+AZspPwLGN3NmIUMzWO1GQFV1M0n7mRJ
         vGOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665970; x=1797270770;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
        b=0qfLX+562kfFs/Q/kIFE4kFRfSTOfpmb69rOyqFmvvM29WVGdO/4cF1ckn01WUKSdL
         wW0bLt2JNqclVLtFoq+RR2E349TwJ94FAMdXT+wdJSJOMlSm49nvFne7aFoVHuBvjnr+
         ryJ90AawNlmt7GYfTGC8YS/OboaOFEy125DedEvG5RlYqWoa5W2dxChhV+M/J9s3DWln
         AZ/Co1qqUgr51k0NR78nWVoTP1/tzxws4slCAAmExCA74zBcGjMeH36eluKRpW+VPHPX
         CMmclOOvP1ISAfqBTSahjMFAfocqKoLSX8ND82W9qvRZFfIkd9WpiH9HOmJ0QvrtBO87
         MyPg==
X-Gm-Message-State: APuU4Z+aKzrTJGpqeYwpy2neQCajzJjFehGCmivlg2MBpzPSOGnKrDCl
	b1t+cuTWQ8v3b1Q/gCh69ianc+BN/ykdWTEWDuoFLeqP6FBvfjEY9NtjPe+bHh4iLCg=
X-Gm-Gg: AZFdTZfuS+rtjIyGU4aZ+ypHCabtSO0mE2/1YwBczjazNCrj3aMNG8nnqy5janRrsm1
	vlLkAra9qk0/uQHzgkmZiNwG5K7ANSbkpz5O/RTPLZi2Mujqcw40wkWDTYtxG4Ob3FclT1hRpKP
	ScMuZGMjCrxs6PZqhu6We14XYFzmU5H8cNvXXYFQmW2Pr6DhINeq42ciiXVkoJbDWoquqzKNgKY
	DLq9DenwyOEgfNjt7ohgqCfw8QKgN36I6BoCpzvz5++gPSx5n0J0p8kJCi8IvUDRXD12LRxFnf/
	F32GFx4vX/kDJVdV52ULVzwCFnFbxrTn+0di2+nRpjKASgxNhmf94Rj4+4r4tlVFtMTN9D371RZ
	D82Mg5SwK/PmWRp88p+FYRX1N8tPu4K7kY81PWwIzcN8ImTX8sOGtUU5l7QWbel/Id810+s9b9Q
	xdBLMpX/wgE0iHu/Mp6kEyh/P574H5nZiwXKeawvm9iB1s1vvqzQrjrdwDtcuxTxe22SGwAQ7DO
	yZCnquBSOXCvLtO0vKIqPj2jbpDokFhwFj3w2MJEAFN/19yGJIQnHi91nmOhFBqNKNiQmKOu0Mc
	5Mgjz+hHXLvA9ukyZntYRPgMTDfaASdbko9yDdc7njUZUXBvtggrQ1zZBPUZkUnKV5nSywybv5R
	biRKb6pk=
X-Received: by 2002:a05:622a:4d3:b0:535:a5f7:d586 with SMTP id d75a77b69052e-55e38d7d996mr152829651cf.64.1796665968307;
        Mon, 07 Dec 2026 09:52:48 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a93b2sm93587736d6.38.2026.12.07.09.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:47 -0800 (PST)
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
Subject: Re: [PATCH 05/11] mm: switch to runtime nodemask length
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <20261127230128.111933-6-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-6-ynorov@nvidia.com>
Date: Mon, 07 Dec 2026 12:52:46 -0500
Message-Id: <179666596673.2841792.5088745516095122436.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking conditions.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

