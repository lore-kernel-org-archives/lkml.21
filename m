Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=2.58.53.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935740;
	b=B+OM6hhaCSwrFBoi+M/Kx9w6l93kA7KilZHzCh+ZufoAItesMHZHV7307KoQBdZKIdMZ
	 bZZEL8o4lh/ZGHwokwlOGMDZg9mN48RZATYOMYaf3/UGNL1TlPKmlP4gb0o4rOk0xUcgr
	 n1zy8mBL5vIICANO9xTrf2i05wdjl3PiYsWp1lBQMm13/hX+/15yeUHRv/N8WtFl6tBIm
	 RTvheqISWJ7NsIYoyTqcBbJ+wcTrDaCYMsF2L0u/Du+Y2eC151wURe++G/LmKmezaR4nH
	 ysBSX+ffEvnEkocchvJo/rxIDRT8J+QxWjNgD4if7LDZ2JGq3GkRJDkCyJ+GiJQwzuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935740;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ohfAIzPJO/C3czPyQU8Ev501IJ7kuzR0dfdlVvg7760=;
	b=une7WhvXAmJz+sOaRezj717v0dhY5ZR9LJyw82we0qkOQA2ScKxRoeI1qhocjfLy6vL0
	 8OwH/7rs3Rm8bJZoHWK7sIBGDwZMM1mxMuLFPAUcpYLcbLwO4VbpnESllXGtKILYntvaf
	 0p5wXmwVLChZLt6rwvw6GLuhyRQ0wRL8KdgWSstCMNMJbmb+2yMbTvlTvUX9MXESsv7qd
	 BcANoxfUCFNdFJUU0J5/aUMIy7TNs3T0rF/Tsqtd1LusKxqLiLDcRgRjg+ZMvifgvla1u
	 mNaunm8mZeTJIX7Is9RnJpSaWXU8slr4cFSsYHCBafxbpWzfi/DluhBLsKD9OOu/QYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tioan.org;
	spf=pass smtp.mailfrom=tioan.org;
	dkim=pass header.d=tioan.org header.i=@tioan.org header.a=rsa-sha256 header.s=s202612 header.b=OUmPocQd;
	arc=none smtp.remote-ip=2.58.53.33
Received: from sunni.dunwyn.xyz (sunni.dunwyn.xyz [2.58.53.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231DD606A31A;
	Tue, 22 Dec 2026 10:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 231DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tioan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tioan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=tioan.org header.i=@tioan.org header.a=rsa-sha256 header.s=s202612 header.b=OUmPocQd
DKIM-Signature: v=1; a=rsa-sha256; s=s202612; d=tioan.org; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1797935687; bh=ohfAIzPJO/C3czPyQU8Ev50
	1IJ7kuzR0dfdlVvg7760=; b=OUmPocQd2qYvzesIuCnkrkKbiCO4Do8vbVNYCuUum9fzz51AQB
	5/p/bozQdb6M+7xX7JEhBi50KhDFiyAz+hPAH+QByLDcJ8PvEO4MLujJ4YEofTbj4k38EZrwfrN
	rRx0mSFUldISZY7Ny88RThl9Xew5YSos89sXfQGErC5MpRXoztWeE2GlQJSn36PBIwnUOOIAjMR
	vbG5ccwyxZDY2AaY8bBbOolHbcGciUik5dtPp+0iafZ/mJUUmDn2ZTvly4KUxwyqhACx03Ry488
	H4LqnPADu7Xe6QGBEAifuTp64mU+oHAjKsnkKw28tJJPyatOOWwgQULgcc0RyvgM440p99/iQqL
	QubTJ41nz0IGCk9k9SWIy0J2alo896XfdVlYzgL/MWQ12sExVA4WJ4nS6ZITE7qSuyA7cBn3KkQ
	T8JgA97UtSuaALL1BUUEAyq/j72gxMhaK6IwOad89n1AMAikKGmnjF5G9ZaKM9p1poqNpo1P9Uq
	s4iP86oWIB/E;
From: "tioan" <mail@tioan.org>
To: "Kyle Switch" <kyle.switch@motor-comm.com>, <andrew@lunn.ch>,
 <olteanv@gmail.com>, <davem@davemloft.net>, <edumazet@google.com>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <mmyangfl@gmail.com>,
 <horms@kernel.org>, <linux@armlinux.org.uk>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Cc: <devicetree@vger.kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <david.laight.linux@gmail.com>, <ming.xu@motor-comm.com>,
 <xiaolin.xu@motor-comm.com>, <jianmin.wang@motor-comm.com>,
 <wei.zhang@gl-inet.com>, <sijia.huang@gl-inet.com>, <robh@kernel.org>,
 <willemb@google.com>
Subject: Re: [PATCH v20 net-next 5/5] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
Message-ID: <mxykhjb1.e6e31a9c-3ffc-45fc-885e-2bd8e86bade4@tioan.org>
In-Reply-To: <20261222071251.3430711-6-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
 <20261222071251.3430711-6-kyle.switch@motor-comm.com>
Date: Tue, 22 Dec 2026 10:34:47 +0000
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

Hi Kyle,

thanks for v20. I tested the MTU part on a GL-BE14000 (YT9224, CPU port
on SerDes 1): I copied yt922x_dsa_port_change_mtu(), .port_max_mtu and
the register defines from this patch into OpenWrt's YT922x driver
(kernel 6.18.64). I did not test the rest of the series.

It works now:
- no "nonfatal error" lines at boot any more
- lan2-lan5 and sfp report maxmtu 9190
- "ip link set lan2 mtu 1508" succeeds, and 1508 byte packets pass in
  both directions without fragmentation
- 2018, the largest MTU the conduit allows on this board, works as well:
  3000 of 3000 pings between lan3 and another host

One remark: only the limit of the CPU port's own MAC is written. I read
the registers back after each change (MTU 1500, 1508 and 2018):

  JUMBO_CTRL 0x800, XGMAC0 0x17, XGMAC1 0x10, GMAC_GLOBAL 0x9000ddfc

So JUMBO_CTRL and XGMAC1 are at 2048, while XGMAC0 (sfp) and the GMAC
field (lan2-lan5) still have their reset value of 9216. That does no
harm here, but the user ports depend on the reset value, or on what a
boot loader left there. Writing the same frame size to JUMBO_CTRL, both
XGMAC watchdog registers and the GMAC field would avoid that.

Thanks,
Mattheus
