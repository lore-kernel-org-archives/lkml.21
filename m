Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723083;
	b=filf9CE7WsDVwCjg0gD1ivFd4eU97LAAZDdqiUvGLjAlJSPl37PMu5mn7yvkW95eQgxz
	 QclhRGnK+v53X09tUbb5TC86HKUtNqE17QKaHcFxInFsxWvEtYXhVRO1ZBT9m9BGZv6vQ
	 jK+q6mLxYAKugqtbQDx9k/vqUwshQ9KxGrqJfXtTXtKB86Xwt77hQTTlmp2qEhe6YRdzY
	 9P8Wzh5gVTui7YxbCx9NVx93QaZw8oSoD1zRmx35vOVkpwLY75izKhTNno35g+sC1zPQl
	 cp7gYzMg92WB55SLBd3XRZafeNcqQjUwFBwQPT1IjguxziMpht5MKDk5CDwErHKLYFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723083;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PIhDsxTxXDhR/z8ftABo7r0ijHKasJRCYf2oVqUirO0=;
	b=f0+/o7jrMpX2SOBZHfA/tUAFdD+CljRw9IE8cEPKb3TLX3WQ62vsuxcs0pOEmmhHMPcr
	 Pgv7aqiDReDXavlF9DhBNRpXY9zPDsdgXIfcdFj2JtZdOEbVcw4Bxdye3F5OVob10YEvc
	 M+B4qjtl0Th5HcS1U4xpUvtusocDT28xV8ONwNj28ILmKRzNTlFkF/KEKCZempFNoxDXN
	 oa1rfFBKWAmtkKWpaeX9TbEyVhinahwK31r8uFC006cYEk89ZX12uzA/CmFfZTE9hIAf0
	 l51fwCuZcVtkRR4dbQM9bmZTl6idGW+gD9GEW09ITSGKsc7QoVnFETaU6OI1dpS6N/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hitmux.com;
	spf=pass smtp.mailfrom=hitmux.com;
	dkim=pass header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=B6ZwB7Vx;
	arc=none smtp.remote-ip=115.124.28.59
Received: from out28-59.mail.aliyun.com (out28-59.mail.aliyun.com [115.124.28.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6758606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6758606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hitmux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitmux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=B6ZwB7Vx
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798723069; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=PIhDsxTxXDhR/z8ftABo7r0ijHKasJRCYf2oVqUirO0=;
	b=B6ZwB7Vx2tGwn6BsFsGl/WdwXirJpN1DbMOZzTlc+FnYWTGdrf4my2LidDOAQ/y1+UY4kadrGB29uizJa8fwaW6TtYFJV19MXXim6TVH8H4Izou5sWxZd8+paP0lRzO2OM3yfOdO2iA6fKcJdVVORGSxkcN2imrOahLXNoKLzix7iQMo+491XI5s7qmZJmGc6EZYQ85lLdx+mVL5o+RNWw2XlmRpQpGWm/jFDwk6mN7nw7BB2HfPnSE+//tlvdV2+R59zacqXYIq6fUnBohS8LzjNYRi8Ktt4rY05EB1wDgIhkVCJlrZBUlEdW9MsfcmVB6IQf2IITXtfrvOsIH27Q==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1132987|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.051784-0.011383-0.936833;FP=11040700797643611899|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=ck@hitmux.com;NM=1;PH=DS;RN=14;RT=14;SR=0;TI=SMTPD_---.kaZF6Jk_1798723063;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kaZF6Jk_1798723063 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 21:17:48 +0800
From: Cao Kai <ck@hitmux.com>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Cao Kai <ck@hitmux.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Dev Jain <dev.jain@arm.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Hui Zhu <zhuhui@kylinos.cn>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] mm/compaction: optimize fast search freelist handling
Date: Thu, 31 Dec 2026 21:17:37 +0800
Message-ID: <20261231131737.567208-1-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <72dbba7a-ba5b-4b7d-84c6-3ac277ede157@linux.dev>
References: <20261230123826.288731-1-ck@hitmux.com> <72dbba7a-ba5b-4b7d-84c6-3ac277ede157@linux.dev>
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

Hi Hui,

Thanks for the feedback!

On 31/12/26, Hui Zhu wrote:
> The lock-avoidance numbers are helpful, but I didn't see any end-to-end
> performance results -- only "no THP success-rate or latency regression."
> Do you have throughput/latency measurements showing the actual
> improvement, ideally on a higher-core setup where zone->lock contention
> is visible?

I ran a 16-vCPU single-zone (3 GiB RAM, single ZONE_DMA32 on a 16-core
Intel Xeon Gold 6230) evaluation comparing baseline vs patch 1+2 with
interleaved AB/BA boots under fragmented order-9 THP direct compaction:
- W1: 12 THP threads (64 MiB each) + 4 concurrent slab/pipe churn threads
- W2: 16 THP threads (48 MiB each, no background churn)

Summary of findings (full tables included in v2):
- Under CONFIG_LOCK_STAT=y (N=10 interleaved runs), fast_isolate_freepages()
  (inlined in compaction_alloc()) is the dominant &zone->lock contender.
  Total &zone->lock acquisitions drop 12.4% mean / 10.3% median (W1) and
  15.6% mean / 20.1% median (W2); median &zone->lock contentions drop
  15.7% in both workloads, with compaction_alloc contentions dropping
  56.9% median (W1) and 41.6% median (W2), though wait_total and mean
  contention counts remain noisy across N=10 (e.g. W2 wait_total moves
  +41.0% mean / +65.6% median).
- On a clean non-debug SMP kernel (N=30 interleaved runs), median wall
  time moves -10.8% (W1: 843.3 -> 752.0 ms) and -10.6% (W2: 677.2 ->
  605.5 ms), median fault P50 moves -9.7% / -15.7%, W1 median P99 moves
  -27.7% (127.7 -> 92.3 ms), and W1 concurrent churn throughput moves
  +15.2% median (+8.0% mean, Mann-Whitney p=0.079), while THP success
  rate also moved lower in this sample (-7.0%/-11.3% in W1, -7.2%/-9.8%
  in W2), which affects wall-time and throughput comparisons. Because
  direct compaction wall time and tail latency are dominated by page
  migration and stochastic compaction deferral, end-to-end results
  remain inconclusive (all Mann-Whitney p > 0.05 across N=30).

I will include the complete 16-vCPU throughput, P50/P95/P99 latency, and
lock_stat results in the v2 cover letter.

Best regards,
Cao Kai
