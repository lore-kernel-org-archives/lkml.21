Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452145;
	b=gyOi93f8D32UB160sQobEu9pt7cULHUiDK1o1FzuTaNjvQrxrKzPG2AsXOkUqpcqk7Pe
	 kP3seljsGg0taLeiDtDE0rXHi9TvITkdgvvDl2bzf3VtQcLOeWgKRDYCYrhlPVP2yfnOx
	 RsDphnCMU0xkCUvoLbbs61mT+3v4pRww61CCN9jg1X9Hec+fMMVnP3zmWC7zSUYN0N9I4
	 Sw8DR2voC2nv1iOuh9nIW4VjrTSiZpjnrM+WwcYHGLl/gJ980F8c/ndlb+IQ9RjAoSBUO
	 iKLLA7rHLiZ4pRTMGFSGJUI1XVedYUXtKqtjvdEai+Il72zes4LCuUhf40Ohpj8pbag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452145;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=9we/a52rLkmmN867bQ7338QquZqHsL51E6kJhzOqAfc=;
	b=GjoBPVypKi9X82glUzAlcL0Wkyuq+g8Cx7UEU/9KKdOwdYlJUwzY5/f8HrXfmNKLbsVE
	 AlA/TKvcfG6slQr77mYSX8TPumMIcSZYhrqSArxXdY/pJ10+vifm3XMbpwcET4g1DyNs6
	 ZILNu2uvJpPiykOSJazfOkjA45tKH7nMgdNv0EljBrzgyamAUG+g6AM2e9l8vSJH3ikvs
	 nmERkpz+egpyDwVPQ621UkupLE4J7hCNPcZ+vI67J5nDECPTrg1HlHalQRK3eu3nHSwEI
	 NsNpu3ixVPLB9fX49xkY9zJYAshgvT+oxKHz2D+GxhgiKY8d9uwJs2S6ciM88AcKLQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B855606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B855606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jhJNK0Z75zVcB6;
	Sat,  5 Dec 2026 14:28:49 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jhJNG73LJzVcB6;
	Sat,  5 Dec 2026 14:28:46 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 465F2E515;
	Sat,  5 Dec 2026 14:28:46 +0800 (CST)
Received: from qiuzhiteng-2U-Workstation.hygon.cn (172.25.64.90) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Sat, 5 Dec 2026 14:28:46 +0800
From: Zhiteng Qiu <qiuzhiteng@hygon.cn>
To: "David Hildenbrand (Arm)" <david@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>, Ying Huang
	<ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost
	<matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul
 Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, Alistair Popple
	<apopple@nvidia.com>, Xin Hao <xhao@linux.alibaba.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, Yuan Zhong <zhongyuan@hygon.cn>, Shifei Ge
	<geshifei@hygon.cn>, Jianyong Wu <wujianyong@hygon.cn>, Shijie Huang
	<huangsj@hygon.cn>, Yibin Liu <liuyibin@hygon.cn>, Fengyu Wang
	<wangfengyu@hygon.cn>, <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v5] mm/migrate: don't batch the TLB flush when there is nothing to batch
Date: Sat, 5 Dec 2026 14:28:41 +0800
Message-ID: <20261205062841.2517340-1-qiuzhiteng@hygon.cn>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <786ba304-29b6-43ed-8bcf-aefcbaa001a9@kernel.org>
References: <20261203181741.2318590-1-qiuzhiteng@hygon.cn> <786ba304-29b6-43ed-8bcf-aefcbaa001a9@kernel.org>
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
Content-Type: text/plain
X-ClientProxiedBy: cncheex05.Hygon.cn (172.23.18.115) To cncheex04.Hygon.cn
 (172.23.18.114)

Hi David,

> Two tabs please.

I've changed the continuation lines in folio_migrate_ttu_flags() to
use two tabs in v6.

> Curious ... why do we even have to unmap if ... already unmapped? :)

We already skip try_to_migrate() if the source is unmapped when we
check it under the folio lock.  An unmapped page-cache folio can still
need to migrate, e.g. during compaction.  migrate_folio_unmap() also
locks the source, checks writeback and locks the destination.  On
success it records the migration state in the destination and leaves
both folios locked for the move.  FOLIO_WAS_MAPPED stays clear in
this case, so the move also skips remove_migration_ptes().

The unlocked folio_mapped() check you quoted in v5 was only there to
predict whether the folio would queue a flush.  A fault can map a
page-cache folio between that check and the lock, and writeback can
stop the unmap of a folio that looked mapped.  In v6 I've dropped
that check and use current->tlb_ubc.flush_required to decide whether
the tail can share a pending flush.

Thanks,
Zhiteng

