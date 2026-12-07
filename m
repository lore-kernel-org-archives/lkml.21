Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669743;
	b=KoeSPd9MgJ/9SReBs3IW1nrHHw1UGqaG2lJK8yLPH7QB9RiEYUksXbZrME0Yu7g0dllv
	 D4wprY6bstBK2QpUHbkQdVuA1TcY+1rIK0iaS7Ubo4PGympqEeRR6YUnV20acxPbTStMf
	 IK+2UL1JkS6DNyGDBVSp2el/KxmJH0Lv5RVwuMF76feQrH11aWgbAZbZ2ONP6W6DZkBDK
	 URtvp6v2M/wEPRSfKnOKzKWcpEB12K5vhTPg394FGpKSBkc5PCgN85IhHJnmdow9O8uSS
	 OTbnNpgcSM3cyYl3j+lclzXCYhkxElOH45Sppd1arHQcbzW+KugYLHhxxcsjOJXj22Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=v1ks2ZL1xkHMCshW5rJsIF721c7rEZjXQRGmm/s87AE=;
	b=X7CfGoIrWgGYGBZXrh4unRRsWJAS4E5PmtLntrxTG2xBFqUocy8NFT75FSgn7Meu/DiK
	 LzWUNC0sF/rI77fZn89mEMqMy1Dd+tFxEQZNYBGGz9f/UBBnsEfBYMScBTEgVB6hqEhMq
	 60Z+8HQgYAxvlZBcJnR5eu0G26Tf/WRhAeS/O4nSG98L83EJPUQRAFLNhUyJxZMhthzfK
	 HmxQZoYVa52zo/XgHYf1SF7vtDxrGpb8YafeWw1q3sQCBabQJ3TtMgVh/bKZD9XqIqDEN
	 U7KzJj9h/m7PKiWX0rVEKm97UWflx/zA2AuNOTEnx5O1fkx5ibnzI3rS35ot/McjqFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Iu1qmPAF;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588BC606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Iu1qmPAF
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921e822b7f1so41513786d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796669742; x=1797274542; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v1ks2ZL1xkHMCshW5rJsIF721c7rEZjXQRGmm/s87AE=;
        b=Iu1qmPAFTf+N/2wg7tyRonVzqAY6ewnA1Jd6NVejLADt0CIhwkUKpMzKLajVTThb4J
         ol/uThXzVM0jQB1JwAWLCxbYFmfqtvvrGDp3VZkUenkwaGQW49X1R02ofciEFZCxfBjT
         zJF3b/sOPpU6vNvUDWGC9iVqWekdtAdl67aupMoTcloXp9ZBupxuW6zNf86M5heW9qMv
         WG5783jjVGmBvDzqfoAqxcDMm+ooZ8yvH+B8L+1QNzjQl0P41FKHYHXNb6zePtXBrTAb
         mwiT5/0XzUlGQc5RVyuYlHKO5JWoo4da/NmAFCp/6nlRqgORslPUBl4IDiNnZWvDoM1c
         yJdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669742; x=1797274542;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1ks2ZL1xkHMCshW5rJsIF721c7rEZjXQRGmm/s87AE=;
        b=HxLBREfLoSFkJdBeTWY9Ey3b9gLWpSTAkEq3Q1tbjt0RfrIbz+6aHaWGpJEanP/XCy
         3RrlvXeuK860IDv0oauD0vINlX9gVRdMvxtue3kJNn7fg0lzdhkQekGH3sHOltE0fEE5
         sxRqShPNAX2L/xE7VXUb7rNdX7goO6PCPLlBmwMYjwjF/iHxLC9Ji+I32B/10sfprsR4
         TJ3sNf9fnCPQnbHZ3c5ttz+bnRvHw5eu2X1/KUVuXQpgw56gxuHjSi3abjkAjAJ5wksg
         Xufv6cO5lN+fdDoKZXfUJ7X3DlZIcxaqU0lvzOcMW90AoSEdU3Ic/n27RbFXym/39Gej
         qyJA==
X-Forwarded-Encrypted: i=1; AL+hErG+CH4GX8EVx8UlOaOksljLyHQQ7RSDcNHlDUwOeiHYLGZP8OQLPxsPrp8nkTkHqQrXRzlL2mk3TK9IKEo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4A3csf1SQE4WGEkJfnPwX3QOyG24hhjpIZFxpMueFE190titG
	2dOZI8LBCO+831Mo5YVttMj4JFdBV/KVkqykQ2M65qsPNYuA88H9Oz3+NLLbzkIBXHA=
X-Gm-Gg: AZFdTZf3glVFV4k7s2U2MotvN9SBAsgDsiT0o7u5D7xN5A/ITF4BpNFfTBljhyKU99r
	kcLpFa4+Z0RT2c//OBfr57GmMCpUEB0DSyh3cETimRBg9iGZXOdgA5tAIlOVaUV0P9PdiODhlp8
	zoy8h62cum5JAfGFuqjV7ioyBGdWy5RCrfQktM7Cfyxgrd81GmmAnnbqI6GjeX3JvSpmOG4vzGc
	7WycegfQlkrF/2Djckpcoc5SmGSMPuPe4oT0gv8cPMW+ZQTa8ROGUgj/8jFCTHoHq+LYJqADlvm
	dlJgCM8NElQFpAzJOd+yXH3MUkYmsOAhdpBmAgBWbRwZpQHgl8SjV/WlChz9oKTCbJMf8o+PZDJ
	87ouIhPt0ocPJ9gEH5OwTNWe1RNAKir2lRrJfku4yLSvNCktFaoOCHS88za/UUrwfGcQyYGNA1X
	YWUjuvn72tfPCMpNth55Uq8iWoAAIZ9XDHO/SZtRveKq2KcD/yNxZWj0NFhZ4rU4XXxbMkZx1bJ
	bg/ulUMC+tOtFwHYJ2hfmBQB5/cVEZxfiN0mK2C9ZsyAOMWCRLbBeNpIQXFYeRl3B4INoVe0CEE
	qSSDLQwmIq0KZj6gtExXX9jV9yoqK1U9eZGoODmAB9j1iFinUdweqdbvbAU932zNEGoWJhAhtkN
	YQJlillw=
X-Received: by 2002:a05:6214:20aa:b0:917:8a83:a15c with SMTP id 6a1803df08f44-921e247b1b2mr175778656d6.34.1796669742162;
        Mon, 07 Dec 2026 10:55:42 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057db21sm97380626d6.18.2026.12.07.10.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:55:41 -0800 (PST)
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
Subject: Re: [PATCH 0/8] sched/numa: Placement signal for memory that NUMA
 balancing cannot migrate
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Zi Yan <ziy@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, Mel Gorman <mgorman@suse.de>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Valentin Schneider <vschneid@redhat.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <CE04EB11-F03F-4C45-A5BC-F6950AD2B9C0@nvidia.com>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <314B1CAB-97D6-4783-87A4-2069EC03A0D3@nvidia.com>
 <179666043235.2841792.13416252302668729373.b4-reply@b4>
 <CE04EB11-F03F-4C45-A5BC-F6950AD2B9C0@nvidia.com>
Date: Mon, 07 Dec 2026 13:55:40 -0500
Message-Id: <179666974051.2841792.680661504294918838.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-07 12:34 -0500, Zi Yan wrote:
> On 7 Dec 2026, at 11:20, Gregory Price (Meta) wrote:
> 
> >
> > this seems... reasonable.  Though a lot of the sashiko feedback is
> > essentially "this is a highly inefficient way of doing this", which
> > a brief look at the code seems to reinforce.
> 
> Maybe we can relax commit 03aa8e4f2732 to still allow faults on these
> DMA pinned memory and use the faults only for task placement.
> 

I'd considered the same, along with DAX mappings.

Although that might cause other performance regressions.

There's a lot of space to introduce huge regressions here.

-- 
~Gregory

