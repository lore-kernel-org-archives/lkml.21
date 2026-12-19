Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695169;
	b=xwNAMMp3lvHnQaJEppFMjmsVqyDfZTgvAc0S9NVfwpRyCN0/m6NCkZoJvhzA6ZIw1pvL
	 nFoPmw0TLBlGYxhEkc1r43p1o9VE8a2PQk8xYo5bDMr4R5CPf0Vo0NPR5UtmZusYRBX4s
	 GsAT3Ua0AaE2qhzwdB1EZ/jsg3EqHvl4puvys/Q3jZCIzo0GerdmHB8jNCHj8GNSmtJUI
	 rSCmvmou0c3W0ijDbykhN/IqakzQ/6nEm1RsuUXdLL37PIRe33BEJKO6+Cg1p/cDVGFlu
	 2/Dr40QWM+HE8hCJ8huwGGjI02Th0yQLpghUqPdtTgbKXgM2rZhoy8TH7+esq6Rgrig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695169;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:Mime-Version:References:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-Original-From:From:
	 Date:Message-Id:X-Lms-Return-Path:To:Cc:Subject;
	bh=pPU/Mwapr2l6bJDI5O21c04YwswjwzbQc5CjrctOuNo=;
	b=EtreeOyMW1g1afzJs4i6d6iavwarwqf+qzlRIJJDO4ceV29p/0WDtuxAI4WbCPmn7Jez
	 Cor5AEXS2v87hHRFAHDETamTG02tuehPQEsOvBuPgF8jSwiiic4P+zNgUyE+mO8KsHXHm
	 1va+hKAvAr8L37o28dHH7T0mE6w7KYjMnkHnHNKdAThGP/FCiTiJciRQonE4aulFKCVSr
	 DdybQdz+5AOzKRvijnOFSxDB2ITkWTpFb+PZ7fQ7MaLYCRBbfmxXnH5ASbXuUdWMxZKkX
	 Cl9R/l7jaEzm+5IAdspwV3IFRpXQN7zZdsXObXqLtgFWdwQVtvwtH+5WBffVsDnlM8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="ee/VCINd";
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51023606A6AB
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51023606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ee/VCINd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797695163; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=pPU/Mwapr2l6bJDI5O21c04YwswjwzbQc5CjrctOuNo=;
 b=ee/VCINdmJ0Z+Iwu3mQbmPY3hoNibclMBV1WgHqd2rRndLtfd8XUslmwctgxgkezz3NXfg
 4NaOPcfYBhp8x/VsKWUjEN/k/Bys0Us7rV/loR+hQF/aT7rAxzNIS1EpOOTahDl1iJ97it
 tMUyj3xpw/xkjBtYiSEhK10QWpMQXgTh2augKRzHzOPuNMRk7ISrgPYTxA2qQhFfOnrJnt
 gFAOjrVrwa3RZVvUTuBOo8WHrfvAiugQdZ4g9RWO/78EIkV/7w1S+yEpmzxAmjDzrXtLzx
 v3BhE6q5cqqVrw9nAIMC3LwzifqTrFK8JBEHUacIPM2Xv6lTZQuw7gAIXf5OXQ==
In-Reply-To: <179759216201.453210.8816161408135261612.b4-reply@b4>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com> <20261216084713.3037720-3-liuxiang.277@bytedance.com> <179759216201.453210.8816161408135261612.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.20.1
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Date: Sat, 19 Dec 2026 23:45:43 +0800
Message-Id: <20261219154543.3493735-1-liuxiang.277@bytedance.com>
X-Lms-Return-Path: <lba+26b26a6b9+a76045+vger.kernel.org+liuxiang.277@bytedance.com>
To: "Aveline Noir" <jm5905938@gmail.com>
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
	"Sashiko" <sashiko-bot@kernel.org>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 2/2] mm/mglru: cap priority in lruvec_is_reclaimable()

Hi Aveline,

On Fri, 18 Dec 2026 22:09:22 +1100 Aveline Noir wrote:
> v2 2/3 had Fixes: 30d77b7eef01 before it was squashed into this
> patch. Should it be kept here too?

Thanks for the review and the Reviewed-by tags on both patches!

7348cc91821b is the earliest root-cause commit (and an ancestor of
30d77b7eef01), so keeping Fixes: 7348cc91821b alone should already cover
it.  That said, since this patch also removes the ineffective
set_initial_priority() call added by 30d77b7eef01, I'm also fine with
including Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection
calculation") if Andrew prefers when applying.

Thanks,
Xiang
