Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247869;
	b=b9DR5cHf3gGX+qPXoWfFeaml4QOt3w2c4FG3u3r4F6yDpOjsBVCqa76u2gW+Thf7fT3w
	 Q40pRsuP/zocdbL1VA50yvXLxi/sBl6ULd6FM+sxr9N0bwlXcAkyi4B/nMlk1CYoCsdXR
	 ztrraxefqNjKWwUkl83fD8duW4b1Veg1KSdeoUFqNDixpQ4kXcqmPpU60kA5nyTrw70Wk
	 tAtmn/gQof6iZNzZDd+bkMOuGD9l99gm3RO0KH16X1ZT0r8GYBMxkIds0FlhN5EL87iuA
	 /gyswvVLGaKdGioaeRScRcv3nWDZdCcfJr/I75p5emvNpSflwEEjpHsaTVEMllctSNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247869;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:Message-ID:
	 References:X-Pmail-ID:From:To:Cc:Subject:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=WIxn/7SAMtHcRaZ7NHc8L/BLs7o+7RbrSPkcXOM4OfE=;
	b=nwZNwzajxKazfSZ9zp7/cNllLn93Ihz0bOxnT49qHX76BtRacL2dFNTyjXnZnIIJJ55p
	 ygAk1ewnWRuxWPd2VsTvU/pFe2qWFFQycHQghK7vxWscGT9Ikh2IPkwQVu/YlS8GpPsAg
	 CsRU6hkZ+kvT+uABBvVJDLl6VdVjsGDs80KvhwYE/iS4jjJNZpIgji8Q9HDsH1prwzcMm
	 oP8VdCePxeu5zSU1OIdJlF+RkuOZTzEdz3sWzvkPoyW6rNTo4bhZ3hI03eSYTUznQGjJK
	 7ESeGkuvSpSUf+V8lPqYxO/Q+1FG9GjvlKPVf8ISEWi8C0SH4PRihprFweP695P/qqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=brar.si;
	spf=pass smtp.mailfrom=rsend.brar.si;
	dkim=pass header.d=brar.si header.i=@brar.si header.a=rsa-sha256 header.s=resend header.b=lDkzKyh5;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=d7P7OdUl;
	arc=none smtp.remote-ip=23.251.234.58
Received: from e234-58.smtp-out.ap-northeast-1.amazonses.com (e234-58.smtp-out.ap-northeast-1.amazonses.com [23.251.234.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D118B606A696;
	Mon, 14 Dec 2026 11:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D118B606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=brar.si
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.brar.si
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=brar.si header.i=@brar.si header.a=rsa-sha256 header.s=resend header.b=lDkzKyh5;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=d7P7OdUl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=brar.si; t=1797247867;
	h=In-Reply-To:Message-ID:References:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=WIxn/7SAMtHcRaZ7NHc8L/BLs7o+7RbrSPkcXOM4OfE=;
	b=lDkzKyh5QE2Cfo5vvVIfrw47i5gjgjZ6IAQK+MBieYI87GPKt6Hvx/bJ6kHHjvtV
	H67oo/ckpNBmcaCz3I0Lfu6Q2PV34qMzawqBQqDJOU2WBSRmoBYHLfZ7FmgONTeXgPL
	cjOEOOMHeVgJvhrGoQmKNOSMaqMJwPE01Dg6pW+8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1797247867;
	h=In-Reply-To:Message-ID:References:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=WIxn/7SAMtHcRaZ7NHc8L/BLs7o+7RbrSPkcXOM4OfE=;
	b=d7P7OdUlx6viWYuWQpQrNvt/ZPZvKonvQvtvRJk53NgPZXAal8cvkgEPBAJonn9j
	gvO6m6yhrrA4FBZjXt5NSSMqDluoeXzvRw0O+6J69fASxO1x4SfY6Wjb8yD2ZNyoBem
	l2QJWnG/a/05ixFoOCNdLPTXr60Hux67rzgIPPUM=
In-Reply-To: <20261023-smmu-sm7250-v2-0-8bb881ce19f5@brar.si>
Message-ID: <010601a2745219ac-a6588ef4-a8a0-4192-af64-e9337368f0fe-000000@ap-northeast-1.amazonses.com>
References: <20261023-smmu-sm7250-v2-0-8bb881ce19f5@brar.si>
X-Pmail-ID: <1797247866852.649c6c954205@brar.si>
From: Ishu Brar <patches@brar.si>
To: will@kernel.org
Cc: robin.murphy@arm.com, joro@8bytes.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, 
	robin.clark@oss.qualcomm.com, konradybcio@kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iommu/arm-smmu-qcom: Add SM7250 support
Content-Transfer-Encoding: 7bit
Date: Mon, 14 Dec 2026 11:31:07 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.5YL5VvZ+qZ0e19wo5UdMspzrKjMAjMWs/SlfuwHJq77JVCQWpVGwyETo7FaXf+sztO4bYMxF6WHssrYHSY+K7X2T1EZhOskwm44pQQStdKG0Jdj3d5ybzIXFkMTcPBXllY63oWIrFhJN26LFqLzTuHiXuqj9UCHxIuFhxi7IM0GCfceBHtKocmWdFsR9dK9X:1.ap-northeast-1.TOS0vxEE3Ar6ai29fkp2i/jb+l2iigajCGeLfF7S3sk=:AmazonSES
X-SES-Outgoing: 2026.12.14-23.251.234.58

Hi Will,

Gentle ping on this series. Patch 1 has Reviewed-by from Krzysztof
Kozlowski, patch 2 has Acked-by from Konrad Dybcio, no open comments left.

Thanks,
Ishu Brar
