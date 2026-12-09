Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857032;
	b=c6SbYNI0tf9xkqJtcywohwXmNSHdOwtw0ahaqcZiKkCrVEEFckJqoa3CL8ROo5KAgqOW
	 neDeWfjuNVbHZmqG2tWKFzu+fMRQr3a0KvJKjoQ/bCla5v+K6X1begLCDxLmKlOCdnvRx
	 eS3gDPShCJY/vZsc5ojQnmwb6UDeb8F94gGtX/NGI+wRKiNaWxYCTpgataNjEHsYkPyZf
	 Jo5Sf4k+5i203HpYtcsjBUJiMIYNoCvqi0+xEVK6LtHP2QyPyOQLsWrwUGDA3H2p3bUP0
	 9Bep/whDly67ejIRzXmsJem61bSCLze0osvVDDBjH9vZQCjj4LEjrbDxPq9bg+I4IRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=wYxNsZTnhAVtcQ8nZFLD5IusNHAK4+C7vovhsz5Uatc=;
	b=3Db4mOjtqUKm07eX50OnBUf1tK1o5J5wHKX6Ft0r74r+YpL7/l/l1aIoybeb1rxYmwD4
	 uRKa/M6k18/HCOMqkEVYbPQUn8lp1uyGK4VNw5ziUtMip3cv2yYs2stU8tdiTvI24ZNui
	 GUfhBVd5tkqVT6yoa6zyn6uOwdX2zZRpiY+v5BiscNsgfOTapj9a0ZvTrUW+zVYCxIIvI
	 bEI+8EOItgXFJOQrYhFFkP+XKXlVMbWpfFd0on6Jn3bL+AMRMRSKo+Nlg54+QRGYnEWDf
	 idNTVST/SY5Y+eCCJ+p9asl3/re5vyZUBK3zVcRee0B+H9XAC8TgJ44qc4K3Zh8upaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=h1fm0j50;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DEE606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DEE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=h1fm0j50
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5366ae57896so301531cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796857031; x=1797461831; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wYxNsZTnhAVtcQ8nZFLD5IusNHAK4+C7vovhsz5Uatc=;
        b=h1fm0j50XnEK67zHVojHpxRbpZnDINQDqU9JsPLyMUkCtg3x398Hhmp6Nu+YY41Jr0
         0da0B7SR2ZN2/hNyzI7jm7A7Eijg0jXebolJIhfaxzESHVijpdh3CTHvbUNo3pbu8aPW
         jzVSuZWZdbGJHbR/B8AvMsnZaTpUeAX+YPeUzgqDBhDGW7KUVkoG8Eg0wq5j8LdEvU3v
         YMzafkAJuGiIBdeQOfMs9zUpieWgQrc1TVzy3OnH40vy+HpoxhF4mDFzzmsblBG5zDaS
         g/vMIfNAW8kXgPoXSzlOm2/Rr/6K1djjVD9rFYGPUZzZ1VSTLTNBskfeUxnbwUNqnmQE
         cJag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857031; x=1797461831;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wYxNsZTnhAVtcQ8nZFLD5IusNHAK4+C7vovhsz5Uatc=;
        b=CLv83kVJ0FlrCyu53lNqo/KQprab1Qs6BXVUdVdrlDMhPyeNjRIbkHBh6cvnk4LOoc
         MDmCEBeo5IhR+p2az6/V6WIhCfxKhKRv5CrJ3sc4sDvdiK7HwMLWTcqOq3lozKWtQjKY
         smRaSs9CQfJsTzmwyi+jhBbUYLGTQSSJTySYyhMol7/bT1uAChaMakSGTamPkBZcSAn7
         EdblU/EzQNf2BtvmRgghTnINo/woSRV7BQhjOHihRRLa4ILhg7+PEd8veNUhJmYjdxjZ
         L8CQRNU52F5GoyfJJlkSetZcthr/tT5HwT2ZKdY2+2vnwMEOF7Fktr9bHnF/VFQHYuEf
         4BEw==
X-Forwarded-Encrypted: i=1; AL+hErHqHHCKeFi21ucyyh22l0qbdV8+3Msv+0W6Ux4RD/60/4O3ZjkA2I3/vIjOr+VBoFRC4cav/OSUWWhjvMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MGc3UnlEQblonykxe46ktJCtDDDS/SxO3crsIE+67IWfxChRJ
	Wv1MSmSILt+CFj+efc6OvHNhm2t88lciVaPQ/t3h9SIuTMu7TKV1jGEIX5/PgCN6QIM=
X-Gm-Gg: AZFdTZcPCTlbcAYDFx4+LYe8CPeYvhBAK2v4H5XTbLCtwFnhUr2mlo2OnJcjm90nMXZ
	7EoR06oq0fKoYP54I54oQEjP6vmlepys0+HIXlI99KgxVXWkL0Ltjp3pKOtjakHZh4AniISKjdK
	YOxhk3RVKdfKyUi8iWoRnOd1YXDMp2ALhziZAnG1+op3+lnH2s2Ll4UUcQDzRX0z4rw1n7OHFmO
	Wo8ROfM+kpEaFvjx354AiOAwijHX1agNSL9yTL0kWBmcdQ23VDvJE0QN2koN6jNhmFlg7d1MGra
	tIA5dQIimmpG1wdGv6AZ1qgzM1jOXm/k01sQCudepVyCxTpb9d6sieRZ0zvh4FzzJh43AAlHR9D
	pTv06TsTHcZo6jTmpCKaxQJSrmzoCPhBR+Bw8kZ0KbgJuaiU4R8hjO9gzTLP3q0sRumA99h9CJE
	UfXmF56/XthSPffgEEsUy0wZpXk4c2+rIrxaVYOBbUJXsrhtaNIC96/WGEP4ZK8uZhWVyqMCrw2
	1z76WSXDgcR4SucKWmmfVmWY3WEoWt6DiRejI6uu5CUog5W4QAnHwF3zunRiDjjqSXhF9pxy4TM
	sBma+1vyhW1d24IQY6cND/V05wGhepqTxx2Y/bzePC7BPSQ1wS8IPrVxsEFbpIKUrsouGXcTF9M
	4sMmVruY=
X-Received: by 2002:a05:622a:1f06:b0:55c:6d3d:b688 with SMTP id d75a77b69052e-55e7d6b85f2mr62414921cf.0.1796857031210;
        Wed, 09 Dec 2026 14:57:11 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3170d56sm28497286d6.32.2026.12.09.14.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:57:10 -0800 (PST)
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
Subject: Re: [RFC PATCH 1/2] mm/memory-tiers: move
 pgdat_free_space_enough() out of the scheduler
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <20261130215258.2202513-2-joshua.hahnjy@gmail.com>
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
 <20261130215258.2202513-2-joshua.hahnjy@gmail.com>
Date: Wed, 09 Dec 2026 17:57:09 -0500
Message-Id: <179685702971.3270528.10469465011601788209.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-30 13:52 -0800, Joshua Hahn wrote:
> pgdat_free_space_enough() decides when a top tier node has enough free
> memory that NUMA balancing promotes slow memory pages without applying
> the hot threshold. It is a memory tiering policy, but it lives in
> kernel/sched/fair.c as a static helper, so mm cannot use it.
> 
> Move it to mm/memory-tiers.c and declare it in <linux/memory-tiers.h>,
> next to node_is_toptier(), with a stub that returns false when
> !CONFIG_NUMA_MIGRATION. NUMA balancing depends on CONFIG_NUMA_MIGRATION,
> so its caller always gets the real function.
> 
> The next patch uses it in reclaim, so that memcg limit reclaim and
> promotion share one definition of a top tier node with room.
> 
> No functional changes intended.
> 
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>


Debating whether we should just rename this to something like

  node_above_promo_wmark()

or something.  "free space enough" is not very descriptive

-- 
~Gregory

