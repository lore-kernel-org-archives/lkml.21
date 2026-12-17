Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533952;
	b=5hrC4MIj456Ptjob2Ct1bLTIUAgDXQFMxwKBRQYSabrEyVV+l2G1WvoTwkmv4uZHd4Bc
	 DsUOzT3J5zRikev0gA6K2hgHuM1jJDbJdz53TR/snE/A0JNGFRdDd/w3RdKgkXqh14SAY
	 5UTKW2fjGEHs30Vp7eLm40m4Jd30YiCqQZEQ0+B+oQcWCs7lneMt2HybEIjrHJ98Gt/f7
	 mPUv9tXNHzwhzF5J5W1DiHcWxv1/Yx1gLjeTBENhJLQ+U/pSUgNAaFvEIhUtfK9laZjlY
	 hmyioeRYEt21wceH+Sspybtr7gkKKZRdOuusi0ecGn/d0QzVwBut0h1o/1AGALuo+mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=YsTheFGcVML+iOD7tfoaQB4z08926GZaLRFvbq/po48=;
	b=s61BqLoVwS7RMXDFsJGcacr5/zH10+nl1nz306MMYYZApAvQgtzapdDAJmcKCCpNmQap
	 bNf6h3YdNAIWFaBKuo9JIYEF0eEJkrwh8dG89PP06bIyrT8rV/dE/GbX5nFr5wT/qbMKs
	 x4h6RIKYLwn/3jq1UkDhFP8rjvlCZW8duUbnqMGlP7UsqRZX9yI2mroThhEqG6i00h6SG
	 NCA5NtYnawBpECK5RXLUce0a+0puJBOu9OE2M8cRu9R6GtwSAGsQlVxxLkdp1zjhbFLjV
	 n1WwWLXgdUq1mXHjGvY0H0ITRkoDcQI4+f2J7V/eEmSufz3nN0n13mUnvHRoc4EU0lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SqlJ14db;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C55606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C55606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SqlJ14db
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9245325b810so10202996d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797533951; x=1798138751; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YsTheFGcVML+iOD7tfoaQB4z08926GZaLRFvbq/po48=;
        b=SqlJ14dbhZ/z+Bxhp6l7khC5mB854o8ey3LOmU4kU3PgnpdZ6bkqus+P91RhdTfYD+
         p5A5h4jQhhn1qe/gBgPfTgx6YPUiXaHEz9xFB6kSUX81sRZM+BeRerv9iLBimV+YtwJC
         5HxAn3R0Jb5vPwcdH3sP3lAkCPIit4IFjQlhjpauKOzTuw5md6958XbvmoM+vuVewnBI
         fwwBVd7cBDXM480Ekq82fEl0KospwSqevjeXONOzdfrc0BSO/FWed+0A1wMEX3aTpSwa
         MYImtDeZ7I7Rhrm3X+vRemdJGk59ZAY1WnCy2oTaWd4GszCW2pbz+XsO9IYTKLY7ElUQ
         +ASA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533951; x=1798138751;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsTheFGcVML+iOD7tfoaQB4z08926GZaLRFvbq/po48=;
        b=yMRJpGYDTupHG+oFbHoH/lJDfx7wFR+Ygw7opyMJctf7iNTC4iJFNqo645mm5+dU7+
         sg+/SgJUMY0EwGnHPO4dEzNs3hDyIJYh23rRMWKb5dEla6jFLlbCiT+oBgeMZBvDeJyu
         CFvJqoE16kZyB29duuEDXMCIA4ocaALshkH7sD6w0RqqcyD9AshA9/JBRXCNVOzeXi6P
         gNMYsRCKeXbuTXw4Dap5i/ySYURWFf5hR7J45TA77r/7+xy+8EbfSCr+AzlBdnb5fBoO
         hgE3s3+QpLdARi/Z6Go2lAbxFbQ7r0jci4xesiQ/PGHg/F7373aXSkwSoMsk14o1n/K4
         67Qw==
X-Forwarded-Encrypted: i=1; AL+hErFG/MNjWY1TbG+pl1ExDra7tJU5kkc4tgfYnVRWRvBntIcEhhqrz0HhO+e26O9lSGfyAwucojeCh6fSz3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvMLOblEJODlTjzZSuvK6VFKyINvC0uCAHrAyu5Cgi65ViXr8e
	4PukYLo7yyv1aub22rrVfCH+GGQVzYDOAbBCDl8Kex/ZBp66vclaA5hn4o70ydSTthk=
X-Gm-Gg: AZFdTZe8uj8aezV/mRnzcpBZTbtRI+e7cTKEaInpDuv22MThhL1B0iOptGVxUJOLGaO
	7CWwCaEavSt6zX3YVRlL3zOV9uG0sGX1jicXt3dhgbkgNAY605OBwDz3JaWigVGK6Xg5/J8dJdW
	GBCR3ZsyEGTnJF/oxW4DapG5dJrLoycNAA0engq/aq43ud21MDDOZ3lgf3HFxXaB29xaBPisGgy
	CGDKdGc+3DcS/i9MVlwlKiB8DywOWP4bM+dR+66FwXA7r7T/WSTgE/wX6BKqwy/sWMhJb8VsyrT
	Pfrs1v8uMAhlfl4CqMXPQwKG5gsj/rVrWCfunAn5iAIBw6VYxCY0hfC9HCsCcRKprxZJUARgiZ6
	eC+SQk+KVm81qeAS3cOs10Ii0uXfV5qnyvU2jelitV619x6FDUFNusUrr2ke7WWddJeikCMT7/5
	UCUiNCKGvtM5BnKIexjMfVmQQ5d/WoOO8/NauNz6fpkbFzCwMcnrqI3JH6imLiK1JOR46NcE6G6
	tCeu3zzrDnTbwdOyf6/Vh3uQfGbWj9h3/HOroGPzgitzFjn0f2cT7oiphBqKfTiaSNOIL06nSqG
	04D5I3lMlI3uaUk1i9umw/Qv4Xq1JJ4xnwxNXH/EW36gML3h8Nup4/ZSUKXEL9o7onean/N2xd/
	k1bsxa6Vl+bhj9eWIauatDyccL9A=
X-Received: by 2002:ad4:5ce7:0:b0:924:51c9:dbee with SMTP id 6a1803df08f44-924535fe240mr55923776d6.47.1797533951347;
        Thu, 17 Dec 2026 10:59:11 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3d17sm51488666d6.11.2026.12.17.10.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:59:10 -0800 (PST)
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
Subject: Re: [PATCH 2/6] mm/mempolicy: preserve the user mask when
 rebinding preferred policies
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
In-Reply-To: <20261217124227.500509-11-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>
 <20261217124227.500509-11-joshua.hahnjy@gmail.com>
Date: Thu, 17 Dec 2026 13:59:09 -0500
Message-Id: <179753394975.2329398.4308574667562335915.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 04:43 -0800, Joshua Hahn wrote:
> On Fri, Dec 11, 2026 at 11:38:38AM -0500, Gregory Price (Meta) wrote:
> > After cpuset.mems changes, get_mempolicy() returns the cpuset mask
> > instead of the application's saved mask for MPOL_PREFERRED and
> > MPOL_PREFERRED_MANY with MPOL_F_STATIC_NODES or MPOL_F_RELATIVE_NODES.
> > Rebinding overwrites the union containing that saved mask.
> 
> Wow, compared to the other fixes this ones seems to be pretty easy to
> reproduce and also dangerous.
>

eh, i wouldn't say particularly dangerous.

annoying enough for stable, but it's a pretty narrow bug that just
causes some unintended imbalances / data outside the assigned set.

But this already happens with pagecache, so it's kind of just an
inaccuracy more than anything.

-- 
Gregory Price (Meta) <gourry@gourry.net>
