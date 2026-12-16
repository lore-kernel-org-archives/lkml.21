Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413876;
	b=gtmzR86e7c65ElYdW/41tslI/LCuzZWM+0jYF0Uskn21uJMQKaTQh7YFlQgfLERYqK9F
	 xal9uyxmKxmjoWBC3qdpuaREq8HSvj9QZTn+Qng36eeE76Ugtc0Y+zX4KxKZnx8OGGQ1Q
	 rskUJZ7AYwFcLOVXCg1JLfd2zSy8SjY+cFWyYS3To8DWRJlLLPwgYy4+m0QJ6r6kPbOz0
	 XHR2Y/tHtT6PC/wYbFPYY02GgcSZDVEeseah1P80wF84Hx8Ff3iHfdLbJahitgG2p2BDu
	 JL+ZMQnMNVuOuWHcWl8gR+HtK8Yk5snuGg4ogbtDK5hW9Gnm2VPxESEss3ouZqGDpKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413876;
	h=DMARC-Filter:DKIM-Signature:From:Content-Transfer-Encoding:
	 References:In-Reply-To:To:Cc:X-Lms-Return-Path:X-Mailer:Content-Type:
	 Subject:Date:Message-Id:Mime-Version:X-Original-From;
	bh=rL9/UiRKlOvIbGClexvaLKVFHyi2ItyfwiJ+QI1Ggkc=;
	b=vljEQ662GoGC/BgUus8hF1h7ts1XBGt2fKsKAp75ZcMC2bd6MULdCCn0FReHfSioJ6eh
	 JIG74tErMe96DRncicaBSj3YqYrfG2KJNy2tPuoIg7RAwucnwm8HhYUC9MhTuLzE+AgtA
	 x+8Yr/FsMBYeUKqmOPI0HYcVF3lGHs3laJUQ1/9F9OKGG1eXePiIvopuUqsDEHS9Jl626
	 JPIy6PdWZbtkpgHR1W/zewOH72g7aXodp2sECUNF4Jf5tPgKBJ16M9R/S2hbEjmBDgyWg
	 3eO7nKgbkVP7bpAWYmzYO3CZNjBTJvCK9laVYvD5/NDo43wCxEO9387de98SaJVyn8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="pW/ln0jV";
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849EF606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 849EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=pW/ln0jV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797413870; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=rL9/UiRKlOvIbGClexvaLKVFHyi2ItyfwiJ+QI1Ggkc=;
 b=pW/ln0jVAsAZo1/G+yaaorYmBitVJUJStrymsoODD3boKCQnsKuxFOUrRnUMIO3Sw6IaDB
 Ke3OyYm/+GC1ZwGEbbA7vcc8h7cxlHAXB1RoSiazbDU18h1N+yENwQ2/C7iTX33O+k7St+
 pMLMpohyjIRxqoAGs37nYr1M2EhAUXxbv6FnsvDLX8PMIXP7mln+6f1g9sHPY8d3KnwuSN
 OwHk3H9FeSXpLO4ZFIaI3E5Ds7BdSEfrWSUu2Z/2glagVf0e5HooqMdaDoHbDzP+JBIkT1
 P9kI4GLhNpU1TQGg+ibSiAtd28bkE9R7eJKeRY505U0RhckvAap22dHKVCjVbg==
From: "Li Zhe" <lizhe.67@bytedance.com>
Content-Transfer-Encoding: 7bit
References: <c288f28c-bc54-47d7-8e60-5bcccf331b15@amd.com>
In-Reply-To: <c288f28c-bc54-47d7-8e60-5bcccf331b15@amd.com>
To: <bharata@amd.com>
Cc: <dave@stgolabs.net>, <gourry@gourry.net>, <jic23@kernel.org>, 
	<joshua.hahnjy@gmail.com>, <kinseyho@google.com>, 
	<linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>, 
	<linyongting@bytedance.com>, <rientjes@google.com>, <weixugc@google.com>, 
	<yiannis@zptcorp.com>, <ying.huang@linux.alibaba.com>, 
	<yuanchu@google.com>
X-Lms-Return-Path: <lba+26b225bec+ea79d9+vger.kernel.org+lizhe.67@bytedance.com>
X-Mailer: git-send-email 2.45.2
Content-Type: text/plain; charset=UTF-8
Subject: Re: [RFC PATCH v0 0/4] pghot: Async batched hot page promotion
Date: Wed, 16 Dec 2026 17:37:29 +0800
Message-Id: <20261216093729.36087-1-lizhe.67@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Li Zhe <lizhe.67@bytedance.com>

On Mon, 7 Dec 2026 11:18:21 +0530, bharata@amd.com wrote:
> Load: memtier_benchmark 2.5.1 on node 1, GET only, uniform random keys
> over the whole dataset, 8 connections x 12,500 req/s = 100K GET/s
> fixed, pipeline 1, 900 s. Redis is ~35% busy at this rate, so the
> server is not saturated.

With the client rate limit removed, do you have any data comparing
Redis GET throughput with and without this patchset before the
workload reaches its post-promotion steady state?

I'd be interested to see whether the patchset improves throughput as
well as tail latency.

Thanks,
Zhe
