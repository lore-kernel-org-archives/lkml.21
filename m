Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878225;
	b=LHj3/0BvDM6JF5AUY0tD0foLTOHMoK+wli9YByXwHidwEKKOSEDoQbji/A+X5z02k9Fi
	 KxTABFDus3I3zpK58md6fFmA4RDn3yUvStqI8SHficvcglwIO9fOI7f70Z3OwzmhG6oUC
	 /s5jDoF2JzK2bM7QIRMn02yRjEuPpcW0FQLDKuWnFMmCTKU2AYE3OWv9t37r1cxOIfF99
	 BBVRlfR7H1tXD05PJCoPiNZpqVcFKkjjioTAjgZRBCrisQkGOXy1/ZxOqWwW1+os6z/fb
	 tN+WCC5Inv5HJe9F/+Cib2T+B5WXnKtJ6rpHmC+2LrnNbCmcoMe6VF09EQ9jc+JUyJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=hHVR3w3uRYLt3R0Vj06L4VkzLy2IbdqUGS4zVX6/E16UygAm+mcfJHyu23AaF+fVn72D
	 Ry4dscvHR6+Mp5xykF8d8HQTjp0kqKjdZGUFO9eyVWzNpxQ94/mlsfgr3SskEEG8+zl70
	 PQ4DgyWGfMQmxO2ldwb/eO9k/JPKmUcsZ7xf4vcEm93CFrtRfDMZJev3Ls2M2ZLoBT/hp
	 tK9+annjm1iJT93i5DQHrIXXIrDw6oCviuI8EUIewrcP6sFSZ0GppUszKArw6AUc6gS9G
	 Hc9FoRP0v1sqJDwp3HFagZv4Iqr90Fu2Ka5haXsy52Ci/TsjKLXOxTlYltFcG9FcR2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gMhUpSa7;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A71606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A71606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gMhUpSa7
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b595601695so15354807b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878224; x=1797483024; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=gMhUpSa73ayeQZRAcRJfo7zKTruUMBBHL8mbNR5hEQEIkr3Iy5TAiyBoEiAJLMdbRe
         V1VNAW6Qd7m3L6S5/3kPNWZO0mu395U2+E5pE9YMGiUnYMyRTOD0n34UUgx88AnBMJLk
         CDpwQ8GvIIa2E/gYsQURFMUU4knjh4+K1SJQU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878224; x=1797483024;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=pnA8Wpbhda27RL1dV2UHpAxMqi252O2dYClusY/roMZ1XgIzzmefJQ0YgX+czV53GB
         Lfd4vls1wRRVNU45hNWmUqqNc31AchLg6IU+hOz7KlT2WFoeJjziW+PsjJTfTUvCW/VA
         WUd/KH3nHsvyDid6oSS0rZDprz7HMhpUEr/oLRVr1mucvTEIbIcTGg8006GFFLrPzLqC
         tTkhCNxbdJMdPskIdIL77STdV06LmPaf2tCNa+qDSkPSDHqPij4UhLz24THI9chcDHtb
         AIjnloanyZM9RwFDPotcSNGh2B/Ggi0RfXT+fpG6tVms60BAzDFAD6PkHPHZ2aU+i8EL
         axIg==
X-Forwarded-Encrypted: i=1; AL+hErHp5DZoVNtfOTbo76qnb0tPuye21ZNSVTJNYh/Df7oMW3NNkuK2XwAuWrTQw4rYyFa56rQ8FF9/FhKXfw4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9117Jn8DxMf89mVGDQgfrZj0ZDz8P4phqk5IUdpGONegA03fHz
	BOct2lkTk4lRNXDSBnBdyEmGJ+24LYmdWRe46kXuvC0qG1HyaR5MO0upOshso5hteW4=
X-Gm-Gg: AZFdTZc6VRmyv44aewbR/gFCidMoQa1gji0gBYnn+MF6ZaLnLai3hWtKqWk3iydwEmg
	h8W8QqsjuQSfbligzbc9jCOQKNHIEONSo0S6HVGgyrHP5FPRESWtW46x2ToGq56qPAjiRezIism
	0jkLgDGtpGRKnFUH+ydpJjZZ+pN+uGzLXPXpgR2dlDpya2NBlL9yjmVt/zHSz6jG4Gb55AICBMc
	LgUREV9ppynMVMEP9Hpx1b8DBqRRp443Q5sRPwutYn3Oh5IeNaMvtL4gsUjjJ1yhwIFYdZknVkI
	buUJFlIReNJTz8XcvleNBMut/9LEMoahIhe0iKppM84C9DrV/Hl60A2B+ruIC23qyZ0FL4wqFuD
	2qVPx3sP49dciwFAcXrJ+iNk8OwqrK6IoUFuAQLZTX+swbETZLbxysLcf3wMHQjHs/aWy9poxCu
	lj9khZElu3nSCnBFtWvcefpspRltkR2SgSFBOhhUATi+vdJlphpTQ4aLHirEJgeS+H+NwJZa1to
	SCuQ1cyW+EB2xsCh1PZP386GxZO9j83me8fYBi4Mje8g8qnQAI+ZFWY7lo+gkHjmyA5b8FzVVBl
	g9tpvdKFvNOgkSEonp8nkeOzqnCepPb7HmOuicrVTLjUQdID+ht6sKygXdcr135O3VJe7vpaY8G
	ic89Jr5tNUuSNp75i6cHxQNSsuyECKquqJyaU6egm+FpcU7kHac6dwcveBAg1ur3kiHB2y9b4lA
	nH+7l6+WUot0c72qBpl6QQzfrF3me/+PNspWE8opS+BsKiOlrv8x3M6BsOElIocReHdhAFBAbo0
	SvSsS4jJA30ubrqoMk=
X-Received: by 2002:a05:690c:4191:b0:8b5:6b8d:13fa with SMTP id 00721157ae682-8b735b3486dmr12732007b3.63.1796878224222;
        Wed, 09 Dec 2026 20:50:24 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73665129fsm19837907b3.11.2026.12.09.20.50.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:23 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:20 -0500
From: Chris Down <chris@chrisdown.name>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org,
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com
Subject: Re: [PATCH v6 8/8] mm: use VMA flag helpers in NUMA balancing
In-Reply-To: <20261210022805.3519876-9-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-9-gourry@gourry.net>
Message-ID: <axovjIOy0SSpjLbU@chrisdown.name>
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

Reviewed-by: Chris Down <chris@chrisdown.name>
