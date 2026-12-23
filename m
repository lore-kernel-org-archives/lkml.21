Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992473;
	b=47xLK7Mx9Jx3aArGy1QqIL6Cl89IEUz0tL4J9FXhFjP/NtZS59wEYcag741NHiRA3vK2
	 DhXwexweBRHLxeeZfvv8Y4wPq4kiLeRUFJNDhnxatHz+3W6QOdhGn/9nLKbF0SkYDS0aU
	 1yPA0akl8Eqa2iImHOAp1DKGcNkDCzAv6p1WJBNHBRpDY9Q1T+YwF1SEainLmMnNGpiOb
	 VuAFKNRUjEOtdTdIHJkD7lJ115U/auTWTKu9SDxIWyYcqpW8EePUVTPi0Dt6Sewu1u61h
	 wh8tnJbdPcGPBj6m2SbU4TsMxgiEoprJ6vvzN8D4vxOA4GD7XIn6I3KK4j86wy9e/ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992473;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3YPoLtWvgCRTWzF028o5TwBvsQjwf7ga5xe8wKc3HOI=;
	b=B316o2KUz2+569oarIn+FHws4PY15iby/bFE9EpSWV4kCo+JduXJtRRfVIS9b6Kzkb6w
	 1GtrWLIkcIxuuVyvf5tfCEoWPlwcbAchHAo+WCLaiuv6ycpsTG3yodRaEXMj06VQjiRh8
	 fV8c8J1ZSaa7ucVG0MhKJ+Ak/SrJpRX9zGzd4MvDivY+I2FiRd6pFYtrbRu2is5cDyI82
	 XLo/8eRVPsoaTCqNSW0mpKiSoQqqrVxjhEvBU7aFOA/fErq6IZU6+3nImlDSbNLa3fY/C
	 AVGEtuUxAunvkWfaEZjSUdD9MQ3hXhh9/WvqBgP2uE15N8HJBxFe2j1VqhsLAwuWzWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fK8L+1a+;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B74A606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B74A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fK8L+1a+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797992460; bh=3YPoLtWvgCRTWzF028o5TwBvsQjwf7ga5xe8wKc3HOI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fK8L+1a+vw6apvkV0EVC5BWdnkIXyny4AkCZuIcB8dLgyvuHZ2oSLUF9zjtdGQat1
	 uRbzEXsVg8cYUx6LPPeGAwWyLkhBvu34kR/gjYjkXXovtiaP4+DNo1PfCCoIrsZDFq
	 m7wxlzAJdwKl4Xvh820qwKrehCsiEcwou0T9LB1U=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 53420866; Wed, 23 Dec 2026 10:20:52 +0800
X-QQ-mid: xmsmtpt1797992452tid6xyd7s
Message-ID: <tencent_90137828B4F416EAD300F71C5DD40A45A107@qq.com>
X-QQ-XMAILINFO: OATpkVjS499ufVX7+RfST3mVGrPEABh5whYVJ7yfC0Z7sdNg9FRGVZnMTTbz20
	 Mh4sOmDWnETkyt3ON2O1x6Ipal6MbphQ50bEl8YEdFNlZcMXB9hZANJfS8ifi5LIOufu9Jqm+edw
	 Y7GIImNJgThYhgvEvgPoLaGAimXV+bggWIzTEBzG2AZ0+7tGZRLJQ/eNr+8lYOEX02fLnB2i1Qdu
	 8XR9YrZ7M2+1vVV2ChlVcMJdubDidCdJMzdBruicKPbGekLnFr8FA+VpE5uNFh9pWFX+bIQ3AA1l
	 8t0VuqmZb5yj1HnHCmmUd9rIqBQwCP/BTJ3bHDhZS/XPm2LEi64sBXg0TFFuabatd7/EWaDWcOrP
	 hOXeTcvNM5pc/yJt6QH0cZfU5tLaf7jcHb1lsZyKYHmsFB6+LJE5xc1hWIJWwyjA+ycFKAlJ5W0Y
	 n7R6BVuHU45ReJkVXduj/aGaBAPHgtJ708H7bvCQlIz+e/s2RD3Fu0TT1ZbWyTb44ZlqvR+omr2n
	 KvzRbs9orwmcDSxu7D+f+Hy+xRgQCP1405PqROFIrowe52CmUm2l24cbdMVKJ2iaa+VhC/MtMDtG
	 qSQBfL6z8XjUgj1XEKNQBcP3/KLdMrwl1wuDBqLdc9NNFgSoEuFVAQitfU7nncoWhkZYti/zonXq
	 3yt3LyKbzUsif139RjqmSIiNV711pkksM+a3Ivzn/q3BVP1QfbSwhRcTT8dstRdYTu1nQk4lO6cZ
	 La/6sRHNV5/mYMxLwLS3CY/EYgdnmT9BAxs7npou6NhjduSZHoYUy3c2uj978GUPQVYCDGTV96Pv
	 RYtJ9gq5uJHU+qtWHtj3zbO5bEszyUdVxHAirCpKqsJLQhVLPH/y8KSR54KTZwqetrSHEYoOIPpJ
	 /YmFNEbraxK0/8/Ag31if8kES3JBQjezsF5s82WXfCk2LE4bWJOTgt/7yV2RvJ4Jl/k7xGJQ+Gqz
	 Rz92aANBtEVmqbrVXlUdix5Weuwkk+l2fs7muVoO0KJdykzj/FXx2o3x69xLP1QYPUuZ7WMKVhmv
	 3ZszO4DCoh93tS9gCAHrftDv7U6EFCNc8v9l0a6amqv7AGoBMin/f84oUngCjb639EarayTU3NTb
	 f13fHHdoAiVRC1mVo=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Jingyi Sun <1045704958@qq.com>
To: Paolo Abeni <pabeni@redhat.com>,
	netdev-bot+sashiko@kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: Re: [PATCH net] net: avoid 32-bit overflow in cstamp_delta() and inet_fill_ifmcaddr()
Date: Wed, 23 Dec 2026 10:20:50 +0800
X-OQ-MSGID: <20261223022050.4602-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <012a67a2-9fb5-457b-a0b1-9ea3bd865199@redhat.com>
References: <012a67a2-9fb5-457b-a0b1-9ea3bd865199@redhat.com>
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

Hi Paolo,

Thanks for the review and for confirming the Sashiko AI finding.

Both points are completely valid:
1. struct ifa_cacheinfo documents cstamp/tstamp in hundredths of seconds
   (100 Hz), whereas jiffies_to_clock_t() converts using USER_HZ (which
   is 1024 on Alpha), so v1 would have changed the uAPI unit on Alpha.
   In v2 I will switch to div_u64((u64)(... - INITIAL_JIFFIES) * 100, HZ)
   to prevent the 32-bit intermediate overflow while preserving the fixed
   100 Hz uAPI unit across all architectures.
2. I will split the fix into a 3-patch v2 series (devinet, igmp, and
   addrconf), with one Fixes tag per patch.

Best regards,
Jingyi Sun

pw-bot: cr

