Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081914;
	b=solq78jaEhLJN1Sb8H3nUmrLhWyUjWr/xvQnBxEW88uLiUwMjhejTTcMBfao4JPgd2gE
	 eQhYdx5QVHliqfeWvBV9kdFncYiFRB8tzwtxhvrAH28B2yWvgkToJoxnpx4N6nqdWZ0Ex
	 8/QhF+lA8+lmL0FhwMbAzuD7jiKJpZQZHFl+2dVkGkBoQDGQxulr0/h+u4mZuQo/exi0p
	 uzPMqCDhS63oV4ukxxk8Du/nmjpIo3/thxNzswUAhUXPFaapsJ0RRBYCzMRwp02DRLd+L
	 bZzqqu5iic1++rgmwfS/uRH4NiTIVUtQTOiecjM1fy10wHXzKmh2dQDk0VDoQeSqTtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081914;
	h=DMARC-Filter:DKIM-Signature:To:Cc:X-Lms-Return-Path:From:Date:
	 Mime-Version:In-Reply-To:X-Original-From:Content-Transfer-Encoding:
	 Subject:Message-Id:Content-Type:X-Mailer:References;
	bh=f8555Ldy/F4ZSX4D+BdKAcdP8+BGOR+4+L5aPgPJiO0=;
	b=YNykiQHZtdcNYp/fcDCwLDhX6sfWnpcBApk8Q5GjVd0JM4G5aRrwCj7XgosqtmzKMSBi
	 jy6hdVpx7H/a5WWQfV860nKCiG77WHwiUiEIoYiW6r8pCeeoOauIyQQiMc3fDtjNW9v5g
	 q4U/lFccj3wXhAkCIOUKFitLu6PQKBRHMqK88lRgs+O9Dk+SJl67Q56uSWXXjTXZEke2/
	 hvXLtlK3ywviDp3l6llS0gh0HpuvG7cpAoz3ErSvXZlajgzqmc16iE0oBCrTIWS5M1zh9
	 /wOmX+2KrinZFO1nwjUPMo0KmVL+VN+Icp6oTwoc0SXpMG9577y5yN4W+7Q75PI/BxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=gCLY2BZO;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B31F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B31F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=gCLY2BZO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798081908; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=f8555Ldy/F4ZSX4D+BdKAcdP8+BGOR+4+L5aPgPJiO0=;
 b=gCLY2BZOgV0BxJBynv6dS2222AUSBQsfjXDEQRBaOgC+bdCtL+yCafK2KdsFGlpcrwlQ+W
 BSupUprvUiEWgGNDEJ6w7F+7Hm5knjRomxQ16ylJT31v/NhPa7af5WfsyPDI9s9P4R6Tb5
 IG12Z0eRW2Od6Zj+XS+nmAeZZJkycqHSuKV+tEZqVEStQ8X1JIky7ekdYSQgDxYv1CfmQ8
 EcnfPQCKFMyXU+YzrKSdAKt9LtlVN0nJ/9HS+cP2JOJdlYc0+X3PMMOA3pH7Q0M5Ugwol/
 0oHVJ/anWdncCI0rk52nbS025H3PtsL8sbAyiEPp6Blk0w7dIpeSP64zZM5iFw==
To: "Ridong Chen" <ridong.chen@linux.dev>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Barry Song" <baohua@kernel.org>, "Kairui Song" <kasong@tencent.com>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
X-Lms-Return-Path: <lba+26b2c8d72+04b7f6+vger.kernel.org+liuxiang.277@bytedance.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Date: Thu, 24 Dec 2026 11:11:09 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <632a7a60-930c-44e3-8571-67c0092d3eeb@linux.dev>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/2] mm/mglru: fix premature OOM under min_ttl_ms
Message-Id: <20261224031109.572022-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Mailer: git-send-email 2.20.1
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com> <632a7a60-930c-44e3-8571-67c0092d3eeb@linux.dev>

Hi Ridong,

Thanks for the review and the Reviewed-by!

Agreed -- folding the kswapd protection calculation and min_ttl OOM
check into lru_gen_shrink_node() and removing lru_gen_age_node() makes
a lot of sense as a follow-up cleanup.  Placing it right after the
!sc->may_writepage || !sc->may_unmap check (before blk_start_plug() and
set_initial_priority()) would also avoid calling out_of_memory() under
an active plug, while still covering the mem_cgroup_disabled() path.

I'm happy to send that cleanup patch once this series lands, unless you
already plan to take it.

Thanks,
Xiang
