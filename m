Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=2.58.53.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564275;
	b=cCTfQCFYxLjzJPahv5c15hQaRLf6VP4ravbKd0ZDB4F5pZnzc7MXeOtvQmn2DFw67Ap0
	 uCera2rJm7i4yOYofBOD9cPb5otK3HekQDenMkux5fGa7aUiQOvuv0Eiy4vcs3bAA4iLi
	 4At/ASU7LT6hiFYKc2AXGj2mVbKmSZA6xPkmlOS5MyU/i26e4NPdhajc3PXiYRQKAXgQs
	 uG0Vuve5C9+xUevxCPP86SHMJILgJ2Wn6xFHf8dqDBj3+/2lZD7V6pBCDc1WKeE8DFNSY
	 xAYpZOVfwE7gj3IqxRCkFmUBi+Tmn2YCJQtju4d0Fazs7NnXMvg7Yk3Q5WTz8ylFuJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564275;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 Message-ID;
	bh=kJEIDy5Ha1AP/ZdtocLmKrWZz3nFiuprK+oboq73GXk=;
	b=msdEXwecMgTQF4iqtdf6moNN1kgpHxjQQSOhGt/fX+zCj82SKCrUHUW3VbG8Pj+BlLRU
	 bcuIBJps1Ii0yi5b+Vu/lf4EtTh54+VFiWH9oZ9skYXLeqMLjrFTFLbwAzfLFbhSj7D66
	 eDlvdfK3UWUyCOTuPIw4nBhR1mTj+EDwPOO5z0hQxHA5IkWyE/4i/IE6J++76OEI942sS
	 AFI3UNJoio3k/FGtSXyTb+medDadR1c+61SGAPJRxJtiHq0Io6TUlkbKlCDBxAegdVIZ4
	 UsNO/ZOOZ3R1SCdJ58faz3EEHp38XMGtxhJ4T1R+fDbjBBg/XPbHFwIHSCA2/CVIRPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tioan.org;
	spf=pass smtp.mailfrom=tioan.org;
	dkim=pass header.d=tioan.org header.i=@tioan.org header.a=rsa-sha256 header.s=s202612 header.b=JXSxM6oe;
	arc=none smtp.remote-ip=2.58.53.33
Received: from sunni.dunwyn.xyz (sunni.dunwyn.xyz [2.58.53.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EE1606A31D;
	Fri, 18 Dec 2026 03:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28EE1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tioan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tioan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=tioan.org header.i=@tioan.org header.a=rsa-sha256 header.s=s202612 header.b=JXSxM6oe
DKIM-Signature: v=1; a=rsa-sha256; s=s202612; d=tioan.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1797564224; bh=kJEIDy5Ha1AP/ZdtocLmKrW
	Zz3nFiuprK+oboq73GXk=; b=JXSxM6oex/nXzDfn46pZFH47ZLksCIgsIC9A93RubNY1gFzh2+
	O7YpVInMiy1Zqza+K3iqZLM/k86nvXakimnJ1x2qhJC4wz5mIC4SVsKsL71rbwKaEsW8QFhwxLc
	9Ce9JjInPUkdWGj6AwyAWVdGPVFnNSi6tVCgawZ5o2vTmp4v34BTq1V6K+vims3ZagpT+ysCYsN
	KZ3I+LV7nZFkrbRUeLt7lyG8wsWYFik2IqFV79llt/sB5Ayqewon77LMXNh8UGoNVjx1IuYDk5F
	7Jq/yj0GXLK9r86ONqEVGop5yUwynGjqpoa+JE9mCc8KDRj2cZGYrTpeR+XhRQlcdqX37rff/bQ
	jdcU4TWdLDtddsI2AWe6yAjN8bPFzw791LWYOsUcHBYcH4OSirpPhj/9QQCm2KF7qe5cUvrH/eL
	768NyVJ/rJpCrY5/xjmMgyFgi5h8Sm6ySuQSe3fUxD3udsWuydfPdscQk4FmP0bdfAMwrv662uf
	EvD2UNpCU4yC;
From: Mattheus Happe <mail@tioan.org>
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, mmyangfl@gmail.com,
 horms@kernel.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, david.laight.linux@gmail.com, ming.xu@motor-comm.com,
 xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com,
 sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com
Subject: Re: [PATCH net-next v19 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
In-Reply-To: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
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
Date: Fri, 18 Dec 2026 04:23:38 +0100
Message-ID: <6dfca8b263e042cf85f444bbbe3c0a13@tioan.org>

Hi Kyle,

thank you for adding the MTU ops in v19. I tried them on a GL.iNet
GL-BE14000 (YT9224): the MTU part of this patch (.port_max_mtu,
yt922x_dsa_port_change_mtu and the register defines), applied verbatim
on top of the older YT922x driver that OpenWrt carries (Linux 6.18.64).
I did not test the rest of v19.

.port_max_mtu works: lan2 to lan5 and sfp report maxmtu 9190.

yt922x_dsa_port_change_mtu() rejects almost every value, though:
- It returns -EINVAL unless frame_size is a multiple of 1024 and at
  least 2048. For a user port frame_size is mtu + 18, so 1500 (1518) and
  1508 (1526) are both refused. Only 2030, 3054, ... would pass; the CPU
  port (+8) would need 2022, 3046, ..., so the two never agree.
- dsa_user_create() calls change_mtu(ETH_DATA_LEN) for every port, so
  each boot logs "nonfatal error -22 setting MTU to 1500 on port N" for
  all ports, the CPU port included.
- "ip link set lan2 mtu 1508" fails with "Invalid argument". That rules
  out PPPoE with an MTU of 1500 (RFC 4638), which needs 1508 on the
  port.

The limit is also shared (JUMBO_CTRL, the GMAC global field), so writing
it from one port changes it for all GMAC ports.

Could change_mtu behave like yt921x, where the limit stays at the reset
default (9216 here, which is what I read back after boot) and the
callback only validates the value? If the 1024 granularity is real
hardware behaviour, rounding frame_size up and never lowering the shared
limit would also work.

Thanks,
Mattheus
