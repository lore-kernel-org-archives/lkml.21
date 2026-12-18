Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553741;
	b=K6mCZdfW5a5ehJXuLrNlSdW22e9EBSLI8w64jAwlbipQUCHRkmxg9CSKH6yd3Juhm0KK
	 +rbLll5TiSXWfneJdWzRiJ3aaEDfEaYeHAPkHa+5tlklYOcVDEMW7pfrzoQL0fktls0A3
	 E8shTH6JzOJyJf5pXqCb61FtOfOg6RWlCT8gcRg8+UnNCjJXRyJgFnJky9l10AjVoydwd
	 acYnlMrCZLvA6A5JOmbtrLLqJWclELR4+eu5VCVkrRd5Na93eux3+cjC93ApP9HhMYChs
	 yXxkaSIKkgE8UkU5lipwIVg0lJMsBiFsw1t6QKumxqEO4PjJNfFLJZ/+5ti+nlrjRYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553741;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mZB2sWb0bRE4flq4H2BD/M6ymTUd2Xh1OTibO3uSoPg=;
	b=d0imWXyzsEobIHBvqbOSuvx9lFdSDu6MhZ0CbukmR7Qdj6FLS3h+nb4vBUbdty7ncKUQ
	 nm4GbKzGoyAJH/7EPMq6yOxDWk7OOXK5tknFimlajmFVAYnJkbJH+nWRCa/ia9bS2ZKHH
	 LObaEnM5krrW8DC4Pwpl8x3FUr3BfwYTvWX/ULSfLmwctUtRAIm3syHRTew4hVIt080sJ
	 EmvY+lNviWSLuchMJVBsCnQRh0sNwnbFPNZolOgjRGCIJ0zq3naQvrjlGnMuc4oQ4vs4Z
	 0ghuWS36I/hGMhJjnri9ojBHdrP7MOaU6UdLSxaacHhfpx/YD3qMXzSa6HlLI8QGesA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=brgse9iD;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA36606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=brgse9iD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=mZB2sWb0bRE4flq4H2BD/M6ymTUd2Xh1OTibO3uSoPg=;
  b=brgse9iDagib1xQ/q8aaFucOnN80O/k+P010x+CYIb+/no7kVPCPwCTg
   jDl9ovAiTf9nmPpXN2wr6dOQ1Tl88pZEnqgDKRulCZ2h35VQKL/Pf1BVv
   Rfzrh+CtKUDuEfOGMcXhNECzchRo9ECLucHIL9szDdoGYsBxTktzF8yHG
   c=;
X-CSE-ConnectionGUID: 1lQOvjTCRa277bU0Bh+ZKA==
X-CSE-MsgGUID: YuqCmwjGSOSYcaJodn78iA==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="166011523"
Received: from unknown (HELO [10.20.176.145]) ([193.52.24.23])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 01:28:58 +0100
Message-ID: <d300b55a-eca6-446f-8121-fc5b64a718b1@inria.fr>
Date: Fri, 18 Dec 2026 01:28:57 +0100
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
Subject: Re: [PATCH] sched/deadline: Use rd->online for DL affinity checks
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Juri Lelli <juri.lelli@redhat.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org
References: <20261207144504.294612-1-keisuke.nishimura@inria.fr>
 <ayPi7bjXf-i_P5g1@jlelli-thinkpadt14gen4.remote.csb>
 <ec5386fc-11c5-406d-9669-7e38b80695db@inria.fr>
 <ayP0KG3tCL6LPljs@jlelli-thinkpadt14gen4.remote.csb>
 <4b571b3f-025d-4bdb-aa95-8620ff672b0e@efficios.com>
Content-Language: en-US
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <4b571b3f-025d-4bdb-aa95-8620ff672b0e@efficios.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Juri and Mathieu,

I also sent v2 for this patch.

Best,
Keisuke

On 2026/12/17 22:02, Mathieu Desnoyers wrote:
> On 2026-12-17 09:39, Juri Lelli wrote:
>> Hello,
>>
>> On 17/12/26 14:43, Keisuke Nishimura wrote:
>>> Hello Juri and Mathieu,
>>>
>>> Thanks for the review. Your points (and Sashiko's findings) make sense to
>>> me, and I am happy to have the fix included in Mathieu's series.
>>>
>>> Is there anything I should do on my side?
>>
>> Yes, a v2 please, on the current base, with the changes from my
>> previous reply: test rd->span & cpu_active_mask instead of rd->online,
>> keep failing when that set is empty (the sleeping task on an offline
>> CPU), and update the changelog and the comments. Mathieu can then
>> adapt it to his series when he picks it up.
>>
>> The first commit of [1] has deadline_bw_test cases for it:
>> hotplug_isolated checks your isolated partition case, and
>> hotplug_sleeper_pinned the sleeping task Sashiko found. They could go
>> with the fix.
>>
>> (Mathieu was dropped from Cc, adding him back.)
> 
> Please make sure to CC me on this series v2, I'll wait for it
> before I send my next deadline series round.
> 
> Thanks,
> 
> Mathieu
> 
>>
>> Thanks,
>> Juri
>>
>> 1 - https://github.com/jlelli/linux/commits/tests/dl-offline
> 
> 

