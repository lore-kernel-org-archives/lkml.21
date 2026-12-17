Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528161;
	b=Ts+rI/umM4X5cuXcd5PgC5EcukT8wUlFJEk6RfZvbeik64U0F8LVi911tR1rFQ8TbSba
	 UDE40CdXyZb1GRBM6FjeJQEJQ34r64hQUcCwjBgcvSVNZcH5vF0ERGehJimskvh3J/Tjt
	 PUtHwuFbef/aJwgrnySwNYqDYZoTgzFbFkUnqxWIZRMvIMuKXrkT06z6kbGb2kIabe9Bp
	 NBkNn5j0PhTL1hoNJAk5WpJIteHeSCyYXz09rAY8+SwGUJB+ysANfv11lbokY0usd0W3n
	 2HFWk/ROQtKu0PIUW28ls1mqHmQsqXs2jAQjtv+3oxlWvSIU3bq2seavCkSSU70tTvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528161;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Qn55dsP3vGNhrnRXjlnmPLzY2rmw0gs9ycKttnxmuuo=;
	b=H66tG1q5Nt2652ct5BFc1F9rK+/f3kDDf/WEcRbcXqv3CWDYsVT2sGf6csHX8MzHZquH
	 2dqvNM8DxcumGNQzbdnHFhIb9cOjjp3Xvq/Wrjm7fQgcn9JZWU98MaKUIp0AFa6qAoFTB
	 wVuNfdPD44Kr4ZByPNrActSuWjdL7AMd+ws7lI/18UmrGmyldnetfHyvLGViYA/VSLZpM
	 WWTzqOCSDN6/JbDmW2R1u2YdywP+vBiqM0N71XpgIODYae7OBvSNnCFi4SuJzI6S8+AFF
	 eewInrSBQSGvH8Y1SwsF6gN/mjHXC+Dc59GrJfdQxsZcg6G7UOIgG06ICNwGKzcS6gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I4JkKFf0;
	arc=none smtp.remote-ip=95.215.58.171
Received: from mta1.migadu.com (out-171.mta1.migadu.com [95.215.58.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124B8606A338
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124B8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I4JkKFf0
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xG088Bg+f55YJBSg5Y4mQY5eXUdS+F4cfSnRQbJufkA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797528157; v=1; x=1798132957;
 b=I4JkKFf0OmPUYdgyO2yeJIh2vsk6juMAMfZ/4bkJY0Ae7/2IAdkuw8xcjy1PgAYS/BS8f120
 4lJYYKibWfMYvr0ya5JuhEe7WOW/roP6NYfC3jpRW684JYMoEyqEl+jOwj639UhGjBxss2SGpBK
 kIri8RZTI7JKJV3N3LLBJRe8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 89f13267f0f0affe;
	Thu, 17 Dec 2026 17:22:37 +0000
X-Mizu-Trace-ID: 89f13267f0f0affe
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 09:22:32 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Michal Hocko <mhocko@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, David Rientjes <rientjes@google.com>, linux-mm@kvack.org, 
	LKML <linux-kernel@vger.kernel.org>, Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH] oom: oom patches will be routed through a git tree
Message-ID: <ayQaHTWYG0j9oAkR@linux.dev>
References: <20261217153404.454039-1-mhocko@kernel.org>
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
In-Reply-To: <20261217153404.454039-1-mhocko@kernel.org>

On Thu, Dec 17, 2026 at 04:34:04PM +0100, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> related changes (those that are covered by "MEMORY MANAGEMENT - OOM KILLER"
> entries) are maintained through a dedicated git branch in the memch git
> tree (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git oom/for-next)
> PRs will then be routed through David's mm tree.
> 
> There are not that many changes to warrant a dedicated tree so this will
> piggy back on the memcg tree I have access to already.
> 
> This is effective since 7.4 release cycle concludes.
> 
> Signed-off-by: Michal Hocko <mhocko@suse.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
