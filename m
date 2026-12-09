Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816661;
	b=jo45CSqtg/ovN/hs8z9Wfpmlq0GxWv6tkCLkV/pwTCUha3kdFMmwttSCCTTfOdGRRlC6
	 5RBRViE2ZJoBjSrNWwfopPOScKrxbyN6Uwqp497Y4InaXFS4jqp8qx0fYOKgi2LTnbTga
	 aNHC5BIhfzaYaKjQj1rcTwqAcuKF0s5fKogL6BF4FmLwWj1VcUF7e+1MWFQNY3sklvxpN
	 cJxDm8x74RjbVR3uMf3iojUEawMyYzLY/nfancSofIc6cyCgvDdARUz5Ak419hgihmPYM
	 I8cItGAWFkpLxOPZMmo861GvH7f2oMLK8b7q5Imw9pcsK0B1w9e9c8ZZvuUkAzNBxxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816661;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RqHnvGu1Xiwv9avqqEeGCTboMFJmgDxGqnHqp3zlrhs=;
	b=knBrBzxf7E0n05q8+X406Ucaj/z1U+hZ+6Pcx0mXqOecOOqy7abpGq2kmnHiohElBtnk
	 I72IXXFR2lLtFUXRMHz6HTjgcMesz0AiW0+gCvFP6tSyhmh8zIHUmM7YulrnsPKOcWSD0
	 DiVRnxILjt6q9hYZeHZ2rjg+orvC/PJ6Pdrc+nbEeUBlOQO2H3u91+djS/BapMQVFngLG
	 bg20KpFwRQIHGSbX8xhkP/nkLzQF7ceInBL4ATWghbPvbpCy7x12bC9LN+Lh+4eIKtS0c
	 v5gxTKhlTcK24gssGGyiakoQq0osW0sh1UxlaNi2l1SZJ7Umm1PlzvG9aDWoREJlJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c6gAWvVl;
	arc=none smtp.remote-ip=91.218.175.16
Received: from mta0.migadu.com (out-16.mta0.migadu.com [91.218.175.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55907606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55907606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c6gAWvVl
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YJFmSZTjCniaYJWjez090HM5s7EOrYSIQ9vUglv5ggE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796816658; v=1; x=1797421458;
 b=c6gAWvVlaerDAmBc/dxoO8iH3bV2bBm0aZRqiEneEfh9TVhVwOxm0/M3/xouFVJd4w1ouIMx
 mtazJsMyMUboY7zB+OK8fcuTgMiDYiIzl79rIJ9Q7D/kdH0jGAa+mKMr+LlW2rFnaQvu5uA5A5b
 RrTnxnpqkgQccmw5V8Hov+Ak=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id da972c7da74f397e;
	Wed, 09 Dec 2026 11:44:17 +0000
X-Mizu-Trace-ID: da972c7da74f397e
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: daejun7.park@samsung.com
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	willy@infradead.org,
	ziy@nvidia.com,
	kas@kernel.org,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	muchun.song@linux.dev,
	harry@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	surenb@google.com,
	brendan.jackman@linux.dev,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio allocation
Date: Wed,  9 Dec 2026 19:44:09 +0800
Message-ID: <20261209114409.17166-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com>
References: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com>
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


On Wed, Dec 09, 2026 at 11:08:23AM +0900, Daejun Park wrote:
[...]
>+static inline struct obj_cgroup *
>+memcg_data_lockless_objcg(unsigned long memcg_data)
>+{
>+	if (memcg_data & MEMCG_DATA_OBJEXTS)
>+		return NULL;
>+
>+	if (is_power_of_2(memcg_data) &&

Could we start the range at

memcg_data >= (2UL << MEMCG_DATA_NR_PAGES_SHIFT) &&

The smallest large folio has two pages.

>+	    memcg_data <= MAX_FOLIO_NR_PAGES << MEMCG_DATA_NR_PAGES_SHIFT)
>+		return NULL;
>+
>+	return (struct obj_cgroup *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
>+}
>+
[...]
