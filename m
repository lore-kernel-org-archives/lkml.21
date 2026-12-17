Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797551299;
	b=olInaseCuy9QgxGcxxkBH5rY361TGgJeyeLNMut7uoRVeluL0JOeT5AUBXpC3wlYxM8U
	 Vb0Ms5sw5fo/41pjXGEjnuOeLisB/ragY0xtP621r/aQnH52pKMl+ZWbvO2SJnDIvhDf2
	 ShNRAthxf+ZHYfffOQxiyrgc7WCZIXd6bs8AMq3NgydazK7X1UYj8N8Yek+fTLWAHUteV
	 6vYG/baP1yJxkiTnJKiRljs4m+xGJ+sxDCXgKVPMxtSf7gRuQtqsITet5ZYRXlXZ+h8qP
	 E0392dQhCDNX3k6YTKJHZtjLwE2FOZESnJuEkpWnreY+ljggmoVkAcT2FUjF001KYeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nJfashL3Lvsz6vf5MmmMhL7HM9RwPB7p6RmZJ4Q7AwE=;
	b=gn/fgFIDp5B3i1hQzDjnS1e4pUrxXoEFZhL31mCvB9mGRWT64CgPPQ9JDqgqPdurPf78
	 AhVRfDPRkem2zV5K1d1GjA6kEdzF8ZrtZ+UtPh6sDjhqlcpUHT0rsLng4sKD6JaRLmFbR
	 b6b2G9z5d08hr+qfLb29YTRXEFE6eJfkFatMEcn0no8F2oXOfT2aeOPs3mPKmL21AgWMi
	 sSF9MIdpmLL7Uiy89Sl366MvmqtwG7X//UyEPFDVyuOHlGAnBHQewAp7TnOk52/G/PbxR
	 bLp1LaabkQMhJFqQUmMJHjGVSRuqn5rvIQBZOnbH14m4+x/56peTTO0Azg6VuBOhBBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Zl2v6nWb;
	arc=fail smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A481660A2609
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A481660A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Zl2v6nWb
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-680b0717952so1346865d50.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:48:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797551298; cv=none;
        d=google.com; s=arc-20260327;
        b=jg66NwjV25LJ01xU6xSXRm31TBoT9r1QNQ7ByI8Wga/l+5wxDSOm4+qDKEIDGZpYUp
         QyJQdGQQbixwoAaiJb6EmEAIE9aPDwqSugiuMnNhvbIEvo2bpoHJgnujAygzX/TcF+Y6
         NNkZaqrEObrrlWwlsBtnip2anabyXNzK2x5UfMfzbK4VYW50e3/ZHNoRPIzhAwdXHkO4
         Xvdtz/ewIutMQsnlDQUENEPD0OPvgtzAl8N0oiJmODI9Sh5cAf2IJWvXoMZco66Cv+eh
         tJEoFSBw63FIpXCiiqvsCtRCqa/PC2Avjpam5zAlNG8266UfdWwlqcx+A8kysTBA95Y0
         4vQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nJfashL3Lvsz6vf5MmmMhL7HM9RwPB7p6RmZJ4Q7AwE=;
        fh=UnuXdRUq4uUtQod/HEgDO7BpwDHjcAL/sryCCBwbHT4=;
        b=izE0MlN2ycbl8GKbeuacB+fiUuW5Sg1ziEeAFbj8oHSC3yfhiK8Kdr+ADnd7pJ63Rq
         pAEmph4ADXzpJCoeYjRbxiz1TJ1gIIe3v/+tm6nbwZnLjmOIZXhiZD+AibYv0C5aE79x
         rlLtX0G3kAdJB5APP4Cdk3z/oM4/kYH3uO96bb0Wa+B8dpjRVnuMTeICeq0/HhwBQ6/j
         vngakHkzbHO/ZbuDA9kkba2sw/Vz13JvZnwA9yZYV+6S5+Fu3TFQGd7mCj3BK6HHwmuT
         IPEUTtOEmcDZz0mIqf5kVkuAGHb4qsmyC5JbDsXVJ2TDjlhUJypCkcc4ujG0XXzCSVhY
         dqdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797551298; x=1798156098; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nJfashL3Lvsz6vf5MmmMhL7HM9RwPB7p6RmZJ4Q7AwE=;
        b=Zl2v6nWb/Ey44AYEP8IE4Ds7gDP6IH7813wfRe3HhsbDlPVUH1CirXCQOlhgIqivNB
         yDhzsyWt6laa/g99JMSVvlNBgsyKJJtSv0S8ONEOok3CYUoGhqL6NzCSOwLrE07MA2+j
         BKq8hviED4fKr0qWhieibQlachq21tVmnpuBOG23828/xnkHagc/l1Rl7c6Vo2B3JJhd
         kbkM4n4cKVAn3XX/t7WdyATxbkDM6gGSDy4BLXr3SmcH5y1sDdNDbvF3mFDjdcYToViX
         bntf0bD1EOYQEeH8nOB5jMk8XwW6zbbjNQLgfwGVgVDoUiWF4qPYbRY/ECV+H2m/p5r9
         JWaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551298; x=1798156098;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nJfashL3Lvsz6vf5MmmMhL7HM9RwPB7p6RmZJ4Q7AwE=;
        b=Q4H2PETm5gm6xdciP1PejqBDJla+umlq51GPJ02eZZ4gIrUASiMfcHz6hQbksfHUzV
         oDoBhOtm0sgZqjd2GjMJoAAqItYMkAoLMJT5dx4X9gjYPadBxWIYL5zd2adJYHttxr8y
         /KYPsq8hEJyWmQnnWlQ35NuDsfNni4YJ0TR0z2iTbbMQw3iOj1HWIcp+fZ1YCv6vSGqj
         goKb2L9l7LWQ5rZBpm7LCN4aRB6rnf9xELneYAahcQv6emNYzAJSt56+UC/aC7R0BegH
         v9QugTtFMawn48fJ3yC0qeeY3QWj2OTT+7b6DP7syhTx0vDwr+lUx0yx2GtPg9YG39E/
         1zGg==
X-Forwarded-Encrypted: i=1; AL+hErGfOiRqWvlXF8kwG7N2yj7b5o21NXwQfMQXEDiCAk5ISIyjZDEi5IiQhnWlpY6gNbFbnxu64bivW2+aajo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjKjLepdieqk+gaTFTL5ZMb8CHMJp9OMF+Nu6TQw/5z3vTDVTK
	nLsFN29QVo5K+de+NWdCzWBBq7jqkBKYfR9zFpveBCL5GYbQQefUzDVCC0KWKM3emrqyxy6n8c9
	4BCNYKFFEcV2f6dzX6+d/TFz1+HFgkWYG4AG4WeTHPg==
X-Gm-Gg: AZFdTZfD4uOrh9Rxp9d/WctlZK7fetJtzNUgU2sDs6IMeaNtXQSjy4yVH4JaiQBa09x
	Z098LGDGSE+zfMHBcOS0aJBiM6gjVcpzT+WSzCiI7Tjmuom3vv1BMWTqhsdcbxCXuPMVAXL9A5O
	tK1s3P8QPnBNUzl8Plg8TakavfJP9gerTegqXlgsyNjVQnZtqHr92RB2FPaweFqwE9LRRG1lXNX
	zDeGX7Y2Jsj4PR5VstUyn2z0j6oLctUHg22zvT1szRfj9KG3Y273qPy1eUjGft0IXsbHAqd7xj2
	/fYTq1PJSxPccCHPteuJ1YmZzwq5ic6IvbqUuDlWdODxba3oJvEL6inNnh1vCgxXv7PxudMzLzI
	nvA5nhqSAgUlneTa2FW5lCOvq42SfNB/dwuQWJCcFD4o4AyYwg4FJzaRHI0Au7G/+qaoc6zJAeU
	93WC36LO221tIBNurRkdBTgYNgVS8Hut8gdzKTx+ZUMA5OCPpPcS9LhuIe5JupCP8JUjl8z5oOO
	VLdMUyY8eUV6BNJLXlTqq1yUrM8abPIzx04zQ9Dyn90BygKdBA=
X-Received: by 2002:a05:690e:480a:b0:680:3765:fdeb with SMTP id
 956f58d0204a3-680cf546637mr108377d50.11.1797551297569; Thu, 17 Dec 2026
 15:48:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210091732.4091243-3-omar@blockcast.net> <179724231333.3136.7859767765424325292@kernel.org>
In-Reply-To: <179724231333.3136.7859767765424325292@kernel.org>
From: Omar Ramadan <omar@blockcast.net>
Date: Thu, 17 Dec 2026 15:48:06 -0800
X-Gm-Features: Aa3M54pCSXaOIcEtV_kmVjDeBpzxYjE_sBkMxelsKHJE6SI-EcYmTpgP0BowUDY
Message-ID: <CAEx2XGyZ0cuMd_Ci5jYQxueEhzc39Je8KhsOspZ7UdaN-+BcLQ@mail.gmail.com>
Subject: Re: [PATCH net-next v6 2/3] amt: bound the source-state work of one
 Membership Update
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org, 
	willemb@google.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 09:58:33 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can this budget cut short a legitimate State-Change report?
[...]
> So once the report names more
> than 256 sources in total, work goes over budget.

Yes, the arithmetic is right. The budget is 120,320 at the defaults. A
report with an ALLOW and a BLOCK record for each of the 32 groups fits
with up to 256 record sources; with 257 it reaches 120,335 and its last
record is dropped.

It takes a jumbo underlay or a sender that fragments, as you say. On a
1500-byte underlay the gateway's amt MTU is 1460, and 64 IGMPv3 records
leave room for about 229 sources, which cost 119,915.

When it happens, only the tail records of that one report are dropped,
as if the report had been lost, and the next periodic report restores
the state. I would keep the factor at two. Halving it would truncate
every such report, since the 64 records' bucket walks alone cost
114,688, and raising it weakens the bound the patch is for.

> Does that estimate cover this two-records-per-group form?

Up to 256 record sources it does, but the message does not say so. The
next version will add a sentence saying that the budget also covers an
ALLOW and a BLOCK record for every group, with up to 256 record sources.

> [Severity: Low]
> Should this patch carry Fixes: tags?

I have left them off. Without this patch the work of one Update is
bounded only by its length, up to 64 KiB. At the defaults that is about
8,180 empty records naming one group, 1,792 bucket visits each by this
patch's charge, about 14.7 million in all. The cover letter's UML guest
took 5.8-6.2 ms for the 119 records v3 applied within its 3,850,240
budget, so this would be roughly 20-30 ms under tunnel->lock there.
That is an extrapolation, not a measurement.

But the series is for net-next, 3/3 adds UAPI, and a tag would carry
this patch's budget, which truncates an over-budget report, into stable
trees. If a maintainer wants the tags, the two commits you name are the
ones that added the two handlers: bc54e49c140b ("amt: add
multicast(IGMP) report message handler") and b75f7095d4d4 ("amt: add
mld report message handler").


--
Omar
