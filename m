Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878209;
	b=NtY/nx3HNXCFVDwRLPGfQbbmIMbgrtHKj90hrtE+PDHCCqf+6LWKXUs33qOwogV7rQOO
	 TJCrAn3+RHvgJr1ZSZ3VfW3U5Fc44wqzs8PtQIJVQsxiRn6ZL13rZ1rQvFUvytkr/93j8
	 gaFt/9iml7tOwoQ1rMaB2ZkjBup8NkfXV/k8HwUzafrVprlnD0JGHsMr46gsXiDe4vXDA
	 Dcr7XeAA1rayLrJNpqCSplpS5Iz45XnqXZW3/V1qV/nUiMXYdu3Eam1ZOPXoIlJCN+fNZ
	 /HdsNUuUZniQj2tTB9zbHtOC8EI4/WPBbWiEfTF07mshaauiUlcWeqFwZA3OhsyufVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=0KaLC4XiQQRs0N3kR5mkCu+QSIiS2DPpcXcK4DirFx0=;
	b=0/Qu0SzXGcr4tdePrrFqqr60qUmHzJKu/0M01A7rLmDeLSJWE6X7R6whI6Et4/wIRDy4
	 jm0cvRe3J4dQRkRZD5dCe6CocADAjSbcaUNH+tPP8R8zewjePX9EBzSroA9BqYIhydEZD
	 4cayvq6APbGLg5rBKVQKCBzvNcQ1dpaP1ijrpD/6nrOZwjNuCd4OQRQIrz5zurC4RQ/kx
	 OBnAyxfBeMxGQssAIeRRVRBoSLNzfQ89E4i6sPE9KCjTeMp+kg2A4/lXhvo3KRhTgc5o2
	 ETpcsUmfr738Xc6AGKEc71niXAsOiKFXStRIZ5pjr3qufmBlEnBuWxhlYt3l3n1dn4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kQBl89sn;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A0D606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A0D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kQBl89sn
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b335eeb340so2613947b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878208; x=1797483008; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0KaLC4XiQQRs0N3kR5mkCu+QSIiS2DPpcXcK4DirFx0=;
        b=kQBl89sn4xfOLUdUsWRTPwGMBXZHaLECWfE+gEjdLzyFQj7onsHqY5nQ1O4xdSdpBR
         j0m06rq8BAhHhd++GKqpvIgTJitjVZhcQP0HiOSEiEVv+VhbLWQ3aF2EP9rjIpozKU9A
         fS/yxfMd5xbP1/e/DrNtWANiCEq6YucAYGetA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878208; x=1797483008;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0KaLC4XiQQRs0N3kR5mkCu+QSIiS2DPpcXcK4DirFx0=;
        b=jIjltYL17qh/g94iVA3dvwp1BVvmWYR3WydLKiWjMFRLm2TgaOsIJwJ41MsJlseQae
         Rr7+xgbT/hisu8Y4AJd26FT4coArArliGaNc0KeMFf62NXB5u0ZtDdUn2hKWxVBCShIs
         qrPT4cl7lxpB7bWYPr3NqIyfJngWdvhwbT4po3P/K1bMM9zcBwcly6PV4j7WzmHKW6j4
         Z6XScTclqAc5LxOLaF6uIkSGtrqrpRmzW6dcpugeDbKuLGrsrghgxHYaYczv5FxEfLc2
         qSwzMR1uuqlSWRz2CF3EP2XQn8ar9akjcQ8vPkzq3Oic6QUHjExmMAWvxoaJofdhv1C6
         o0LQ==
X-Forwarded-Encrypted: i=1; AL+hErFfwPFEItfSt9tf2gjza6j9r7Pqs8V957KTxXNnmTOAv02bvNaI7vACXNHgF4zYnjK8H12WUlRIWEWVYxk=@vger.kernel.org
X-Gm-Message-State: APuU4Z++7mC0fX+vNWZDyXauL8pwOt8pxih+fZeaoBAnAhV3re2qWsSA
	tY4L7GZAmtPcf8EVpSTNO5tFEIa/PuHuYx1dfSGK18hbmzJPA9jPEvAU0FHdQeKb78k=
X-Gm-Gg: AZFdTZdXYJMl4+YsjzihqTVm8dBEK6HAWl8M/maQU9uKGPdeJ6oKy/thiIBKIxh6g7r
	MJwAgqMve2371efaIIZLjnc4S1sY0CZ5mY5ibnES63/W++r9Kdd6oE0zRSMyJzpGbk4zsRe/13G
	Z7ZYMI2Tq/2teQqQ7BZXUox4jhPE7P7U26DRZCzn6wxmLRCF0M5Z2b1kHPBxFPIaG6Mb5u9deZl
	gj14HKe6O5x7c8c0euXqve1J5iSCNAweblu7JUJ2/UCkkRVrzsuNVoY/GJ2AM7ihHLiETT3u6nQ
	Pg4YpcXEiTcDjDExQr5cqmN1OvGOuLrNs/kW7QZuR9r7Obg6JZx37m24W+lEEJkDNfj0jslYqfe
	MlzU2VXiZP51gLADy3dwOfWE+b5dajXAeFuGJXjrExQyp29foUiostrL4K4xXgBXYNY3CllQUak
	FTD0iFGNS5FSsfEeYswwy6aP7I6+RJx6ZYp3DwywRJrhw/YGzh+NlPwpAPUHJ+SNOdIdrBI7qti
	lQsDaxJjXbwhoCEYP4SdX/YWcdWRGq4QNlIZvH3lnCVRVrTpPsrkUdGzkLlE3Jm3k/LOZP2yiG1
	m/UWHSCvcGuttSM38yvv7FtO4Xbmon8UiS1Jhkvzge0ePf/ciHMYI5JvlAGzKG4t/13Ot1SLBzm
	b8ET/4IeejYC3gWO8qpbqwHwdPrRqWnwx8/CtHrsMy154V4Q+JH8sOjmttSunpkv83Trb4vHxcq
	JiOY8XanogSW7N7GXGoxN3LafwnqCewJkG9P0+bkrB85ZqKshJTObIMFMAtv/iDCi9viRBFmIR0
	cRPNPgJB5dCszjvs/cHKE35SW1C+gIK72vPxuiKng==
X-Received: by 2002:a05:690c:dc8:b0:8b3:a12:2 with SMTP id 00721157ae682-8b735a974e2mr20080947b3.32.1796878208098;
        Wed, 09 Dec 2026 20:50:08 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736675752sm19876687b3.16.2026.12.09.20.50.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:06 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:03 -0500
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
 stable@vger.kernel.org, Bharata B Rao <bharata@amd.com>
Subject: Re: [PATCH v6 2/8] mm: allow shared folios to be promoted to a fast
 tier
In-Reply-To: <20261210022805.3519876-3-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-3-gourry@gourry.net>
Message-ID: <axove9lQII8aWve-@chrisdown.name>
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

Thanks, I've verified that private anonymous memory on the slow tier that
is still shared with a forked child now gets promoted nicely.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
