Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069513;
	b=J1HQx4YxoTmSA5w/qlhkI4wP1PCP/kOaCUApCPB5aYpAzSYLf5G2Ce3V1Nw5Ru2E6oto
	 JlpwacZ4BlUq+j6Wu8mqd9ZxkM9c/wUg7vuS56ScUTYPAgy6CqZ3zJaKqTf4F4t0+vN/G
	 kQhrdUAYc24DiwVi30xzmpHJoPCpsTRJzvt2PKRP12VRv0S0nfd9ikLgctrS6qX9ZqZza
	 xA3s614JpDxs7rp60qdTbsi/oOyYq5RQ9IYKy34e0fc+pgTQLQALjIGy5h7YSeK7mupWC
	 RaGZVevYbUvNr1byo0TJ23amwR1sGH1yXfbVEvLXabpgASuFK7MAnIx/BtH9835tgxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OYy8BC0IpJWuo2Pe4EL48CT7FqocD6DrMTP35rYsdRg=;
	b=Hge1zyikTnPxDMBh1J6JEcZuXOXTdRuBRgOC6d3NIoR2StBytFTtcMW2+K8G8vGNWlT8
	 WZ/ixZevUpNCq+yPdW4sFpBS9QIurkWMTQdVZO+rUk31w/a5h/GdhdbudCZPfZwDgR9gM
	 DBwG7Fh5mBDbFhzASbAB5+L+7ThFQ2mp5M0fdMDsEwSgkAKtd6uixLDBjLsdjQX7XjLKW
	 RwHseYVwxBffFGISrP4jFosPP3cSHY/69/534GKnFc299S5qrnyZJsL/QCIKxpTvwBUXT
	 cid+hySk2Gk/iJiV3ez5zZXi0b7W1+Bi2dqw1k8Jk6lPomwdXN2qCJPFSiuYS72UlyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W1f0goOv;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FFC606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07FFC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W1f0goOv
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so94894275e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069511; x=1796674311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OYy8BC0IpJWuo2Pe4EL48CT7FqocD6DrMTP35rYsdRg=;
        b=W1f0goOv/V7AbnSOf3I/qpRAX8xCh1prfKmnuKjHZRpF35utVeloPxsuKgBnKIT2EJ
         2tJcXEYhZ5CZs2E55prEURhUByvm++TpQwb4DhnGHA8xoIn2DJrxsctvYSwAOXcZtxLC
         vClQh6zHgp3hx8F4disQQAwyE4FzGWtY8Vyb0FAam6tqjPnZffelEMf6cRYh7hz/Gdrd
         xX5XLX917kYwMHt7GqCXY9nLI6BIF1BUb+G+QG8mjMa4DWjJ7tpvT00zyalYdgx7wEEb
         83aRtaFF/nCxDX3IYrVOU+fGRIYIO38VqypW87PBpYYtUh31Xlvt9xHhzPUY8nKfGvky
         ohBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069511; x=1796674311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OYy8BC0IpJWuo2Pe4EL48CT7FqocD6DrMTP35rYsdRg=;
        b=YH9uR7JztGx/GiK36JV8WYARr8gmBQ9gD0VLhivjSUplxiXaIsmL2qOqsNzWl8JnKg
         bpm+NaoF4GrWwOgsDOq047/f2G3qDZ2phmrSxbhx4ElDKCBOvTSic8i95L8M3En5Wn9k
         1H11WJfrGUQRo5+ygaU5SDt2WOdvBqqt3ZtnUJOmbhVvJEWrYNtj/jmp75t97JkinBXY
         zxeS36DrY+4VrNbJWzNmzSPVNKeQMoJ1z4w6CsLkR3FVsjOu5zFuIqYVvDKCo9lho4eG
         LZdySNa66JgwGcYszYnMFgAhvmP/gu52t2TpOIVSV1shS5PpJivsi4bgZI35xx49Uh2C
         hFBw==
X-Forwarded-Encrypted: i=1; AL+hErGLCo4LGiSJy+iMxQ4EH5Ajjm4vRZ4V9X00b9CuzSBwdtKCEX1JQFkxzNNKsSpkPZLy3Hfq5lL7ALcFH5w=@vger.kernel.org
X-Gm-Message-State: APuU4Z++JFAub2qRy9XPhV1aaBGaYFlIWHU2L9T5r5NEfmG+yHRUlXr7
	p4TMBu5LwdE4xms3+WXoeHX3jRJpQzC7vizgQ3lhgb2Ixm0tLzuxrLMx
X-Gm-Gg: AZFdTZdEJ4540iDSEMk2Kr2coBujnw1chfFt+KgTqcgWJgBrAIfNIZJcC+qOE0+7OLX
	MNjxEAX8UKxW4eD++N0FBOM/GTBijAr/cQ7VMBYzFjIh8NvfFC+/rOk3M39NbsrP4gtKDy3oEei
	qLF3cuCkXFVDN66BqlkHOxsUe7DWqM9f2/rejwNBiRepFnpQBvVLNcpgvch+1qToTy5No5EDIKO
	smPQIEq3CXDzNt5u/QPWdE3/Ge4EjGFdKOLCdBFKqikDe0XBUp/0V3tTZ8iInLv96CAAxbgMj8O
	JprHXdoFvPUECJVjsJaXgJerUPHwgDZXlyNuo1LXZbW5k6Ovdl0xylVyTHxWbLceDnOA9CmBjLU
	l3amzWCykDIFNnTHODzcP1lUsMtsfpMoo+xbnYierMsJ0CZXLb9vQYJYQHKlTBiBMToqRre44SQ
	9PitOFySXYYK0XyN7IvwYww1u3n91bEFb+STVoh/wzjuuPd1ackUqwfXhPZ+MjDjQK/YFYQXS8i
	UHo3UtpK1kx2ZGJOy2sTUacN0QuWx//H3p+9idfBpiIEK+heDCkrpl9lHU0JFF7rw6t8mK2PwOy
	wDOBH74TFMsnlxhnMRATWh3FOb2a0hGEZl1c/tuqwlrB4A==
X-Received: by 2002:a05:600c:848d:b0:4ac:86c9:b09c with SMTP id 5b1f17b1804b1-4bb88811da9mr719722375e9.13.1796069511159;
        Mon, 30 Nov 2026 12:11:51 -0800 (PST)
Received: from luca-vm.lan ([154.61.61.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm67272737f8f.48.2026.11.30.12.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:11:50 -0800 (PST)
From: Luca Leonardo Scorcia <l.scorcia@gmail.com>
To: devnull+rva333.protonmail.com@kernel.org
Cc: andrew-ct.chen@mediatek.com,
	angelogioacchino.delregno@collabora.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	lala.lin@mediatek.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	matthias.bgg@gmail.com,
	robh@kernel.org,
	rva333@protonmail.com,
	srini@kernel.org
Subject: [PATCH v6 3/4] nvmem: mtk-efuse: add CPU speedbin post-processing
Date: Mon, 30 Nov 2026 21:11:10 +0100
Message-ID: <20261130201147.439221-1-l.scorcia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com>
References: <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com>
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

Hello, I am interested in this series as I have the same need to identify
the cpu variant for OPPs on MT8167A/S/D.

I have two questions:

1. Is post-processing really needed? It seems that nvmem cells can use
the bits property to retrieve only the necessary bits from the cell, e.g.:

  cpu_speed_bin: cpu-speed-bin@40 {
    reg = <0x40 0x4>;
    bits = <0 2>;
  };

To me this seems more intuitive than driver-based post-processing and
is already supported by device tree syntax. I did a quick test and it
seems to work, but I'm sure there's some step that I'm missing.

2. Am I correct in saying that at the moment there is no upstream support
for nvmem-cells references in the operating-points-v2 OPPs? How do you
plan to connect your new cpu-speedbin support to OPPs?

Thanks,
Luca
