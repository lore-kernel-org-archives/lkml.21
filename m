Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055819;
	b=as6uJpOT7v89lhpv+LFyPkXV17IPzDY6HqFOB5Xh/HFN6NCXZ3MZ4Xw4A2X0ZRH0V2Dw
	 HXjJ6QBmXFbibVb06TtAXM4JDWJ+j0OJm3n6aGhkaGgGStacun+80qamHcOEVAriAmB0N
	 I5pr5Q8D9tPWXcvChMJa3KaHYiMHAftGk5SOhHCThwTOoVyYzlul6w6tYohU/ftReKA2Z
	 J/DUEIR8W6jXolljVlyksIs1mhEW17zIhZ57f/ynydeBICpk4XvJwsdoqVsRUGWXoznPo
	 fzggmPd222YCmrFuzit+mA5y6Aun74hQZtzwTZlm1eOTT+oibuj/11cmZVyrkJKdvEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055819;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/ALnfh826yF1K4WnQ2dRPmqeCkmdDFUV/bQfE8Yv3PE=;
	b=K31t+qHZmS+woyGtV3fljGAiNGVc/CJLhAtUddkepIQOBJhq+kA2SudV3ecgwTnSBSlT
	 5ovbmbcix20S+vIDVRJhXKHWjgQPYAmY37zb1GmIHQGeYqWwbUkD9ayfB8gywlZiJMost
	 GXJ6bru/RDjolqTCxqfFAOhLhPGgqoFs1ZzDTyAKF+3+dmg0/eryxGdeAEGAH1YF/6+W1
	 JJjkIwwV2gXju+bNmSzfc9Q/9E+Dz0n7P7c90f16vBCWV3ErlYq+rfo8oW/Mv3T7GOuOF
	 UWfzRFb1dIzejd/MHp32VhrB+sDLGQTVjPPlcHuBWH+boCnQ3i0oLGRhuRVe2EqLw9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p8p69Bq6;
	arc=none smtp.remote-ip=91.218.175.182
Received: from mta0.migadu.com (out-182.mta0.migadu.com [91.218.175.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A933E606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A933E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p8p69Bq6
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eu7h2ODtoWOlZDYK4JxBY4vaIDA7tssj3SRXeb0KvIs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797055815; v=1; x=1797660615;
 b=p8p69Bq6HSxoNS/j7BtwyFN2vG7B5jTiOacWTv6J94KWY6/sBQf6xQRIvbNGns3ivFfLHldE
 jyXQKiclqa6K1/KOmT+jsCF7AaBZSFoDOcM1PYO33glq9UhbdQe46+/1LMCqw34aHLmO/g/gYlP
 0qagOB3rrameqVbkhcl66y4s=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3fb5390b54219533;
	Sat, 12 Dec 2026 06:10:13 +0000
X-Mizu-Trace-ID: 3fb5390b54219533
X-Migadu-Flow: FLOW_OUT
Message-ID: <e5469814-27d6-46b2-a19a-b7a2ae860810@linux.dev>
Date: Sat, 12 Dec 2026 14:10:05 +0800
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
To: Jia Zhu <zhujia.zj@bytedance.com>, Feng Tang <feng.tang@linux.alibaba.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Petr Mladek
 <pmladek@suse.com>, Masami Hiramatsu <mhiramat@kernel.org>,
 Leon Hwang <leon.hwang@linux.dev>, "Paul E . McKenney" <paulmck@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org
References: <axyjaEx1EgPe20Qc@U-2FWC9VHC-2323.local>
 <20261212040440.78344-1-zhujia.zj@bytedance.com>
Content-Language: en-US
From: Lance Yang <lance.yang@linux.dev>
In-Reply-To: <20261212040440.78344-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026/12/12 12:04, Jia Zhu wrote:
> On Sat, Dec 12, 2026 at 09:29:12AM +0800, Feng Tang wrote:
>> On Fri, Dec 11, 2026 at 06:31:00PM +0800, Jia Zhu wrote:
>>> Fixes: 03ef32d665e8 ("sys_info: add a default kernel sys_info mask")
>>
>> The patch looks fine to me. And is this really a fix? I think the commit
>> itself provides a basic function for other modules' use, while this
>> patch is an improvement for error-dump of task hung.
> 
> 03ef32d665e8 mentions using kernel_sys_info for panic, hung, and lockup,
> so hung_task ignoring it looked like a fix to me. I'm fine with dropping
> the Fixes tag.

Let's keep the Fixes tag :)

With only kernel_sys_info set, hung_task adds SYS_INFO_LOCKS before
calling sys_info(), so the dump skips the configured default ...

Also we can request a stable backport later if needed.
