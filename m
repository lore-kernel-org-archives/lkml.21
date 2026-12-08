Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695836;
	b=gXguELLa4YZsAS9RPPzXJXQtd7Pct2UvOC7FeRoBMLFDeDrkq5o1yycLqAUkdu37jxw0
	 FDXqMJmThHBAVaQ41NiESuQEtCqostyFrlQfCcmEeU/zCKcJ1wanR555g8KWQWbcKSGbW
	 bkQOW5krwIvgDkuUim14Li6j+Dq/y/lMLl4uh6LEn9QvuSwiPFA1c1ZQl7tbd2qf08R1W
	 Wm+uUaGdIxZayDX6hnRguEyAdMIxwbYSXyeJAKI2B9ZGoQYxXIo+4pRQ7lVGpfoa1edjm
	 GZ0T7skWJT/y2DD8AY6CMhTyfD7ApPn6nNP59h44ylM1PQdrE4XHvwDjIJdqP19cwEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695836;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Fw2cEvWdAmsW9of+W5XHAN8cmbHxJlpnVnztMge9OuE=;
	b=D56ERgRvnV/dwjvIu7HX5iVueUoHDi6vi+/S9sfQFUmaf/BU/k+aMFpc2YWPgHbdgkGB
	 KnphncXUpDcwIPI2kj7EzLfs3QvWqFjnte5YqSDfAnHPFBBLzVIAT23lkCwaDgti1QzqP
	 WoWtnVy9r1OdYIUZU8AUARWwRiBtXFUz82JDt7BTVerOqp5+mTH5Fz0Vgm2/NUoXlZgkx
	 /QEzbZSJX96O5RnUAmdpEgCe4E4vN4lKwC3CtlT4AD8TG8rFQffhcbzBa4jVaTgcgj2vx
	 VZyzuFwzHTLMgHJOK6vFIhUUI+KSrTJpk8ovexlrxpqA2iaC4iYc1hmnM2G3TngwGpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73211606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73211606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jk2Vd3jKKzv9WT;
	Tue,  8 Dec 2026 10:10:17 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jk2Vc5S2Szv9WT;
	Tue,  8 Dec 2026 10:10:16 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 79884300D1E7;
	Tue,  8 Dec 2026 10:08:42 +0800 (CST)
Received: from [127.0.1.1] (172.25.64.90) by cncheex04.Hygon.cn
 (172.23.18.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Tue, 8 Dec
 2026 10:10:17 +0800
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
Subject: Re: [PATCH v7] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
In-Reply-To: <67d6514f-13c0-4dab-82b2-58fb2c04d71e@kernel.org>
References: <20261205103115.2552729-1-qiuzhiteng@hygon.cn>
    <67d6514f-13c0-4dab-82b2-58fb2c04d71e@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Date: Tue, 8 Dec 2026 10:10:10 +0800
Message-ID: <179669581073.2828982.9745832182930029527@hygon.cn>
X-ClientProxiedBy: cncheex06.Hygon.cn (172.23.18.116) To cncheex04.Hygon.cn
 (172.23.18.114)

> We'll soon have try_to_unmap_flush_pending():

Thanks, David. Once the helper is in the tree I rebase onto, I'll use
it in folio_migrate_ttu_flags() and drop the local #ifdef.

Thanks,
Zhiteng

