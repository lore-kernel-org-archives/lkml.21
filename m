Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977784;
	b=KN18h0UivPDXR8FsTs4Ve6vuXPMVFovRfb0iKmPhNd+qgr7t25gwQo0YWqmLp4IU1Xe4
	 T1Evl/OU82RcvfqzsKytHn6ED8WDRQABMQnGvWcjDYYCeV+i/X3K1UOBiVSTyEafveVxV
	 mZRxwHgQOmL52MqWqgAFb5uN59QA04WzkVZx+Pt8qyj3VnD67CKvHLff6UfQQwuah55fu
	 KMd+dIKWkzabep/1MHl/7AOJ+zicKF+leYg7xxURg2541ydnYMrK/b4f508JYZwbcJXQS
	 Sb2XzDg/nN/J6HW7o9S/qw5stL4YpDTDaOEe20n+laucrFADRpvMjBvxPXjoGFgn75Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kuo4WKvc1dZACn3DIPIqcwmOMdujpF7sFdmPtQNuorM=;
	b=ZKAKGsLfkwK5AEm2lZwAb54S/+SjQiTIdE8Od/yAOZ2uruingv8HobUHMIztuljYLZRH
	 e/QqaoaOtCs1vV04fQa+mo1e9m6vQ2e+OoFV/7KZypWqXlTvSWvVYaRsZbCwPD8ayLl5z
	 KrKlqK/tITLUpU1ZPgA3vF77h86b0P3a9elSo4Omhn5WoGpCBYC+6uNfEjSDMaJBhHN+6
	 RxbJLI7d3f3oR1D+inL9kqalF2KHi/xGZZi4J1+tOrOLvQUlv4vJx0TnA+y/QcG3ZOdfl
	 J6vhcZiFpU5lkgDe0Sg4htwOhTLalB07D+5GwgbWQu9DhXoJDhS/wZqy8T43J/TwjhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABXW80ZG;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEEB606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEEEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABXW80ZG
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso367035e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796977782; x=1797582582; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kuo4WKvc1dZACn3DIPIqcwmOMdujpF7sFdmPtQNuorM=;
        b=ABXW80ZGx0jbyK7TmamMi8v8pmLf4OOtMRgJbVKefsfhQ4Tq8KqTiz/yPgEKDwsPBB
         yoy70SPZEWI0CmJRMUobT5Jx9OeHoW8kOAX+MUyd/7r7yCaRRPLIHxI0/20vTaeVfZFi
         2h2KRQG/R3W7nck6vy+WY0jLIQmvKcRUbzLO36N5DuAya4SYS3dI/443fLRmBkOUUpZc
         LsViC+CTVLSBLx4xzUZ4kQYz/x7yepuR1NOhVVfIhdiPTp9G8CarzTa6+aaBPO9fpZaJ
         BGp4v5XI/i70ybyS26EB49NAsmUEjLpqgyzn5KoMwPC3Q43aHYCoSVckILgywTErvuFL
         A01A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977782; x=1797582582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kuo4WKvc1dZACn3DIPIqcwmOMdujpF7sFdmPtQNuorM=;
        b=OVrUowG2BqAtkW9UBBtc07czeR1s92RloB/vQtVQkV2cDfoPKMbmit3RCBt2wn4H+a
         jDTHg4MbAP1+NdXv5Qdy5LApQwe5PfXWXM6swdDZHLMrUiKzgdTXGAoP8ADb+m944DCt
         O1CzV4NwJSIQmykFXW4GhtvpKGuOEXDIRuD4kA8DNK87FPJ5wjkBKiEd6u3+99wnIgmG
         SzEqpiXCurmDOoNTMyFYU8/uMbzxa4R8rDb2sUPPFJLpTFuYLniUT+PW3ga+Vjoisk82
         us5ZaVFgPxm+/uC66meszwVU6Zc5emzaBenR3HgvZ3lEXQVGWJQZRIzty0wCzXZXRfKH
         8rNg==
X-Forwarded-Encrypted: i=1; AL+hErEFReNWYu4/AEGtb0ql4tvOcHByxIRc3drmVyXDLo5+9LDVqPsACxXbbgz/vd43PifLCXJzLK+Gyu/+L1M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5ozOsIOAT3ERrc1BoHFV7AMEIEvFg6jgP4LCZVDVbUD/6cELG
	ihgXaA2/NYqgjdsavXEc9PowzyB5aKu0mw86vqCZL9sERabci5T3kQNT
X-Gm-Gg: AZFdTZfgBbhRtfCEzR+4mI4KSzEtWjZx8uWk+FelE02yDzs6dPZijK6SZkN/IPfJn34
	Ax+yCn3tP5eLcUOfrSS4RqfKxlp8Lplh2SHHiBaNdCSUsvBrO4ebuSJ3fSPZZFmmx6IAE+OXzh6
	WwI84fdqEkC9Ij0pxdt1Wov6xb1jTy2J6psd7IZaJEO1Cv1dBKTvGk4zeqeK17FX3HfZUpLBdyO
	u6LFBOvaei6BSgQEXA8YEfvpTjQysd0y5wwxbh0IC06C/5E7q12jLfmMOKtSBdPWcaswNWppHEa
	cN4EdvQorCxU7pYojlTN4w16Rg22y0EoJoUEQmmqa7lUZHw74FB9203j0nqjb+NIH87+RLXahIQ
	07GlCb8fy36BOcpUdyjNpcb6l6p8S4w2oftLjaWIYClPsuLE+Km3q7dZjNu/+q/UFN7YRNPe/j7
	3Dd9GndpxpE4rRtHy0iYhNrXEpDKFhVghNemzntqLZqaybC8xWOUc90qHdOdCwZ7AAKSZVfb9YJ
	yihHphaQJnr6SPN9mBe4st/PO/OVPEtEcjaVfxSWOn2QghexkBhSktnht2mXJiF8h3BaSOQ0wzS
	l8hFsqnWAmsgUCelSZe92zRp3DBbdH76IalOnRQYTEBKHuXNsikTw7U71FslMMMhMzYTzhgrep9
	VPg==
X-Received: by 2002:a05:600c:478a:b0:4bb:7ad9:2f22 with SMTP id 5b1f17b1804b1-4bc277f73d8mr18289555e9.0.1796977781893;
        Fri, 11 Dec 2026 00:29:41 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm4207555f8f.55.2026.12.11.00.29.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:29:41 -0800 (PST)
Date: Fri, 11 Dec 2026 11:29:38 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Christian Loehle <christian.loehle@arm.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, mehmet.fide@gmail.com, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] sched/fair: Update blocked PELT on CPUs without
 balance domains
Message-ID: <axuo2FLQ9KnlupZt@scheduler.schedules>
References: <20261210112251.143643-1-christian.loehle@arm.com>
 <20261210112251.143643-2-christian.loehle@arm.com>
 <axqddIjTGs99yfIw@scheduler.schedules>
 <ff6001fb-ea3b-4218-997b-6fd00debaa11@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ff6001fb-ea3b-4218-997b-6fd00debaa11@arm.com>

On Fri, Dec 11, 2026 at 12:04:46AM +0000, Christian Loehle wrote:
> On 12/10/26 15:06, Kayra Cizmeci wrote:
> > Hi Christian!
> > 
> > Yesterday, my head split open while I was playing chess.
> > Anyways, now I have 2 metal staples in my head.
> > > The reason that I'm telling this to you is that there may be
> > brain-damage that my doctor missed. But I'm still doing reviews, so I
> > should be okay :-).
> 
> Hope you recover quickly!

Thanks!

[snip..]

> > 
> > 
> > Yeah, AFAICT next_balance doesn't get updated normally when we are on a
> > NULL domain. Most of the updates do not run. The ones that do only
> > make it earlier.
> > 
> > So ya know, makes sense to me.
> > 
> > Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> 
> Unfortunately the Sashiko review that this needs to bail out on non-hk CPUs for
> HK_TYPE_DOMAIN and HK_TYPE_KERNEL_NOISE is correct, so please do review v3 again!
> 

Ugh :/. Being wrong is really ultra annoying. I'll review again on v3.
Maybe it is because of the brain damage :-).


Cheers,

Kayra
