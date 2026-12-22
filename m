Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953845;
	b=v7mul5Wf/XQxQPX3dEwKI5n79tPvakp7ym3zsfNH94eNKXeUGmcfcf5s0t6tUZVisCMI
	 0RcAegiLxCbVTXyE8p5u6DYXGgotVxqAj5NlB7g+hNjTUKy+CQB5tNbsbFGRgS0wp8VWM
	 wGgEKgzTcoSJ+MvSprKkFu4rEr92S7drzucFH8kL/aGRg7PtBpwAQNY2nJ8BxCUJ8lUJD
	 XEB9lKna7X9SCtD6opzxlG2dRXLRl0EFevXlfPIyPU8FQYBilRMKGPZIX/oVbrXhT44rz
	 uVUtn0DDOhYh6XoiMLd/xnj8Sj3hWSEcMLE3JVltW2To5ERVx78sWFikvdIOvEzh73g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=;
	b=VFx/tn1qosCJw+8swVu/wutC29ze+asJhDGUO9xSDdy7dDGWlc6f+RykG+I/wviE314j
	 dicy/dv2Exutz0hsCdfEObzhHPWzoelIVGjSIzeze8h4/DQGjX/T7vG4Ls2BEbKaTcEiU
	 lZfAw9a5ZGZ8gmWCad/KyncSzWvtwZ2APyIBcOLh2Izzl5IJYDfQfxHA++SuABm+v8bVx
	 HqK7khzfbynlK2BoK3Mhv9yrkFkpsujYh4W6BpHEi7Dw4dWlJU72QIfEleNVspzkRD1IR
	 Vx6Z08QuCiqmIAtPeJTe0ydgle7c2v3Ixn2QPz/Nyz0BkeRxU9+8pshw+hOa2/ECTfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+I4AAFh;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02934606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02934606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+I4AAFh
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so6910605e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953843; x=1798558643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=;
        b=J+I4AAFhyARe1PlaIkb3332WcOPaL/riZ2SpC4dXMSsH4YmKBdDnred3FYhyu6m3BI
         5uce1iPtjzOLfg4ODWrR1vsNMJuwzvcKdpzQ70+sGa1aCom5D2n5fSeKZPNX05VzSdUA
         ayIoIIqhuu2rkUz75GUUTNFWfO5SCXQpgS1owdfFqOa+KxIgp+0rvcxkDraB3WlRY+9S
         IdZhXFhhhx0q4zJ3HVSsvC6D0iEZrfriMbfzNvPMddThcmcx3WmRkY8jHB9YKOJ7bXrQ
         eWWr0vj5YlB+5PuskxdkOrngkTTYaWbFPM4QvtZuxCvajZ0NMZ8TYsChsV2dFCyhe1QE
         cDLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953843; x=1798558643;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=;
        b=iu3WVORA5CBnK7mRKG51vznzKHue7+i1GI2AjNO/axmBDEIjyF0fnCgUqlStwr2CVa
         kUWznki+G07S78b3VvlXPLmTRBQGxpLS2cMvsYPeXNGZkfLrP7rvLU8lYjSK5hcXk1lK
         EQeeuL9g/oMHdS1NKEPRu7X9AZoWhjgcoasVaTPdMNZJDs9csg+DcNyzQqJbtLuNgH1V
         phoXhoXQy12CR9W7q3adaiU7UjzuKj9vXJKjsllnZA5yk1Dd5p7let3ZCLI/ErCVQklW
         9+yPzsHsW9or09fTmC2Tw5PWvTMjsCSL+lwkoAeDMZjVXr/6X0lTR2yph5rBQP4NdzGh
         dJNA==
X-Forwarded-Encrypted: i=1; AL+hErF9ulh4v9KrXZp40DDzYwPIdiJdSwyd6lsiYNTphQv0ieNl87jIjy/37PjvZbZcMbx61Rw56F9xH4+wPQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiZiLSuvbjbxvbyt7k55NZFHup/x5YvHWyPOUvgntNJt8FQNP9
	o3WtJsFewZi/6n65BZL15gKoiZnA/NHnfKH2UKsLnwTlZ9QsjVHJVglR
X-Gm-Gg: AZFdTZcEjSHV5trA93q3f9SQ2LA2u6gr5itMvCTIoWyHo4HsYg46JbzhdM0LMEKABmp
	M5DOlWWFxTgRbddVCaXgzmejwnmlCG8o5UpPW9yx/41edqgvaH2Wiq0r9fcySBX8tx2zItdDTZk
	sXBXFUw3asEmCgN98q3pbQhc992Nq6gfoDQSAD6wwUZzQZ3FZZwya6r/HzSNeSu++EZkE+p8k9q
	nUZyFd263AIF2Qy+aCgOTABe4ZOEzxSrSIjPD8drCnXGomMddc2MZ2UApejxxadg+18rXI4wsaA
	Cawt8woZuTsf4nKWvwWx499jlxive1RYCQ4g1Y9nwVxKz0unY8ciDjk53x+kb84eOKqQAn7YSKh
	hK9ymcZsEWTGLPrETUC15rRLIUUsC3p094oXFKI5IDjUa8Fm50PgYV5cPuZSBGOcBjXEHEkt+i9
	/O4xYb10lClaPA7Z1dl010TchVHcoqGvD9ULPdTMgV14dymOUOYh40OjQrmqvwchudDW9MkSs/I
	XS0xiRGow00QLQP1gn96+7Ja3K9uK/PWvMvJs7e/trCxXdy+jUcMc2ezYqZzguFCB9scq1jPOPV
	+qi7dYiZhuIblhtSCUT6xakao9sRWqkKrqLyxz7ErSqkeyMqESW4Y0+gW9R2Qx3gxGdYdZaUdKR
	B/Whg97g9wdvNOqF3GBKhMIkH24r2SROpL9fomX8DD8mYpagfdEvU1BcCrOpDXnmCag==
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr44738985e9.31.1797953842965;
        Tue, 22 Dec 2026 07:37:22 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (ip157-104-231-195.pool-bba.aruba.it. [195.231.104.157])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm251430705e9.9.2026.12.22.07.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:22 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net-next v3 0/2] net: airoha: npu: add OPP table
Date: Tue, 22 Dec 2026 16:37:07 +0100
Message-ID: <20261222153711.369425-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Changes v3:
- Add dependency for clock and operating-point
- Address problem from sashiko
- Better handle probe order
- Make devfreq optional to support old implementation

Changes v2:
- Out of RFC
- Add documentation patch
- Make clk optional
- Drop redundant dev_set_priv

Christian Marangi (2):
  dt-bindings: net: airoha: npu: add clock and OPP property
  net: airoha: npu: attach passive devfreq scaling

 .../bindings/net/airoha,en7581-npu.yaml       |  30 +++++
 drivers/net/ethernet/airoha/airoha_npu.c      | 116 ++++++++++++++++++
 2 files changed, 146 insertions(+)

-- 
2.55.0

