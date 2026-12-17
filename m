Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528519;
	b=mY+GwaHQ+i4uou8FjPcB2MeqJekRbHS0IxDiSXiYaSOREu6JdIKHv+K7yjgmC3/CCm6j
	 s/ZwQvT0/7UyH2gCm8E1LNR3NmGKhmSkB9i0Nttlxb39LoDx2UkmPPdJOqxN+wqa4toeg
	 4sreB9/r/FqEftN9Q9Tq3O9PmzULaaISYcMPEJOSHL9XSiTSOL+3J3hV5Ch9Hk443hq2p
	 2qc3TTyGJNNjJNTl0+j+6Y7ox0Ht5KM8d5y1ZSHJojceXzTGdSFjgOtdHk5FQeoejeCfm
	 kf3irBMWcEc3nGFEtu4ek76X1YMixTUMcQS6KHcVv6WBEO2X/RFgyUT8nxoNjWjsxfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528519;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PIETPk3Atnbui81HmXnwvuNyhhp4mgYh3Vqpxsehvz4=;
	b=FKSwi9FqmuB8dND4rwQuLGafwDtNoD5q1IAnv07tP+ZwRb7nbUUmG25kXxHCwOSvIxN7
	 vgjRDcfOIAlXF13pTObJX/+ZAzVpYpVAU5RNu5IB6d/PgiTX5eaiYiQvew2RrtXDiod48
	 JhdL31HFZHGYN522mH6/mwYhJiCwT5iTqFG7YFcC+UwKuNA3wc2A+KkEfDXEUOS6/J4Kq
	 /qej8HXqHiXbyBnR0dZIolo7p42m14T7BCTRIbXrx4FbIXjrG4p38Msk506mdFkyNn7SX
	 hrzu77NPTfQI4PMTXuCY5e74viodLLJ6vcUYOWWvvC2BFIvb5ndxSkEuBHG92iny+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GeJmVD8n;
	arc=none smtp.remote-ip=91.218.175.63
Received: from mta0.migadu.com (out-63.mta0.migadu.com [91.218.175.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BA3606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67BA3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GeJmVD8n
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iR0zUvYQTy42tHMuOhf6Oc5/oj8MKjBn2kgxahtu5Vk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797528516; v=1; x=1798133316;
 b=GeJmVD8nJ60l/8NXBPWe5q/BHvSuq/oFjehlFmrzktBrk2rFrI7Zew7pNmIxW8ig23jn7nr6
 sQAPsjzzmjiIfboZUdoijkrhETsAWCW+Q2dPVqIQ4uiCFOiMsz5kHPLhO/U1S4zBKOu4VrOA3U9
 G98IGbav/To1VBQsBSqaZh2o=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 79a7b38db4d8013e;
	Thu, 17 Dec 2026 17:28:36 +0000
X-Mizu-Trace-ID: 79a7b38db4d8013e
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 09:28:31 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Josef Bacik <josef@bacik.io>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Michal Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>, 
	Alexander Mikhalitsyn <alex@amutable.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/oom_kill: don't trace the raw value of a kuid_t
Message-ID: <ayQbpVgBT-EuG05i@linux.dev>
References: <20261215-b4-oom-trace-uid-v1-1-848fe92db73e@bacik.io>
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
In-Reply-To: <20261215-b4-oom-trace-uid-v1-1-848fe92db73e@bacik.io>

On Wed, Dec 16, 2026 at 03:17:53PM -0500, Josef Bacik wrote:
> The mark_victim tracepoint has the raw value of a kuid_t, which only
> happens to be the uid in the initial user namespace.
> 
> Use from_kuid() instead, like the rest of the file.  No functional change.
> 
> Signed-off-by: Josef Bacik <josef@bacik.io>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
