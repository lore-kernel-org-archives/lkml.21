Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857166;
	b=srO+QUqCQCKOQvW7Oc0s7SndhX1KPsDkH+mNuMlYrkzNG5Vwi6tbnMbFpALOuQ40yvtt
	 Emc2GHW9HP2D7qKjrDMJQ5I0tKtcFWjWi1vGW1h9weFdHyrXQqFH7wwJIhIA1uv7+74xG
	 XPXJpRcvWDeGSRyWywYwuk0i5EZzl0P1sHyVxvt4gx11JhJkFrwO0cvCEuEYp4nFpSyxw
	 T7fHDAisxbzgS8/RMvlIjUg+m22wCyBuPi/7qtJMF+xK7g5wXm3O6ALU7oXlR77308l5z
	 Zaxdx25o/Vq/copAhfsNhVm/VeT2vU+AgZrxOCUjJ2TSz/MhMeOIE4wY+s8ec7Nbv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=b7fnkZcgA8H3MpzkLK/Pn7aEPd82mRfrCGa4JFHWtCM=;
	b=4ZKVXKOioYXv+uAd/ByumVhAt8HKNiRFC7N0uvNu9d2HxIEXm6aRsIdzS4XS3dRqztBQ
	 LP+h+i83viQiLgwiPIqzGU0hPVLOVQE9q3bUeZp3azTocmJjR7eCRl8PM0oRHUdJyAXNZ
	 egqlTYKkNtq2kKbQRV1XvUymKAdD5j6b7nrF493BN03CdhK2Amay2JFl2CMuls3xxghCv
	 MNMLKwE/FtBMfBuRvzRhIGmKJcwJCDSD/+95ghCvmSDDsemHPzXqIHZ5fqkC9ydmYOBvB
	 cMYniVmnrCL4ay4cLDQJIOwsj0RCel1m/+Qec9CFIt1gjJmuRFQzAlFeEc4jO+MI/KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=NIuoQ9vb;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B90D606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B90D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=NIuoQ9vb
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9495c633eb5so771985a.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796857165; x=1797461965; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b7fnkZcgA8H3MpzkLK/Pn7aEPd82mRfrCGa4JFHWtCM=;
        b=NIuoQ9vbIB2WDkEIfW+W3GN+ecA+Eanutqz9d+Ve63jYWm6fc4bnomVfeXNTYi0qfs
         vcAMY7q8OY8hRgbeJwiliCiDUf6GXdY8PMKx5mP7TQrvD7D5SpL2YXTxd2VKkysTNq+M
         b8BwDX2kRuDYZ8Lxc6Kxb/A5Gh97IeSYUwxtWsoWzMrOI26nLZqAHhv1TMtpIPwuKXub
         vOy/itVDYei/f8+xBfiQEIA4qBnxNOK8v8Tmh9op470vSOF6QQBx7I4RQ/2zYjZOKQMe
         lsZTu+VfVzjKPgMv4G+1PCCAdEC8fnF66adDk9F+Yh8T7Hgw22m0NoLkjm/yvuu3fbq3
         OBRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857165; x=1797461965;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b7fnkZcgA8H3MpzkLK/Pn7aEPd82mRfrCGa4JFHWtCM=;
        b=23DYZA/f6/nUo1jlLK2tAjwBfDm3X5nPvRei7TQpm6N07gyJqxz6bjRhuaqsoUAM6h
         eBdZYVzLFqlTbagZNe/Cn3MCuPm5Cg4k7NlWAjPtcs3jAwtVwHIqio4qhJuH0FghPzqm
         pQ/jTOOUkKRbkFtI6Fr3rtxpOLDrkqbu8mK+VgTI0aeZVB62MxYi45gUQp4Wvo04vBJT
         NDH1rAzZarnjcK1oNl6XLheBhRHSOKge4E+dsosOqORbVGFSKpGZGdEIIbSYJQIGxNPf
         GPU47q+aIBFkpJnSOOEa2OtEi2cyL20Oh/upSxnb82CrUukgPPLMaFIAlAo5N0E4dShy
         LvgA==
X-Forwarded-Encrypted: i=1; AL+hErEgbFpRnY9O+PZ+fwoTE53tv5DUOq6Qv5BeFW4GVRLIcKYmU8tkpN5ZCeHW0zp/mtz09prC2ACd7prsC9w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BAg7Ce6jIT1lQ5F1AS9EcUqC7kVDWcXut80oE0cidnYmGbbN5
	0dZGv5nn5MLCv4G+SOZUhZQFXm0tfTrsLBCFCJ/0tVyJIvdeUYhqPVEqi3LT8otkBPo=
X-Gm-Gg: AZFdTZdhOyclpMGMwJBlHxh0bY/rQSfBevpB2fzbvuzcfOHT9cURfbclucAaAoc+VsI
	gZZ1PuLv2kowtplVJbVi4B1YKHhGs3GQfTnz5Ct9bxaUAAj33uXzCvRr79rcSec+VdofP1Z9Uui
	yNSJ6qSGYzb3EtJXaiHWjjIn8HDnmSFaqcQY243bHVcnwYMsbGn5K4vcL6vUzx26UeA8LESbNbK
	qgSUe11jWdfvSiK6zrm7aMFDuKNQ4MeZnFGzhNPjcrSdAf2s+vReQ+a3Z50YHfYzHjbEllYzKAm
	MSHmhCWe/Up2igUZ1jxiIcOj5M0Zt2HEnob4L7X5YzRjGYI/vDcpLos+fyRq5yFMdjC5M45BrMa
	swaKUBLYH34eivs9Hgn648imSp9Jmclf7XEOdpoklbesyF9lz1ZyrNli1oxuDMdkCLBCwfYsnxB
	6UuPVbQp79uC1CkG16Qz9HYWOqEYBqhYf08NsCo/k6cHxtml1oguUCVVKwQIyvrJVhXFrCaeZVd
	fvrPjtT2U/+96adi5+5OzTlkvPoVKkUTgtCOE0jM+DftxbwEap559Jq9KvALZ/eZOu2EZALBly+
	GSRDwKd7cGx6F3bF0Rzb+ZLfaY66qZxB0wjQ1sl9mFI5MJtDnTt5w7HKS7Nt3hvO9RXW0vy5nwy
	KS45SwXoU2ST4LN+IgUHy72H2XVm3
X-Received: by 2002:a05:620a:4690:b0:94a:c232:5bf3 with SMTP id af79cd13be357-94ac2f2533bmr879518685a.48.1796857165063;
        Wed, 09 Dec 2026 14:59:25 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43ebe5dsm287818885a.7.2026.12.09.14.59.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:59:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 2/2] mm/vmscan: don't demote in memcg limit reclaim
 while the node has room
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Huang, Ying" <ying.huang@linux.alibaba.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <20261203200426.3155944-2-joshua.hahnjy@gmail.com>
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
 <20261130215258.2202513-3-joshua.hahnjy@gmail.com>
 <87qzg1yv12.fsf@DESKTOP-5N7EMDA>
 <20261201155714.294531-1-joshua.hahnjy@gmail.com>
 <87fqwgzau0.fsf@DESKTOP-5N7EMDA>
 <20261202150538.294531-6-joshua.hahnjy@gmail.com>
 <871p7zxaxb.fsf@DESKTOP-5N7EMDA>
 <20261203200426.3155944-2-joshua.hahnjy@gmail.com>
Date: Wed, 09 Dec 2026 17:59:12 -0500
Message-Id: <179685715286.3270528.5148457030069405213.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-03 12:05 -0800, Joshua Hahn wrote:
> On Thu, Dec 03, 2026 at 12:09:20PM +0800, Huang, Ying wrote:
> > Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> > 
> > [snip]
> > 
> > IIUC, if memory usage < DRAM size, we want reclaiming; if memory usage >
> > DRAM + CXL size, we want demotion to create DRAM -> CXL -> swap memory
> > hotness tiers.  And we demote in between as well.
> > 
> > If so, I think it's better to use WMARK_PROMO + drift margin, to avoid
> > missing the second situation.
> 
> Ah yeah, that makes sesne. In that case I'll go ahead and send a new
> version out that uses a step size as the drift margin? So it would check
> for promo + (promo - high) for the zones.
> 
> Thanks for explaining this to me, Ying. Have a great day!!
> Joshua
> 

I was also a bit confused by the existing code, because the limits seem
completely arbitrary (magical 1GB number, arbitrary >> 4).  Would be
nice to know whether we could do something smarter here.

-- 
~Gregory

