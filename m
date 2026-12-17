Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493608;
	b=RvVDPQHWlyVh9XRpNq2AhMI/agOzQ5F08kqSYiqKkJhC2KUlmIvwU5tE22Cz+RPBDM2r
	 htiIHqlXtYemuMACgimo26WJzyZ0eC9rpxkWc3xWYpY9N120zJZ+UV1twSD2nqRUhNZ9J
	 Wg51vGXyVhG2GFexlOjiU8FZPifSosyJkMp8wMjkXwzLsRJHLHZ4h+XgrmvHrQ959Wvd9
	 IJOTTE8xSWSRQ+eOg6VWQg9i8FDdgahCI3m3bRcduphnwstFEfQdDUhMePUE5UQQCFpD5
	 rwFkDB1uiwHfSgect0zo8PpLzqfI6lVHf8lThTwNpfF5JPbCAUhveOf7OLRAQiY4g0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S6YLgIQEf+u3EhRrFfunVMw2QMu4cIpo/Iq2BjtyHFo=;
	b=mYL65Yft6ipX6JsFv5jWaUa/HpSGsUMWClZA1Rp8uECHnEkPPbxC/sCFQBtCmq5coQ3j
	 N55X2hV5sASjEosGSFTPk5B3fCU98kUUVeFF/Hc43xJe90HpToNswqsEbtMxtcIBPHiTO
	 fRw9HoDl8XBwem06LgE7Baj1hI6lqEZvVqWyaQq8MAB9Cy7dwkyfh3IDd1OE3WVmvK3/u
	 p8Y8+uDZmyrWfVro2PdXrHhBaH4AkmYBcQgJld8M55A0RnV32zaEqCpbDsVOjNx0crL88
	 BkwYwgTPOtKxCZRXshpgtW9wfUc5jp4jbM3XatLpUjous80URaeHoSW48aDhsuHCIyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQWfL0a5;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B39606A682
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B39606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQWfL0a5
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so219562a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493608; x=1798098408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6YLgIQEf+u3EhRrFfunVMw2QMu4cIpo/Iq2BjtyHFo=;
        b=tQWfL0a5DdLhEALEUwq91iXgQ6wjIQoelXCrBqCMClZ+1LTMdQoD6lv73ilCcTABqX
         nwzdeiwKuaAyrklFX4QvcgkLGHFp3phBlsD9F94+HQ0WPviKkJjbTR2LsO+mEzOUENsD
         niiRswxf8R7hZk4uH6ZtSQYPcZSOSgOgKo6NtX38nAwNi2Kw1oX2VlpHwFdZc8uCiUBN
         dTwcDkrN7JZoJeGak6KwmLm66JGGhYXCEFY/2j9d+VK5M/y0AYVZtIpwfKwefV0cvdSc
         jCO8duuwWO6NRsGZhDcTW3PN+eoEDMBCddzkKyUBHlT6Bw8jUTcS2kgBwTSoD4Y5f1iE
         JsdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493608; x=1798098408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S6YLgIQEf+u3EhRrFfunVMw2QMu4cIpo/Iq2BjtyHFo=;
        b=jqopuVWWxI1fYP3yxxh3Y46iKJ+aHFAz9QuDGf02KM3TpTzihmuP2wPhs2SrgrYIWr
         heuQGteZXdIVcRq+sjZnDGa19G14aHWCFmEyevwLxtU/5Wk/3NhexL41OzptzMuYgY29
         j068S6j7Df7TKYgWxsv9M243UAEay/e2bWv0LtxPi/e3rjXr7WYpVug9qrVJul+wxt/J
         iT0JoFaXUNXUUKpBCEfDVKYuPO8LkTYwsWq8Ol6hpI8Ozgnf7UH2KbPj8reM5wbR+I7v
         1hc73Lg+2HOYhZ+JtxGkk7BQIQKeZ7MHH7UoVVfM1eP9cBPZwhRYlSrCRjjJVX13N4rA
         6Olw==
X-Forwarded-Encrypted: i=1; AL+hErFsS6/VZkL+KR+ulygbesQGuyniTmFpK0AFiMXAQlllCN2QwT+fotjmcbiy8WYTMRxB9C5j//wZwhu5xsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRS9zxc0+7qplmvfHoatB7aQVQn/e2jAQQIdVHqsv3K6jbh5ks
	EzXhxj8q7mhv9O9kDkPhcZhO923d9IipuT0j7R7u4TK7XJBDZ0zRXbxP
X-Gm-Gg: AZFdTZcrWIiZPDAb1fr3ukAUAp8NrB1s7i8B1GcSBMzfuanxDQx5XMmRryJkjceY5SY
	lHhey0wPKiE4vdLYxqIk0s6hUD8NyRuy4tqtb9RTrix6De2Tk1CHL882gS6C+nJBnVylP/zC7Bn
	fkVjxHOg8xp0pt0lrFOUWwWKShtHtbrF2eXREdL1l4lnJKY7/ZJK61ZT2ZPP2RopmElBPyCb5Wq
	shg19q4po2XN6HPB60prlpmGSToDPRWlJ9+LYY1sGCn/sPdLQr7wodAt7njGlRlWgLp+61BzSq2
	ePa6LJ+JNXRkKvqYtn5uBHVHxT1hEsUkOFJT3zJUFqj4pYggstfWxdogr7riK702IrJUwISbkBd
	rWPjbYN0w1B0Nqyz1kzpUS5i1ngLc+fkkMQAkmzzSVIaPl1gVVVzCIRpMWJkOAOoSdxK7ftjGim
	u8ATWnClcp8e4KTQWY1VMECmsLxiSJ/wnJUYj3kguVN6jdQGUUcGjijJXbgWCbgWf8B9Z0FBHXj
	Z6/XYW+u6K9AXePEdDFuCqSUQib6Q5gwY9JtJo7nIhBiPxV9wAq5X7rbu8hemqVRRYhmcaogQrw
	mo+0Or9yIyUypPZ/Tm4+ZDukBB4uD6RO9RRjvAgThT/SsbQ054n4KV40jVAfXz5+vUG/Ts0DuXp
	oeupFezBEY26hs0Zci/2UxHDRiYO3
X-Received: by 2002:a17:90b:4d87:b0:3b4:fea3:180 with SMTP id 98e67ed59e1d1-3b96fe34db6mr782746a91.11.1797493607580;
        Wed, 16 Dec 2026 23:46:47 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm1829821a91.3.2026.12.16.23.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:46:47 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Tejun Heo <tj@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	sched-ext@lists.linux.dev,
	stable@vger.kernel.org,
	zhidao su <soolaugust@gmail.com>
Subject: Re: [PATCH v4] sched_ext, sched/fair: Flush removed fair load on scx_switched_all
Date: Thu, 17 Dec 2026 15:46:41 +0800
Message-ID: <20261217074640.4124384-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209033523.680024-1-penghuang@google.com>
References: <20261209033523.680024-1-penghuang@google.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 9, 2026 at 03:35:23AM +0000, Peng Huang wrote:
> Tasks that exited or migrated while sleeping before the switch leave
> their PELT averages in cfs_rq->removed instead of subtracting them
> right away. If a cfs_rq has no live fair tasks left when the switch
> runs, switched_from_fair() never visits it, so those removed entries
> stay in rq->cfs.avg. Once __scx_switched_all is set, sched_tick()

I ported this to a 7.1 tree and traced it with a small probe (QEMU,
single vCPU, CFS_BANDWIDTH, cpu.max=1ms/100ms, scx_simple). The flush
does run once per CPU right after __scx_switched_all is set. But when a
cfs_rq is throttled and has no queued task, tg_throttle_down() takes it
off rq->leaf_cfs_rq_list, and the flush never visits it: I never saw an
update_cfs_rq_load_avg() call for that cfs_rq from the flush (its
pointer stayed untouched from throttle to SCXFLUSH and after).

The other half is harder: I couldn't construct a case where such a
cfs_rq actually holds removed entries. A sleeping task's wake+migration
in my setup didn't call remove_entity_load_avg() on the throttled
cfs_rq, and a throttled task can't run to exit. So I can't show the
stale util_sum itself; what I have is the coverage observation above.

If the intent is to drain removed on empty cfs_rqs before fair stops,
the unthrottle path looks like the place: tg_unthrottle_up() re-adds the
cfs_rq to the leaf list without flushing removed, and after switch_all
nothing will. Or maybe throttled cfs_rqs can't hold removed entries for
a reason I'm missing - would be good to know which one it is.

Would a per-cfs_rq flush in tg_unthrottle_up() be the right shape, or is
there a reason not to?
