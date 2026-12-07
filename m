Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633239;
	b=jIBmoRkhr7r6D+tDtyscJGnTO07FOIXgZsk/SgmJXfzIp8gLkuDb3qQq2rg/4PXyYnH/
	 I63X9J4vEtfRTefvVEhbGg1G9nfvFzXVuV5PfVk0HSdOxveb60fcuZuiSfZla5PRWTccm
	 ktdyh9yoFGURLwcWS3T+NMpj3ZZcAuV7FUndV45pWmEsUXFCmZmaSL5Ax13bC+0Hf2c9o
	 WqP208VnPTPPmhUP9dcZdoltXsD/g7v3Kygevyz9Dqu4WMwCPsYrk7ojvetucgZmyllPq
	 0smrQUQzB4aBkHuzXWfS4gmpf4QyplGl9usT+2Jo0CaAKebV2tCy+qvPdiJKlyENtbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633239;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Subject:To:Cc:References:
	 From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6fLTm8LnZDW5unTSSB8sRJqmjHmRAlP5fctlq9w8nis=;
	b=uLqHixkVHT/bSA63gAoIEnZdxcVnXNAy5zQ+g73fpm0pfE/OEwkU/0bnymSJ5MqcAPcc
	 KDBmy9xwF5Z1XOV9ipb8HeOsISzG0wAnVZ2EU0nVvNegEfW5d+LmrqcgKCGSQRTt6aFPR
	 C31lSQvFH7H1apGixEm2gNAhmztkhhwAUTp0Gk6B21OyKVT9En9nbEk4B+RQnZ3Hg/7D4
	 Pm0L6Zp7aIjkeTPSwt4eIQC58Fmc5lNwqlnq1ZvUWZjRrzzk+FnxptHbnTCcWX6jzLFMT
	 DTYRBD/ki2s772h1EcXQvvvOg4Kz18zuz/dU+cJa2sjgsZfzWx7bmAmzv2JzTdzVXyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.124
Received: from out28-124.mail.aliyun.com (out28-124.mail.aliyun.com [115.124.28.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02EA3606A31D;
	Mon,  7 Dec 2026 08:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02EA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.09048257|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0944326-0.0124667-0.893101;FP=16333712844469032467|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=17;RT=17;SR=0;TI=SMTPD_---.kIJWIMO_1796633225;
Received: from 172.18.25.145(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kIJWIMO_1796633225 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 16:47:06 +0800
Subject: Re: [PATCH 0/4] sched/core: Core scheduling beyond SMT siblings
To: Ahmed Abdelraoof <araoof@amazon.de>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Ahmed Abdelraoof <araoof@amazon.com>
References: <20261203221307.86078-1-araoof@amazon.de>
From: Li kunyu <likunyu@open-hieco.net>
Message-ID: <1a76a86c-a0c1-c733-a419-e155278a7a16@open-hieco.net>
Date: Mon, 7 Dec 2026 16:47:10 +0800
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
In-Reply-To: <20261203221307.86078-1-araoof@amazon.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

Hi,

On 2026/12/4 6:13, Ahmed Abdelraoof wrote:
> Core scheduling isolates tasks that distrust each other by never
> running them simultaneously on CPUs that share microarchitectural
> state. Today the isolation unit is hard-wired to the SMT sibling set.
> 
> New processors can share an L2 cache between pair of cores while
> providing no SMT at all. There, the SMT sibling set reduces to a
> single CPU, so core scheduling has nothing to isolate, while the
> shared L2 exposes the same class of side channel one level up.
> 
> This series generalizes core scheduling to a configurable isolation
> unit and adds support for cluster unit, which on x86 is the set of CPUs
> sharing an L2. Two side-channel classes motivate this:
> 
> - Cache-based channels (Prime+Probe and friends): if an attacker and
>   a victim can co-run on cores sharing an L2 between a small number of
>   cores, a reliable cross-core channel exists. Restricting each cluster
>   to same-cookie co-residency removes that concurrent precondition.
>   Attacks that span a context switch remain out of scope, as they are
>   for SMT core scheduling.
> 
> - Frequency-domain channels: one core's activity modulates the clock
>   the whole cluster observes, leaking information without any cache
>   traffic. This series does not attempt to mitigate that class; it is
>   future work.

I have carefully reviewed the description and the patch and understand
the approach, but I have a couple of questions (performance is a major
concern for me):

1. How much does this actually affect performance? For example, on
   machines where SMT is disabled or not supported, as mentioned in the
   description.

2. As Peter mentioned, are we only concerned about L2 security and not
   considering L3?

-- 
thanks,
kunyu
