Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798034035;
	b=Vst07vbPWsQRYMeqjegdDyjguiKn7NWV7UVVJLRPxtJgY9kqUzS5sT9ve4lJnyf4VBol
	 h3uP+NesDOg5xnsE4s4IQlv/9w8JLEPICC8sUbjXmNAfd+rB81XKz7Lvl0ywQ2jOfkPmT
	 exlccz+yyFLxommfhHvgrbDg1M4UO+gdVn0J3gpWH58viSHufB+1yk3ANtBSKZCrhPybJ
	 IIZ1UPd7fZcdmkRoNPOuGOktnmvdwMQlgiQFLB+6oVmQeS6iunPnHc5y4mNEsgZV2adRI
	 wXmsW2BiMx+wOzrTkmiQVRAfIZVdLcR1Bz2maSawePKAIrtl2unTQY4nlwrzzstTE1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tV2veDds7Wq98SSs2AcILu+xv/ztxBDqT8WX+tbMbbk=;
	b=XTlf5kx7TxaUmBhxEeIlXfA8F2SP2NiVHcMHRy8+S5z4WDy0d+GRYhOLlWu+ueOFTeMA
	 q/AT5NSQ3PoNXV7ivmOKTzTjdJrEar21ykhURLSzjW3wPbkvgagjAm9HEdIN+UKBHHWhG
	 sicevgQjI9IR5Ds0KcfPz156pMERqG4eJj7k/ND8emh6iDSj6iIPwfqTelhuaVV66DO1T
	 G3mNbkcZzl7e5MNzDFg5LQMJtXJqIBj4ylc6qVrCGKTPcHnnrOpFqv8snVfWrJs3lkejr
	 LNkKJRzOI5ZvYI/sQSGWOkJ4vE9YLWfOOpyyuKnEIh3+KlmWJc1HWV/C1UqLoymL07g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iJN/ITmd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C534F606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C534F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJN/ITmd
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b8f515db4bso16339877b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:53:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798034034; cv=none;
        d=google.com; s=arc-20260327;
        b=sKNJ/ZvNBBBqg4Bwd4hLbXAtIIivDWq9FDQmWQCkVj9sp0yfxcWV8DCRNcM/a2vQAM
         b5y6zwDQf6evMtZZyCiBeeuR51muO8gz90ujWUlGeceXm2kUesvSX4QwFRECLyNsckMD
         iAgY/qrX/mJps1Ly0MQRSL4w1cPMqtrH1L66lncQcTnXRDnqVc+2X25Zg3dkkhM4FSxC
         h9pK3ClNCdSi5kJ6rPx4qowJVH3ieOmSPleLpesESKiYGhcFLeKo6tS7IL9uOWbgjnfK
         QqkLGjGAbnwvJcJyMLRE5w8A3IV6E26/lSqVd+ZlqqMjQFVbWqyg/Toyabf0sMjCz136
         hLKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tV2veDds7Wq98SSs2AcILu+xv/ztxBDqT8WX+tbMbbk=;
        fh=rLuaj4nAcqRVF8BrBGHhUaJPoxlAPHxh5PC/CPU62ls=;
        b=U4fQOwxj1gFDnDw1rhjzx7yB2a56Lb1m5Z3MP/v1do0vS2lv8WXMw2x83XB04Vqk6U
         2FTuWgBoUtKABrulaSfyodzqr//lf7njlTcKxH11BCHAt+xUwqlQTEQOJoUFJVfH/Ah9
         8kh0SQ5yn4MhE6AOCA8SvqGFTVHnJ4iWhWJ6PKQ9O5pZoMs7SDaQRI+qwZCUD5GlZ/BN
         qplVFtXQdx1LYEIrBUgJC0hAps74gihPiLj14oNUxIOYFDq+9F7HsKt84/VkUWBZCANd
         B8UMMeSpuklLhw+gmRA2/4d8XMYY2W4wI7A8eLH1h1NgFWSjRBnSQfha7mjFdcFJFN8M
         sqZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798034034; x=1798638834; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tV2veDds7Wq98SSs2AcILu+xv/ztxBDqT8WX+tbMbbk=;
        b=iJN/ITmdzu+/XvT6WgV/cZmnQNhKwp/IbX3z+QjCCkBJSOXIo9PhMT7ltnYFzod5p9
         pmG0Tor8FyAfxJzp7T4X1cgo6NWtrD0MbdbkemkkwakzWmxvuC6n8lt7xWjvwjyE/vR2
         01LRdymyqyvZIGB2PPINXakTD2+gQX2p87iVb8Wk2tLWNzsWXPGBmz6IrrXFj0T00fPd
         wLwYxDwnsZGfLN7A+1v1tC6HJiTx+icHqFfJhCDzTv5LndKlXqVw3kSHgy0QMHzN7PfM
         PjGj1XhbNRIeXR370Wd/HMWG1KTbsASsD0v/kTdF8y1upkJ4tU2n4vSXBnKBClJcy3hw
         ZvDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034034; x=1798638834;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tV2veDds7Wq98SSs2AcILu+xv/ztxBDqT8WX+tbMbbk=;
        b=FBWdSLEgAZPYwKQzOS1wPPV4hXdJ1Yxe1oTplG2Ba3omWMfh8eRLtWL9Es7xO222gA
         1MsjqBjt6ZS9kqGrev/EUVR2TmRjtUBdv3bHPEjAsicoow4x9V5/42YoMFLZVYePhnXF
         /F8gaoB+YAHQ1a2gGCNpxpAcEl8pF0UeBB0Dc1qcoLK333/3jUC7cP/QOlYhr/bIxivZ
         hPbAKp51SOTQbri+EIMuKdXZNLw1/maS5zi27vJ73v/55RT6KZ8Olz6QtyTISdhIrpOm
         K9aQkUP/vbyDQbTcptUjFC4pcv0JYnn5EDhzUEChduj0m1Vg92Mlxar7qtYCT0P/wvjR
         n9cQ==
X-Forwarded-Encrypted: i=1; AL+hErFdmaUnBR4gWwmSChB4STpeSlojGdV26weFoSsi0Ib6CofyOlnArCl980+Vd/CzYoBuV3brHJWRSEeISKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvtuj3DbxtY3/9yuhMxRj5RohX2EL4xAk/gooO1pE1CqYXBotJ
	lk8k0jXCJGzTK/C+44RzpMBaCRc+Rr9Fjy5zHuki/w0XO55YIJJSEQy5y95O5PXZUeoFGhPIoe+
	H2j1Bvcz39Z4GrmETxLBbY/nSJ/LWvTg=
X-Gm-Gg: AZFdTZeH37oHrrqvgo4wOWhusBNxVXLNUzQWVbDVlQRrdzG+JVbdWNi5HZXAb9glxAT
	g05cbQCPe09hsYmTiSgWg4Ww5rBNuVJIooSv8lhRVkwbYPnrIjggxoWZI/pKXOQ7wUWWqvcPqu4
	530AqC63nxpULLQME5yzmFB9ASkkR3ZTOv6ou6yOoBgUJpRd34pe8kY1o8/lPPvrzmmrSWbzQTZ
	6JLQRABU0n2I2n+CyfuMOgj1dfdtdQVmHnsPOLj2u2M+6/97dx+yo7PsfjESwvOBF9QvAWhCy0P
	Niyq99HKlCXx6F/PbsrX0zk3VXOi/m1yfO3LGSjjA02hBGeLayVuex1/D083ZwvR03FCKUYp+uc
	5em4axk0i7H3R6yr+9VseEJES4X5OuGwUno/DPR8huM2Hz99bKj43xyo6c0ybW/izuRi9xiNkDZ
	TjjB2k
X-Received: by 2002:a05:690c:1a:b0:8b9:221c:1b2b with SMTP id
 00721157ae682-8b9221c1b7dmr10443827b3.67.1798034033586; Wed, 23 Dec 2026
 05:53:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222163945.101132-1-taehyunkim.mail@gmail.com>
 <20261222184201.108586-1-taehyunkim.mail@gmail.com> <79fe78ef-1fe0-47ba-95dd-e14b2c38b12a@amd.com>
In-Reply-To: <79fe78ef-1fe0-47ba-95dd-e14b2c38b12a@amd.com>
From: Taehyun Kim <taehyunkim.mail@gmail.com>
Date: Wed, 23 Dec 2026 22:53:42 +0900
X-Gm-Features: Aa3M54qW0q0nCdjZM3xS777pC9y6hZra1MCaHmslvvGgKnVLfO1WQP4F6erGuaA
Message-ID: <CA+Ud2mMEZR-Xe3gJRRgdzDMD+4DarvjDyPuwseH38k3WP3fjLQ@mail.gmail.com>
Subject: Re: [PATCH] sched/fair: Cap per-CPU group shares at tg->shares in calc_concur_shares()
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Prateek,

Thanks for the review and both follow-ups. Combining my reply to both
emails here.

1. On using calc_max_shares()'s nice -20 cap
   (max_shares = scale_load(sched_prio_to_weight[0])):

   I haven't built and tested a dedicated variant with that cap plugged
   into calc_concur_shares() yet.

   Looking at __calc_smp_shares(), however, tg_weight >= load so
   shares <= nr * tg_shares in steady state. Since
   sched_prio_to_weight[0] is 88761 (~86.7x NICE_0_LOAD), a nice -20 cap
   never clamps whenever nr * tg_shares <= scale_load(88761):

   - Small/medium systems (8-64 vCPUs):
     For cpu.weight=100 (1024), nr * tg_shares stays below 88761 up to
     nr=86 (so it is a no-op for the 8-vCPU unpinned bursty worker test
     as well as case 1) up to N=16). For cpu.weight=10 (~102),
     nr * tg_shares stays below 88761 even at N=64 in case 2).
     So replacing the tg_shares cap with the nice -20 cap would avoid
     the 8-vCPU unpinned bursty worker regression simply by behaving
     identically to unpatched concur (0 overruns, completion p99 9.75 ms
     staggered / 10.99 ms synchronized), while leaving the per-CPU weight
     inflation in cases 1) and 2) unbounded.

   - Large shared servers (128-512 vCPUs) and calc_tasks_shares():
     Even where nr * tg_shares exceeds 88761 (e.g. cpu.weight=100 on
     128-512 vCPUs, or many threads in calc_tasks_shares()), capping a
     group's per-CPU entity at 88761 against a cpu.weight=100 (1024)
     sibling still leaves the sibling with 1024 / (1024 + 88761) ~= 1.1%
     of that CPU instead of its expected proportional share (50% or
     90.9%). For cpu.weight=10 (~102), 512 vCPUs is still ~52224, below
     88761.

   So while the nice -20 cap prevents extreme overflow on very large
   machines, it is a fixed constant rather than relative to tg->shares,
   and does not preserve cpu.weight proportional isolation at either
   small or large scales.

2. On calc_tasks_shares():

   Agreed -- calc_tasks_shares() also passes nr * tg_shares as
   shares_max, so it has the same issue (without even the tg_cpus()
   bound). Once we settle on the right capping direction for v2, I'll
   update calc_tasks_shares() as well and test both concur and tasks
   modes.

Let me know what direction you'd prefer for v2.

Thanks,
Taehyun
