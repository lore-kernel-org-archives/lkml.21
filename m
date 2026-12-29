Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557850;
	b=MSjbrmmjrQgfZUYM+z/ajYZRAuANwNwnFK2AR1AQTBK8LvYs4FWwRnA2GBgK2pCqjFIT
	 KUZTFKFKT4Kvy3xPvOedy8qufs5+DWLZp06mvoKLCt1hi1lHC94j7oHcq5J7i1Vatj01W
	 mB/dcT6aGsSi5p084dmpGQYNQryG7BMSTaQAqdQNl9oo8IJCtnjIP5eygeFEqJmtSLUjz
	 JfkdQpj2f1QtEGjnqjnVCPIG0Msnx+FeG9BYCSWWOdr2FSHOgxlsms6bXk8OOOS+vIBFE
	 Nbwzb6tRd/RbFvgK0i57vqSv1u35GwCs8Ww5nUAGmbKav0/lgDj9hECGDes0Wd+bh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sZ6vzZrLz2OUwdVRD7he4O7gbtye41L+BhOVNFT0vGg=;
	b=hJzjuN4wE9Rw6Sc+K2D11TXYX/cWTQb3TrMGHTqXKnrLJpeeza78utdrzoza5+hGei8l
	 RYIRpxlnhdPTrv8gI2KpCKaaDpHrizcyEVv7REexTsedKy/B3DrXqvwMmzBDVngGnDRV3
	 W07u2q0UWKnfaSNLjMYPEFuQ2zMItcLuRmdhDr94NBJRjvAoVjHFC4ryThL9dP0DINIhh
	 HsfVsHai7VRGq3QMQd2mAUWWpyq/gcPwAXz+i3z5+ph4KHsKUVksblMTK5J4oai8LYAlw
	 cv2l8837k0itAj7nKGJ2bbccJ1Id3Yko9j4m6ImafuEXe7Zs2Pxzmj/XlO23PcSyGkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztQwuv8U;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC7E606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztQwuv8U
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f59c999af7so43771965ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798557849; x=1799162649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZ6vzZrLz2OUwdVRD7he4O7gbtye41L+BhOVNFT0vGg=;
        b=ztQwuv8U6R61VSb2qguzGk5uVh1rT/uqvozKq2A9UYxSY1vzQU6t6LKik5KSX6n2bX
         fN2xAa1HOI1g68TtJ+wIcaRWWmzK0ydXD1gPjxzvyOWG62uaXKSmi2dFeUbt38zExSic
         PBAGuG2gYtIqzFLKEooswJ7qMN9q7V/Zorb6MAk2FFB5tev5ZdFY3RuzMNPcq8O6tHyi
         uLn5IMpRzbAt8DrwmhbX9UrgB+nwqtklwCtyn3l0ZgCH7O96Uh3k1O8l4Y1tGFl8+Bux
         iyBThMUwE7FN+rRQhXMaFRIi7zsuYXr9KpR5jJKZPmtRKeEs4NSgwE99YAvye/hf18Py
         izJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557849; x=1799162649;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZ6vzZrLz2OUwdVRD7he4O7gbtye41L+BhOVNFT0vGg=;
        b=iUmDHJYz1sC4gI5uQeEkLNaKlg4+z/nCXdItCrosRZ0LxrYalgtB5yqGuMRUOXDiYx
         kMK579eewioPUzo9JC6nd61NM8/sruq1jo+BXKSKAnAvGAohx3qMSBUxmiFmwhh1xK//
         CxUCRvzHPmd6bvjFFtuo1c1v5s60FfjWdYHCjgfLw2fuh0xSKqOzPqqbI1DT8LNXCvRR
         PRZXBt2ner+i9/XXnQUMzIHfSXc2HsbS+hMCWcDb2UQ6QeGU73ljym1+K3yqpKcDoB9Q
         sGPmBeAifw373HvjcgOneeQ/UtbxvzScXp/I0TvAGBN32S1fEgNS5ww+XuJeIr7pDdA7
         h6sA==
X-Forwarded-Encrypted: i=1; AL+hErHdCU3eOp0ccuT8GDuXeJb+uCqHCyxuGqbktkxpHR3nBVajeNXiPJxMTAt35zQt83519FN5sR29jsRQB7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF63eZmizQePaZTB1kd7KkOK+esZfyROfZppzsqP9UaTW9KaH8K
	8F9GvGCuFUw/SVtR2uQPgKmNN4TYOBwu85/sAjP2R0bG1iIT7vLP1ZUm
X-Gm-Gg: AZFdTZdxq4+FbPMw3ZVDIrQKOpp22yS5BaxGW5CEZyPFUnqEyS0EPnLijrB1/weCpBE
	551S359DDptaBNRBVrBPBOeHK+7kLwnWK9DEBUFvtm62jSgK2z+YxaTl+YZwOHeTc1APBZ3dmjx
	xDJA37RiVyhO2Zk0pvw7lGwc6rKkpKzYIiNq/pvy0qV6p7KC+qkEf/UgcrHeK959DsLAaM/TuMi
	inDMapGgsfwJX9yGuIObIppLGr33Rb7yPCHkG3TqVxg8HH9egER3nuAJfHFrCRDT5EAK4kXXH/m
	bE375FVhWG+aqflHyWCzbPR9jzfNo4+7xBzGBtn/brzTEPnFpkCyyuy5vFFgW+ae+iOkuYvJhoy
	AYxcbjqtAryoK7SiZFQuhsQHu+W2efdr0Sbh7Wzn/5DNYO1o76jXm4me0lSGXOdbx3qlEvRPaZn
	Am85O1n3L5ieWNyD56hbRcdneICQ5jTdR3RNFZ6FKzQA7hLriR69GerVNo25C93YWbNdt1Otdks
	z+FGaoa3fkQo3cvPLy9fyTsI/jrsV8y4FvQWopWyRsU1VzKDwxsQBNLCMmwCubexeOfSkvrY88N
	TxoLxxzLRKjrZDBoLgljgHjjuaJi1Xv1YRHYCV3tbV527Q==
X-Received: by 2002:a17:902:cec3:b0:2f5:3a4b:e059 with SMTP id d9443c01a7336-2f7722e8adamr197962045ad.19.1798557849003;
        Tue, 29 Dec 2026 07:24:09 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dcd3sm208660235ad.11.2026.12.29.07.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:24:08 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Inki Dae <inki.dae@samsung.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/bridge: release leaked OF endpoint nodes
Date: Tue, 29 Dec 2026 22:23:57 +0700
Message-Id: <20261229152359.1561993-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Two small fixes for OF endpoint device-node reference leaks in DRM bridge
drivers (both from of_graph_get_endpoint_by_regs() lookups):

- Patch 1 releases the port@0 endpoint node in sii902x_probe() before
  reusing the endpoint pointer for port@1.
- Patch 2 releases the port@1 endpoint node before returning from
  samsung_dsim_parse_dt().

Both patches were found by code inspection and compile-tested with W=1
against drm-misc-next.

Cong Nguyen (2):
  drm/bridge: sii902x: release endpoint node in sii902x_probe()
  drm/bridge: samsung-dsim: release endpoint node in
    samsung_dsim_parse_dt()

 drivers/gpu/drm/bridge/samsung-dsim.c | 1 +
 drivers/gpu/drm/bridge/sii902x.c      | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

-- 
2.25.1

