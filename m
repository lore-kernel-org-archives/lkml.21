Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734390;
	b=fRs1x2/5ZWqD+W3RI5/st7assJdWNEed/oeyYqv9zVzFwT99Tknx9y0k3NZzlCY5Vfu1
	 XnF6b4P8E4Y7MX/juMp6QcxoihnX4MaZNR72YqOoDBorSIgOBa6XhL7IIZIrvzCiHz+st
	 8XFLklDaqgxMcFFptQoMUWkV7l0m2L7wMViiLHiiX4gXbn9jPt02snNU4pJW1I7chEhvA
	 XJHfTtAXtDw3U5KUOvvMbpfduVupsW6L5fgOisqc+WnTU2hz9KK+mW9A12UL66vKvqTNF
	 Wp6CXiX67MjYuV+Zjfa0Ch+y6f2eRvtuv0pNOwdLvZ3poy4X/T07EsZTCKm2x89rRmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nEXqQpswP4cY/p+k72fDJYsXCNzTqy485jJ/FB8V5dA=;
	b=eRaCDsP/iEw77vQyCh2AttEom9CcNOzCdIWqpHC1rQ7+T4tARIZvYgrgQhtG5cperjXu
	 brZKH8hJc8VIPOVRaHrMAPfGW3htux8XHjmzYMbVhS3H4ow8XrKlCQchE3aFxjarfy7Da
	 NsyS5cHydRufZNcBxcUnTH8Wf/VcECRgwaOsH8wPZAlu79qhs0JVAPXT4bIuqkbaJNbYV
	 bnjOl6C6D7AS4sNXzGhiCMxg5GAYUulPUm52J6gGvL/+7xzEvBzo06woDQznWpoGan1Z1
	 Ol4tSlvtB5zbi4bHavsG7BM7lh6HcYDznpYkrq7ldnl35W5sLAW9iTdIVDwXekYEiwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3OmrFUw;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B89606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B89606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3OmrFUw
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7328209c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734389; x=1797339189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nEXqQpswP4cY/p+k72fDJYsXCNzTqy485jJ/FB8V5dA=;
        b=h3OmrFUwLlFzg0V8sCu5TwGv8q/DQVcGx/87gLTg1O2DdP+zMLLPiE9CfhcdcuCPaI
         ywlf1faHQSl1zmy0YgXsAdtzXHAGJ5dmTuylSV0FW7aH6TkXBW3thHXe4G65W3Lwbg8g
         qlal0AFbGU2w6YBexdQP0TZCO6DrFk0ofde0QRtJO8BnvgvIJ5gq7Yzn1CXy/B56qgj2
         dHPYED4TP47v9nKYrWy5yrh77QtG0c0VC/9k2FCx1i6n61AnK/hN545l9OxyJAzuhu3H
         wCf254MF902l2qvZJAt+Qf8kuc6Dk/ghmPcsWUHJt+QoWgdIPWY5v5d+G6dBPHIkFd1b
         zPzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734389; x=1797339189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nEXqQpswP4cY/p+k72fDJYsXCNzTqy485jJ/FB8V5dA=;
        b=b4wcBNMxPXhGQG7LwKPbuI+MvI0IoeKIJsfvX0C6xrBrqGW87wWs6p3OGl3AVWA1Dh
         uEKXdSPiZD8wFkA+eJz8f97Vr2mJWl2HvQclTn0r7IhehoH4QLzLIYR+rU914mLBzidM
         7VOSwi0Xda1cjDoXkK7xN1qhUjhW8CjPwXWdl3vcWHeBIzdgt2VmcC0wEy5hbPA1uKfu
         MNsCnb11yTR9M97gwvHAKiThHWRw2GsaPfps7RB0lm0Lon6h/KVe2EAZrZrznjM3iVN2
         VSCmAsuK0YuiEvTAsOK7NY4U1+DJNWDJcQSesb67M9Zo+EPyOgjSE7opzheN3u8o5Kus
         iskA==
X-Forwarded-Encrypted: i=1; AL+hErHO8TyCFF09YVBXU2r/ZY815dIctIXMlYh+K2+Qjz+tioU9ht1ILkZovVfuuD9K0SZYzotzRegkGUy9VqY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qmlcF7vSVRFg+HBECI4dsDtG66v1m4oQGb3SCmN5Msv6l67eF
	sq3QxiZ1v0h0w/xl1lEYPd/hkhnZ85D9HtSWqPpdFFf2Iz2NyChuZaUg
X-Gm-Gg: AZFdTZfuIMdw8Xt9xp22Tdzcgx7eUXWIMnEcdCs84UyQkVe5NHzCeqg17RCwM2WnJOH
	mIWz/WQByW/JF5uLFEufMFBHfVqn8k73fA/v9cNpmsYaueoheRtQQhJCNFZwGdkyYn5GzAgI/jN
	8eSELaPwEn/+8U3z5XVErIwt5xmI9nzoV2Zk6eKKVbKaH8VPK7ViReq56HVEwGRP8AXeoFWA3zF
	vW6ghTemcZ8IjltZB7j7wsTJlhfw59RVD7lhUfuw9iqn1cFrP8lbAVaTMJnPuhDNJ3Pm36l8VWc
	Yx3dcynuvQq/k/yLe8ctLXeB2f8ykB4fSwPi0O25M3KZfsgis5R8z7WftNRx30voUm4kdaPkDHp
	H7Qgzqz35EdOW15TfqcjZs3Xjas2G+Kv3Ng2E4XSoKmuqEmDhCvYxVe8xrOxmKZEsMdz7oqrxyq
	65KwWwrMKENoP1LaQ+V91/8YTFMM/8bBabih+NALG1bZjHZeS1Lf1cjDUd32nJ18PNNZgBzJ5eI
	VHcO1SexyFzmz1g+mSj4Rnpvt9ch88/WaJTf8sTYimjk23ZHcvWVnJCwngxNhS0UuNUbNYf9zrc
	2NK1GuYf9XNNJJbdLr5PLjx3nrN0hNzuQDOUjh0TntmMpG76h4uUvo1lXitq8m2LIX42XKGRXin
	r0Xmtf852xRhW87zGDA64/M+Zp7C/2Nku8q4aeBuAvODUmIvv6jBNGN7jDbQ8ZfJA91p/5Q==
X-Received: by 2002:a05:7022:f50c:b0:1b2:42db:8a1d with SMTP id a92af1059eb24-1b5e09740d4mr9291515c88.29.1796734389098;
        Tue, 08 Dec 2026 04:53:09 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:414c:837c:494c:f447])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm44886874c88.4.2026.12.08.04.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:53:08 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 06/14] phy: allwinner: Add Allwinner A733 USB 2.0 PHY driver
Date: Tue,  8 Dec 2026 09:52:50 -0300
Message-ID: <20261208125251.2004506-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130053428.253765-7-alastair@d-silva.org>
References: <20261130053428.253765-1-alastair@d-silva.org> <20261130053428.253765-7-alastair@d-silva.org>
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

Hi Alastair,

On Mon, Nov 30, 2026 at 04:34:01PM +1100, Alastair D'Silva wrote:
> +	val = readl(u2phy->base + PHY_USB2_PHYCTL);
> +	val |= OTGDISABLE | VBUSVLDEXT;
> +	val &= ~SIDDQ;
> +	writel(val, u2phy->base + PHY_USB2_PHYCTL);

I found a possible reset ordering issue here. In v2,
sun60i_combophy_usb3_bgr_enable() releases USB3P1_USB2P0_PHY_RSTN
during the combophy probe, before sun60i_u2phy_init() clears SIDDQ.

On one of my Cubie A7Z boards, my local driver with the same ordering
consistently fails the DWC3 soft reset. I replayed the relevant v2
register sequence through /dev/mem on my 7.3-rc6 lab kernel, including
SERDES_USB3P1_BGR = 0x00330033, usb2-u3-utmi enabled and the
phy_calibrate() handover after the probe. In 3/3 runs, DWC3 probed
without -110, but the high-speed hub appeared as a full-speed device,
failed enumeration, and xHCI died shortly afterwards:

    usb 3-1: new full-speed USB device number 2 using xhci-hcd
    xhci-hcd xhci-hcd.3.auto: xHCI host not responding to stop endpoint command
    xhci-hcd xhci-hcd.3.auto: xHCI host controller not responding, assume dead

With the same sequence plus a 100 us pulse on
USB3P1_USB2P0_PHY_RSTN after clearing SIDDQ, 3/3 runs enumerated
the hub at high speed, along with the FT232R and USB touchscreen
(222a:0001). This was a register replay on my kernel, not a test of
your series.

I have access to two Cubie A7Z boards, both revision v1.11, running
the same kernel and DT. One consistently fails without the reset
pulse, while the other works without it. I haven't established the
underlying mechanism.

Could the USB2 PHY reset be released after clearing SIDDQ, or pulsed
at the end of sun60i_u2phy_init()? I'm using J4 for a USB touchscreen
and can test your v3 on the affected board and provide a Tested-by.

Thanks,
Vinicius
