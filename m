Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403050;
	b=tbF2Hd9Wv3f2ASQY/urUjc31RF62UA2JjtoVoM1cuWHQlT9qIvj8D4m7YcF9RyNnzygf
	 2yXUrDuX8vcCVfNVh4T3Mp8wKYIQS5k4IiV/ENRtNYOfn1MEF6DzkxUtvYlbxKt63+P33
	 ZFgmMYQn9Jcq3NmocoYvaaFS0wbwJCBnI9jsWKKsd5tAovtKo4gVhEC1X2qGWb09YZAnc
	 q+3NPeuSuczWurlZD6B60zSpJwUcZv81OUVULcHBPfLm3dXcTxDKZCrulXC2NEjbOGhHT
	 wqVoGC+H7i9ZcJC/rt1eY2kI037ToLDNDGYcav8FTe+T1TRvnlxzsw1CV1FYtRVpbRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=;
	b=nCMMdix6aqjAj7Vvqg4iRVDgtNW2PZ6VUoSr6KooC85N84Ae0Up8UyCwZibG9zfieHyv
	 xYQ11VyWjbxpqT4YFnW4TlOpJdjlXOzn063vyi5ovXfvvKUOjmUS48oxkvZrIuYqlKDCn
	 ZYCTUhaM6BDHr5FbPxp7/cs4HG/cYVngNYPRaehOzm22+AdXumCyPzx2UVN70k4knD+05
	 i+kyfh0eAQsWzivKiJplY0YYUUE/Z/LtOtQAkKnFN8p5lu0PvHYVfl8zdJpBqi4GowEpG
	 n1qK1YkPi8OpQH2KLSWcysY2gyalT0gPe7/ZU6RRH6Zt82Ff0Fwq65Oc2NylLZaEJ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2rJ+FL4;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91D0606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2rJ+FL4
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so477235f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403048; x=1798007848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=;
        b=d2rJ+FL4dFGm9aVSamCdCtGvfPrBz9fbvJ5QRouDRKtpN8AQDkXqrVQasJWMZfLf5H
         aRL+KnYHaO8fte3YNimfUiPLx2LoltpcbG66XqAG5K2uA+LNoMyU4aUposihINkZggmc
         nOqpzUcRux7M7oiVXOIJDmtKnvZ2+zkdBl0NVxIYstSakARQpaGlZXvL7d6xYkcTarlZ
         29GIfvUeJXBJiMT8fr28TBRP4sYAYoqJduAAU0vtancO0uutssGy7im/ZFZsIFw/sSiB
         DordAOafLMBXGECIWL6nxcScX1duyLXEKeBBOFeo6S1R215qyjjZSDmaJVNARO68AJgp
         tWGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403048; x=1798007848;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=;
        b=hwSNiDeRRAGqHWPgdcaYuAQti7sevplQLN4aTA7Ut4HNBQRldMCkDX5eBvYPS25ayD
         CRh1mYIB28xD9YLOrspzb9a9sGCrtx7IeFiPYodTvmUfUW4BWwbgfmjQD9QrcnD7NfGM
         6XYNH0eEMF8Tp3I6ImGwZKaZW5wd7pIXjePxIMge6PMOIBjuPk/RsYL6pAiGPYAyI6Ll
         PP5i+JiXTHP7VP3F5LAK21fgxd+VD9Ql5twjrhTuxVUXb7SxVfzjTZ7zIC2vaXpY+Nox
         y4+rQoOTpC1/ywj/PiJm/eHvpdYGBnkSiHlL/Y7vUZIvVEik7wNTEt5lbzHOss9MiGBa
         gSLA==
X-Forwarded-Encrypted: i=1; AL+hErGeyUj8lzzBqxrHCTcg+bkelUnA5UBo24BRbJPe857OMEMXhzN0+mhiaE+p/06gnevp3WPRaTn7xVQpoLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYLO9D48tsaI3SJf1t4k/eo+BIjloop0a5ma+wvd8Qj1H0D4+J
	OrLRz9d2VOUhgEP2eLrSKkDNtp001QmfRd25xL0/9Yy5Vk5PT+II2EfM
X-Gm-Gg: AZFdTZe7eOhNaen9leLXEvO39QnlW7hhWNeg02amCY0KYS7nEmSLLaM0xF3bb556cU7
	6vteKLNLfG10uKYwiQWvPf16auL/F8vij1hOof49QnhjgEmms3u1YwU0pzged3FrEXPuPg5/7xY
	qjYyyMtE1IX8GY36DxFoHRpBYoAnGLTOq5w/uT2r77RyzHKSyqdGZInxR5pGHdCprCxI9rlJXaZ
	mUx6dR6Z6rRWCQBRRUl9FCVNMzGPvxnErUFz0mNUVgATTOmtyuH0deucm7klu6y0lCygwo8ucpq
	5Yq3Xvn86rt+eDjTV2E4yqsoo2/P+zj/CwM3B9VU+wI7sHyRrBL90akZOu1m7wi1xxE7yzeGgW8
	5bR6It2DqnqeFZ8AVzOPi8eaAmKpnrdxHe90OVYpzmrPt4xL50bg9df/2j5MDIinXNRmlD9sjFa
	kWnNUHH9XzsSeVHZWOkUrVQZUSxwqRfRb5bICwHCPTVhj6zWeDGjbWEDB5wPad0fnsSGxRLe1t4
	DGPPKUATzoXMmLZhkV+/WH3190dlvo+Qnmc8bZw7mt/QMl10HX55AhTqh4FS7C4QcBZomCoLEMj
	n9zuyJA5YQdlRaasCiTP2e4TCwwNU7bcJpbUJiT4QE5Eo1B3lRLxtTb23lquBFC/GKV0KbKXUvW
	PSlGjya/Lw25bI6T0E/ZbwzU5f3T5xS4t8adZMIC1AwRXSKHSuBS1DxM=
X-Received: by 2002:a05:600c:a47:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd936cc78bmr22603215e9.23.1797403048164;
        Tue, 15 Dec 2026 22:37:28 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:26 -0800 (PST)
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
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 0/2] net: airoha: npu: add OPP table
Date: Wed, 16 Dec 2026 07:37:10 +0100
Message-ID: <20261216063717.1771359-1-ansuelsmth@gmail.com>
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

Changes v2:
- Out of RFC
- Add documentation patch
- Make clk optional
- Drop redundant dev_set_priv

Christian Marangi (2):
  dt-bindings: net: airoha: npu: add clock and OPP property
  net: airoha: npu: attach passive devfreq scaling

 .../bindings/net/airoha,en7581-npu.yaml       |  5 ++
 drivers/net/ethernet/airoha/airoha_npu.c      | 60 ++++++++++++++++++-
 include/linux/soc/airoha/airoha_offload.h     |  3 +
 3 files changed, 67 insertions(+), 1 deletion(-)

-- 
2.55.0

