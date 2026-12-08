Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750378;
	b=XmHaHihcNbIIOD/EWDhVy0oQiUhiK9qGNt/JOCtp9dTrj7X70rPpN83k6hhJ4Sp/BWHL
	 3pIFD/Vb8rhV9T+MYsO+LOQso1gnJd4IQMxFs+/7gso+tbCUDFH3z6osMte0N+ub5Gt+z
	 ZZJPRAZMUuP5UbNdZS35y7RRJF4ENUAkcVuo/rRjuKZ2BP/EZsDHYD8xtyCN+JDgKzvua
	 srWotZ1POmXTMrNJLSHY2w8zMahnI0csOufKqgTREhRejOq73vQQpbejNB6LZ9ewPyiI1
	 fU1d3WS3S/+wPAGQ9KX8L0e77RjduXymMOlxflLZ82HFw/iiRXtR1LXNfEF6p48/rmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750378;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hfb7pm+qcPw/nn+jRTtNgohPL0OsPsxz95vFRArycQ0=;
	b=mId8r1fVB7439wsbe1+hB4zXsxcCfUAklCzZSvQ3c5WZqjbAWEcVTIAdNG0e6045KgFt
	 tnjYh9SvHE8Bh6KxrRibdx3KrCiesI6p8E8zFOfjQWE+jkdB2XXeWPrasyCrR6c0IPQ1H
	 3amZUWFcdN8QT2+4Id0zH+kjBEJqyqPQtQ0H4mT/JYwNeneAutEOFOFn74SUNt/IiZ9iE
	 NPztIHbgOcV+wQiQzQrTWZ0YKX38pj0oatvHk0p0HK7Lq/HEr+9hKyAqcwwTb0557WLSe
	 j4AMeqKAWp/LxfxCJuq43fAqKVCNTvWAMUwPq+QXDb/uHnmBQTDi5nMf8TTHOl8WnEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rg8xNtkK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F1CB606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1CB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rg8xNtkK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1A57F1476;
	Tue,  8 Dec 2026 09:19:34 -0800 (PST)
Received: from [10.57.65.214] (unknown [10.57.65.214])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 056E43F86F;
	Tue,  8 Dec 2026 09:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796750376; bh=u5b1ghSS5mcDRXkdKpKkxVGG6UoZo/ebmSCFoBXAR6w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Rg8xNtkK/IKQtyKtR03X1nAnilFnmKMaQeYZInNMjwSvJUG/+dGWP3M5EUmF0XS7s
	 3fROs2gwKf2RpVodI/z12yNPRXaroaFpIQeYZI9owe6gFIf/3yz5snNtecsmRl01NB
	 nC7IM8obo/UUiUSe0P/IzzxmkGm1/fy4qqSyHjeg=
Message-ID: <708644f5-51c7-4559-9a21-0c33513d1e77@arm.com>
Date: Tue, 8 Dec 2026 17:19:32 +0000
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
Subject: Re: [PATCH v5] sched/eevdf: Fix vprot across reweighting
To: Kayra Cizmeci <kayracizmeci@gmail.com>, peterz@infradead.org,
 vincent.guittot@linaro.org, Ingo Molnar <mingo@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>
Cc: elif.topuz@arm.com, linux-kernel@vger.kernel.org, mingo@kernel.org,
 sh@gentwo.org
References: <20261016153721.7843-1-kayracizmeci@gmail.com>
 <axgQwcyaUUjugBlf@scheduler.schedules>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <axgQwcyaUUjugBlf@scheduler.schedules>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 14:29, Kayra Cizmeci wrote:
> On Fri, Oct 16, 2026 at 06:37:20PM +0300, Kayra Cizmeci wrote:
>> Currently in reweighting, while a tasks vruntime changes dead protection
>> could go alive, or alive protection could decrease, increase and go dead.
>> Fix it in reweight_eevdf(), and just cancel it in the sched_change_end()
>> path.
>>
>> Fixes: 80390ead2080 ("sched/fair: Separate se->vlag from se->vprot")
>> Fixes: bcd74b2ffdd0 ("sched/fair: Only set slice protection at pick time")
>> Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
>> Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
>> Signed-off-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> 
> I was bored then I remembered this. I already pinged this, tho not

I guess this is one of those fixes that should wait until the next merge
window as they're not urgent enough.

> much happened since the last time. Also I started to lose my joke making
> powers that I mastered, so I need to get on track.

That would be a shame, I was well-entertained so far.

> 
> Gentle ping, Peter :-). Or should I do anything else?
> 
> 
> Cheers,
> 
> Kayra

