Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257413;
	b=H1t8BrSDFBMPefNZqfxsh1npLQ6/rSBn0eksX9uxrN1Ztzq1pbaxWoocXUin5jRByhU7
	 Pc2Zd/YJNtOcaMky2atruLaGShJRBsTF2wLIap1KJs74Bx2VGIVAXxcx0uiC/a9Y5buFd
	 u+lKltnLRpYY/NBft7LR2cCWc33v4bOHQbL3PLP1Iw7au2GH4rSgh2u9H/5Hy3sRHrnma
	 k4nxj2QEhvWLzsV0zsm0hMYGoxYQjZ3aiD8UCCT7S/QLNzbPCaclp996p2zqIN1UbJQoM
	 8KD7tcixW1dgNdKDLdHRtnqUagmMMY3zypz0mv/sSGpc8LWziPMa9Bb2aQx0uvdNZPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257413;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MhT8SZTEsSLAeGVsKIMCpBUuDX2rrRH1ZDEHi54DwG8=;
	b=OPO1uuW2GDsLtGcQMnyBRgOEz1dsgRqoAYZfbrSCmESgN0VcB8RD+Tg6G4vCthkDuHrW
	 FtxDhbIXIcj2eUs/wLDgh7UmvZjK26EBjvlD4C4h3kPC1yk5obG28UKb1SiIUrVdPlHBv
	 ei3wNGNTyr+KWn+5ORyHb6l7X1BB3CJaIwYEB90A/qdQu7Wb6NC2bfEhc8WtBs8P+KOEa
	 L9lg25J6/CfUUJF7okEDoYLbPnNibxC4FJ42a6RyAJDF0/82aJxHbtmNpI2hyi9/YD2IQ
	 nD+tEgqpKFAR7A5y5G4aN/a3zOQZYCpUNQEvbbzPjY6affwg2NfuD4ooXfkbqw0VZlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sX3K07kX;
	arc=none smtp.remote-ip=91.218.175.198
Received: from mta0.migadu.com (out-198.mta0.migadu.com [91.218.175.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C315606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C315606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sX3K07kX
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zme3kbbzNi7l0HPD55gE/ILlxcKyMX0GAHgaQ751l58=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797257410; v=1; x=1797862210;
 b=sX3K07kXXPGOleyiLasdSL2wxRnQGRh0ftb1i4G51koGmFfdSXf3h5odDrQYRzcDmUBSXqlg
 DoeZ32x4D7v9HABoZNVqVr1vyI4Xqv3weYIGHzGSv1Wq+6/r6p8g9OA2Ks8ZFxTHCqoV3UwnSj2
 yjUy7p8tvCo8Sp41VRqbsMMs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 13aec5c0f9fc6f07;
	Mon, 14 Dec 2026 14:10:08 +0000
X-Mizu-Trace-ID: 13aec5c0f9fc6f07
X-Migadu-Flow: FLOW_OUT
Message-ID: <d378379b-02ed-40db-b4e3-fcfc5311e2e0@linux.dev>
Date: Mon, 14 Dec 2026 22:10:01 +0800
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
Subject: Re: [PATCH v4 2/2] docs/zh_CN: Add RCU/whatisRCU.rst Chinese
 translation
To: Dongliang Mu <dzm91@hust.edu.cn>, alexs@kernel.org, si.yanteng@linux.dev,
 wy@wyuan.org, boqun@kernel.org
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 paulmck@kernel.org, linux-doc@vger.kernel.org, rcu@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208140348.8057-1-xiongwei.song@linux.dev>
 <20261208140348.8057-3-xiongwei.song@linux.dev>
 <ddfef710-6395-4295-9d96-a155e187d38f@hust.edu.cn>
From: Bruce Song <xiongwei.song@linux.dev>
In-Reply-To: <ddfef710-6395-4295-9d96-a155e187d38f@hust.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit




>> +
>> +c.    需要-rt补丁集吗？如果读端需要在非-rt内核中阻塞，那么选择SRCU。
>> +    如果读端在-rt内核中获取自旋锁的时候需要阻塞，但是在一个非-rt
>> +    内核中不需要，那么就不要选择SRCU。（-rt补丁集转换自旋锁为休眠
>> +    锁，因此会有这个不同。）
> 
> The original says that SRCU is not necessary in this case, but `就不要选 
> 择 SRCU` tells readers not to choose it.
> 
> Please consider `那么就不需要使用 SRCU` to preserve the original meaning.

Ok, I will change it.

> 
> 
>> +
>> +d.    你需要将NMI处理程序、硬中断处理程序以及关抢占（通过
>> +    preempt_disable(), local_irq_save(), local_bh_disable()或者其
>> +    他机制）的代码片段视为显示的RCU读端吗？如果是，RCU-sched读端
>> +    是唯一的选择，但是大约从v4.20版本开始，您可以在更新端使用原始
>> +    的RCU更新原语。
>> +
>> +e.    你需要面对软中断独占一个或多个CPU时RCU宽限期也需要结束的情况吗?
>> +    例如，你的代码容易遭受基于网络的拒绝服务攻击吗？如果是这种情况，
>> +    你应该在执行读端临界区时禁止软中断，例如，调用rcu_read_lock_bh()
>> +    。大约从v4.20 版本开始，您可以在更新端使用原始的 RCU 更新原语。
>> +
>> +f.    你的工作负载场景对于正常RCU的过于频繁的更新十分敏感，但是也没有
>> +    其他合适的同步机制吗？如果是这种场景，考虑一下
>> +    SLAB_TYPESAFE_BY_RCU（原来是SLAB_DESTROY_BY_RCU）。但是请小心使
>> +    用。
> 
> The original asks whether the workload is too update-intensive for 
> normal RCU, but the translation asks whether the workload is sensitive 
> to frequent RCU updates.
> 
> Please consider |”你的工作负载是否因更新过于频繁而不适合普通 RCU|” to 
> preserve the original meaning.

Yes, my translation is not correct. I will improve it as you suggested.

Regards,
Xiongwei


