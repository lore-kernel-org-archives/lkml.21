Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723064;
	b=vK1pqmyTk8wNzR9VIskPqfINnQznF5VODgaOCKfo9eWdLyQBf+XLHJzGBHtrSHME2T/K
	 PCbvS9D35IqV/Kj9VCvdurqWfzJSlLYf0ezb7NCyTpeaGQ5xL22OCKDKLCsOq2yG6+YU+
	 w8jHAMtmcizG6BA3L4ACamp9UyY02bX/0CAXRUuuxXQ8ZAmLZ1UdcudcLi5KlXJiCICSa
	 xvHRTyyjrlW/oLxwArmDSAezAyxpc0LJmxopi6WTfWbZlXJuziss6JKn53t6KuBoyEVm7
	 K2JCXaMr97sVWUt1U0i3ppsXGgtAQeti5QCYO53We82YU5atU4cxH6zqrXGFw5wtw0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723064;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0kK5ejr3ytXE8esSUQdsbQxwLiiZk+3dnbQf6yLiF6o=;
	b=cQBIcDW81kHfrbYAtK7nNyc2ndvwfhr3uDJEbN0okTCCXFcRFwkiIUdunjCSW+l7GBeX
	 kuZqQcyu37n6UBWpZ4/MMS1Hh/ktD0rFKLZLS8F/9Sgi7yG2kK5yeU48ZsLHyg6Pob77L
	 80tv1vbIy4jN9lW9dOwAEMPBAWqBHyTRlCY1Ab7UDuLi+boB6Zq8BpFKX1J1OGKHilE+s
	 BUFpfCgmKRWDkncjis7BxHuRLcyfOPIhgoK/WaLO72n7ZfOSPeoccdTVeuDGi3Farzd8H
	 sUid6WJW3SlGpfQ41Xo8PCGhsTVZ1fnNvg1y817uI1xYpzRrZmXmj2LuW4YOw/ckIqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hitmux.com;
	spf=pass smtp.mailfrom=hitmux.com;
	dkim=pass header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=O4+l0yfk;
	arc=none smtp.remote-ip=115.124.28.60
Received: from out28-60.mail.aliyun.com (out28-60.mail.aliyun.com [115.124.28.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC20606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hitmux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitmux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=O4+l0yfk
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798723053; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0kK5ejr3ytXE8esSUQdsbQxwLiiZk+3dnbQf6yLiF6o=;
	b=O4+l0yfk2a1Y17GCDiApMYob3WFqI2NThRrOKG7AzUc2t+BCIDOCitdd0l8EByPHsISSL8P/NomlVo7+pB1nwjIJ0+mL0ef6WoKUvoa5BHULy6Y3EeNPI2ksci+s1poR7zEqHitnPDS/mwRC3mN70+xlY2TdZjDjl7MheLVDomaDXJtS4OdigA4mUPNu+Cve4eMYoOwL/RdzGye0eTW+NvSzNU+8PJY3A1EF8CYcCt5Xpkhoqc9P9ULs8b4h0qQVMpZGSXNEeEFXYfhXaCsNanIEAdTq/L8kuHu65u4d9/6MqKYNIh6gcbIhbqpGSC6i3S3m3WF6J6muQPgXXdD9bQ==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2264544|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_news_journal|0.0430894-0.00606229-0.950848;FP=10745543822473752643|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=ck@hitmux.com;NM=1;PH=DS;RN=14;RT=14;SR=0;TI=SMTPD_---.kaY.iXy_1798723047;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kaY.iXy_1798723047 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 21:17:31 +0800
From: Cao Kai <ck@hitmux.com>
To: Dev Jain <dev.jain@arm.com>
Cc: Cao Kai <ck@hitmux.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Hui Zhu <zhuhui@kylinos.cn>,
	Hui Zhu <hui.zhu@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/compaction: skip no-op move_freelist_head() in fast_isolate_freepages()
Date: Thu, 31 Dec 2026 21:17:21 +0800
Message-ID: <20261231131723.567048-1-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <bfc75517-96a8-40ba-8e92-43086d9a6fde@arm.com>
References: <20261230123826.288731-1-ck@hitmux.com> <20261230123826.288731-2-ck@hitmux.com> <bfc75517-96a8-40ba-8e92-43086d9a6fde@arm.com>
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

Hi Dev,

Thanks for the review!

On 31/12/26, Dev Jain wrote:
> Makes sense to me. I think we should move the !list_entry_is_head()
> check into move_freelist_head() itself.

Good suggestion. I audited all callers: move_freelist_head() is static
and only called from fast_isolate_freepages(), while
move_freelist_tail() is only called from inside list_for_each_entry() in
fast_find_migrateblock() (so freepage can never be the list head there).

I will move !list_entry_is_head(freepage, freelist, buddy_list) into
move_freelist_head() in v2.

Best regards,
Cao Kai
