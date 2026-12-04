Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427401;
	b=ApNHCiu7C3lb4vw3Ah80zjvrZ2Pg+mppUUqOts7A4MjK3iyzEFzo7iSdrh3EHhdocNXb
	 lBXxRe6GWMmkaqJjvR0hJP1XabaCUId6nMpbWYqCDyT08jF23zI22aO49fDPDy7GJoibb
	 qtjfyYOcit8GhkUcA6HRN5YSU22A4tTaBDnQdjoyOGSejWHbJL7LLlEdKKBKNmu3nLngC
	 qkJJSmxcqlqW+vQLHbJiduA2Q9dZQr+qcwkJStP5wDOPMlplbC79k5TrE8khyjrWuOAtk
	 FcFTATG9FUfT2BDxtgHLaogaexOqa7QPNklN0j7qyRh0CgaYBfw+pGhiq4XLWgdFEnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RhP1H0gfDE6ZN+nCCOU0MdWrGh74OUCnHntgL6jsUX8=;
	b=DpI1sWcm+BUhObauD/TRP8PmjToapf6mHfI56PFzqpwkifi69yKNLTZ6Nx/Ie+kXqbXG
	 T3cS75nVkvrbV5vSo+CPlZ4wH90pSXnx2qszbw2Yi9BURB1Vya8ajUcG10CQHDF5i5CkZ
	 vak/TFMYTyGzAbktUvIbTcckGNuMTmIvsT9LfYxT+1D047hRWWg8mV83xdf/dZ09npbFh
	 FhaX95mlLV6yvoo5c6pG1Xs1AZXWVY8/D0Cohw1u5vZpEhisRRiX4FK94KWRROXIzFOeN
	 ZUVIM4Y2UPBHIvl+rATjlatvrtXLtMsouQyOqBg0+KcUZwrCJOa2soPKbRDuNmJTGbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtSOLIoR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B6D606A68D;
	Fri,  4 Dec 2026 23:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtSOLIoR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 837EE1F00A11;
	Fri,  4 Dec 2026 23:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427401;
	bh=RhP1H0gfDE6ZN+nCCOU0MdWrGh74OUCnHntgL6jsUX8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KtSOLIoRg2449fgmgsVQU73ivVxy/0MICFM0FWjICiMNgL6FfdcBTQOMBVevx6AWn
	 LmVF6EwnAmiN9XU6aCj/Zo43fmL53Uq3xBQElO8y73Eg4y3s3/royTKG3ik+KXaUvz
	 4igP4/Ws6bJwRe2gJQguBfH9e1qFQ2W2khJ647HFEwLGWcFJYlibgYckGIcO6yNywf
	 oHuhmyVHVvFQOziE4IkOUyaAkDXGOjjSGFEW5c2olJmjQDVhwjDCWmy8FHYLHH1maE
	 jxKuEO5C8yfrmwtfhj1uMnEWTjpT4CFMORrf1vLgvO/qNtlaCjcfcUqDVgdkfvXIJP
	 b+KGfDq+vrHqg==
From: Bjorn Andersson <andersson@kernel.org>
To: konradybcio@kernel.org,
	Joonhoe Kim <26rote@gmail.com>
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mani@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: kaanapali: Describe the UFS MCQ registers
Date: Fri,  4 Dec 2026 17:36:01 -0600
Message-ID: <179642739292.1649732.16213612454963537578.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261121164453.26-1-26rote@gmail.com>
References: <20261121164453.26-1-26rote@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Sun, 22 Nov 2026 01:44:53 +0900, Joonhoe Kim wrote:
> The UFS host on Kaanapali supports Multi-Circular Queue (MCQ) mode, but
> its node only describes the standard register space, so ufshcd falls
> back to the legacy single doorbell.
> 
> Describe the MCQ register region and the ITS MSI parent used for Event
> Specific Interrupts (ESI). The region has the same address and size as
> on Eliza, and the ITS device ID 0x60 is taken from the downstream
> device tree.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: kaanapali: Describe the UFS MCQ registers
      commit: 4f86905b3a6ceab55ff0d5a7c4140f571edf9093

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
