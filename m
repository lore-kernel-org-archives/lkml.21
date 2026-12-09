Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800744;
	b=aHbKXshVpfHeAz2UaKCP92hVWwxVnokwiQu6NRH3SQPJbjr0XBShsgo1SRn4OSgcWgI5
	 d7RH/H/5KVhM97P/z+oF+nVOC6OhY6dy3tG87Vnlbz7lGziG0rPjzDeaEK7Kg5U0h1Lku
	 hlsL6eHvGkm5ff9ECpCnk6sDifBavAtA4r2aNB1P6itYzeGuVVIOiIs/b/6Pg5XwYDhzE
	 gBjwrIiouG6sbHgwFW8N6FRJKckRHuJXGPczWQ8grVkWup+OmloeXxKZRj9K+dytyNm7H
	 3LEX6jthN3Kx3d4tDNTexUKGKcDvLiVaQxpCxICFPtCko9azKS2/CAAHQcRnZ91jrRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800744;
	h=DMARC-Filter:DKIM-Signature:Date:Content-Transfer-Encoding:
	 References:User-Agent:X-Lms-Return-Path:Message-Id:Mime-Version:
	 In-Reply-To:Cc:From:Content-Type:To:Subject:X-Original-From;
	bh=lG256HXNMZsibgZJmnRAHw78AqftA5ouyIz8UJrysrk=;
	b=RBw+LwBMofYkTqXUl/e+vCSVbTnijkTGEMoEny+5TkWDGOH/QMVF3qLeMF+v6hz6qOGq
	 nNbZ1OqdKd/2IB9xS1o5L0r+XGLeH0nzKuPuR9qdc1mRJRjbaCH6dnT5AFAlTNL7Iaulg
	 7XJ8nIvyQpOq1gyH/gl9n+0JlOj1ZJNyBQtzMl8nKJIpdlCjwJaDh138n3sr9QKNnYZ0n
	 5MogA8txLqnkSO/r3kRmYGQP28RIuHDDxljo68SlAiVN4tE5/MDb0cigdWGdOgD34kB6V
	 NJDrA5CknjlAlC8xhfwG5rGzx8OlWyoEyukdMdXRzyk8gqlZ75SKohi0RFoC2BJbeng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=lI+WjEhB;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E476B606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E476B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=lI+WjEhB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796800733; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=lG256HXNMZsibgZJmnRAHw78AqftA5ouyIz8UJrysrk=;
 b=lI+WjEhBrxV0yNP964g9nwexZobpHoZfHVcA6hHlzyanqoh1rpHxp2WhX5edRo7skgkQHh
 iG9G2vUHyqE+2HTJh3xNayN/xsieHe/MoyLvD3qc0u6UV2MQ/Ps7L65aCchdKBmAmXXxQx
 8zLLTBVzztesYPkHwfBCVC4GYQ6cxjNvH8wpPXr+1UkUMF8hAQhRN8aCl41/f467XUBwjH
 jANBxCp5JMsqbngaF4txN3e3YkQGXScTLAwRhyxHs3vOHkVCmHm/HGMOYQzKKxHRphZAHC
 +OEDKPidS3wkBxwbDz3ZkFjvZemdrKTdnW8puCl/3meT+ktG7NXnzsHpw/rgqw==
Date: Wed, 9 Dec 2026 15:18:37 +0800
Content-Transfer-Encoding: quoted-printable
References: <20261207215220.2842115-1-kbusch@meta.com> <147571f2-7194-4390-9f1a-2fe78900fe30@bytedance.com> <axgmCxYxjTkTOa62@kbusch-mbp>
User-Agent: Mozilla Thunderbird
X-Lms-Return-Path: <lba+26b1900db+835b74+vger.kernel.org+changfengnan@bytedance.com>
Message-Id: <ad25df5d-cb29-4a2d-a6df-b10e8820476b@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <axgmCxYxjTkTOa62@kbusch-mbp>
Cc: "Keith Busch" <kbusch@meta.com>, <linux-nvme@lists.infradead.org>, 
	<linux-kernel@vger.kernel.org>, <hch@lst.de>, <tglx@kernel.org>
From: "Fengnan" <changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: "Keith Busch" <kbusch@kernel.org>
Subject: Re: [PATCH 0/4] timer driven interrupt polling
X-Original-From: Fengnan <changfengnan@bytedance.com>

=E5=9C=A8 08/12/26 23:45, Keith Busch =E5=86=99=E9=81=93:
> On Tue, Dec 08, 2026 at 03:44:15PM +0800, Fengnan wrote:
>> I'd like to refine the policy on top of this series and run a full
>> head-to-head comparison against your current version. Before doing
>> that, could you share your thinking behind two of the policy changes
>> in patch 4?
>>
>>     1. Dynamic period (66% * outstanding * irq_ns, 10us..1ms) and the
>>        post-drain period check in nvme_adaptive_poll():
>>        Was the main goal to save CPU at higher QDs and filter out low-QD=
 /
>>        rate-limited workloads?=20
>=20
> No, CPU savings wasn't the goal.
>=20
> I couldn't arrive at a universally better period even on just one drive
> under different workloads, so the period is derived rather than a set
> value.

Oh, I see.
Here=E2=80=99s what I=E2=80=99m thinking:=20
I=E2=80=99ll test your strategy on my machine, covering about 10 different =
types of
drives, including Gen3, Gen4, QLC, and TLC. I=E2=80=99ll share as detailed =
data as
possible so you can use it to optimize your strategy.
At the same time, I=E2=80=99m also testing a new strategy I=E2=80=99ve deve=
loped based on
the irq_poll_timer architecture.
I=E2=80=99ll share the test data for my strategy, along with the reasoning =
and
trade-offs behind it.
These tests should take about 3=E2=80=934 days to complete.
We can review them together once they=E2=80=99re done.

>=20
> I only had one model of drive to experiment with, so the resulting
> policy here may have overfit that setup. Thanks for sending your data
> over. I'll try to incorporate this information into a better policy.
>=20
>>        On single-drive qd256 we saw CPU drop from
>>        99.9% to 68.5%, which is great for CPU efficiency, but the long
>>        ~280us period left most of the throughput gain on the table (+3.4=
%).
>>        And on qd64 writes / 12-drive qd128, re-checking period after
>>        draining the CQ seems to either prevent entry or kick queues back=
 to
>>        IRQs early (as Sashiko also noted).
>=20
> The post-drain check is a leftover from when the period was recomputed
> on every poll, and I agree it ends polling too early. I'll fix that.
>>
>>     2. Re-introducing periodic revalidation every 64 poll windows
>>        (NVME_ADAPTIVE_REVALIDATE):
>>        We had dropped periodic re-sampling earlier because on multi-driv=
e
>>        workloads, a single queue returning to IRQ mode while other queue=
s
>>        keep polling tends to measure an uncontended (faster) IRQ baselin=
e
>>        and then fail its next trial. Was there a specific workload shift
>>        case where you found periodic revalidation necessary?
>=20
> It exists to refresh irq_ns, which the period is built from. It's also
> where backoff gets reset. Without it, a long workload that occasionally
> fails POLL will ratchet up the backoff, then only reset after an idle
> gap, even if polling wins most of the time. No specific workload shift
> motivated it, though, and your point about measuring an uncontended
> baseline is a good one. If dropping revalidation works better, backoff
> just needs another way to decay, like after some number of successful
> poll samples.
