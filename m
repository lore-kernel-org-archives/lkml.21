Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862881;
	b=IcF05cAoIqa92276rpnzoI+y3/hQUtufOV0JiOQcr985hnB4gWjXW5uV8EUYuspK9bfB
	 zhgymxvpo5Wu4/AsLq/s98Iyy/nZ6WNnhOSh9i7O8MQQrUO49OdD7AeGCq5vafF7SF5uV
	 7PqGPifXvxYL+4VZrfSJkhy8MA5eozHVOKkoN7FIRx/leTHH9migw2Y1/SGcpQJ8NGZgZ
	 ZUKQfCRmQmvrX6xSCKJYhFTHnlKWdAb6d1GTj1RwU26yJEcvuTm9yxPhOUN9LRm3v5zMV
	 zUgKf2gl4CyUqcE9SM78AVveMSWkutv9S9HViWFaCqpNESG/KUvm0UCndiNAiaB76YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862881;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=pR6uL00irN0P/qYViO46HzxVK2aWcEMH9LkAg6jB76Y=;
	b=oFvByoC9t2OXvbV9m8YJPyngAA7eKRrr1EQIEg2qd3Y4fycB9bJ0eudg/3QdP0JuA6rE
	 AQMwFz+5oKhN9INI961oXiDM6dgMv3ucU8Z6iWcu4oiPu9ZPF9KzcuEhQE1MDv3n8bRtJ
	 YxhDeV1luNYUgDt4jBGZ9924jUawo/SGO8PU+/rhTr+qQdc504CtsXwsITl/lEGSDv2vC
	 If985QsohfMcW4/DUbcUQh6OBAEaQVZAOK8ARdftIUn/VbPZCurqxP8hUE9xtPm5Jb0+o
	 YzxS91lsPICZM+BjX3JfvxhtWllZL03ZP2SzazV3hWc37vBMKORtEtqYOHRfRTjokyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=MDv3pUX6;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185C2606A31A;
	Thu, 10 Dec 2026 00:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 185C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=MDv3pUX6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796862879;
	bh=pR6uL00irN0P/qYViO46HzxVK2aWcEMH9LkAg6jB76Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MDv3pUX6UsGdevwD7vRwbQKsgbhW4IB3mf9ery5SUZJwFpl3iOzb1wc1PCTG4Egq/
	 WO6y1WItnwWOiRJFay6PnoiGiLRwyMxj90qZDm3XnE+VPhnmHAh7WWmyA3p/xlqCN+
	 g/SDwAWDPKZY9VB5aAZN8tL6EstiyTy+7/lSGaAdYa3QJ84rVVMfJwVUNsG6RNnuAn
	 66yqGKX1qRrV7KSquGwJjzgnoQ5GO1CA9nbJBG0/MxJBumSMZ8AM454671kU6bxJFm
	 0VpEnjkWR2e5AkW1GCpeyXGfMeDGoYXgU2kQrWofHBLQkLbbE3tp8hoMZC3xrAlS11
	 urg0JEl5amYBg==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 391B86017F;
	Thu, 10 Dec 2026 08:34:37 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Jammy Huang <jammy_huang@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260723-upstream_g6_dts_uart-v2-1-4951ae6b4ac4@aspeedtech.com>
References: <20260723-upstream_g6_dts_uart-v2-1-4951ae6b4ac4@aspeedtech.com>
Subject: Re: [PATCH v2] ARM: dts: aspeed: g6: Add missing uart nodes
Message-Id: <179686287718.2075584.716685275384052627.b4-ty@b4>
Date: Thu, 10 Dec 2026 11:04:37 +1030
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Thu, 23 Jul 2026 11:48:34 +0800, Jammy Huang wrote:
> Add nodes for uart10/11/12/13.

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

