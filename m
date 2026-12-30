Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600796;
	b=pYkVBrt8AAVShjafGM/IJxpG+LAyurbmYs60q2gvU4afwq42cZFAXjRGPrDaoFquvb4C
	 eBRYPZ5jtQhVzFKazqvFrhhqhtAB/Sq/lw0RttBMvf5QR4/d5L1dxnT3w0FTyXIoi/HQL
	 3N7qB9d1NgX2EUv5bO/2DVXerHVmzFuJ2HF9BqqefId0ZqjOt2JTuQDcuFgqfkDv38N0w
	 OBrruA9LQk0xZeo2p3BEx3khafOZibZCc0KpZ6tOyoF4SVNUdA1jdNB3ifQPDfKlGlgD9
	 YUq5KGsLeBCWQt25AD7nqmnMIdRV/NhITl7ywMXI9PmfxrWjWmVbpFBI86/sbW0CUfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NGDlW5dXf4DxMZq7FDjIOyxdNy8JqLWVON0MUjd5oTo=;
	b=RRTd62hZTzR7DAwcAC7Otf34IyZRTFB/+8KCf4IRk1rArPMCUmTpO18d503+uYGrunP2
	 Oas/o78sQLii5/odnF9+eoBhp8LV4e5Q7j3bcgjoPF3Sf33I7XRGL2NSDhBUxtHka9rKa
	 8uytE8ojekVu3fds8zLtr7+ExaoCQTgvJ+9NEkriS6i1yDMQe9/Ra4E99ClDVOgjLeUgQ
	 /0pR8QuajMz7ejyysfrsPzfc7kgI052+u7IHvYMsUgeAd5r921gR+w5AfHH6ML8uf7AsZ
	 oh3+D9MDDVKNnDGIg92vS7UeA5/EfxndGeVd9jJlKvuH5IwQKVNlEy9Rh5P2TmjAi7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q14jlZg9;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48330606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48330606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q14jlZg9
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f547eb30e1so26392855ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798600796; x=1799205596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGDlW5dXf4DxMZq7FDjIOyxdNy8JqLWVON0MUjd5oTo=;
        b=q14jlZg9YFz+huhRwfhACAPxhLTxEnoOGwvNORfeBAz3KZsnJKuC9KzrIw2AQgOZJA
         TuewIjSBlvhxbIccGKXHjvbKEYslO+FgCVpL0nfKTfHqunvt6x2qFqaUUrXjHVKEz2c/
         bsoqnAAPv3/44tRvxMdyt/Jre4uzS3oE2x4oQwB2vjfOSY4mSMVqjf2+sfRZXr21GHIa
         VL5ve+E8D8TzL64EqIqKufK6zl0XklwtxPwadH81lMWkb92tmPvD6zkbYqTvyWxmHXm1
         rwbN66qQg6jH42dS1yp3ebNGjZQkTdRp14/q2KQr9YGxit26wV8mXZAWFmf97191U8Uu
         6Afg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600796; x=1799205596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NGDlW5dXf4DxMZq7FDjIOyxdNy8JqLWVON0MUjd5oTo=;
        b=GTKzA0rxkXmgZzG1Zwjz4bwLkmPgrj01PRQz8wtyzPeX+KjfCE+QQZkZshnz4RKNFv
         LRIh4IDZknzIZrQG5vadFHiPJ+fHU6uCS2G6unDjCuqvcb3of5PF262S0dpPMODPI4YI
         qQeks1MMfzUbA9vO0PKqB6g7UW0+i4jHKJ2CvqtmVuiqYKSjkvJ2NZ+KBbhoXoNQ8HTu
         dpNmg4myeRwCWMKHKWJeTNB3MFdVnJbAzNYqAw8u9vFa5/P/AlBsze93To5bOSDYJ894
         m03aEHyVVorJsnhRDobb5K8hmwFw4D1j77HI5TTs7I43DI57KXk7u4cBxn8wkSGG/8mt
         9lXg==
X-Forwarded-Encrypted: i=1; AL+hErH+BSbt+rXCQ+CtoDiZiKgekUsku2BYvBlD1N3dA740gZYRuo3JLRqfR5plM6LRBGiCl2+0mTtUGtsmfhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvXEsmMfeuWk/5G6HtMYuRDtvMp5rbZw17319LGRiUN9+2xRay
	k4WuqQdJj2+njaRgB2GyfsTRkoDwaUwY9r4WcpXh9m5Bt0zOQVXW7ohE
X-Gm-Gg: AZFdTZeg6VhpLKax2iPIotoILEpSCjTvFqrnrJHH6+ih4Th2CNklcD51uUX9Z+eW9pB
	v5v72HarBuuVT0SOiuKMXnX4vwSvjNhifE54g8OSATjf+kj9vEo15jZoH1rFV08Yt30kUxCTGlI
	AyqyVmZJloehADOGATH1Rp2leBrZqp5g374zlV48qyLbS0aftyvYF1IisyhCiLawEmREg0GGJ/8
	DPVzHA5g6qFyp8Qe+PtrgTPDFqA1tEFvn5ycympFn0PbZaWX9m7fMEcMGAdh0369Gz3OHgUQknW
	XxisKEfV4oDIUAsFs7OFVil1YSabAltF9wIQ4MSDyoFuNmiyRGrE2J1zOIaSl6YITLCrNKeBPvf
	JWr4sg1Zv3YCnHwWDxNYsuU+PnaVCDwTHHu/XXZCjTGhhu6Cosa0rhmc9+tWmWwd75Fj3MWmJ+4
	gQ/wC/C+inLDtjlexwgTBaw6nKb+FX7JnwGPgsKO5RkekhrqOysYDvd3qOcmZTi9oIQTGUvzw3Q
	99XAsizngs4/t8c1vdGEepvdPDqwvIB/0/ufqL7BmSfWeFfM1A5BEJh6O5HIHAkD+lIjPaZ2Hph
	b4iQc3ICFAgydV8XyZutS40rbJQ8BirmSUEYFOBdJiyd0UQDqo/4Sw5zGVcq4NRbXXsAHV5NpGx
	2hQ==
X-Received: by 2002:a17:902:f684:b0:2f5:9ff9:5c57 with SMTP id d9443c01a7336-2f7722fd2d4mr203833435ad.27.1798600795464;
        Tue, 29 Dec 2026 19:19:55 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.220])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm217984105ad.2.2026.12.29.19.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:19:54 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: luogengkun2@huawei.com,
	peterz@infradead.org
Cc: bsegall@google.com,
	dietmar.eggemann@arm.com,
	jamessawyer@outlook.com,
	juri.lelli@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	mgorman@suse.de,
	mingo@redhat.com,
	rostedt@goodmis.org,
	tim.c.chen@linux.intel.com,
	vincent.guittot@linaro.org,
	vschneid@redhat.com,
	wangqing7171@gmail.com,
	yu.c.chen@intel.com
Subject: Re: [PATCH] sched/cache: Avoid redundant per-CPU initialization in mm_init_sched()
Date: Wed, 30 Dec 2026 11:19:44 +0800
Message-Id: <20261230031944.360743-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <73fa59e2-16b2-4273-acba-eafe90392805@huawei.com>
References: <73fa59e2-16b2-4273-acba-eafe90392805@huawei.com>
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

On Tue, 29 Dec 2026 at 10:24, Luo Gengkun <luogengkun2@huawei.com> wrote:
> > +	cpu = cpumask_last(cpu_possible_mask);
> >   	raw_spin_lock_init(&grp->lock);
> > -	grp->epoch = epoch;
> > +	grp->epoch = READ_ONCE(cpu_rq(cpu)->cpu_epoch);
> 
> Hi Qing,
> 
> Using the last possible CPU's epoch for grp->epoch doesn't seem very
> meaningful here. Would it be better to just use raw_smp_processor_id()
> instead?
> 
> grp->epoch = READ_ONCE(cpu_rq(raw_smp_processor_id())->cpu_epoch);
> 
> Thanks,
> Gengkun
> 
> >   	grp->cpu = -1;
> >   	grp->next_scan = jiffies;

Hi Gengkun,

I used the last possible CPU to preserve the existing initialization
logic. I don't know why it was done that way either. I think the epoch
of any possible CPU would work here.

Peter, could you clarify the original intent?

Cc: Peter Zijlstra (Intel) <peterz@infradead.org>

--
Best regards,
Qing
