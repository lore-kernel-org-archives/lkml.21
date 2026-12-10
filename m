Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907044;
	b=vGNQzggnfjd2SKIrsCgPvr3KIg7DbB0m+2JWF+qXIM6WfRryebLRTnrK1Q80N3eCqkSU
	 aDHnDL3YZI1yT6HTPNHfmFcLhp8XHwna+oupp398ZkzJJt0hrMrt3rZbTbQ43wdfy1SPb
	 jyQSdYEjAAG9l55fOeYKLFfpHCnVUiGhTNcK+bm8FGqcsda5g2dg42DTnO5yBnYi0nerz
	 q5Ad0DpOlaLi1mYuT0FH+7xjpJhhs/DpNDud3eItjOIUAGKbe6DS0ynpiOePmmFEyT6zn
	 h7SX7osKfLeXJ51TGQvC+vPm/jATSfItwi298S7JSH5igDd/7o8LDIEG7fB9axs6IWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907044;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=Ip/E7qWVGv+VbsCrsu3K/TNzLjh9vpsppDeIn6A9oFY=;
	b=d5OskpN4T8fNPA2+6Oe19nykicOgfm2o0v2nR/UaALN9wnNoDyvvkfZ9K6Ah+BX91air
	 /7Uc2WvyxkdK8S3JZC77M23YdAv76+gfWU5pxtOmTID+IWzaiC9u0loEMJSO7H3rPCYwL
	 d/x377CwrM6hqCpMLe5ZjFr9k4AsGYWzB2VE66zTIvMMMtAbH9yUIKcsLTF7+aGQ5lDfG
	 3amohlLgsvwHBY24ZulbndX2uGgN32O2+s5cn52p0plR+6LcAXgPp8ZU5tHFhGoIJI2Uw
	 os9yM2GNGLyp8mKIkYfNDV8LvM0YP3ZixNi8NOSvQi1eywTG61X12y+8JBIbw004DYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PZWTorfZ;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C819606A32E;
	Thu, 10 Dec 2026 12:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C819606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PZWTorfZ
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076bf72f;
	Thu, 10 Dec 2026 20:50:38 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: nbd@nbd.name,
	lorenzo@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net] net: ethernet: mtk_eth_soc: Fix potential PPE hash table leak
Date: Thu, 10 Dec 2026 20:50:37 +0800
Message-ID: <20261210125037.180743-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179449213543.2168702.9560735261651362363@kernel.org>
References: <20261112-88a3a7ff32-net-mtk@mail.sdu.edu.cn> <179449213543.2168702.9560735261651362363@kernel.org>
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
X-HM-Tid: 0aa2600177ef03a1kunm0d611b8a93863
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSE4fVklDH0tLTExDTx9DSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=PZWTorfZSbWa+SQ86I7doLfLdmMYNVgiz2ga1n6foIRLeTlVS+0ET4BSymYWVQ7o5w+U1FUZRxH7PxxGDDh0Jf0KZr/VL8WpIEkseLlilJGCk58zvfSxaUWSYd8oe06m2QMEv5QEpmvW+tOSdzfjo+7GO003Vl8r/+fVvC3SOgE=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=Ip/E7qWVGv+VbsCrsu3K/TNzLjh9vpsppDeIn6A9oFY=;
	h=date:mime-version:subject:message-id:from;

Hi,

Sorry, I don't have access to a MediaTek board with this Ethernet
controller, so I haven't tested this patch on hardware.

Thanks,
Guangshuo
