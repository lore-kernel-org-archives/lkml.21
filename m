Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257244;
	b=p7C7/+UvITIUuehSTdGDlbnsBtSItR3dlSROwEfsxoyWwASgUh/+T5u4UEiYUIS9cWqD
	 IBTPI//8LQffqjssg8UA13p0Abv10o0auWKFKA7vMzFf+uhnlvpqnMj84+4LopYKTFk1d
	 6uVPtSp4UpPnY1aiztPbKnlzHVDcB2Hk4Vmam+ItNMZLxl+DGTfyl9+fA7vRLtFywO0zs
	 diw8jpY1FJ24So5KTsIGuwTjFeH8Z+i34c8aw+cyz4QDoeG6703qa7/z5lcJGGHbjQ3cY
	 YyLz/dXQIveJ+sRtvwAgviml9220knj7Y6s51pbHYifMmDmb8/KJM5KSFV0BswkBbnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257244;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=aTzhFe2OEwIoRzkVJVFz2RXElsrn/zrQGBPs3Rww70c=;
	b=IAR0qXIzqkdzkU9LMG/Ooo9ihzY6X5XiGXDmdQKk9GivgCszDE6fUL/XYDimIOzjxtLT
	 BrhBfwa8rLkZ+eq78fpG5ZDvhZKEE+J3wAcKed78ez2lAycRam+HasyEdFPKBJ26rcCAS
	 ddVGl/ak0k28tJ+0Jwz7K7krs6u2f5cnWEhA2gjcq6hKxW8IMCTaFI/Zppq35ZRpp/XKW
	 9/7I4UshO6GkbmojKbp2VNS+uojKl9WpBpGaggNA1p5jxYa4STmv1OgBZn64VvzA+WIrc
	 KRaaa4YgGHNWZ7Y5DHtpgSZmbsJlS6Xssao9GGoY12NWmSazoDWOlW4cWMj47JYHHcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hveUOMog;
	arc=none smtp.remote-ip=95.215.58.213
Received: from mta1.migadu.com (out-213.mta1.migadu.com [95.215.58.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42855606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42855606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hveUOMog
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MEsAQ3qzbMqhd+9HZYjeFw/ztvIqj+FL68AdRS7r1n0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797257242; v=1; x=1797862042;
 b=hveUOMogR0mj/Qb57Ac0I7D9Z2FPfE44hBK8Zo80qdBIBcty3pjlBChVyHiuO8oXRnm2GtyN
 MQwAuccg6ocIheo3lM5Ng7ro4DSUI0pEIxA2Rr4XZJbSsprvQyNVRnLANBdUk3Ru4007UySDR9O
 cszIY5tNFBeygNodAgdZZySA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 237decaec2df5d81;
	Mon, 14 Dec 2026 14:07:21 +0000
X-Mizu-Trace-ID: 237decaec2df5d81
X-Migadu-Flow: FLOW_OUT
Message-ID: <12c6e46e-3f70-4b84-a1d2-ccc052f9cf7b@linux.dev>
Date: Mon, 14 Dec 2026 22:07:13 +0800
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
Subject: Re: [PATCH v2 2/2] hung_task: honor the default kernel_sys_info mask
To: Feng Tang <feng.tang@linux.alibaba.com>, Jia Zhu <zhujia.zj@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Lance Yang <lance.yang@linux.dev>, Petr Mladek <pmladek@suse.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 "Paul E . McKenney" <paulmck@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org
References: <20261211103100.8425-1-zhujia.zj@bytedance.com>
 <20261211103100.8425-3-zhujia.zj@bytedance.com>
 <axyjaEx1EgPe20Qc@U-2FWC9VHC-2323.local>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <axyjaEx1EgPe20Qc@U-2FWC9VHC-2323.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/12 09:29, Feng Tang wrote:
> On Fri, Dec 11, 2026 at 06:31:00PM +0800, Jia Zhu wrote:
>> When hung_task_sys_info is unset, check_hung_uninterruptible_tasks()
>> adds SYS_INFO_LOCKS before calling sys_info(). The nonzero mask bypasses
>> the sys_info(0) fallback, so kernel_sys_info is ignored on hung task
>> reports and before panic().
>>
>> Add sys_info_with_extra() to keep the default fallback inside sys_info
>> while appending caller-supplied extra bits, and use it in hung_task.
>>
>> Fixes: 03ef32d665e8 ("sys_info: add a default kernel sys_info mask")
> 
> The patch looks fine to me. And is this really a fix? I think the commit
> itself provides a basic function for other modules' use, while this
> patch is an improvement for error-dump of task hung.
> 
> Also just curious, do you use an unified 'kernel_si_mask' to cover
> multiple modules like task-hung, lockup, etc?
> 
Quick test for softlockup:

echo all_bt,mem > kernel_sys_info
echo all_bt > softlockup_sys_info

sys_info() could dump all bt because all_bt is excluded in lockup and
'__sys_info(si_mask ? : kernel_si_mask);'.

This issue should be fixed btw.

Thanks,
Leon

