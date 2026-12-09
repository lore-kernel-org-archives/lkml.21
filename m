Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831238;
	b=lSMARqAanZrsYR7zhvRl2I5gKaYpiqj8UE83XaLL8WU8zOt0EIHhAl8znLYXjCGZkG6b
	 fPrr1nwDxT55qQMUYs/k5Lkpbt5DqTJDzttxMPeu4kzfvYO7zWfdvf/HyGZ98Xb/0afKb
	 pjwlFhXdMivKsrmHpxzxiC5ElDiA0x4FTQjmjAah7dDlfhwCeYnDUmFmD8W0FzFnKzCnL
	 Vn3qhG3h6CrR1WjupQG37QNYw1CAIokGb9iVNtbhZzq5OKNJmSqRAWK9LpIfukRu3/mDK
	 kYSmMkMR8GSFz7mpMGlwWhRxtXKl8Ea2pJbuPv6zqWGs4CYMgJBUAIc2Heu2ZJ9Bk1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831238;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6/QxFYLOs+z00nmx617I4UCv+OK09LikaTOJV08Ra7E=;
	b=cWTs9h6W+LDUvz2jUyAVKj8cuQMimFP6U7HJ9XjoxmZzjiyp/qFH1C7Cd+wKAupqhhUh
	 BiE1zrINZ/M+u77yJVLwEZk6BbKftI0RvLJFZzn6sr84dU/RJnkE43kw1xLov6XSx3xC6
	 H0RqvKragmLyuEtPyNRAssKoApjzMGDFMSvSoAgwPMJoo1I3YkIeJmXGXf1Nsw8l0Yfnk
	 lMaBTTfxJT5UG8MsD5+DMzKtDnUSWgV9mFZwQEMZ558Ka0oA2hTGp+M/9dHrdy0DWLbUm
	 ppJ+E86SfkKN6euZZIM6emSnXiT5xP50EZUKQnVtpExJePNqy72SPbNimZKPjrFq99g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=kItQ3RUv;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462A4606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 462A4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=kItQ3RUv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=6/QxFYLOs+z00nmx617I4UCv+OK09LikaTOJV08Ra7E=; t=1796831238; x=2112191238; 
	b=kItQ3RUvF1rgPXAKUMPHrTtQjCTwFTHSF5iqU8WNPPbSW6EoiVpzg5wdDC7q9/KgBynLYdah0ZC
	meJVsiOMYWAL+uj4KQXfQrrRPwQyerUyyI6tqTcxcR1EqMLdTQfwe3q3Na08R3dGegAMr087hA+8M
	gp/Pse9MITTmAbpkN6Vq9sK6SvSXcYqaQG9Gu0TeWooD/rgHVzPymKa/GrfYfpvLrNGTJAMmu4mXR
	64s95nwHmTqrA8s1KtizqizBTKRFlNzsY+ETYzspYmRwnURZT2evDw3AnAkDaaBYQ5Cxn1fgo5G76
	8DpOJI4PsuDfH4QXf94sDCbYO3B+pDHWQJVQ==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJsv-00000003zT9-3vHJ;
	Wed, 09 Dec 2026 16:47:14 +0100
Message-ID: <7af32b65-7acf-4cfc-96ef-a4c84df29681@igalia.com>
Date: Thu, 10 Dec 2026 00:47:10 +0900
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
Subject: Re: [PATCH v3 5/6] selftests/sched_ext: Test p->scx.bpf_priv across
 class changes
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <20261206053728.2026272-6-changwoo@igalia.com>
 <bf90ea5e40dde3f000ac399b0959d228@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <bf90ea5e40dde3f000ac399b0959d228@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 9:57 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> On Sun, Dec 06, 2026 at 02:37:27PM +0900, Changwoo Min wrote:
>> +/* Whether @p is the test task or its child */
>> +static bool is_target(struct task_struct *p)
>> +{
>> +	return p->tgid == target_tgid || p->real_parent->tgid == target_tgid;
>> +}
> 
> This matches every child of the runner and ops.exit_task() runs for all
> tasks, so the test fails if the runner has another child alive:
> 
>    $ sh -c 'sleep 30 & exec ./runner -t task_bpf_priv'
>    ERR: task_bpf_priv.c:141
>    Expected skel->bss->nr_exit == 2 (3 == 2)
>    not ok 1 task_bpf_priv #

Fixed in v4. The test records the tgid of the child the test task forks
from ops.enable() and matches only that, without reading
p->real_parent, which may also be freed by the time ops.exit_task()
runs. Your command passes now.

Thanks,
Changwoo
