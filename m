Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446590;
	b=H+bgnY58tgJahes4aNc5edBshTWb42PRww9h2UlQzInG9XuttglKIWWS4Y41X0zLZN0z
	 z0xYQ0qYjbCwAD+YXCgrxQNFl5INzym719k974XjYUsRH5+ZknSziCJIm7XW/idSXGZ3T
	 oH/xI+rCFDBUXFFb1zF8omiFXA+ZaUMrGpVnTQZdoBsMC09Dt0vJ/lQLqe1IzmJ6fZKSK
	 VzFuKsJnDQK2v8lIViuNVpAFv9UFiPTuEMcrIgImjIlB3ufywtGezY2cd974AcwZBLsuT
	 7GENiLBAuJDN/jx9If/ngLLUGe/O+SCPlo2AyLqlxYzRavVOUHLRe5ax5QXxbVfSxQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=5DuFTTAvBJIfvD2IDg7XM1Jtfl+SfODGwf5R1EaS7wI=;
	b=zAiA1oHN/1Fo0HuhQ8ma67yWvr+HbEZ53yNalY8+9F3VEYzbWtMegkaA+j15NeNMZVs2
	 JtjNCgX1un0G/4SbVp5CIorx4PJE8NGb/3az704xnqxLa1ZBR1fVT4aeq7xG/wZugDquq
	 GPyqq0FKY3vxNxe5HGMV1Hq/10YhGqamqZfVvjHngg6+Biu9/1gyQlUx7e5Gj4NVMAtHR
	 acyQhbH/OBCOGvSXW30vmveqihhMxNkUH01nCtu3kbwH7bK1yrB/1hl0lU0v17cckd5iU
	 sLy8OqylsuzCs7QQ3dZdA8w35fKwI6FFeAEVDzAAI3infMVesgQMhQ1B29AcrvBd1xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Y9jCAMif;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A31606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Y9jCAMif
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921d253bb28so19872246d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797446589; x=1798051389; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5DuFTTAvBJIfvD2IDg7XM1Jtfl+SfODGwf5R1EaS7wI=;
        b=Y9jCAMifL5OAWESgdZTWpCM64UpPaWQRSEwK6OksqdJOqyItm80f5op3kDbroAtDe7
         f7ZABktcxNLYS1vkhGA5TTfJ1LH1Rncy3FxrWIB+0f4o2vlHqIuBm/jeWEI1h9dmAA45
         4N2q/2NCNuoPk3U7V05mDGzwy0gFZWSQBt4Q2xLvBVreAtdGwDfLW3pdmFAAUdZCPnJ7
         u6ax+Sb5xn18zVWgE0oIU7WojN4IOMhKLoMSvqLWJqL+uHnse+u9f8eVwoKmVqMc2sDD
         yvk9J9RkrbNTxJMX5rxt+BXod6R8W/2c6+ACGcm1VhWHW1A1Cc7awktGtzyrCZroEvi3
         LZKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446589; x=1798051389;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5DuFTTAvBJIfvD2IDg7XM1Jtfl+SfODGwf5R1EaS7wI=;
        b=JksdiBBDvW7SSRYQDyCWeHCzfbq9s711uhoLbv1lfVOoGzjWJN9bT0uh7rGUo/St0C
         iYBASIfbE/+IlYTAILcrHcvDRc4dcWK/YEdlkQvELMHZcaNWrpGDL42RQhmVcGL6FCPD
         t27cRA3iwFY53AhgWrVascl4PJQzSVEtCAku5DP2mZjmI4NZ3weO/+SkXzG14XYDI9yj
         lXmaj1V94LSKcQLhKlYqqVcEWxoNXICnTXjY8+QWQJ04hiyGsBN8lLcn+oPenLwVUk9P
         5OKja9xH7uLGoYc6+vxFzHvEXYvC2rlPo0B7N6bjWJFoVMK72emRV+sjvMbIF8c/Xarb
         uolQ==
X-Forwarded-Encrypted: i=1; AL+hErEawt8C4F5fHRsr0FjMXaL0rrIavBJoqmeJCG5tdqYCJjmkRQ4xY53ASUrMQ2/9vw/IV2Tx6gFb/9gyzsQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB5keqNkWyecNNaE9MKZzSiVb6afd+Sw3zdFzC5dAqPXSqJFpe
	jNFe61k4jw/xxT9wFdf0EkWOa5ybHvIqym58E2dZrQJZIJpgcpRooHP5ttP7KU+0Tkimt5d3ImC
	YG5fx
X-Gm-Gg: AZFdTZcNxTSpGUwxp7q1i/J8kke9k50VMYIEudsHQatTp6nMabswbgmaK1kPdbiFohs
	qdrxeFztohhYB5VKl26e3EgeHsDp+DEFQ+KjgGWgLnehlGsVPpLtbrUJ1yQhFOMF80CTn6eHqZw
	cVr04MCTFMsSxGhH1cZqE+mkAy6O0PhIJBS9BHRgbm7ueUUt4l3l1NtmeK1KUbmJ9bxFOsimtGH
	MTPrdQuj6Aryohpz0waGVRfz5tDROJ05a5aaYJh9OXGLXBhas8TdurTh6LU+4KaYFnO/Y2wpKRT
	FkaP9zMO1Z8Xt1y102cfiVN2oZ425ffGqlMDmz3CuA4c30Y53EKJ+uJXlVb0UJ8SpLLH7MXDtjg
	DZNQwt3J/s7pr7zxvlZ7CODR91pZnB+BDWy+cq/rnarBNm/eGzjZRp0Sb+8cy/U7lzAlpfXZX3S
	bY2l2mGElOTow0XI3QiYE17SYoHG0Wr1VB5t3+ayr9LY+FhluT//ZSk/VyDEIcEzXtZUR6pchqP
	wm5y+8wuDv2OE/zkcnZFwexM2oxPLVx8UjAR+nY29NHs4qVMbi80+uHgqXXYemZSxvGsg0MqCrC
	+kGHqx1Sw9DfAHTth7Y49GsOMVQvRCQNOLDU6NjYJ/osc+SSTisglJA2PM6BIUUcRCP5E0iRNBz
	BwhUrhQqnqkdzD/TZhEqyC/xyBRe0
X-Received: by 2002:a05:6214:c8f:b0:924:3fe6:f0bf with SMTP id 6a1803df08f44-9243fe6f346mr31533916d6.26.1797446588946;
        Wed, 16 Dec 2026 10:43:08 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244a083dbcsm2489446d6.27.2026.12.16.10.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:43:08 -0800 (PST)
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
Subject: Re: [PATCH v9] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Zhiteng Qiu <qiuzhiteng@hygon.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, Alistair Popple <apopple@nvidia.com>, 
 Xin Hao <xhao@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
 Yuan Zhong <zhongyuan@hygon.cn>, Shifei Ge <geshifei@hygon.cn>, 
 Jianyong Wu <wujianyong@hygon.cn>, Shijie Huang <huangsj@hygon.cn>, 
 Yibin Liu <liuyibin@hygon.cn>, Fengyu Wang <wangfengyu@hygon.cn>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209100651.3001415-1-qiuzhiteng@hygon.cn>
References: <20261209100651.3001415-1-qiuzhiteng@hygon.cn>
Date: Wed, 16 Dec 2026 13:43:07 -0500
Message-Id: <179744658784.1830275.14457948888165346776.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-09 18:06 +0800, Zhiteng Qiu wrote:
> With balancing on, throughput increased by 60.1%, 57.7% and 10.8%
> across the three seeds.  With balancing off, the changes were +0.5%,
> +1.8% and -0.8%.  The last two columns divide the system-wide increase
> in TLB interrupts (summed over CPUs in /proc/interrupts) by the increase
> in numa_pages_migrated in /proc/vmstat over the same run.
> 
> Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org
> Signed-off-by: Zhiteng Qiu <qiuzhiteng@hygon.cn>

Very nice results

Reviewed-by: Gregory Price (Meta) <gourry

-- 
Gregory Price (Meta) <gourry@gourry.net>
