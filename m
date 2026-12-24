Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121940;
	b=rgVnVWpBO0mWR86zxsZ2rVK3lRxG6bdMek7cY7EI1VX2eQQkZZSC9hl8+bNFEQo7L7BP
	 INdKVMirmPqc6tz0OUAvAE2gmv8YKe3p1p2GuHXcJSjWgr6IEsgIM7aWBMlXseAzIUGYL
	 0g+8+RI8Ouy0m7RrAT3fSsFeD667a3spB0R5TuRjdB2krXaw9SHPoA61dz4WE6BHCUSQ6
	 ycbv89O7OPOUZ0Rd7yvxB3fCm6rXMBTOeh8s7dR94EbEM2jVbJEtGE8EBoNj6EJtKwXOi
	 hKSrJWTQPgQXywUMOv5u0V5y8elsI1Ph9xtCva134axJDoBOiH5LAPyX9vqmygYjorA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121940;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=3M6KnHXeKmNn0jcPshbtE06d6QocgODBgSKaKgtzwks=;
	b=bADI2QR3AJROsTogrY83YZXDjg9+oolqkgSGxESI914/sclQYvlwmzZaP2SDsnfiKPz9
	 Tzzg47L+XvXm4xn+kDE/ylk1Fw2A5KobrLzHEJWcL+4PjrMH21KYCo04fzbVPrwP8AR3P
	 +y0g4yck++2OaHHkTE2/iz9FSvs0FXhlBYKHJvPfGmYaUyMsi5cLoqzlunrYCpS3tL5tB
	 4tkheAWp8xkt6n3uLa0WP9ftaO44helOhnK74lExZRASpOFOyb8aCo0BEu7cY3WWRpeet
	 obCMSnMQ4ze+d3nxnjS9z2G/rZ8laht0VEOC7yiRS3ySSCWNCupwI2vzt9psyEueXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=exStWpjt;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388A6606A69A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 388A6606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=exStWpjt
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 722463e93;
	Thu, 24 Dec 2026 22:18:55 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: afd@ti.com
Cc: radu@rendec.net,
	tglx@kernel.org,
	nm@ti.com,
	kristo@kernel.org,
	ssantosh@kernel.org,
	hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org,
	maz@kernel.org,
	ioana.ciornei@nxp.com,
	alexander.stein@ew.tq-group.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH 2/3] irqchip/ti-sci-intr: Remove the interrupt domain on unbind
Date: Thu, 24 Dec 2026 22:18:54 +0800
Message-ID: <20261224141854.1265683-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <48cd4ebb-ed92-4c67-9c1c-65a38ffe34e4@ti.com>
References: <20261128-f81b700d6c-u38-0@mail.sdu.edu.cn> <20261128-f81b700d6c-u38-2@mail.sdu.edu.cn> <48cd4ebb-ed92-4c67-9c1c-65a38ffe34e4@ti.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a86b516003a1kunmbd929e5f1d69d3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQ0lDVktKQkIfSRlLSklCSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=exStWpjtux6H3yZK50uyAfPWaXcMkz48QS352yLvL441KiSouCvSipdOfTkVuaEVMYlSL53OZl4j9tMtAXvPR4J0nnQU4eU6mv1Slp9Yek2lDmfUOriPp9kimc88MMgSpcHtO4OSWk3TURF8xA+SWZyRFbYO7eteXG1ak6f5oKM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=3M6KnHXeKmNn0jcPshbtE06d6QocgODBgSKaKgtzwks=;
	h=date:mime-version:subject:message-id:from;

Hi Andrew,

On Thu, Dec 03, 2026 at 10:32:09AM -0600, Andrew Davis wrote:
> The domain is setup with `irq_domain_create_hierarchy()`, which is just a wrapper
> around `irq_domain_instantiate()` which already has a devm_ version, maybe we
> could use a devm_ version of the create hierarchy wrapper too.
>
> Although `devm_irq_domain_instantiate()` probably causes the same issue that Radu
> pointed out that it leads to most users not properly iterating through the mappings
> to remove them first.

Right, irq_domain_remove() alone still triggers the non-empty
revmap_tree warning and leaves any active mappings behind.

In v2 I added a .remove() callback in irq-ti-sci-intr that disposes of
tracked virq mappings via irq_dispose_mapping() before calling
irq_domain_remove().

Best regards,
Guangshuo
