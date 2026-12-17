Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487002;
	b=1WFeCLUqJaaB+MDM9IEwBP/oSfX19hpA/nAL8ls528NBLfzGkVN47IVuj8ucqa0+pgHN
	 KmcopXhVgYLC0QaAdCoU6onhgXT/JdP1CWFSEx2Num2G4TQAVXrOvSVLqQ18sh+3iWxsA
	 0vnZa3rsAJKMd95tQkjvMztq1k9MrlQxdo9txNE9aLchy+4VAYWcptm39ZSfZMM3nZS0N
	 FXrNpSqAXnXVOxr0HBmf9xl+GwZCQ4VMiuTOyg8sahd5aMB4iVPr9KUYP3wiqKgEaE83F
	 5GxEPpjRXq19H8cFDUMcohnCCXEXcO8qGCajSpXgLp46nkRBIz8TS+N9Q+bqhd267aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References;
	bh=cDfC3kWBkc5M5OKf6XvDaMUgBNBe5N/brUymHqteL4o=;
	b=RAm5podluwXSPy8lFGE2g2cK61MvYRLV+2/VXyEztvxYSrbxHM63h2FkYXIYwUwtxLqj
	 UKM0w10T6RQJszA9J5dou3ZCh6SrLuZOxHXVvLCphCzXgxfe+1RcH7K6ZicAS7+Qz1Gbk
	 CEUP8KwS8+pb8KR9T6+YsDXmS6tJMFg+xPJ14p/tpVPn0NV3l6sJACvhdcpFvPiMPKgSt
	 yiEsZgn01lP8+sg40u1oYfewhQ6l6pRsw1glJkt023DESqVLEjr7PQCkXLF/cvvD9EcTN
	 EtTyl9wqxIAPiQM3CM6d/rWFUdeKMgFzstJ3lZhROeZUIlUuBasRUdAwOKw9T6MSgVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO67qANM;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AB3606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02AB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO67qANM
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0d66a36d5so737665ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797487001; x=1798091801; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :mime-version:content-transfer-encoding:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cDfC3kWBkc5M5OKf6XvDaMUgBNBe5N/brUymHqteL4o=;
        b=UO67qANMIwUwUhoewTyKHqCwiSRWnWzq0TWv99Vlt9PLXqjotjICvncbd45S+chyX7
         Rb1u1vCHqUrX5IABVfoessiepH0VD02qdAdMMQg3zwlm7bfuIETRErmKqGE27ROxrwOf
         gH1aXp4yyxHOGXdEOKJt8uh5E/8wXrFde+PWmwSxNxIZYiJ+yVquxosm4n2oayNchKzi
         7wazITq+cNwrweFAkkDU9tHQ34CiSuy8cdSjYa3paTIf9R8hiSpcGA39znByLDzzhpHt
         w8trqXMueE0UUBQpNHqkgZLyfS/a+QAryEwigatU7uZyQHtkEGwTrUCh/9y6HkpWNgV7
         Cfug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487001; x=1798091801;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :mime-version:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDfC3kWBkc5M5OKf6XvDaMUgBNBe5N/brUymHqteL4o=;
        b=RBco4NQU7lYcD676GeoYM3RzYsdkalKG3Gy7hdO0uUypN9fnHPU6HBMnQ8k7m/mXZj
         5u9rsWJGBggVwT3JDywnq9th7KL2QW+jTHTV02VrNr55dd5NBj4xFNoq8iWnogtznTmJ
         S9J/oNIjFEBzVGSFHA5oEC61jcie8PtR9SImo8Nfn1YPOTb7RNyj+nw0tNLlP9a2Otvm
         VQAEAGe5LfE+2TbItakDT11dLetAHdyDfz7BfAPzlrnJMEnVvCaWhmcQsi6aAYbbGHjD
         CnCCCqsd9UkJh2lmyzcgvhgJul50bFLaSLr1gYvsqZMtfeMVitPIkDAxRE33F85Mg9EB
         4skA==
X-Forwarded-Encrypted: i=1; AL+hErEHorjfOXhmG/aUrnfyvN1zTVpmm2CdrV4kK4Do0WDcTTGs8NFJDd6oFWvJ05TST1JtkpxrNlKNuRB8AVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+V3WF/fw6t67/OvCpVO1FufgfOw/oluRiAfERZKlhEj7OrtC5
	+NQGRU5HlEeRM+tsR9cn8PP9j4ttWrS2X8AhFb/BqXp3U99Fg+w+RDHUAtHTljK1
X-Gm-Gg: AZFdTZeMta93vg0WroO/usLygKUzruQvsCnAjEVMXLwpzdKADDpZ2dCjCzcG9NW2DZx
	BNqLyEsJHx3JVQlwCwRHQrcU+TezEthxjK4aA56mwxJC3zinSo6adHMWncbJn7U8z4D0fbGDnsu
	nKkkt4+XsU/GKfGBxfF25cqzaADWsnT3DlTNFXT7Plv6yVygaxXYW2Vvxzd7w2/1VKL0SpTaiGA
	6gq/prv2ba6BVV/YDZGMowuiERYpyq9poZFoS7hEy5uabXSEgToAu4zEj2yXxROjqFM+EO+iBlm
	R+O1dh7caeEMY/u2tjcEOiCyG9DU/q0CdJ5RW8QIXS8Iynnuqs+7ZiKvVUp0a6vC5q9rDKML5Sb
	X4s/1A9z6Os0peyUmQUonKXVIGGLKvf4sL5FOgKR/bOZWgLS4V2qG1qivyu13qZRAb12vPlg8md
	m5Qy9kQvYMMf+FVHHJOXG+vyvyBKkAMAZ4w2gtkHc6gp+ubNpyjO8QYoNDhfl3OMWg+3/nWelZB
	ihCtooki9fz3vJHFuZhzmes/qUPZI/FEzinjSrD3haa+RMN09b2X8Uy13Q0qYd5dloCU3vUq3co
	VdK2VwwiQrlqcSX2vQPA6vjNnkTlL/YURA2uRULwdJWaApnPxw==
X-Received: by 2002:a17:902:e551:b0:2ef:ee1a:1383 with SMTP id d9443c01a7336-2f548b711dcmr13579595ad.3.1797487000836;
        Wed, 16 Dec 2026 21:56:40 -0800 (PST)
Received: from [169.254.0.1] ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm69896715ad.31.2026.12.16.21.56.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:56:40 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2 0/2] drm/lima: fix crashes and overflow in error task dump
Date: Thu, 17 Dec 2026 13:56:38 +0800
Message-ID: <179748699816.117346.71334272489562196@gmail.com>
In-Reply-To: <20261208095633.2973963-1-wirsbf@gmail.com>
References: <20261208085104.2881023-1-wirsbf@gmail.com>
 <20261208095633.2973963-1-wirsbf@gmail.com>

Hi Qiang,

Gentle ping on this v2 series. Please let me know if any changes or
further testing are needed.

Thanks,
Li Sheng
