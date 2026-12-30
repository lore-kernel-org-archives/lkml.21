Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636777;
	b=TOBUQo2oDK38u2SsHHQdHG8iCH6x0PPUI+iReHrvp0QE5XRXYTko4vRSRipEKhlUYIwb
	 D6NHL3WjW8YYRlSptiBrkurwzFobTarx4n0H6kFtCNrvZQzwtpZWFkFbEZG/G5k+9BoFN
	 HUvAp4AdCdiuJtL7aU5cJspM6CvuKS9O14wqJzw5mVg54PWFyYECooHdN0qUsKawA87CN
	 Ltkx5I9MExzjq8v89vyegBqCeO+ar0VkjTA/Pvgyr1l1xUi4Kh3heq2s9zzNUIRILaQML
	 /pP+4CextB2DwU6a1zLgvnMouDGPQ9ylJCuGURvcLES9lZ1VhJ0gO/7rrGylRr0xUgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hchyGhMf3Moje023MUg53+5jJaQgdi9trj/BBzzuG/w=;
	b=Wg83/RoJM1+JDLFizb9qykZsApkwPUW9HA5mQhtfMt86nGEzoaRZQrcBD73vBuSx+k78
	 rz2zJmRDiBRj3pCixSmPfdgzfGqF0VZOWMIDlxeheflVNHZN/IsUWMbZqZ/JrrFuVRaa1
	 1dsbsVaFmdimuxqiB7/vPgqPaikVDTRykskgfYbvoKD/RM2JRFZKJ69tiOh+bA8MP5DAb
	 KLGDtXVqjPBbc8SLIW3MSVayZ/EdWm19TETFiZFAGw/4NSC1EKkJFE4fYUjFQHedEoRJR
	 y/nNUYZEt+LESXz6KlO4Ipd8BF0/P2qmTeL2HsxjxAKcUYQdA9b56v7ZZBU9lVXufjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QNi1dfeF;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472B8606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 472B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QNi1dfeF
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso4385687f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636776; x=1799241576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hchyGhMf3Moje023MUg53+5jJaQgdi9trj/BBzzuG/w=;
        b=QNi1dfeFWkajr78rIXnTenphV7dIJ5nxTb/hCGF5cjVoPVZNyDeY/cIfW+7MSctZ01
         jvMepoGa2Hej6VzCVk31mlBtAZmQbVuYeKvEDGHhOWyTT+Y9ySIAEPMazKgrlcvEko0m
         /nmBVQ+Xs45LOO5ix+nQJ41zPe133D+igSeEeUKQU0vHs9HGH4wJVugpMWQP4a5pZf7g
         sTVskpFb1QnAO+UQH24qQw4f0vcZuL9bcHuAAgpknukl0P7kmVS3QHlKL6UNMt2H8MrI
         Rd+rMwPd9wqg5DDH/Zh2icWFP8lhiHCx4fyfBbCLAVI5w8yH1wIN2yyIwR2YnSmzHrCG
         DCjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636776; x=1799241576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hchyGhMf3Moje023MUg53+5jJaQgdi9trj/BBzzuG/w=;
        b=wiOyq4CfEaLSAbaEOI8OoJzrOr832ypPqgvcxPSzHV0G3ADwGjCAgZQkr+4UOo+vWn
         rhXFVvsv8O3QGvG8P+SBvgOmPSVtr73VpzfWIrQmlN28IygJXR2vPo7JNtFntqG4Esik
         6pabO99wXQwM3vbAAKfItHrrITXyXjuqJg0RZoUtTpoiTxZic82nPB5/hdsFiuS//GxS
         jc7RjTKQ7GZ8RAFi27qhBa4dQnuvBq0tYvA9Kvor5MyATQihjvuQAwnpLQlCLScvKDjP
         OfZFTl48/DLXFvNci3IrgOK+SdovPXiYalcQMXaneQN9fUI6NQibua4MD5PXigCgj54Q
         WAXg==
X-Forwarded-Encrypted: i=1; AL+hErGM9B7QhWvAAlmKw1GHTzcGstqcncTV2SQvtImh2N/tcTAZRLGz/kmuaIHUcgebTD1E+3AA4Up+S/7zke4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2BZ2ACU0iOpSwsd3IISdBUXJmLt0vwHfSKpTRCfLqp22/nBqX
	5+KZFlfc98xy3L/A97YijGk4eGurYMx+AZLN89vFl3SX2lhQ4xAYOOYi
X-Gm-Gg: AZFdTZdAZBtG68dHi6m30mfx3cZaYGzCFiHREnTgVwVp5H3qTNLTlDISxx6hXbPE54n
	q3wo4OtLlucRnxr2pOHu0QV2mtbP1nFjQ1lqXD4rNu7f5qQCVOie/NZAy0k+OMkDk+rUVQE4Po6
	l2+FIloiFuBi5TnXaRHvBDSUlVUmBbFBCEb6RKdbx3bnAVNHKcPL7D4mSGJKnvYuYN9F2ZvBFle
	G0hXdXpteJZVD3mRw1mI7m0VCH7AFDDEO1w2Sxr3uC4/aRZ5fC9vT8ZlLLw7k8+n+6OaKX/1L/C
	8qMDja4+CfVu4CcLcrZ+8jDjirW5gOKaKvDG7vxCC9ItigriFQU1Y/j0+V2U7yrBpfCkTYOReFB
	O7n3ngrOs5TYtDKu3IhVjE6go5S9NW8D+Ua5yw1tDm2af9fV4bT5vdw4L4LajTgroSH7fZoj+jn
	/ZWeudStzah6gFMPe5Unu+WJgYthhKM7bUDmCpubqE0e4b6kg+eIHXKzML+T0Hh9BvTKGZLSJ8o
	stcPwgWnQYdSUOhShvDJP9lUWYyJQWsYz6DPxiBp9ENlLzQmUWxqBmKm+NHGLJKBn6c+YYQdDBw
	LXLdRWlzhWKHLs0VjGE5PWJ0z5V2mZ55QL1d/aJoCTo0SjEc9XVXQUtAqaYP7vza3Z55AL210g6
	57kLlieVCejC6
X-Received: by 2002:a5d:5f92:0:b0:4f1:6d66:1e53 with SMTP id ffacd0b85a97d-4f16d661f83mr13647968f8f.42.1798636775467;
        Wed, 30 Dec 2026 05:19:35 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm46532709f8f.35.2026.12.30.05.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:34 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: amlogic: khadas-vim3: add SPI NOR flash overlay
Date: Wed, 30 Dec 2026 14:19:30 +0100
Message-ID: <20261230131930.430874-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124111333.33734-1-jnieto.alaber@gmail.com>
References: <20261103164730.160593-1-jnieto.alaber@gmail.com> <20261124111333.33734-1-jnieto.alaber@gmail.com>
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

Hi Neil, Kevin,

This v2 has Neil's Reviewed-by from Nov 24, but I don't see it in
amlogic-arm64-dt-for-v7.5 (up to 49db8ad2807a) nor in linux-next.
Did it miss the queue? Is there still a chance to include it for v7.5,
or should it be queued for v7.6?

Thanks,
Jose
