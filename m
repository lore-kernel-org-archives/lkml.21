Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664705;
	b=MC9QpG7//4A0xl9smMFWsPkGb2VptBf03T/GK02TG9YbyJ7Py+7DxNZP/PbZTJctbtH/
	 hf7OeOe5bxKn8Q+tFANP5GWRZuC5acmEj/W5r0c5nmaaWCgJ8ZLut49LuBfIFmzBdU9xK
	 8CH2Yr9espTFz6lOJ1J/0NqNdoPvJ3JGwGkwXJyHo25ayCz6kBLBqPMOaafiH/p2TkjGI
	 nQ9YqlsaZW0NK75VM9PyUv2UhhcBmn1xGt+zsdCvuDXsXpToBnKHhiF4CyVBeUeOq1a24
	 7aQWV3IQuQnVYALsQx49Y6WnbBCNb6aW9WOrSWlSsZ4W7eenNuPik5TmRjuc4T80apA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664705;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xc8uNkZ5RNpRoxXpZ5VABY8dJYORciu+OdCcT9uSVFU=;
	b=4K2JRKYgls9/sNR7nJ9WEZ0M/9+IZMuwrzAmDJN038dSh1nyqIZPEDuIAfZW90cvx3WN
	 hzxGDtc69YJ3HtiDVMjRqwRQP5BXmYPcrHJSHD+BvLXaMCVCMim4Y8z09zmdjuoE8ZJmG
	 B/8jTLiitYq8HzKORyBEn0JLRMq8NEmjlXnmm1UPe7jwDr7GTzOYePe7unt3EKIOJreS6
	 28o3foRuVkx9/80sOEPKB+oZXXaJf+TTBcXhDwAjbFBrmObR0nAgvwQcw1aSWRZtIpHKq
	 yLwubuqqrN2Xdb2cgRV6KGZfgEWXlnQn3tSOltlvBshVgD2iPouw4DXAxCUOAJK3kDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WlnOZ8dO;
	arc=none smtp.remote-ip=91.218.175.128
Received: from mta0.migadu.com (out-128.mta0.migadu.com [91.218.175.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4B2606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WlnOZ8dO
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=itWrZq//3ghNHqSQNGg8b2x4fINobdjSNmAwjntSMCg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796664701; v=1; x=1797269501;
 b=WlnOZ8dOr/c5YkCZPjxJc8fRT8qne8w5/jcn7IegApA5Zn2FsEQgg9BlZzvp3q05ZTfqP1N8
 kTQN492jj/Rc/on1obR2Sqksawzj8jbXIe08qqN/T19nBjEP+sLMBhK779sX0HKu2UmWL0Yfvbz
 +5vELWfiCRYZvYkAFejhxGh8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a32ce74808a30efa;
	Mon, 07 Dec 2026 17:31:41 +0000
X-Mizu-Trace-ID: a32ce74808a30efa
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 09:31:38 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Michal Hocko <mhocko@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Roman Gushchin <guroan@gmail.com>, linux-mm@kvack.org, LKML <linux-kernel@vger.kernel.org>, 
	Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH] mm, memcg: memcg is tracking changes through a
 dedictated git tree
Message-ID: <axbtVBtVsDisxZrh@linux.dev>
References: <axElxOlX-36DW-nn@tiehlicka>
 <20261207140755.25489-1-mhocko@kernel.org>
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
Content-Disposition: inline
In-Reply-To: <20261207140755.25489-1-mhocko@kernel.org>

On Mon, Dec 07, 2026 at 03:07:55PM +0100, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
> RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through
> a dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
> tree. PRs will then be routed through David's mm tree.
> 
> This is effective since 7.4 release cycle concludes.
> 
> Signed-off-by: Michal Hocko <mhocko@suse.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
