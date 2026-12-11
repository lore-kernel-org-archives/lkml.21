Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952712;
	b=n1bbhMJGyeXc8t0cXTBL2rSEMvCjQA1JrUceh1X0390+4V4KDSR1JBlswl2Ovz6wB65X
	 tIKEMp9Z0IMhZVtKqmJ4qoJLJIyp5efPiFxR1dz6KyJv1UKXaG5H1umeEzYRkoOvlv8wR
	 b6DuKzTvobp6ZiHmrfdAK2cKj9nURZyb9MYvPw4ZBNSCNqXlVcbtZiZxl6WQVlsqQqmPG
	 OhfarZGP9qAyM7aWW4yJlSNmeRD7ZXR548wREMGcCiL4760ZEjbi9zYUa4WvmBdVPcu0t
	 euU9C53G2taS2vIb38PNWNVxjPOhKCkok3Nj8JWyRsFeOw6Lz/q5CbOcltVhOpVcdhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952712;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:User-Agent:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MBY17SF0ZOs8Pno3gtc3cvHyeB1GROeLgbp4Aik72TA=;
	b=C968F+qjdZViMwLszykOM3lxv/QSk+6tO1Sk+mScJjuEyytDT5S4CBFz/hbOLTlZu+jX
	 qPD8nruGE9tmY2sIC28foo4osZ+26fstEfVzxSETtT9XalYcxh/N5MMnjCikmAxKPXaC/
	 YTw6Eh9MwuoQkfUGedKXgOy4bBz8BNYAJLq3+hlVYriWFNffxeiXWXFZXEisTZJxcF5ma
	 g26Crh1fNkQb8NaJShbKzy75QTPwCds7I54HjNBQS2F4kB11HaKAzY0T9cXz2raiWFoh9
	 v1Y/FbT8Jd/8Yge/mj4Lp1Cgmliit63fRRMFG9eufmUBnzJsw56f9mrfkfSEeyhrnjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=JohVtJxT;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042A3606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 042A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=JohVtJxT
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796952703; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=MBY17SF0ZOs8Pno3gtc3cvHyeB1GROeLgbp4Aik72TA=;
	b=JohVtJxTYFHbxr8x7labvDeN5hkjpASv1KcBL7zBpMu5nR9uCMDRVjB9vtsfr+25BfG6A6udhexVwyXt2UnUNvwEwKsR6JE32I0wT/Bd2DQZUsKsefdJl36zON+BCn94vmK8ie2KRFuz/3lWj6lALQ62QOGZC0E7DbIve/w4Vmo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGxtGHM_1796952700;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XGxtGHM_1796952700 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 09:31:41 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Dave Hansen <dave.hansen@linux.intel.com>,  Andrew
 Morton <akpm@linux-foundation.org>,  Michal Hocko <mhocko@kernel.org>,
  Shakeel Butt <shakeel.butt@linux.dev>,  Qi Zheng <qi.zheng@linux.dev>,
  David Hildenbrand <david@kernel.org>,  Zi Yan <ziy@nvidia.com>,  Rakie
 Kim <rakie.kim@sk.com>,  Kairui Song <kasong@tencent.com>,  Barry Song
 <baohua@kernel.org>,  Axel Rasmussen <axelrasmussen@google.com>,  Yuanchu
 Xie <yuanchu@google.com>,  Wei Xu <weixugc@google.com>,  Baoquan He
 <baoquan.he@linux.dev>,  Baolin Wang <baolin.wang@linux.alibaba.com>,
  linux-mm@kvack.org,  linux-kernel@vger.kernel.org,  kernel-team@meta.com
Subject: Re: [RFC PATCH 1/2] mm/memory-tiers: move pgdat_free_space_enough()
 out of the scheduler
In-Reply-To: <20261210131124.3155944-12-joshua.hahnjy@gmail.com> (Joshua
	Hahn's message of "Thu, 10 Dec 2026 05:17:11 -0800")
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
	<20261130215258.2202513-2-joshua.hahnjy@gmail.com>
	<179685702971.3270528.10469465011601788209.b4-reply@b4>
	<87o6at7rli.fsf@DESKTOP-5N7EMDA>
	<20261210131124.3155944-12-joshua.hahnjy@gmail.com>
Date: Fri, 11 Dec 2026 09:31:40 +0800
Message-ID: <87ld5w61s3.fsf@DESKTOP-5N7EMDA>
User-Agent: Gnus/5.13 (Gnus v5.13)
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
Content-Transfer-Encoding: quoted-printable

Joshua Hahn <joshua.hahnjy@gmail.com> writes:

> On Thu, Dec 10, 2026 at 11:16:25AM +0800, Huang, Ying wrote:
>> "Gregory Price (Meta)" <gourry@gourry.net> writes:
>>=20
>> > On 2026-11-30 13:52 -0800, Joshua Hahn wrote:
>> >> pgdat_free_space_enough() decides when a top tier node has enough free
>> >> memory that NUMA balancing promotes slow memory pages without applying
>> >> the hot threshold. It is a memory tiering policy, but it lives in
>> >> kernel/sched/fair.c as a static helper, so mm cannot use it.
>> >>=20
>> >> Move it to mm/memory-tiers.c and declare it in <linux/memory-tiers.h>,
>> >> next to node_is_toptier(), with a stub that returns false when
>> >> !CONFIG_NUMA_MIGRATION. NUMA balancing depends on CONFIG_NUMA_MIGRATI=
ON,
>> >> so its caller always gets the real function.
>> >>=20
>> >> The next patch uses it in reclaim, so that memcg limit reclaim and
>> >> promotion share one definition of a top tier node with room.
>> >>=20
>> >> No functional changes intended.
>> >>=20
>> >> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
>> >
>> >
>> > Debating whether we should just rename this to something like
>> >
>> >   node_above_promo_wmark()
>> >
>> > or something.  "free space enough" is not very descriptive
>>=20
>> Or something like should_skip_rate_limit()?
>
> Yeah, I do think the name is not really descriptive :p
>
> I think node_above_promo_wmark() is a bit underspecific, since we do add
> the "enough" magic number to the promo watermark. And maybe
> should_skip_rate_limit() is good, but I think it would be nice to add
> that we are making this decision based on free memory.
>
> How about pgdat_has_promo_headroom()?
> I also like should_promote_unthrottled() : -)

I'm not native speaker, so I googled the difference between rate limit
and throttle,

=E2=80=A2 Rate Limiting: Enforces a hard cap on the number of requests allo=
wed
  within a specific time window, immediately dropping or rejecting any
  traffic that exceeds the limit (typically returning an HTTP 429
  error).
=20=20
=E2=80=A2 Throttling: Regulates the rate at which requests are processed by
  buffering, intentionally delaying, or shaping incoming traffic to
  prevent system overload without outright rejecting the requests.

It appears that the current algorithm is rate limit instead of throttle.

> FWIW, this patch got dropped in the new versions [1] but I'd be happy to
> just send a standalone patch to change the name.
>
> Thanks both, have a great day!
> Joshua
>
> [1] https://lore.kernel.org/all/20261208121446.2571154-1-joshua.hahnjy@gm=
ail.com/

---
Best Regards,
Huang, Ying
