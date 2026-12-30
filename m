Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600576;
	b=CBfbmseom0sgpyXwzIRj2SqdXFzEb38uXh3pU9Pvh4aOjrdcPIjOcSp4a5obpOAgWbEK
	 Xp5Z2DU0MauYXnwxWBGu/ThRAnPASSdxp5H2GeZosS2jnoYryqBYw+HewWGWv1cOoeJz1
	 vhfA4azfOSyNerJN6/rOzqaoxxf/+TSsczP3k7K3nS4u9Hjh/D4uf8nWJuEsdWuIz4TeP
	 eukEN+ucIlCEWKTp1lTzWMutPVPqDwc7rLsFQFCf9cbzS6rKy7Fqb763Qz1Hcc7zhctNB
	 6bwRGPYvGaNGpLjDHucYTdIfT8SbSkI47bs6Aa5dHqeCvLbXywzdW3DgL5P/WIXjMPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WWopiw9d3TeVfzV7lg3g7iWlltDk4OtgArGl7m3b6q8=;
	b=yENIQbCIKAJekk8FCVUvHG1KTuLZe84r6L5U890tljjSq68CXH8/g7YNkCuaRK2hfDE7
	 ItxBUzOpk4YkzKn/CJzbpY77AG4fbmgiUAxRdshWt3xpdDhMmgmiexAsy1V02z8C5NNgM
	 701P2wAKgs5rzgKsfnS74KLLsHn5xJ5YrbKxI16oVA3UE1qtxT4wYXVSNLy3dWmT3DW2T
	 ShTT8EMNXz6jAMMUeuHHgk9zps7M6pePCWolcWfvAgZtRD43s4/l5NAT7NnLduh2W7OJI
	 wScusiYv7Q2OejtEXnhLGckhRiwlJQnKldjRCjqENZkjEjxPlSPzFpxaLlmCA3wpl2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QnbRCMst;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B646D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B646D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QnbRCMst
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f156ce1844so3874579b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798600575; x=1799205375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WWopiw9d3TeVfzV7lg3g7iWlltDk4OtgArGl7m3b6q8=;
        b=QnbRCMstgNIk8gq2dN+hwZ8zesNA1n4SADd4dWVPSeEUCn2LLyZBmcHGAG5KE1qjFw
         vLHIwI6wxALArXIUaJOqvMo+/mgw4kqiRUt58z8SFiNSItt9nfDhXYONcOQdalDoqtZF
         h3mlP+OV04Y+OmveBCworweM4yzmit36eNMlMx3wSwhmxOtJ/1JyyxhvI101yELYipkG
         Uq8fwVrFzu6dkXSKLGkvA985WM2FhIjWEnwWtpMeOIrfFNEhEFZzf3aMXCJg4/2tLzCT
         jE8B7IlrSTxj+Q6QU3ARlFa/6uDlf4ovRHDaiTT5CeElUp0aU0wFtFgkPx11JSKNgZZR
         GJBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600575; x=1799205375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WWopiw9d3TeVfzV7lg3g7iWlltDk4OtgArGl7m3b6q8=;
        b=A99z40bAaAy00Ix7ipf2cp5V88XkO7/fiWceNnEUrn7fWQ9nvcYPloKR7mvHUtIJTu
         ZKUVLioPBP72vdnyxSSODB95LSHWKuw36AFtyXsNBPEyb2NJdPd+gAOBJOHsYBs4tnNf
         FxWRNHN8wrfsDzWQ5MHu0bREqpaQAlrs9ElNAWqj3CJdPQDtiBEzrNJm+VJu4i6x1b2Z
         q3u7jOlLNFSOTXQ5w+ROhjn5bXB5dKSw2xnl9IBJFD5RcbTwqpTfN61lz+e/DcYUBB0v
         0cFi+7YuRWF11bTumui3sFXjgdpkRuT+cUVFRZmN2QsavLDlOsM9ONfZpDYywSTHsOtx
         pq3g==
X-Forwarded-Encrypted: i=1; AL+hErFAA/kUMZZNe1JSd4BsbrYR+dfXSe3mapMQNMu0gFJu66vBTG1t+l0saKBe7cW8wy+5kzAXel12qsvNNqQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXjGl0LrZ9OwGd7p90cpZQEk7Cqbt6WgKedYi6aGk6AbvhLxq8
	HdWmZOnRzMD9LXdgNbXtOTEVe5YzI+pBUc9ZxTqxQ1Q/SbWGo0lgINii
X-Gm-Gg: AZFdTZfctWIYEeTRRW2PR214IvSEYMvu+9ZQ45dT01NA78gSw1jvtfz4dEoEK944WIY
	W7fNaiVi1ilJThrU23a9uXkfVV6cD5H9z3GAU6gi9LSWkA/i88cdzMo39LeARQKXYxpiFEFpp9j
	hIhyDWLcTq/6ELyIbwQmBwDT1+NJLrM1s/CEgpOjbQ64d9DHKKenRqOt+RunOO/L6/oiw0KedTR
	d2rVKyp2JKxO9Wjcqw7eWKQ3bb03UNyIO96eSOzjJTlIUwRSughbLzGy1t4sUkDkZAjBP0pvSp7
	3hmek4DhR5kaRtzkARDUV69fE30WWlEERsUGlagD+kSHLxWcRo9jbQhEfPh8lyWDmqMxiFK7TIt
	JmDkCJBYYlmnFUa7Cjt/rMGMvPEIFKMgXjd6JijAI7tXoUNA7KDKWPxaLl59t3o0eDVsC/m6RNu
	ddlv9g/R6ULAG5xkcSdT6DtBFWaBp95SBXnv8YwznUT/IOmJ9EZm8wVdHc+ROSByRkCvqCFfbPf
	wH1tkX3H4kk+3Y4I/qX6CkU2KvEBNBCJj/aAJSmtvHTRfgS0DZhRgzy6Wn4Hn/ODx5lpGPX/J0t
	R3fpLqIVnPH1ziyBJb9r9CnV4aWSi4DU/zmpHTAUI7wVc6eHZAHtciNzqHDqGge/asW7ddOgwEl
	L5Z+uMF2vNYHpZVTL0nAnb9jZ+pldOnbOaGKiJuhuoUsXvjrSnFadYwO9Od3PHrXdxGcOIoDBZ2
	gDUciRAG9fFpkjcZFb18suyD9cx8dhBkIMZNA=
X-Received: by 2002:a17:90b:1dcd:b0:3b9:6a50:d4c9 with SMTP id 98e67ed59e1d1-3bbbb4c6d7amr18582146a91.47.1798600574638;
        Tue, 29 Dec 2026 19:16:14 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm51430883a91.17.2026.12.29.19.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:16:14 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: liuxiang.277@bytedance.com,
	akpm@linux-foundation.org
Cc: ridong.chen@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	david@kernel.org,
	ljs@kernel.org,
	kasong@tencent.com,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	lianux.mm@gmail.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Date: Wed, 30 Dec 2026 11:16:07 +0800
Message-ID: <20261230031607.3230862-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229131615.559130-1-matthias.goergens@gmail.com>
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <20261227192558.949354bdecb16afe88423eed@linux-foundation.org> <20261229070153.2580621-1-liuxiang.277@bytedance.com> <20261229131615.559130-1-matthias.goergens@gmail.com>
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

Hi Xiang, hi Andrew,

On Tue, 29 Dec 2026, Matthias Goergens wrote:
> With 4 vCPUs on one host CPU and 100 ms time slices, 26 of 400
> KVM guests panicked, and 0 of 400 with the same check as in your patch.

I've now run your patch itself under KVM, on mainline 19ccdec18fd3. Two
variants of the slow disk reproducer, one for the whole VM and one in a cgroup,
ran out of memory in 40 of 40 guests without your patch, and in 0 of 40 with
it. I still think it's the right fix.

It doesn't stop all panics with the mapped file, though. In newer, shorter runs
of that load, 2 of 100 guests panicked with your patch, and 2 of 100 without.
The two with it came later, after 8 and 12 s, and almost all file pages were
still mapped. I think that's a different problem, the one that patch 1 of my
series is for ("mm/vmscan: wait for a contended rmap lock before giving up on
reclaim"): if the vCPU that holds the file's i_mmap_rwsem gets preempted,
reclaim can't unmap any page of that file. I could reproduce that in emulated
guests with your check, but only with a long artificial sleep under the lock.
So I haven't shown that it's what happened in these two.

Reading a file larger than RAM wasn't measurably slower with your patch: 1.01
times the CPU time (95% confidence interval 0.99-1.03) in 300 shuffled pairs.
But that load hardly ever reaches the changed code. My swap-out test can't say
anything about the cost, because even reverting 664208a30604 made no difference
there.

Matthias
