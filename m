Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871411;
	b=x2LXr5cvHgKLZKA2v9cuF4VRXbQ6UQpN/ec3/FO/MdCFVpX94+hO6LA7PkvcIQduFv31
	 R0GQV9QBe7WndQnHGLufdaPfPQKBKu2SQe5Ne6icNXnm3Fgjhip2k1JvyRDvwgt5L9yko
	 ZxGtuqzYdourk5KMqqY0BeqlbmwDDLQAaRHRkm8sY6i/v3+umwr5veptCIyLIWVXUtYvf
	 WYTCjtq4gn6xiQpUxu8QcJbOQYCVYzMWRaADifcmusFYwr5ZyC89wknzTOl6BHg94ORD0
	 mD/a69fUJNhxQ90AlQGHE4X+u4yHyLFGNX15ZRvMD20hAk65RXIumStoKlUSdAOacCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871411;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=Oncb4nGXNu0J3sYbCR5EG/ee139rIm/foA9BdMFApXk=;
	b=cpuAhMebN3cAdtguvHrWnFMiUuxOASaRfK5iLoboBSVK7+gVBgMKbVBwdKzjNaPqAy/s
	 V1wPwY1FVGEG36rNJpQJ4sNP6G1DAVJHc6w2hsCjFy5PuBSQw6tUJyg/I1CRaSZdeDlEl
	 MuPc0zL7Z0wWpCVNJLNqUzuigKquPWfd9ufRehKqJfg1I9SOXMi7tSuET75iZhMAr97yd
	 1fSFRJU+RmaZ+C9HWjonNBeF65cDiM23jf6vRU4HfUcgaOzQkFtCqWRsgZ5Op7cy7swxR
	 IgZ5IjdRHW4dUlA457sCbJrTNLe5Cygj90CEpXm/aonFrsB0K9wOOvp01bjupSfmGyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TUOep1e7;
	arc=none smtp.remote-ip=91.218.175.36
Received: from mta0.migadu.com (out-36.mta0.migadu.com [91.218.175.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4ED2606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4ED2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TUOep1e7
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Y3kPI2Bcg3c1TlGbzXbkUGzmhM3vHQf/tlajT9XmiaM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796871409; v=1; x=1797476209;
 b=TUOep1e7BF/sIn4dmFMvm8f7wbHF5Paq33Frz+N3xSBZ40uvvjJeTMS5PiLUAK9nf09ehF5C
 6cRXm5jaq3DkH1F7cjqolY6fjTd2zZhyihC5VBg2XRA7Bw2/eIejA2na+O69y3/oWBC739n8YHp
 yttnMqTHqqsUdndTCmIWrr7U=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 44a3e25c9ca835de;
	Thu, 10 Dec 2026 02:56:49 +0000
X-Mizu-Trace-ID: 44a3e25c9ca835de
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] Partially revert "hung_task: dump blocker task if it is
 not hung"
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261209115056.58598-1-zhujia.zj@bytedance.com>
Date: Thu, 10 Dec 2026 10:56:32 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Lance Yang <lance.yang@linux.dev>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Petr Mladek <pmladek@suse.com>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Aaron Tomlin <atomlin@atomlin.com>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <F9016C28-1069-4298-A26D-BA12653D91EF@linux.dev>
References: <20261209115056.58598-1-zhujia.zj@bytedance.com>
To: Jia Zhu <zhujia.zj@bytedance.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 9, 2026, at 19:50, Jia Zhu <zhujia.zj@bytedance.com> wrote:
> 
> This partially reverts commit 1440648c0fee ("hung_task: dump blocker
> task if it is not hung").
> 
> Skipping the blocker dump in debug_show_blocker() when the blocker is
> also hung assumes the outer scan will report it later. However, if
> earlier tasks exhaust hung_task_warnings_budget first, the hung
> blocker's stack trace is never printed (~21%-60% of hung-owner scans in
> our production logs).
> 
> Since hung_task_warnings already bounds total output per stall, always
> dump the blocker in debug_show_blocker() again, while keeping the
> task_is_hung() helper now used by check_hung_uninterruptible_tasks().
> 
> Fixes: 1440648c0fee ("hung_task: dump blocker task if it is not hung")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

