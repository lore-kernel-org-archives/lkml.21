Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397848;
	b=CgplGvpN0fkOswTL+ABq6oBIHOnVnzHROja9ybm1NRslHbIikPJGEHbxGhdZNM3tev18
	 mzLu0hVudg88eSvB+2b+C3AS759Rv/95FuB88mnX4frRueC3tYCRQ7s28QZTDtuilhbdj
	 v3fGIFroougji3jX90hMjW8zkPN2W84HEhfcDTFCIesOZEIrLsRoVBtwaPNpgGMaqVxjf
	 tIb7Z1F9UtEy8lbwCe1fEp01U7GuAjoND4HyZFCwjLfjWM/3wdM+jkZWzeCaE3HE9auE8
	 Uf88af3k0Fq+CHylI41IwQXzouDlxbSp24x1cfSRzc/XM8YUxvqnyBsyyxD1Prd0avQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=hn1yv1nKeR9VgDu7rUV0X9/Jsw+MyepJbeor/RsXvZw=;
	b=W5p6z1hxGm2rCT8dKQ2ld+tdVoSyLwt0jak2KaPXWkq5shuzBsBAtUGBqHTjGNMg2g9J
	 yulzlkWyUsL0hHJ5wUurL1G97cGb6sQWTrVIvrMu62aHeSZIh6zo0LFgJcGmhDg4hxZE7
	 IyvMlgdEANpo575DAyOOoZFoassvivV+gvs0RRMApxcHG+NEvnBYd8RoFsJOk4zpDhvmp
	 Jssoet+iV0rllWcOIG8oWNV6riB4QGE/OEN00nEtKvISN44kKNZPadbdAYvvP09rqY07A
	 RJ2DFlSiI1iTa/XhiRBK7e2Yct8O+ZncxXMj9QWtP0jpczSmA6a4QaTCF8Q56F4qnkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZTi0foF;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2740E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2740E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZTi0foF
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so706392b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397847; x=1798002647; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hn1yv1nKeR9VgDu7rUV0X9/Jsw+MyepJbeor/RsXvZw=;
        b=eZTi0foFkU9XMPpuoua2VegXghfyawt9fDNLlSBLOHt+fch/BkMoHG2D9gSOOEbh/B
         hEt82H5umsGkLJsI62kVEHf8oHdIXwU3U7hSfeNC3vAviKmKr/sIXZ4LzCb0WQPn8ZFa
         ehjyifLhzZVB9gwhv3DbbLGgEMeIzk3cH2jFjjq03mCMADX2K+qAEyaXXPfHA/BkjMGa
         OjTkCH1/rJr9zx8pOjSfIhYe/dPbtnbjautAhlJy95EHYwBRjT1MJDO848pI2bR1vhSq
         t99spBOe5tDIUmhuhuv7fItnblIio09hFiJtLzYz0cmbCBzynjhKH3zQrs/CSaTrv1iV
         BSRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397847; x=1798002647;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hn1yv1nKeR9VgDu7rUV0X9/Jsw+MyepJbeor/RsXvZw=;
        b=TuqDTu3/g1RdWNHuWxkbEm0G7IwN0YbzqvOvEl4gOlwFU/YYBZ2+ZBicyTngYdrjOP
         3OJdeqOYDrxnA10o+3Z1EpIYmVsMaSo5D332SBo/VjcPJA32hdQtC6dmUEjhkYkoCIgU
         VEVwVCeMcu5P4bt39i8b4cngtIhVBcPOa3SYGCy7qcoGOaY13bTjc1jxe9oTsSCGUJum
         TpDUT/WBuTXt0a5P5gbV3OEeo3Yq7tw0LDkgMEk/3hm57lSikdj47y1ikYca1V8UwoJ6
         VO3DDmi3B5JVojsoYLk5XmuQSZbAx60fWy9ZAwdhmJ0UURHny+dESjMSqqpAEWQSUdKu
         BTfg==
X-Forwarded-Encrypted: i=1; AL+hErEenQdYHBy/8jWnwRbPnO5Q4dOU9OxVS2RvmqST0wtaIVcQ8BFLMcjIcJHnahiE0ddprxdEavdjiJtEuAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj8H2c4QGqb8X75DsW2kJ3q9i1HqHrXfmZrXHpb41ZyzQB90um
	CDvcJ0YEU9tf4b56GfSjtSl6+iFWkS0qwPCyCKj1LUvLN71YjdsNokJh
X-Gm-Gg: AZFdTZdVf+aEOpSs6VpG2/5Jza0jt1P7AzPrCs8pUjjPzsjrLAK3yE/AwGEpqXZEZAj
	AEKYBZvA4gp8PHO8RPzNh3A3qIkD+63fjHyYxEekNwFOsMW1tY8JgtWRUd+rQtNe/sAWaFBVUrl
	vqDbF6DruiH/5ZmZFn/GbUCyxnHCJxPLCgj/3wDpskmq2ftzsyOnUwnjuonK0h9mN1pjPZXIuNL
	nf5saH9orDKnL4hYNbeZZF9xBQTHLF0Ce9tY10shyczD2juwg7ZBwfd9AC+Cq09wPeOJiltQXWJ
	tsT114Q9hu/Kgt+07AanAwFmLA0n2qTP2/J9h7B/1cKCDbqEbWtugMhZn57dJrG9SrGOb35hS++
	TMDl1ybNA0HiI8lqvzI4kitRs4q5/5ANI3eAyVu7YtvmafyXzTyTtJoJdWsFin9/AznD5SaH1Xk
	2qvA+jzvt//wh3WFjHhTBfDTFFdthwo02H4zmxNgxplKU4S9Ft0AaC0QcZvjVsi5lvGmEtRiqf3
	JnZ4XWewQ0PKEoFvvva+Qk2Wkwe34i3FYYF9JGwizPlrdIsHs0fAgezuR4J/1MAC5eD3TDy6fQu
	xjXDcbqU5N3EPENbcHGwqzAHQ8/H0Ki6NrfeahKWHzCRTLwnqimd
X-Received: by 2002:a17:90b:3b51:b0:3b9:4809:f4a6 with SMTP id 98e67ed59e1d1-3b94c958b6fmr853116a91.23.1797397847356;
        Tue, 15 Dec 2026 21:10:47 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c9f7sm3827989b3a.7.2026.12.15.21.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:10:47 -0800 (PST)
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: Lukasz Luba <lukasz.luba@arm.com>, Vincent Guittot <vincent.guittot@linaro.org>
Cc: qyousef@layalina.io, christian.loehle@arm.com, sched-ext@lists.linux.dev, changwoo@igalia.com, void@manifault.com, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, kprateek.nayak@amd.com, vschneid@redhat.com, mgorman@suse.de, bsegall@google.com, rostedt@goodmis.org, arighi@nvidia.com, juri.lelli@redhat.com, peterz@infradead.org, rafael@kernel.org, mingo@redhat.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 18/20 v4] sched/fair: Rework feec() to use cost instead of spare capacity
Date: Wed, 16 Dec 2026 13:10:38 +0800
Message-Id: <179739783883.2580771.8066019999814166677@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <1e1f863e-2173-4098-9057-b3fe995d6b53@arm.com>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-19-vincent.guittot@linaro.org> <1e1f863e-2173-4098-9057-b3fe995d6b53@arm.com>

> I have spent time reviewing these changes in feec() and I found existing
> issue with the EM runtime modification and inconsistent data.
> There is a function em_perf_state_from_pd_all() which would allow
> you to take the EM ps table once and use it many times for your
> find_pd_cost() for the same PD. You will get the consistent EM data

The direction looks right, but your [PATCH 1/2] diff does not match v4
patch18/19: it modifies em_cpu_energy()/compute_energy(), while v4
patch19 removed em_cpu_energy() and patch18 moved the estimate into
find_pd_cost(). In the v4 tree, find_pd_cost() still does an
independent rcu_dereference_all(pd->em_table) per call, and
find_energy_efficient_cpu() calls it for the base energy and again for
each candidate, so the inconsistent-data window is still there.

If your patchset is meant as the foundation for v5, could you rebase it
to pass one table snapshot into find_pd_cost() (e.g. call
em_perf_state_from_pd_all() once per PD and pass it through), or point
out where v4 should take the same snapshot? Patch19's removal of
em_cpu_energy() will otherwise conflict with your patch1 unless v5
carries the rebased version. I might be missing a base assumption
here, though.
