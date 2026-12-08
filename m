Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721581;
	b=ixXiHojC96P1/o9vtzFNuFPdzuW0WUcg39S9EUfF8rYO0M0xRT57vqZtZ5cNoSgjyIlT
	 mYwQ5oDBIpNfEuN72jy5rL9xXCHd4l9Ww877H7CDiMfXzvbvRuQYe4wK8ZU90Rg+A2UeQ
	 1rpo70A3+qQz+n1iJwf4FfIElxfpyuXGH/7sT8AfMhVIECsXo2CPi9QMLd+Zf0zYEwco0
	 FIf0dRwX3fAaFq9qXkIJzfD5C2r0p07YFy+swYKw8lbA79o+ttQ1zZ9fF1g7HNtxjAMLD
	 3nHzb+cqywJTBfROOTwl/Ot8AysFr8FdMNjRHsZid8nLl94/gCqCyWHG2djx7VVZ0Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721581;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=piP8muMWpl2da9ztr4mWOwtFSczDnVehIfeJzOJDnX0=;
	b=0YII09PsNYDo+Mi4/4f+SAZjEop7EjOyI0y1M4jsuwIzlMksA4dIWnu+jTsSBBk38Xor
	 lGaBHX6oq8icWg3JopqAUARjdM2KVrC0W6S/NyBjXbFP/tYQBCTto66tsZYEPKTmVTGbV
	 43QSrRzF5X/aRI+sO9zAwKSxosKp24uyiiqfXYUU3KZc+QH0NIwl4WZeuFsACGz5XqUBR
	 V1HvDJd2yoTBW3speEvumOgCOSsPBVbjwv3b7azMBd3l71A98ywwsPftsq8rVg5A/IIdp
	 Y1crhl1lo4kSLHfbxIeNksRCgLJt/R1Rs4tM9XpcHcQKsQ8NCvWcHld6ULYH676vudw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Sr8EYrmD;
	arc=none smtp.remote-ip=91.218.175.236
Received: from mta0.migadu.com (out-236.mta0.migadu.com [91.218.175.236])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3605606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3605606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Sr8EYrmD
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yfpwBjjjWzqgL1dv02m/ToQ/qpgDsggf/B8x6gU3/XE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796721579; v=1; x=1797326379;
 b=Sr8EYrmD0d+LdcLcQ1B+NltuWLXOM2eIjPAUs71muObGM8BUJuSddDOy8UOjps5o7vhwxkxd
 ELwsP2kRrpUb9Ik0jCdH+EVPL0y39j7xG70NWD1JS/6MdXj6edWsAnQj/klWe/iSZOQWLXYy6VR
 FnFcJ3EVB5GLeXeB62xlSSD4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c6c2b0d383bc5ce8;
	Tue, 08 Dec 2026 09:19:38 +0000
X-Mizu-Trace-ID: c6c2b0d383bc5ce8
X-Migadu-Flow: FLOW_OUT
Message-ID: <5f6b9126-4a2e-4558-8ff1-84c4da0cffa2@linux.dev>
Date: Tue, 8 Dec 2026 17:19:33 +0800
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
Cc: cui.tao@linux.dev, hch@lst.de,
 Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, cuitao@kylinos.cn,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: Re: [PATCH v11 2/2] loop: report only the first unsupported-fallocate
 failure of each mode
To: Bart Van Assche <bvanassche@acm.org>, axboe@kernel.dk
References: <20261126054223.176824-1-cui.tao@linux.dev>
 <20261207095341.479013-1-cui.tao@linux.dev>
 <20261207095341.479013-3-cui.tao@linux.dev>
 <c5c8cc33-99cb-4205-b8a2-6fa3000dfe3c@acm.org>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <c5c8cc33-99cb-4205-b8a2-6fa3000dfe3c@acm.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Bart,

在 2026/12/8 02:38, Bart Van Assche 写道:
> On 12/7/26 1:53 AM, Tao Cui wrote:
>> +    if (unlikely(ret == -EOPNOTSUPP)) {
>> +        /*
>> +         * Silence repeats only once a work item is actually queued,
>> +         * so that allocation failure keeps later failures audible.
>> +         */
>> +        if (loop_clear_limits(lo, file, mode) &&
>> +            test_and_set_bit(mode & FALLOC_FL_ZERO_RANGE ? 0 : 1,
>> +                     &lo->clear_limits_reported))
>> +            rq->rq_flags |= RQF_QUIET;
>> +    }
> 
> Gating test_and_set_bit() on the return value of loop_clear_limits()
> causes two dmesg reports if kmalloc_obj() fails on the first failing
> request: the first request completes without RQF_QUIET and logs an
> error, and the next failing request (when allocation succeeds) still
> sees bit 0 and logs a second error.
> 
> If loop_clear_limits() and test_and_set_bit() are called independently:
> 
>     loop_clear_limits(lo, file, mode);
>     if (test_and_set_bit(bit, &lo->clear_limits_reported))
>         rq->rq_flags |= RQF_QUIET;
> 
> then allocation failure still retries queueing the clear work on
> subsequent requests, dmesg stays at one report per mode, and
> loop_clear_limits() does not need to return a bool.
> 
> Also, please define named constants (e.g. an enum) instead of using
> literal bit indices 0 and 1.
> 
>> +    clear_bit(0, &lo->clear_limits_reported);
>> +    clear_bit(1, &lo->clear_limits_reported);
> 
> Since __loop_clr_fd() is only called from the final ->release with no
> I/O in flight, a plain `lo->clear_limits_reported = 0;` is simpler and
> avoids two atomic RMW operations.
> 
Done, and loop_clear_limits() is void again; the bit indices are named
enum constants and the reset is a plain store.

Test: loop/011, the sweep, the interleave and the mkfs stress pass on
defconfig and PROVE_LOCKING kernels; 2000 add/configure/failed write
zero/remove cycles on a KASAN kernel without a single report; a storm
of fresh bindings with concurrent failing write zero threads and a
concurrent limits reader, one report per mode per binding and every
binding converged; failslab injection around the clear confirmed
that allocation failures do not cause duplicate reports, and the
clear still lands once the failures stop.

All of it is folded in; I'll post v12 shortly.

Thanks,
Tao

> Thanks,
> 
> Bart.

