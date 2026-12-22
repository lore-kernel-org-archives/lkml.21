Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947089;
	b=X08sdFut4MzU6tkk5Pvp2nYk2ay7NlSgwsF1kVgod23LCOi9a3rl1Vmg7wd0SshxH1ve
	 fWJwpO9qS83NBBNUhpqBxB3VEPUZ9iEhDR7UH7tCVddR0dY0fg4VhmiesaoU7mC6kn5qo
	 Q8i6hkqz/f9yF/Qtbp+785maCYdZmEcaKiGV+gM3ZlP64J7VD/2ztWcf7KwUyu9sbvlC9
	 RPj7VSq7Onnn3iqhCVbb7kmYycWjLjTngjZQTUh46W7wdT3iFK7T512LNyJH4rxNpb3dz
	 G3CG7/p7P4bSnXCSDmHMI2JR1n6rfcC/I3cLegHbm3OGAgKQ6zWf5F5LX+kcP3gpT7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dS2lr5Di74uO2WKHQrQVJjsToPU+PQReYnCrxUrJpJw=;
	b=bAKb45kP4PapELPWcYFbKIOS2PPt3X0MGM0AWE+7gFZymOMZLIiZEVz+WkMnE+boan3d
	 4SgQfE9wk+z3axGb5dE6dsubIaHP3YNihVCZu9MPypVtSWBPBLeg7eOHs+Tjp3lN2dO18
	 NnvkKTclRa7kii9sV3HwGzkip4vDoABGy1i+lE7lqcpM4D7uLMNwWqT1RGWYLqRlH07lO
	 8FIxMY7JHmQogVN0OTHOb8qDMjR82KNTFIBa48LaqsumgUAAXrhIwwsJkJzxPT0Rb/4vv
	 4zY0bklDJCyOJz7OQFhxz+P125NE1NkYPQoYLwGqtqOKCx5VFYeHQMCwAwZDhu3bx7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anWVTmGW;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4002C60A380C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4002C60A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anWVTmGW
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so6255015e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947088; x=1798551888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dS2lr5Di74uO2WKHQrQVJjsToPU+PQReYnCrxUrJpJw=;
        b=anWVTmGW6RsLq5pkQh7/w1Y01nhvV9j+XgkdVQmiILQ91H/dbHDBJVlcG4nUnSmRUR
         RDczExe3Q/6TuCJKLyXLPmb2D/FoaVgFduzHDEYWC9hpk8qL3JQnOztrGa1Oqm79Vjvt
         R0wbr6VnWpdZ3h/x0HEGvQu2e9rhXigJ2rqF3wsuNfH7mde029QeFdNvVGgBw3L1rRJl
         DAXp9o5oo7F9kLTh6jyF0Q4KrB2AVCZfJBS4LDb6f/3sbIwIzvg62G+9y4IjkScTHtoi
         aP/lQeTrf/aPPU1Bxb00UYgGoKBMdRg9/8f15pqWJwOYln7r5AyoJsSDIExttHxXwYIj
         0mQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947088; x=1798551888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dS2lr5Di74uO2WKHQrQVJjsToPU+PQReYnCrxUrJpJw=;
        b=EA6XFqSaeD82ONDeBqE5n5v4Xd5AI7PASlFYCeSXo3lbFmSj6wHTrWzZyt5hrJ2Lsu
         E009YEa+7RMNeP3zHZnWhPgXHxwnUrrDAFkcgDy9XQB6VKU0DP7PM4kH+Q87JAzfpnCS
         5IP4OIKGVW6L4oAK/t6VEvhFVZOs6aI2tnoJU5pruNMtik9tmFs2SZtibsQO/nlP5gbp
         hnYkgprqGawUpmlGmq8kx41u+UXD3o65mvz5tN0Q9CNQMwICdpJs9hJNJYOxIMyRGwxO
         xezv4eGW1P3FLw7y/+s/iYtfAbmFFX1+5ue6dY41spdi9yBxC00n3QIsjwKHXK1nn/El
         3vBw==
X-Gm-Message-State: AB4q+uGTJC9MHyQAzb28Xv30ej+U7ExQSRRM1VK3MOPVUemd549CnmNh
	plsNluR19aNBcE8glwOKjhoTmH9IutfvVXoAY9QbcXC6KDawIROz40FIYFU1kwm3
X-Gm-Gg: AZFdTZdQR1/Fe7qtleGXW908hP5Nc3DDwqMka2j3G332TKktE2H+Wclflj0gdlWavrB
	uS3+rWUSvAxDdHcgZVujP3dO8uDKnKuO17p4Dom0iqyUnu4fbLKlm/nzP3lQkUVCBsZqGmWiBe1
	YY8cKjQWR8Elgncm7NynRxjka5mdEJglJYLYE5aTySGJInt/FUeZs24Be4Y6bcZIvAVySQEA3St
	OPnfp5AwZ4OeIYjf652ZBYFdlvn7Zx1+SuV10U3V58AUa046t7qRoGHTGefUm2styPo1yyz7x0n
	fwzElbKbKiiz+mw5Q8S5DblMmRdCeCVCum9of6BtuI0aVWJQ1jS/kk8kb0RXlhsooNVeCilgXPB
	iH/Kr8jUyEEwzk1XfnkbzEJzN3PCDZFRtTvhhRQcVUM0sHSxb2306/D1tenq6Rwn4jOQxPWdBxB
	WU3GxmmcmHWMJ47Vdo8SPl05xGjQO0X8ZkfAaiaEirs2GciN7t8Q6KHDRApT5MSKS9wSOaBpCnQ
	pdVkbE34hTarcBUEisjAX30C1gEukgFiZ5ahBUL+lQPXvP4qmoAw6Z0nfNSLsJA/tCcJA5R502I
	WlcGUy3BnnPw+89ocIMsOCV6vAHMyxkmpfAqOEN09sRE4SCJH54eUG3uaWTq60I39KbJ28HL9DC
	q3zdIEaP6W7PJ40jk6cS2
X-Received: by 2002:a05:600c:34cc:b0:4bd:c57c:ed15 with SMTP id 5b1f17b1804b1-4bdd0107caemr36873865e9.14.1797947087571;
        Tue, 22 Dec 2026 05:44:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:47 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Tue, 22 Dec 2026 14:44:43 +0100
Message-Id: <20261222134443.120120-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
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

Give the RK3568 NPU MMU (rknn_mmu_0) its own compatible,
rockchip,rk3568-npu-iommu, so the IOMMU driver can keep its page tables
below 4 GiB (the v1 page walker is a 32-bit AXI master).

List "rockchip,iommu" as a fallback compatible so the node stays bound
to the generic v1 ops even when the driver entry for the new compatible
is not present (e.g. when only this DT series is applied), instead of
deferring forever without an IOMMU.

Link: https://lore.kernel.org/r/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 185595250..26138f859 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -43,7 +43,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu", "rockchip,iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

