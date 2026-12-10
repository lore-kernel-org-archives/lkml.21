Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878212;
	b=rTJnqQhGnq+0DuylxfoQW3qY13K7IX8oxKc/PFu6K/9W0N7jDV20IWGWWOICCYhinmBd
	 5m04mlUwDzsTq9pyg3IAx6eiNTjaAzICyEVYi2YekN4ZQ46KJdwAac94u8pjQDOj21V+k
	 Mr+9deK5oy/ZlVyILW4AFQpNWscUOs9KC6yGeZQUWB5qixGDeljYrF92XktN17WbviOUB
	 WuPeD+cXqYMJF07aNP/jLMBsY33c0cc/QCpXaSHjNdSY1GeqiN4t204Y+BwAJerckQFzW
	 Dn0FRwqrf0AGubf/kRIWUqR3/j4a9rF1QoZUivZ6oEZ4OjAPFzf+U0De59NvaOggPHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=1ExiTz472zWHxkR2yWVNb6rGfoPM2XlRdCcTxNt6wGc=;
	b=f0yxr1cM1g83ANPWrHUrEWiobqXQzgcyfO+ECENhBJTBJTAqYkKi949/Q9iNsJenXvVa
	 ICRiCkRyHURHjZVTpA5WpLeMGoqqtYEb+UZckTCx1q11tHRSimSvFwOyY/qoB7k4zODca
	 y2WEwWhCOSyV5mwMaBVaTbdMdWorQL6fWZ/9Bu+yugc4qxzfc0ZSSb0SGE/FB95i4OM12
	 oXlhogzBtErWan47+JnRpQN8JNH93Y0ZYOaCypi+X2G2um3BdgOYosMb1MJnsDM5ht2im
	 GJV2LBadvKDyLREarHOGbhLwtnQnHU7rI3rakeeb6EzkoPnTcrHlsdoy/Adeznp85HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=n3l3hvFo;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83ED1606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83ED1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=n3l3hvFo
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b10d24345dso14305337b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878211; x=1797483011; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ExiTz472zWHxkR2yWVNb6rGfoPM2XlRdCcTxNt6wGc=;
        b=n3l3hvFon13TNFtq4i5wnge6Vx0V7Ub9QyhK9u/fzJrlIjr4Jvzt34Ub+UDonI0kcd
         4kVXETmRHT+3ZY/VZnErjeUSUnPDXmCYA5PUL1ZLKwZrzzLm3/YQosHo98UKgkl5StsS
         7iNT6o1YHjJ9dQoE1rAxkX6mnW/kIxq/JrJd8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878211; x=1797483011;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ExiTz472zWHxkR2yWVNb6rGfoPM2XlRdCcTxNt6wGc=;
        b=KmsT/N6eBhI0D+AWLQXx02Kxdiu0qjZH0L5Vhl8G3uqB4x+5Ll3pvEep5tLSsim7J4
         fYBS0GZuwlqwHeVHzAnxNLkyPTPEpJ0VoiRjRQKultFdDsm36qbZwhTIk8oda6dCZenU
         iGfWc8XEkoV3ANswA++nWiKDFfrFSLQReEC57AlR7u3MOKdJFWM8Lys6K4MFuYqE4kHu
         4GmSw+teHAfQ6gBTA7mqpassf6tqfooR/DnUG9w4/w11o1wRV8mMOLkZZn//9Vt0eY3w
         1Eg6kwOJZflzQoi2/NgEEv/1e9NHaamfCPrXxyBm+L9+/j0Ey8+d2eo508MC01v/f5G8
         O2zQ==
X-Forwarded-Encrypted: i=1; AL+hErHCchQVQCPYkrnFWqteXuh32v/yaCWP5XLiofxZ3bCMMnICvViGckzl6c5Bj6voZK2U+00nCvDvsU3RE+4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+piujvQkgwFpVWAKCP5HO+wz6y2dbuUIvdBhSyN0isIskq4GvX
	ytkTBaP6Gj0ImZZBUOIexHurENp2TcEIVVJCVWN5dOHGRdTBZ7AJFZYMYELFizjSXVE=
X-Gm-Gg: AZFdTZfb8iNt8oej234vr35nurYnkArkjAMeNilVzdicI+5QH8hBZI9kod8FNA2mDbc
	eb+c5OOJOxlMQGfOID2HpWri9JQqEpJP/L1t8S7MAua0Go7TYYAau/wbHaQxnVsR0hDkkRXmzy2
	iycTAYQRV+dBFLsD1xsohcNd09Kq+h+1S5pgXhv5sNrZMcPuJRIWF/ipbHlvG0sgFKmFDS5P/A4
	YtN3Y1zbK3nYNze04jTNsVP62lDte1iX0RqpXi3NPjFpoz0IpMqLZF0kvpxQ6gMyeWvY8dTEupq
	wf//+flyOyO4PkzWYln9ij24hbZMSkR104GcudXwMunyYwPrKTBozTF4RysTd3PqrkpmNB6TMqX
	hNn14nspwyiy21FQl6na9qlwVUxV1/RCjufrPZ6/N3CGLjUDMhM1sNIwLiSzW/hKOLGWjhfXhFi
	SYdJWVnHqFpb8/eqtSvmbJ6s1KAQ+4oTHzWPVNr/Q8FGFOJogRupn9nlDHjaMAznuqs9wqhJuAG
	V1FpLYhCdd6hkyd2/B7sxYp/w2BJtopWXg1wfWd6/q0YExztcFtnYimGzgCemSxjs5c7VveFCNr
	ijfjaTvLXYlGzw/PXfQBzxntD40wvWL8A3f6QbBBgV/zYVlyvnjvkKj2+rLz9JhAc3jtO7R8Nxo
	ikHQyhzKensvRmM4WCGWyeEYof0lpxA7snPq1uBY9zFenxkUiS0Rm1CzqU0VoftyrWqB8u4wJse
	jik+SiLzQMJovakWm1f8IVOAR0aNISGcu2FzMPXZpyG+QTyueFTZkiXqD+0+HsRRhLEmIVrShcZ
	w7cAODdqrTvPQp+zxo=
X-Received: by 2002:a05:690c:1b:b0:8b4:f24d:b702 with SMTP id 00721157ae682-8b735a45926mr28346877b3.10.1796878211455;
        Wed, 09 Dec 2026 20:50:11 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d889sm19666347b3.8.2026.12.09.20.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:10 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:06 -0500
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
Subject: Re: [PATCH v6 3/8] sched/numa: scan read-only file mappings in
 tiering mode
In-Reply-To: <20261210022805.3519876-4-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-4-gourry@gourry.net>
Message-ID: <axovfphyWRymoKu_@chrisdown.name>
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

Hi Gregory,

Thanks, I've verified affected pages now get promoted.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
