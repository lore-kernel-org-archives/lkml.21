Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121943;
	b=hX7H+e0v84rNgv0Rtw0dumQM4RTnjus87e68/qNujO+6KnNmZ23oki2qGvMbeEfjKiPJ
	 lIL9ScqfsIqRUGdmiGpxYDbEKiDI/poNSQOnT1w/gR3eOuWYatHWtz9qsx+XsYarBTZI9
	 UEdrqckYq2XsuMV6T3IXaCYcxM5ndx1UmKZra0Mr0uuzDPKZHXMqFlUknkBBzY8knpVt+
	 8TLxRHSSXrTIzxJq18kdlh3erdNBxOsOnRtZ93UY+E3CV4+1O7W9Z/qqWZ7hEgtyvIaQB
	 heh8RQBp/E2l8rB2CVI5jYps77nytWuNqYzH5/Eh9J39G+eTbdjzlfG4OEGbFXxqOMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121943;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=lNUnGPN/t6Xm8xvx5xSEX1lu84tbyuK5icQd6F/lK68=;
	b=hLBqjnm38x9xJy9u8X5XVC18vcG44aoqHZ7PhnhPxssYJqYLFlesNl+lSYMYrS6t+Nf0
	 Io7tmFZjDSS9J/puXmCGQban9F3DreumI+NxjzDNPrZbumL+SPHWVIjuLxgKELTlaiuc/
	 Nb4ewa+4mLYMSoxwecnCmFa8SPt38U6gcIZXG7Seyv/+Yed5pnMKGkqD3OSs8psDF29N6
	 oX4MXDjR//6E+c53EKNRtxCxAclo+NcKVnjoRjVlNlkrASrVgoBz9NC5r2Vuc2nGc1t6r
	 iOYdFueicgT2Zk5Dcl/rmSaU/jHIVlj3/yXxfLTRV9PWkRKT9nFu44vEoIJCqVfsNBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=O7l6K14c;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B084606A6B3
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B084606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=O7l6K14c
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 722463e77;
	Thu, 24 Dec 2026 22:18:51 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: radu@rendec.net
Cc: tglx@kernel.org,
	nm@ti.com,
	kristo@kernel.org,
	ssantosh@kernel.org,
	hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org,
	afd@ti.com,
	maz@kernel.org,
	ioana.ciornei@nxp.com,
	alexander.stein@ew.tq-group.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH 0/3] irqchip: Remove interrupt domains on driver teardown
Date: Thu, 24 Dec 2026 22:18:51 +0800
Message-ID: <20261224141851.1265657-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <c3d6cdb5b17436413ee894bb109dca5b776c7684.camel@rendec.net>
References: <20261128-f81b700d6c-u38-0@mail.sdu.edu.cn> <c3d6cdb5b17436413ee894bb109dca5b776c7684.camel@rendec.net>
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
X-HM-Tid: 0aa2a86b445e03a1kunm11782b481d69c8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHk5NVksYGUJLH01KHUMaS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=O7l6K14czmOXN0dc7ui2iamcIDIIECPTWvtkGZDfB4h+CWADX9hpjWhXRpZrZSF8f0CVQupkNcn1swNNeR/T3FQnhLpcP2P3IV82bo5JjH8CSgeKQ2EgPg9I37e/kLqFTTz2dMH9uo47vbHJt6+tdw+OFXT1/qcWeXbRVmKqjXw=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=lNUnGPN/t6Xm8xvx5xSEX1lu84tbyuK5icQd6F/lK68=;
	h=date:mime-version:subject:message-id:from;

Hi Radu,

On Sat, Nov 28, 2026 at 04:36:52PM -0500, Radu Rendec wrote:
> For irq-ls-extirq.c and irq-uniphier-aidet.c, I think the more
> reasonable fix is to disable unbinding by setting .suppress_bind_attrs
> to true in the driver structure. devm handling still makes sense for
> the reset of the probe function, for rollback on the failure paths; but
> the domain is created last and there's nothing else that can fail after
> that, so there's no need to ever remove it at probe time.
>
> For irq-ti-sci-intr.c, things are different because it's defined as
> tristate in Kconfig, so it can be unloaded. I would do something
> similar to what drivers/irqchip/irq-ts4800.c does in its remove
> function: iterate through the mappings and explicitly remove them,
> before calling irq_domain_remove().

Thanks for the thorough review and explanation.

I have sent a v2 following your suggestions:
- for irq-ls-extirq and irq-uniphier-aidet, set .suppress_bind_attrs =
  true on both built-in platform drivers;
- for irq-ti-sci-intr, since its hierarchical domain is created as a
  tree domain (size = 0) for arbitrary router input numbers rather than
  a fixed linear range, track allocated virqs in an XArray and dispose
  of any remaining mappings via irq_dispose_mapping() in .remove()
  before calling irq_domain_remove().

Best regards,
Guangshuo
