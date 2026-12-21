Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858159;
	b=gFy7/6U8lAYZpnLunYtCP4DbdauHjeeQZvrch9fy98tM63axzCr1pIY88U0JLV2fNmMZ
	 HxNEiDpTd1NwEOe0fVzYmGyFBXOLO1dm/AH6VexcqYCPS+uZ0jdRbJAuHVcysOLvsTpqs
	 yzIzmhe17g21AsVWSN30TefZgBKrzb8J83iTF0FMpemkPQ7XsYtAczXbvqymtWQQDVwhH
	 zstdFoGrMOJMacaX/WV3Znhg7lkle7GgtqfrHHGxy27El2NpQ3Nv73iO54GPCW+Hs8lK7
	 wTUXIjpGmvBHfNf64em9C+pfSXqQZa/8QSU2PURXfMAbDLSgysXFWytNeaEBpaBvghA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lvG/pVlHSYMq/VgN0acHI4Ht/TDbihRU1oRrhx5e8RI=;
	b=4dq2ipp7Zt876WHcl8gOOO/tG/KV0B546y6m7poLaqWxCKZ64bWyI7Vs1auKL1VR8nro
	 wKpfEJrcfdae9D59SOpnmEoipjVVv4eChBPei5cZyzDCb3nOQsIEsgVkT2FWTaDb9Vd2z
	 nfG/jaUFJwIs4bI0TaAuwe0UXlghHP9/lK7l1w3f2zi7G6L9Nvte2QWlPZ1xcDO0knHsa
	 YUU5GDASnvSmsElBnZl7wRLarCMUJxYWFhuRFw0TuL1H2NTp8kYI3tnR6dL+ETx2O3CdP
	 9bUndo+yzQ6RNTx3NxF1upLhKtUO4Jc8N+1pdOz+rsFA7h+jqpKmCd/o5zuLiegHQsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4Dt46tB;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E482E606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E482E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4Dt46tB
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55995a9ca3so560855266b.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797858157; x=1798462957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lvG/pVlHSYMq/VgN0acHI4Ht/TDbihRU1oRrhx5e8RI=;
        b=n4Dt46tB5Mdg/hI2FNWVOsKvHX1obhfm9I6bbkVGNH1XCxTXATeIqcwiIDOY3syuRG
         tPuyNH5sYMb8qiexipmPPgUvsHtAULs/b3rf0zNebgIs4UpQS4AahaUE+VarWQoZVIKP
         LBcx4g0kTnl9xBbuFdpgYZV6WjAg0g9jvKn3TdXNGr/5nrRgJYbBRfSQjXmd3CClofAY
         rgYJsTu2Q8S7N8VTUOdY2nQnOMKSLh6awMWuFbLaNlBOySuJlI3Vj2WQnZmECoIxhwog
         Mxp0p9eKrMpE3dQwNszy105pD0Zv9gTckf7NioWgT1TN0zxyvV9/hmyi0u0Vbycx1lle
         AEEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858157; x=1798462957;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvG/pVlHSYMq/VgN0acHI4Ht/TDbihRU1oRrhx5e8RI=;
        b=lw3f1ysd1Qzxqdx/ylPp0jeuk9Y36HHuFHHCiYfyLOL3CiO8yv0WGLqMhA4Ti/2xbg
         +zRZHhjQmQwgXV/GvTW4zZHLhW/GmYtDOcuG42FB58U4LdOc6dh/7JrTNK7IaHJ0w0KJ
         fPtQ1wgspS9AfidRl9xmotG4HvmIIsEc9JEM7yxaVJZ+v2VxzE7HXISlAj4Xh5zm/IMJ
         pA5h9DD1IvsnUlnUwUTT5opgGm4V8MqCuwS03mdNC4Heu/TD37alqylgPMIsiv0XVedk
         5sHm5GuLiJv4P7FMKJMvh60UOELopH1nfGSe+RzvY8jQRYu4GHR0t01gL6hLBemoXsl6
         vI2A==
X-Forwarded-Encrypted: i=1; AL+hErGW2i1Xx0J8G230nkfLS6yf4x2BX5jY8zb8RL5nRich+aKLFjl1/1vYProWn8vaoqU4LG8NdIaQ7+56594=@vger.kernel.org
X-Gm-Message-State: AB4q+uHau75Z1uF8h6LICX4WK6+pbjtbFNcKELSxcbGBkZDR02dnA9B5
	sQvpsGY//PbPTEWApUFF95lcLNX0cbOViSOTRxJNXtcnfcyP5pQCiFtz
X-Gm-Gg: AZFdTZd41d9AEXtJ/v+Ssu18+OlSvZeWAfYoMoB/e9vqV4bCtDmlf57+Y4RQiWdrLC1
	eEWNYd9eoln36/XyvDV8uNiI5ym+zq9t7C6E4ul0ya6+EQM4kOhbbMdtc2FIRZ2Jvst0LtYxAIR
	sH7fMh1hbaStp8CkPPGtJmGWG+lko2cN/thotRPxRqC0l09mCr4PljFz9Q0CxMvO1Aytf89KJJ8
	cm75l/ZnSBZUAp+oRoWP1gs/YOINkRlODWwUG54zB22YPSZvN895hPueeF0OlmUrLPfmq1PTwaT
	4QPkbpsevllRsgPYn+rvTKc0l7F7eXDTVRoqelT9FyUqkYtkNPhKfwjPnxLnbIWrPb3P5FV0Il8
	7qI4J0/DNQe0cthnL0B3XxqsTdtV+++NDKxK4jZ8QdmmLuiPJb6BGwveG9VTUAvVxq9yadb6GGU
	2PPnxFGJLSz2Hr60SG07h84YO5MRJ6CUso6S0JCBxdAmCfkM2C52Zl2yHJVnVOTulMfYUtYSEGM
	061sGCDo4xwogvYgkr3BA0pDBXqI1DDynp7/JjF6qYAlOL501KKL7PiyLPopih+p3JSocv8bRRf
	1ymWB6dx4/U0kMTu6RicLb6Y8y4HABf0SpkATyHSCkAP66M8VVVdhJdXdU4HpQ==
X-Received: by 2002:a17:907:9443:b0:c55:8652:d13b with SMTP id a640c23a62f3a-c599c655826mr424720166b.16.1797858157024;
        Mon, 21 Dec 2026 05:02:37 -0800 (PST)
Received: from aragorn.endor ([195.136.82.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f2916sm172580866b.34.2026.12.21.05.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:02:36 -0800 (PST)
From: =?UTF-8?q?Krzysztof=20Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
To: Mizuno Miotsuki <founder@crepuse.com>
Cc: vkoul@kernel.org,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	krzk@kernel.org,
	ulfh@kernel.org,
	m.szyprowski@samsung.com,
	huibin.hong@rock-chips.com,
	rmk+kernel@arm.linux.org.uk,
	sugar.zhang@rock-chips.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] dmaengine: pl330: Fix unbalanced runtime PM
Date: Mon, 21 Dec 2026 14:01:55 +0100
Message-ID: <20261221130228.56543-1-krzysiek.sokolowski@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261015-review-pl330-pm-original-v3-v3-1-5be09f37df77@crepuse.com>
References: <1650450456-34351-1-git-send-email-sugar.zhang@rock-chips.com> <20261015-review-pl330-pm-original-v3-v3-1-5be09f37df77@crepuse.com>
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

On Thu, Oct 15, 2026 at 07:58:08AM +0800, Mizuno Miotsuki wrote:
> -		power_down = true;
> +		power_down = pch->active;

Tested on a Powkiddy A12 mini arcade cabinet (RK3128, 4x Cortex-A7,
256 MB RAM). Its SD card controller (dw_mmc) uses the PL330 for DMA.
Without this change, combined SD and USB network load gave "Runtime PM
usage count underflow" and "pl330_update:1678 Unexpected!", and then the
SD reset path oopsed in dw_mci_edmac_start_dma().

I have carried the same one-line change since 2026-10-12, on 7.1.2,
7.3.5 and 7.3.9, with SD DMA on by default, on the A12 and on an A13
(same board). Six rounds of combined SD writes and reads, USB Ethernet
traffic and all four cores busy showed neither message, and none of the
boot logs and crash records saved on both boards since then shows them.

Tested-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
