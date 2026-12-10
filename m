Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906973;
	b=zkRxrhabF/2h1h+pzwfQFN/wBot8qsdzDcIj89KeJWGp1OjVH5cPLSpfV8yN6XzIhFrB
	 01tzjP6jnpPf6QDFn9Hntctvrt3TG4ijFg8PLdKbcnLlXy1pQV0O6FF6MqSR2TKr61qXY
	 UNMNlkQrJXfFxIyL3uUggeKgTMipfqavOtVbSVDsV+3GmG/K8OwLbL8Z3yohc88iFatTa
	 xO546PS1MYMEp4GGkWQImV42odiqoOcG+W6kwNUQgTvJ9cRIX5EJTXOtKs4G/bvoBe1yZ
	 Hy/rgXSrqwsl1NzijmNK31NVsuj6n6hka3tcd6ZbtXkBFEQF4HIoVcZWH9R03J9wbOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906973;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=jRY4Y1fSy6s0Gp6x4MCWJi00S9NYfASlEhtlywsJK5Y=;
	b=gB0/LSdElhbs9FPEjsb2x98geIM/Cz7ZyYlDzTjHIpo6nRNaJRA75n/0E4xFnCkl6gJR
	 9neOYWR9TgYLIvWJnQ0xp7iK3zBFKxThznAmlGLAmgYEdOL+5E721aU8WPDKIL2IuWrUg
	 9kC9Fgk/pEfCrCY1x1tRFystH/+m+jv+KPjA7lQd6cxnhAYylsKonFzYCMxdAI0bv3vn2
	 aNapPUPxtRrEr3qPxCBl/stjgs8ePedGCPjEy+knzJaYkA8UzLu7H7kW7SBAIG8MA9/dA
	 Z5uGDqqciEffa4mdpEoYq9ugsTiaBy6Nw5HpfGz2zWHEy2ZyePtJA756oHTjQjqEhtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=fu9F8UyH;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0736C606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0736C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=fu9F8UyH
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076b80d2;
	Thu, 10 Dec 2026 20:49:28 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ben.horgan@arm.com
Cc: james.morse@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm_mpam: Fix potential per-CPU memory leak on probe failure
Date: Thu, 10 Dec 2026 20:49:27 +0800
Message-ID: <20261210124927.180571-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <135c870a-813e-4d61-98b0-388988a6fa4c@arm.com>
References: <20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn> <fb3fb17f-efc5-40db-8b03-99f57f2dcd16@arm.com> <135c870a-813e-4d61-98b0-388988a6fa4c@arm.com>
Content-Type: text/plain; charset="us-ascii"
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
X-HM-Tid: 0aa26000638203a1kunm49474d7b93766
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHRoaVh5OSx4aSRlLGEoZHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=fu9F8UyHNaRnfCp0TbYnqlmt+mkxjJhRnWs2kMwCytUm3lJ5kwiRSVWlkRq8EOScMpSAaMn31KW//ni+tV+jEb42DrzHaezKxufT2Uap7JwwRK4ON7HQyIpAEpIq3gvukXW07C4Xb1Og36ozJgxHI8tynfsOHM0YFSj68nqzNJM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=jRY4Y1fSy6s0Gp6x4MCWJi00S9NYfASlEhtlywsJK5Y=;
	h=date:mime-version:subject:message-id:from;

Hi Ben,

Thanks for catching that. I missed the case where MPAM is disabled
but the driver stays bound. The devres cleanup in v2 won't run then.

Would it work to keep explicit per-CPU cleanup for mpam_disable()
and use the same helper on probe failure and teardown, clearing the
pointer after freeing it? If that matches what you had in mind,
I'll send v3 and drop the stable Cc.

Thanks,
Guangshuo
