Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971859;
	b=clEDF9vGmY0mz7zo6DBmRrLI+VRghK4n+HcgNiRreKnavzp9f7ICf6lqm6/vEcc40AUq
	 6aOt0oSSY59LNTO228Kv0I8IF5JafdFETxxJE5c7siZewqSb9CW2YZSYvzfZW8oNOd0tL
	 gUb0KJ9NiySGe8V68G0eqb/mD4DAVA4smjosuyri7ypszrZXalcrkTRMnQ/4tcU1A56Bj
	 F9JoFh9AW3tMIbmzwYwRsyWyFXcMwq/futUKJNUF8YMLQdBx3sZUDeptsbjc2quOsj8m7
	 G4PqMxkqAadIbYzc7anRdG18UDJRfed/BsydgSX9dN1w/p/aieko3Oy6ggDldOUQTbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971859;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status;
	bh=pn6Ft+HLjmz7nUqucmPCArehI0MpI0CYw6EflORKEdI=;
	b=QQVJL4ODAVT+P9PtCRKGmFQY2ExgmY7ZuBvpow/Y7qHzUl1T5HOAkyLL8POe9tuXUx+f
	 uh0ug20GORx86v/DiihhqCHUArn7TvzyPW2wehN5Z1fs7e3xAWo4Whu1tKePWE4u6uySO
	 LEldcZSbjC+yfBEg35Ui5SisZO0+3IJ7v7T5oA5S3h8XF0XLGRqtZ6Baf8sTdcgUcAEig
	 8q+cCNdlVJpuSXVGsKJGPprJ3KY/43t3S46Ck4gEK61fD7j6xVlBH7F4v8EoTrV1ViPSP
	 dCawatvO4ISNZzq+HBnzj6+K9peiuRfSyvLGAvd5nHH8ofaC82z9dCmRr6AVHcaXSIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jmu.edu.cn;
	spf=pass smtp.mailfrom=jmu.edu.cn;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2E4606A6B1;
	Fri, 11 Dec 2026 06:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2E4606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jmu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jmu.edu.cn
Received: from Vostro-3710.lan (unknown [IPV6:240e:3bc:2e87:7d50:d6f3:9330:c5d5:9c1])
	by smtp.qiye.163.com (Hmail) with ESMTP id 708fb4c56;
	Fri, 11 Dec 2026 14:50:53 +0800 (GMT+08:00)
From: Chukun Pan <amadeus@jmu.edu.cn>
To: andrew@lunn.ch
Cc: SkyLake.Huang@mediatek.com,
	amadeus@jmu.edu.cn,
	daniel@makrotopia.org,
	davem@davemloft.net,
	dqfext@gmail.com,
	edumazet@kernel.org,
	hkallweit1@gmail.com,
	kuba@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com
Subject: Re: [PATCH net] net: phy: mtk-2p5ge: silent LED error in no pinctrl
Date: Fri, 11 Dec 2026 14:50:50 +0800
Message-Id: <20261211065050.742459-1-amadeus@jmu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2e6d45c3-7d5b-4f89-a69d-a1238e9ab733@lunn.ch>
References: <2e6d45c3-7d5b-4f89-a69d-a1238e9ab733@lunn.ch>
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
X-HM-Tid: 0aa263de751103a2kunm9058c0beae981
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSk0eVk0aQ04aGR1DTktDH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUgZGEFJHkNMQUwfTktBH00dSEFCSEhLQRhOH05BQh
	hKWVdZFhoPEhUdFFlBWU9LSFVCQklOS1VKS0tVSkJLQlkG

Hi,

> Doesn't this mean the DT blob is broken, declaring an LED without
> matching pinctl. So we do want the error, so that the broken DT blob
> gets fixed.

Conversely, if the LED pinctrl is not declared in the DT's phy node,
this error will occur [1]. So this error should be ignored when there
is no LED.

[1] https://github.com/openwrt/openwrt/pull/27275

Thanks,
Chukun
