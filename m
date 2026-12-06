Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535531;
	b=JjVTQLBi3eV7YVDyiPL4XFPgps4bTvJghSPtFqvnP3SHzfO3Pa3Ji0Qdu3TlHryoYx0C
	 PjK6/tlEmPN2W0SbPLPrisuAlDCtZPpzq1aIdOLsX1fRcOB3OVDm/qykEuH9bqSUItfvD
	 hZE3ewhm4lMbdeYKz6wTQJx43JgtDbg91xTEwgZfRSECey07eaWsSIlbdpG8EbvMGvohj
	 nD5byziHE4FGOjqHJeTUwuOOeGUuslD/mAeYqBcniEpq7hXtg+tPMzq7CMgZgt11HR1f2
	 3YldoeDlb/Krd7S0zLEqcWAJQWP3JCMsqWn8ybunz1seZrYEfnTV2IIfroxOc1bxe7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535531;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3doIUJxUUWsVarxJlKtFvzBCzlL5Lv3p12NF74gxYjk=;
	b=vRPyhUQddGR22HGiOZFz2rx/ORogY60RHgqkqWlKGlt1KLvSJyOnGmQqlLzSUOLyPGFR
	 xQqZLE39tlckNM3nHACgEIbaHpZLBO+6Tn2nm0v/eAqd70nHDGNcuCO2wGBzY3NB/2bbG
	 m5Q/23OL1GZszuY6tVwrKuVm61rFFQuDYbrhC3UdD2r2nUqzT1qJBIkhJw/GcZELQ60sk
	 e3oaISJCgfi22FaTeQJJ+3Ailj2KQZeuINEElJ/+wO64eYysVP1DfVV/ty9O52dkuODt2
	 qpuDp7RIZPuy8CRwnHugxOWFU74vCJtHKcy8z+ccZaBY5An8p11H0qMPl6TdQxQnKcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=QdA0FqGI;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98E8606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E98E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=QdA0FqGI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=3doIUJxUUWsVarxJlKtFvzBCzlL5Lv3p12NF74gxYjk=; t=1796535530; x=2111895530; 
	b=QdA0FqGIaPW6gUIS2heReYUMCykoZHlMPAw+TmQD0oP9LmEwZWcsgdIdscjri0EF4YD0aNfAWbk
	WF2ytXxb9W+eJqd51eqifJHu0dcLZub5f/FxWSDKBj4Xp19NeYSLcJ20pgofTMkU+1xAp4afmZfxY
	9ycAucmeqTmoJ1WxuVoK14niSYsJAoL/j+0SNAXi+gKa5gSAlIR3voBddFTkYOpFfikVBPhcu7jMe
	PkKjuHqVn4A3CQaTSjXFtYiV/T5/H3MeVxyOttjqgXe/Wp8yP90nqjn2MzHhbygpCC8+O4GtB1LZL
	XCYIX2QBi75HujAtP2Gmpd+YxujPkm19Isdw==;
Received: from [58.29.145.179] (helo=[192.168.8.237])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xa4xS-00000002dPU-1xTw;
	Sun, 06 Dec 2026 06:38:46 +0100
Message-ID: <12855448-ea4a-43d8-b653-b001c4d605e4@igalia.com>
Date: Sun, 6 Dec 2026 14:38:43 +0900
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/8] sched_ext: Mark a task enabled before ops.enable()
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261203045618.982539-1-changwoo@igalia.com>
 <20261203045618.982539-3-changwoo@igalia.com>
 <6e38c0f79c19c05a2821c4b609fbe4ac@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <6e38c0f79c19c05a2821c4b609fbe4ac@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/5/26 2:02 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> On Thu, Dec 03, 2026 at 01:56:12PM +0900, Changwoo Min wrote:
>> scx_enable_task() sets SCX_TASK_ENABLED only after ops.enable() returns.
>> A task kfunc that accepts only enabled tasks, as scx_bpf_task_set_priv()
>> will, then refuses calls from ops.enable(). That is where a scheduler
>> sets up what it keeps for @p while controlling it.
> 
> Why does scx_bpf_task_set_priv() need to care whether the task is enabled?
> AFAICS, now that the fields are reset after ops.exit_task(), the
> scx_task_on_sched() test should be enough. If the sched owns the task, it
> should be fine for it to set the value, and then we wouldn't need this
> change.
> 

Agreed. v3 drops this patch. The value now belongs to the scheduler that
owns the task, from after ops.init_task() until ops.exit_task(), and the
kernel clears it after ops.exit_task().

Regards,
Changwoo
