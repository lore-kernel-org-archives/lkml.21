Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177862;
	b=Es26LjNoOD9ZRY1BHNZf2Ln8gMzRLUbsK7AZVxMg7G97E8nCdSWqSAiBk85313JzZHtl
	 qKW2IAzaCdCKBtJ1NWLMtjeDbtJnS1RNqcHeuuk4ZQzL87ANj5jBOWypli37VpzlKs729
	 KwtgrhPaP436TEUzZH6A2yo65ldbMW9UL2hgkIsYlGHfiNLOhUKSAsDOY+2+3Z5CBqJa9
	 O7tgPqoBP3neYwJjeQr2O7vPmCiKyJuZeyzkb4eb0xkheEQAKwkDUiCQpCJv7I3+iaT8a
	 bEZHDUbw7m1awedsRIgIcPcOtaktxjXhG7sMQaLjxOC8mGozwF9eIIT/sjLAjaFYumA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177862;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Subject:To:Cc:References:
	 From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LnjHxfflvv/JISHdfGuu9Pb6+kSfbKh40mEkJKBuImI=;
	b=PHENL1AMA9v3c4cMuCnjSPkl9k/CDXS9jvBkvvkKDBZt48WcSbvyclEA1fnpGfkR9ued
	 IUt6jy5L0yy1l8wk2WsBUzLiSGBGk9n68HIStK89iFN+8OO6FsjQMxQsRCdG+qoH1rMaN
	 Z+hBl/+6RcLiLrk3svJLGIFCxPt5weU5oBe5zOfDiyl8WgXNhGmYulDO277vAEsQIBRSy
	 M6AiAPx0PZ4MnBQIhn/ni5iIB+WekmwJm9WgYlB5EVSTeMT7dOQ4HA5pe/mEu1qEwU9s8
	 d9DnrCn5/P/oPA2Uws8TJgNO9mDM1+qB/xzrRels1LyGME2tsf93toG/jCQ+nHbRyZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.197
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE0A606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.3753733|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.0308683-0.0068487-0.962283;FP=7171723601150789974|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kEcsRRQ_1796177850;
Received: from 172.18.25.145(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kEcsRRQ_1796177850 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 10:17:32 +0800
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC
 system
To: Chen Yu <yu.c.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Andrea Righi <arighi@nvidia.com>, Christian Loehle
 <christian.loehle@arm.com>, James Buck <jbuck2005.linux@outlook.com>,
 Usama Arif <usama.arif@linux.dev>, Tim Chen <tim.c.chen@intel.com>,
 linux-kernel@vger.kernel.org
References: <20261130081607.3814336-1-yu.c.chen@intel.com>
 <78925260-13fe-a4e8-4ca5-4112f8565969@open-hieco.net>
 <aw7QubdZIIhRu/cn@chenyu-dev>
From: Li kunyu <likunyu@open-hieco.net>
Message-ID: <9f423d1d-e55a-a516-754a-ce3d57766eb0@open-hieco.net>
Date: Wed, 2 Dec 2026 10:17:30 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.14.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <aw7QubdZIIhRu/cn@chenyu-dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit



On 2026/12/1 21:50, Chen Yu wrote:
>> I conducted a comparative evaluation of this patch on a server equipped with a
>> Hygon 7447v CPU (Model 7, 384 logical cores). Apart from a significant
>> regression in hackbench, performance in the other benchmarks was quite good.
>>
>> Tested-by: Li kunyu <likunyu@open-hieco.net>
>>
> Thanks very much for testing! Regarding the hackbench regression, may I
> know how many CPUs there are in one LLC? This seems to be a trade-off,
> considering that other benchmarks benefit from the work conservation
> on your system.

On closer inspection, the shared L3 (LLC) domain includes 8 physical cores and
their 16 logical CPUs (SMT-2 enabled).

-- 
thanks,
kunyu
