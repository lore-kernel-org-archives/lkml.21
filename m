Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878216;
	b=CygDmisJwlCdEkqvIi7A0jW/5baHbDAu+JriXV7J2USvCE6Cc6ZZZUFR50ywCJBrKo2P
	 lRitWBBlDtY6O2WzGJFQThYjGWyee6J7UFrEgiRWJyBKIAuVuXnDVUXtcS1kC2rE0BvNz
	 FIgIX7/mrAv8d4nuWiWdfnMpSe8mgPvlOSUanZ5IuYdABWL+UMonsry+1sN9x4VIaaSOV
	 cFkfFWhk1s7bsCwAQAX7hQVzGOdB4A1AkCYeilw6BMfVnWeD4nok0p6F/Y/QraWREKn/e
	 Yn+pxxeKp/pUj8tauZZwF1LMF6TZggfSD9AKFGNM9aJq1aTmHO7rPDqQ2NOptHMlXhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=vU/RsjiFYdDTD+CHuE6J3gAkZqcXmoyGTKENKIsGeE4olrbUztpQKMAIQQBdnlIiouzH
	 JOZhYTF36L5bCjM1j+tuZOF12SfHtsozZmUEkfBNHsD7Yp3AVun4ckpYjU1MkfKR/Zcna
	 WLjM0bZCiD6Vy3bOyJvUxG1/uPSLtbO9ojEcmGsVgSitx3trtmmX1PnAsFKMFK17JVz2M
	 bCg8MdXZfBOnWLzI4samskpRV3LnDVuvB7SEtWyt9gk2k98goajs6eVXjb0Zhqeb/aNcP
	 qHMHFq/jSfVI0N7I/vkW1GgKqVmXlaMayEVcBQ66W7yufoTlL7rasVYgm/h3Z0UIuWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tAccKKQ6;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CEE606A338
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27CEE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tAccKKQ6
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d26094beso16743647b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878215; x=1797483015; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=tAccKKQ6VfjcsIXpTiflJF9QW1+Ps4vApoFAzWVNmTdz1oJHqKL0kkgcDIrgwjIb0N
         45msLgi0g3ppwkK9eW1EJHieep0hzMMrcDKYkZgUIWMEiPFMg3/iDHTWvUPThzhXFJhm
         YVwfZsEWMLfFCxf4IXO0s2lsvkICK4mkmimNk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878215; x=1797483015;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=rJu8z4JoSE3gWtCdPn7oTGUxQ7Ve9pQ4yNBz4xmuhd94hx4fbe1JuLgU8SZvV12aiU
         A7wCEY4ZsGhsJwHk9eRSkK7CLXdnTbIAuTZZo+Wjlsg2GxUzExy8OJH+r5MTtsefctjG
         YRLLAefYv6gwRZhIWJhwk8wKav0cbjlVeS3dDtBgt3lmML3tfUHiynDoVQybM62eSlzs
         kZ0ZJ3/yt4HNS49TLfJcVaL14LvHfUaxiwxqTHj5EgzWAvyb588ZDyW3m6ARiVSnEB6H
         L1j5aY4hPF8RB9f4I4IK+x3JOzXLEWETB6Cfoa06z2sbmjPvQMjzTWdHp1BfGXGNnh3n
         o6CA==
X-Forwarded-Encrypted: i=1; AL+hErFnBsk0P11d9xOTM1yGEUzrLzXQ5MosNp1LrX3PoHb5cE257Ve1/UllqCOI807OoDivTsM1QIR4iL+5gFM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZnOzseFeaDVMLYMf9mD6G9dNvtft09zH/luJw/C6ROj/0YGN5
	AXqQuRQw8qSOXYxu/QHRf3bQjIxw8H5xDXaKLB4YAGhNDHA+XW4q1HzxuT9/6sMmK9w=
X-Gm-Gg: AZFdTZdADQgt1HhuYhJ7w83jh1lnRMeHAmAbWAae/Bmo7u96OHdd3/Zl169DCmERLUm
	L1PmPHh09Z+slGd8jyPi7JqmQaKzwB8Kb23cA6q5Xo7HIa+cwGGDSHYXNeZCa7tn+Cig7ckUecy
	fBZUnb6DdEzmWmOPDeqVB1Zx2Q7D7wBgA4s/xbw0By0EQiRPD3Q4u22rQdtHUpTy3CYiCwTbUlS
	fZ6uNfdRGjMXrSBrh6ncosRfwZEy+tUiAJ8zpqp82BC8YF4OdowGja5rhJA8U/lEh9sjUm7gqZH
	7uhM8XYsHuuHONjx0X41Q47JvxHGZ0jnD1FZ/TydOAxUjLnCMMY7uWWik6Fs8H7WaFRUZ4aSY9R
	go8YwachXvfvGULgyuLskNOUZ8ex5aS+kLODoZUtR6PHlRJfRQ6hnVmkHiYoYEQhYmSfaISDUM4
	m4ZIiATOo+tu/vp/VRG+RSYBYa7uS05UtfMOtu+FngciNs6ToxErP4YwSvt7WXg6/GqKF82f7pC
	T67MN+JPt4A58M7z1UYR4LApBotV6o5QqvWbE23TnxR3z5fXw+eB6unvh6uybsjGQQgH/gGOznG
	6EHm6pwLAYKFN/8UB9BIqsgPBkavYvIvfFnB/xiqmf30Gg6OJy69KUIf6PpOIgBUf7rjcd6Hsd1
	7sgwngqBQPTQNZ3p+ofHMvRYiM8aVYP4u5b6PsGFpeIaKyWKkNXP32kdQ7ZLkPi0FUIf1xbosQ2
	z87vIY0OYHYAbuDVQVBRRt83yRjzvJbbdG8n7olE0Zqvg+gNB6umDu7dLVxQN//M0Koxm8eaoUa
	vpm7EfT4U4D5U/F7oA=
X-Received: by 2002:a05:690c:c61a:b0:8b5:4cff:d81d with SMTP id 00721157ae682-8b735b5589emr14228807b3.52.1796878215221;
        Wed, 09 Dec 2026 20:50:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736676f86sm20051047b3.19.2026.12.09.20.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:13 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:10 -0500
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
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v6 4/8] sched/numa: record VMA scan completion when the
 budget ends with the VMA
In-Reply-To: <20261210022805.3519876-5-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-5-gourry@gourry.net>
Message-ID: <axovgiJNOOrftQxA@chrisdown.name>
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
