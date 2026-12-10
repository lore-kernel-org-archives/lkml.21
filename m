Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927220;
	b=eUfCh3SlTwYafK8l+n3nkWy25vNyb/2waidk5OsjBpfEIg/Y9IhI5F1yggoIcteXIwqK
	 1O8vHmhY4hZD+xa9sYNE+U6/Tyf9L7aUc7GtqHzs29BY0bbTpL7y2GPYefS8AqHmAyqze
	 5N2XcRIF0XsaFRtd64uKmy8vy36UOz16EbNYjchS3ttaLYLNp2pMCAkUfVcr1ugJOyLA1
	 IrtGQERcsfLaxHnMhJXfMk3og/J/ZqEM9qeUsnvurfHqk+EOLBvMnKvOnLYoWQvHetx41
	 1oatkz6kTsTkxY3zvxA1sEHROBXxnYm+Bmc0orUSnsDTGQtWlcbcuAyVeP4QnK4djrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AQezZ1vBLAGuZtwXMrp3th7VH1W4syJsi5F0WkoXayU=;
	b=lxCWLkpplKAWZbzCMebzbi9QQ7OLL+92CNxwq0SOntypz+NMCmx/kmFu74bjYzsTAQRj
	 T9/acLsMWzA3zWLcbjYqBcCMiNYuD4kGIQ6aCXR+IJOl8Dx8d2KQ5Dx6LN6CDGWIiJw//
	 uU3Eu68CNITdpPZm/O9G9UNNxeJjUSvrXYAqDjcPsHr+yiRGC3KU6cdEy8ADpXhNeSaGe
	 D+vzRw5Q7QW61R1CUMZ9+mCffsJtdc/TO8SG5fMHmvzUr19hTCF25E+qYHT5pNRFEJ1q2
	 cwI2WbwcmCV3/ApBZgOrrDMvPRnTW+THHhq4vbxmgvhb41nX6UC2XfSPqDF7xqZRliw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiHhtEAV;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E07606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E07606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiHhtEAV
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492f0a1b685so66461f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927217; x=1797532017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQezZ1vBLAGuZtwXMrp3th7VH1W4syJsi5F0WkoXayU=;
        b=SiHhtEAVqBQnV9ab6xo2x8jb0ZDTGKETEYwU76e7GU9VpzYhmJs1SRIR5N11peoRAx
         hlei2kheSWpEFF3tGirFi3k3hUqn9aa06fxfTRsbx5QRitm5/nulR3tpZdMQCtFYZZc1
         sOjdTJTLT7Kyqbiam7aESk4+IwJi3+e6HrK8aIXXrRQZiT40OHe+IvXGhGyMUCIcDI9s
         ZlANvQ8e87NJ80dkdNzfpFMuo1tXWR6ahpEMvJ+WwQ9xtGT7fhu/m1Q0Buju7dfjWIGv
         FrkTvBHOQFixbo4LNMJHFXKNFrtsJDJpyC+izVLiWEZjHG3G7/BQ/lHafIUHVMz1heyP
         ydNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927217; x=1797532017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQezZ1vBLAGuZtwXMrp3th7VH1W4syJsi5F0WkoXayU=;
        b=oRnk6II6101EKmCgM+KCvoD183uDddu3Mz6WjVYeKSW7uUMsUKV+jRKe90CZjsa0j/
         LzoNfHNkdG3gMMrQT91OZ/m8xITHOydtwIFMjKbYPlGPkIcitWadaYAErOCtk9HJVhqV
         KkrCXf7OLnsYB/HudAmQ0WHHpsFK1D+oM4o4zr1w6CSym81KZiULuVMzFNbEOEg6zLmu
         7J3/SvB0EbwNQ8a8tw1pUT+33sAkO89DBpuqE06Um5h/pErX0XiANiVEKYBoJtRrtYve
         /4cAW9XwYFCBWhwij1PVgwbEc0dECzRFLGqGWML3krlWttPGrmZxb2XL4nIl8kr+OCvG
         A76w==
X-Forwarded-Encrypted: i=1; AL+hErGgS4v7K9MWRdPpMk4pHpkA10GyRLt7lR1o79ok0TEVb+JTIYOOG/hc35Mkb3Ai+HQNPrGGfg5q03wfuzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPdAvuzlS9XnS3MdibaHmdANHpjP4kaNcDSaoFHJVALJHlRjuY
	0Ylsrqlp1q6jxhJ89PXak8wASE0gWxn6OZdrsa7UVJihBaITV3CqVc0e
X-Gm-Gg: AZFdTZelyzg6gS17jOSVa+gJ2ovx7Jdq6YjMVbirPUbIfL0DPqYZz+wWa+IKFIgi35U
	GoyGp9ME5ECvtin8FJZd1BwKhBHOa7AJnGAL3CTCBAh9YP1Q8X5IFX+bIe/gAzpvwomlXY55A2q
	gQ2eDRxaPtohiB3CND/8Kh3TUuqUfyCu0cZU478Xxgt3lYpCkq0c+wNUL/ETapzRDssoge8Zo/D
	YNza14eAorIELjzO0Xm4pP40xQ6wbUTYaGWuOHS0HuTqrWonN7bJbY3rYuzA6PZa+YBff2Yk8aA
	3mf1AVvpUU5HntXRrWrQbmySejuSGYTiXSH5GnI//Hbg0UsspfKl1eS6j14p9ILqtgKepU1PXDs
	QAvMCGQ9yhUrflxwxpWLUl/tE+NXwp4BnflYUkHiC97U5ioSYFgI9Q7jLj1maWmEBJ8v+jhfCH/
	PVkCstU6/mvYvu93VbJ+1eU0eVFjM2RGDGpsCNDqPgQ+szT1ovQUrDWVxjtvlHNmvFcd5pFSv1C
	NqqhzHD4uAEPWyteWTpIQWyB7kAo2LzUUQ3L+ddDk51KRQAand9Rj+YVDAfWjscjnarShKAci41
	bTCljSy02/msxjSMPXdpUIMaOrkHOY6LH7ZNlFbY+duvwPzOyeUx+2mR6/2txSsVWz5IEOrUvmv
	/
X-Received: by 2002:a5d:5d0d:0:b0:4a9:df02:6040 with SMTP id ffacd0b85a97d-4e33a14c8aemr209001f8f.3.1796927217379;
        Thu, 10 Dec 2026 10:26:57 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:56 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH RESEND v5 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Thu, 10 Dec 2026 18:26:19 +0000
Message-ID: <20261210182619.377618-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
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

The binding now lists one interrupt per implemented IRQ bank, and the
A523 has no PA IRQ bank. Drop its interrupt.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interrupt")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Acked-by: Chen-Yu Tsai <wens@kernel.org>
---
Chen-Yu asked for this to go through the pinctrl tree with 1/3 and 2/3.

 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 85ef492ffeae..fc4d714a96ea 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -129,8 +129,7 @@ gpu: gpu@1800000 {
 		pio: pinctrl@2000000 {
 			compatible = "allwinner,sun55i-a523-pinctrl";
 			reg = <0x2000000 0x800>;
-			interrupts = <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.53.1

