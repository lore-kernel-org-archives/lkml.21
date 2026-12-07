Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621385;
	b=M4XcRKuBTqMhQy93EQO0qs+jUVAn53qrDsuwGPGjCCr7tciiXeZBSXmIP1wPL1M8O8ur
	 H81TfLykGprR8ZiHpXTQalYYnzAtCMkTdU5TVRQKa/B8VCED+tvzFb89n8jYi1IGA51oO
	 qW+h+Z5lbzRkQXEOO5cFHdOdGeuwyyLqhEKiuTvGCPAdr+XabxeZwv4To+h10ccKDAPWz
	 5oRoiZeKP53w7b1Gm4y802gDBLkzh1CMH1ky9G3k5TldBrjSGfH1pmaN4C6ToOvUzOdSa
	 0/uWd+1xrBimeW3KwoJCYTKE0Aj/QiY5WP8+bXzkGXRI688hrb7ZMCZYnzfmf0oH8uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621385;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2YK3U/ttpCsU+maJlXkSdqcwejMz0NZAjazd9ambac4=;
	b=5eK+J3p3YkZQyUSJ5j18YtSilP1LAZTVswHFxIsPCDoTkdDPT5xPtpoFbFB2FCBPZnja
	 /TdnS+Mz9IYthgpMJM+HSmMm/QFhdlS2U+0zh4XyroWpGR57n9V6MXm9dYdx1EW4DtG9Q
	 hTaXBg7QmTISEu67e7ixFKfqufGuSRHaCcxKjae/lHRoM/rNaUTayhW9gOUxCr67p5uHL
	 CiPsd4FRFP1hzHTvYpKKusBJMb0TJcWK13I9UsWXH6qRhIMP03XSA2BWkhZfzgpJOVC5C
	 M5bC2UTOLxYaafE8PljbqRsjGeh6egaPxPF7EdTuRq0WtpW6P1Qk3htz8YbNHNvbx5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dAUSsxdd;
	arc=none smtp.remote-ip=95.215.58.247
Received: from mta1.migadu.com (out-247.mta1.migadu.com [95.215.58.247])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10878606A698
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10878606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dAUSsxdd
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JScpg5MiwjljtRyA1mr3wvuHnwmrrtZq/bdWG2a+nsE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796621382; v=1; x=1797226182;
 b=dAUSsxdde7lYaJy387UgZEcwlcFsGOt9HJJFdMfNqzMKpLhxCKgOSgVPU96DrOKNy5xSqBqN
 zsIDMTVizXIN9NsCkfDlcz1PkZyDwXHqll8FwV6ctSdLplQXseahMx+xcdQKO1pUPmDmly0Neca
 +8uWLZEZMIiyTKJfpC7+JJKg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e291fa56b66f7a09;
	Mon, 07 Dec 2026 05:29:42 +0000
X-Mizu-Trace-ID: e291fa56b66f7a09
X-Migadu-Flow: FLOW_OUT
Message-ID: <f6bb9d43-b54c-4bd3-8c99-08695540fe32@linux.dev>
Date: Mon, 7 Dec 2026 13:29:35 +0800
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
Subject: Re: [PATCH] rv: Represent uninitialised and dying DA monitors
To: Gabriele Monaco <gmonaco@redhat.com>, linux-kernel@vger.kernel.org,
 Steven Rostedt <rostedt@goodmis.org>, Nam Cao <namcao@linutronix.de>,
 linux-trace-kernel@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>
References: <20261201073453.56226-2-gmonaco@redhat.com>
 <085b03b4-ec33-4032-a50c-9774d4205d6e@linux.dev>
 <8c22154d094f05c36e2907d16b3ef9931e406ecc.camel@redhat.com>
Content-Language: en-US
From: Wen Yang <wen.yang@linux.dev>
In-Reply-To: <8c22154d094f05c36e2907d16b3ef9931e406ecc.camel@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/3/26 22:19, Gabriele Monaco wrote:
> On Thu, 2026-12-03 at 02:15 +0800, Wen Yang wrote:
>> Hi Gabriele,
>>
>> Thanks, this is exactly what we need.
>> We v9 series will rebase on top of it.
>>
>> One question: started now guards the timer instead of monitoring, which
>> was published with release/acquire. Should it follow the same pattern?
>>
>> 	...
>> 	smp_store_release(&da_mon->started, true);
>> 	return smp_load_acquire(&da_mon->started);
>>
>> Reviewed-by: Wen Yang <wen.yang@linux.dev>
>>
> 
> Hi Wen,
> 
> thanks for the review.
> 
> I'm still ruminating on this solution.
> Certainly we need release/acquire semantics here too.
> 
> I'm a bit in doubt with the other reader of started: ha_monitor_init_env()
> 
> Here I'm trying to fix another potential race that runs double initialisation by
> using the same started flag.
> I got paranoid about it, but I now believe that if there cannot be concurrent
> start events for the same monitors, this patch should solve that too.
> 
> That's already an assumption we have, though I probably need to make it more
> explicit in a comment.
> 
> Thoughts?
> 

Hi Gabriele,

The flags are the right shape, and my reviewed-by stands for that part.
Mapping onto Sashiko's report:

- release/acauire: as you said, needed.

- The timer callback: Karl's nomiss stress test showed it reports on any
expiry, so a timer armed before a reset can fire into the next session,
and its trailing reset drops the fresh one.  I would leave your init_env 
as is -- the setup guard is fine -- and validate where the report happens:

     time_ns = ha_get_ns();
     if (ha_verify_invariants(has_monn, curr_state,EVENT_NONE, 
curr_state,time_ns))
         return;

Every HA monitor already implements it, and the invariant is checked on
transitions too, so a real timeout is still caught when the state is
left at the latest. init_env can stay exactly as you have it, and this
also covers the initial-state false positive Sashiko flagged.

- The assumption: yes, no concurrent start on one monitor holds for
stall, nomiss and tlob.

- Sashiko's TOCTOU: it is object lifetime, not timer init. The 4/14 in
tlob's v8 series covers it (the free-path patch you reviewed, plus
rcu_barrier());


Thanks,
Wen



	

