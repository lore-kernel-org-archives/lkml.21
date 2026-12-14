Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237345;
	b=e51vbEo+7+xPVQHrhCYuT8+uDoL8RRykkAu7An8iRBWhOJPRtrK2w/CvuKeMRdyqnUgC
	 Cu4MSMZpYDrn0XWgwhNgBuFAee4KgJJprmd9P066hy0bh54OhOFzLSJN2X4H/O6iT/Ap0
	 xEgaTV6xnvH7wFEaTYdM5fJOvoHhwwkC0YJMgZjxzyXEyBNEuHMZzJZHioOzRRF11lF1j
	 fkCukCObgTbnR3yd1EobgCcNWQsu5QGG9G3qqvNVFr++TxDOZPu1BBGi3EdlSmQhWSIWE
	 24Ebx4mGV/BkvFWzUQXnkwed9DGsizVbCVXv56e7tUgJ5bbJ61ORt+LoIn89YLukxNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=SPdGl8mhkZng54NPPNjUj1IJ2dqx40/UiVaKx99OGxc=;
	b=srPnou6BuGdioKrgq5E0aYIHIt4uq11w7suuqANHrhda5/L3E8EDjJmeZQ9/GtQ9WJ26
	 /ixMO3uvkgYwOUbkDr8/YOsUnZdALH905Q72ZVBA4I8GQczq1KXrZ0LSwtpX3W551qhwB
	 3qOdCEjw4ja+/i51DBzu8Gk2QcKWheG34OLPfhQz6/UoXbCumfzXPeuShibCb7HweklLr
	 alEF2apmMKtx5ZJCelc+dbLg2113VDMbxWkVpK6Hw4ODizXYkncPJAUv4IuqTrMhB7NTW
	 cHReFC0M8FHI2LwG64i4xgn0BhyUN+U1jZRJflsaEVsujf3iY462Gh7o7Oh2ovqmh5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Kayyhq2g;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CABF606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CABF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Kayyhq2g
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so37335425e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797237344; x=1797842144; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SPdGl8mhkZng54NPPNjUj1IJ2dqx40/UiVaKx99OGxc=;
        b=Kayyhq2gdogiOPnz/HhiRfm+v3Si+ZOnoLXHBfzmpNh0LoW4DpDejsHOZncEBN7RKm
         zzvzDVvBQOU29j6jb10dBCOEAgiN9OwHRDFJBI/P4vlvtgiY2p52KnSFUKy+Y47Sb36m
         CsnbmkLJTqwYp1Vrq+3cjWAWFncKZusC9/TQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237344; x=1797842144;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SPdGl8mhkZng54NPPNjUj1IJ2dqx40/UiVaKx99OGxc=;
        b=GO91iPW37KVAqPobtq4u6JlvI7WdAOdYv8W00ZqFF5wcoUxafbjclGqV9y8KQVpBRE
         5ST5k/iX/qgrGOgWy10qtcMzUYVF5h79/Subd5PLjTRVnCtFr9OqtP2f6/KKgdMvumqV
         YCVFzesRjesAx/pG+c3GvEraab7UOItZUj4faRTmzOBWWegKlUwuDSAs1tUFAXiChmp3
         L3uB5/Z2z2HfOQkUQC89lOu+YTiIA1XDJebYfgtBPzLrXwgb0VIbrmq4mPIy2ZVHEBAt
         pAvjlBBQU5EsycEb6fgrKB39eJv2nYlNKZ9DWYXdLHCa8mdBazjly1LJRPsrVQL1A0cQ
         DP3A==
X-Forwarded-Encrypted: i=1; AL+hErHYai9Q112Ut/wwQwo5WvE66L5BLbhgJquz9rqsWD7Cvjbs3/lPHv8ao/18OPovohcUu1Nux6vGFXS55x0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+fvBir7k8FlePaneq9s9wUMuMEfljJVvzc+BpDZdGlStZwGBp
	gFyZkhjj32wBlhfcNgLrNL1yJn68uR9LXfTIOi+3Ah/64Ry0IxMQNXJjUbF6767dKNw=
X-Gm-Gg: AZFdTZclMsg8oNfouOIwFDHJVKkc0N3HhZm5a9Q0bMTVNRGbXFUQLwOljWGqzgvfCFD
	3kA9+jz0wVz2twwhWm6eLTWxOkxBU9Lvih1KuEoSsLd+Mm184s0ZzalMVPH+Ntw7FhRpyTh/pbC
	tprjfGmu9CzGWa/My5K42G0zQ+X3BNVKwSYPTR4IwAP4I2PqSbVfE1vkS7OyO3H7qIEePE9gifX
	bUL79Pb3JwaYD9T8h+Ra8I52Yp3dEDJ1lzbyG3CF1crQS0AsFgrH6Z6Kh8t/ofY8G8TczTZ2H2C
	ip+BP4oOGaBNfj3+xbSAh6yC4iKPDqpwZWGHniSnomaj2U1TeKVbQubw9tpdday1vJ7PnHJfPmL
	H1OMfGxtr0Zhl671i1KYVhVnVFK48p9QfFNH/5/BCZCeuB3+4bYEN/wfLukVEdl/nYDXr5Ph6Zn
	mY86UwI+aESsSQtJvaA/Inmcw0W2mDqqNlPVbFdfXLQPrC467RvLakmODirOLREJ1pwGnzPnAlv
	Nd+y60ubegSKkMapsfddPN0mjkcP0S1JrM0U/S0T/YEDwN3O9lCnd6HHQkxGsGkMLwXpuC5eg0f
	Yj9vIoKpdmEkPjMF5Em/cm4y7qfkOsOiuPFrnJBmTi8q7jRtot1BNl9xaMZTgs+OmbaNyQTK5x6
	cxkJJW19YIy0DMvYyK5+xR7HKpLVbSsx1mhCS4n41TGjJljdFL7qjvirb1DANhG6cirAW9LvxaZ
	CJQ50yFXGbfLGPqn0hXAcO/F7vjP/zI6UeDDAPMaITTEfAer62W8gEDOA=
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bc368d8cd1mr93323895e9.35.1797237343700;
        Mon, 14 Dec 2026 00:35:43 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd815efcf1sm76090475e9.4.2026.12.14.00.35.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:35:43 -0800 (PST)
Date: Mon, 14 Dec 2026 08:35:40 +0000
From: Chris Down <chris@chrisdown.name>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Peter Xu <peterx@redhat.com>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH RFC] userfaultfd: drop the temporary hugetlb folio from
 UFFDIO_COPY
In-Reply-To: <20261213-uffd-hugetlb-fault-in-v1-1-11c2f8393dff@kernel.org>
References: <20261213-uffd-hugetlb-fault-in-v1-1-11c2f8393dff@kernel.org>
Message-ID: <ax-qXA2y6f-XFZZw@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Mike,

Mike Rapoport (Microsoft) writes:
>Instead of copying into a temporary folio, fault in the source with
>fault_in_readable() and retry the copy with page faults disabled.

I agree that this looks like the right direction.

The -ENOMEM isn't only for 1G pages, though. A 2M copy from a page cache
source in a memcg with memory.max=2M now fails every time, where before it
succeeded. That's a tight limit, so it doesn't change my view, but it may
be worth saying in the commit message.

> /*
>  * Can probably be eliminated, but still used by hugetlb_mfill_atomic_pte().
>  */
>-static struct folio *alloc_hugetlb_folio_vma(struct hstate *h,

This comment is stale and should go though.

I've reproduced the issue and this fixes it. So with that removed:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris
