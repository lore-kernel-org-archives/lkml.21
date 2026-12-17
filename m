Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549605;
	b=4K4arijwhjQS5tFL0Hk9+b7nav0gC4scF9OUhpIcZJIsD6wS97JIAk0o3Ol1bgPfdd2Q
	 VLofstaBbwqbJlhPJEh1N8pryp3PN8+zFulxCHBTLbeRhZNIpBogmU8Kj3s1sbL63G1EM
	 OgmbjMKBRBiX997P9TwJtIxEdTN4oztALVxstfYUcTEUg+N/84/RW7uA1s6y893IEsxzA
	 sB+TYlNW6+C/gmim1nVaJpOLJa5lfEFszZ0rGyb8SFuqbBIaBZccmUO3hrcz3Q9JskhvK
	 yOe/GRmcnUzYPHe29IB8095BQFqSdQ8cJ5uqrQhqdy2Mh6OIs7b8SkCRlGeG5Xz+GTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xuUFpJDHXH2ehD80kKhpUhH5GuctBTBtWmLw1D5bmJw=;
	b=ytmT1EWSIe8Zz4QPoTIBx6SwO4DFL//YnF0k4fB1PEvWNDHnCZIddJgU4FgW47l1FzMt
	 I+uXUOCvU9m0FkssumjsgXjx/TrPYZO4r7j6l2bVfRhipoOZH4P+XqmWIkN8Db7odz0TI
	 ibMJc+KZSke6hv8E/R6JC46scA1a18cZp8dsPvIs5K8pk7xEUOCWzpSsET+HmoIT/FbC9
	 knnUJwCBzTBSf33ZZ2yrijQZ0PkuWmq/J94CBeIUjIvoWyFnDIrr5FYc8chl2UrdkX5F2
	 GxQBI6fZCWvb+2THn8E5vOruoT/6iDgWy4AQwGwP26Z9hyvElV9h45V626X8FF9W24g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ClkeZNrO;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C4E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ClkeZNrO
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso669209a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797549604; x=1798154404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xuUFpJDHXH2ehD80kKhpUhH5GuctBTBtWmLw1D5bmJw=;
        b=ClkeZNrO37dnub+EyJlWvv8z0Lhp4cMISpO79OIL+Vd1Stj3GJtdiIlf8Xc/GpRQBN
         lphAGt2ZoN9wqZB/dFxo91qAl4+U+kVmRnmGeuwhP7mqUpXYYLJPzjC/eTdY394Tbeec
         hfwFPjgP7LezNOv+1suj6eSp08+B9zN+8pj6mDAyr1K4xlzuKuzbb3tyqg3dhl9lWjj7
         0UISRaCqGHNttHP+yniZhEhGz2Krbs6i2Xy50hHe/oi8lbQvIaXmKLJA3eb+nlgMsZMA
         g8TacjevXitArCNxsbbR+hGaQgqtoozddCur4tJR7/Jrl9MQ5+JgQ1DRWE7OKut6FZEe
         N1yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549604; x=1798154404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xuUFpJDHXH2ehD80kKhpUhH5GuctBTBtWmLw1D5bmJw=;
        b=LLu/xlRXRrG7iUChIV2tPU8K+rzBxeJvEZoOy2OClLYbw+1sfe2ypDHuRAMdqWJbhO
         HGw3DkOuCZKWoIMMMAKdpwWmn9LxGzEQc76xxr1fviTYTL9qY2JioYUyD7JlcRuvNY1J
         kOJurcLs6o6BfWVqv9SwWaejtjaexru8vOKvKZPVqMW6KwvRSSY+sIXy3xhzZlJUwaV3
         y6Kgj0aWyz7p9JTcqecjXQRiRVtjQtp1f6s0FFIefJek9kl8D7uopBVDDpfzqlICzkha
         Xy+TgTErvOD0cUZQnj3rkroREABA14vYso9HgKVKRPPSAKCP200Zeb2Ks7mCAF4etEIT
         K+6Q==
X-Forwarded-Encrypted: i=1; AL+hErGFKswq2horYitd7c+H/u5A+fpa6C2M2Ymq4eTBkPFh0ybVylpOtZKiOpiGytFIS1m1gFz8vpcWvNWSlDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uErERFqf8lYmCpxhPgHm25Y2e/UaejnzCz09PaPUODZHQfewNH/
	ZTmdan+3BoI0CCw1LbFpAgTiw2CQbo0Bw2p0IuVzLTUOYcvGRW8xMiunZq9U0RsZ8oU=
X-Gm-Gg: AZFdTZfPaeW28DxUKrXigvhrPe1xhhThRwPz+GqMExllCDc6AAL2cdEwd77hqjh2cKt
	oawDFoxzWCOUCC/s6Kol1bTvsWoJCCK+axGfZYbvRGc8GKVtzbNyZ9gEwW/ykc0yuJ8vEjXyU8z
	1G9ua5CsOrE8oMLckzMhaCwqGy0AtpirkbcvQDO8cBynDR2H3RpFH18qTTio0Rw2PX5ziJP5W0X
	yRGgmyfBeTBNiVHavW+3qb9mYa0hzkFftPyS3i01nQeYaxHa13blsxjJbhvZjn5Ynje2R3z/jAR
	K1JvEomcSZ2M3C0HPObaamHuIb07NTFV1bxFCgpSTeh9trX/4I76MVVC+4NUMNYoNVZ71wI+QMO
	seJZnDd3HEOPR+pJOL/6wUHyCjuSpyiTpljy4HFVwSoXiesLVuSMCIAnfZkO2SNQNaADU4re+vA
	iIMAVKKkBPmKtQiw/YtryW6Qh89U8pQ8CZhKkALZ3T17eIrgfbFwIIRYGsP1vfY8aH3gMwh9VaE
	l4jXSu1EV3Bnj0AQyDYUsWaPSuIp9vY2BV7KWhDkFn/4WGlXouClH/Rq3bEpOTNTcO6EFc6+8dQ
	/+rjm59UU4DoFt/fSvQbSmI/MRmOUrxbPtZqJzS07lcoy7vo8Gmb5EKYXqzHZKr0cHpwKc5cDgo
	VIm4BxMVo/r2okbZOgD5fsozziicCdwecQts=
X-Received: by 2002:a17:90b:2782:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b97000dc7amr2454551a91.57.1797549604136;
        Thu, 17 Dec 2026 15:20:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm9662121b3a.21.2026.12.17.15.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:20:03 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>
Cc: Corey Minyard <corey@minyard.net>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: Re: [PATCH v2 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Date: Thu, 17 Dec 2026 23:20:02 +0000
Message-ID: <20261217232002.2324723-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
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

Hi Andrew and Joel,

Gentle ping on v2. Corey mentioned on v1 that he wanted feedback from
users of this code (especially patch 5) before picking it up, and patch 3
(kcs_bmc_aspeed) is still build-tested only. If either of you has a BMC
handy to review or give this a spin, I'd appreciate it.

Thanks,
William
