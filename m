Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331426;
	b=nmlCrsF5gljysQNUoTT18CbAFTsbnZqINNVR4/2ZPcKiquaRPTxSfd2IPnoQKdLSig+g
	 AuRlkKhFQdmMvEY8qwOOk54RIc9QHWSRQA0qZZJmQ3fKZz0kLfrlRjyOdwv22+LjBlRoV
	 nKwbaQYxSMk5HHfL4ViHmkiC7I4dnDGeJz8hDdpm75PKhIkPdRtkqkoMXX3c7k4thK0AT
	 2tmBZK5U3xMXX9YTKwvxAHttgEJEEw3K/tejhDaEYTFKt8Ip6rWkxmE02YT3GT9m6ZSuN
	 KRg7Ywq9cRR1NG7aLZXBcgapAgnkHT/P07pc3OHRmTyg37nPpdM+qA01bLr9Qx2dMxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=;
	b=K3yGopU37NT3IiTyb1fseN1hnjpA+RJCJww3Q4k3CEvXi90XEk0MDNnyUUXelok/8mn9
	 tb2CD8VxryJkgYsIqmUo5JCZMjUGbhqydQS+LQc3uzDKJlbnok+8zk68wjcISFaFiTD3y
	 FAQrp4xMOfQhGskx4f/GIzS+RSNMho/mVcbbILhQV1Udz8B0s60GogvsxVqKa1yRMLZ6A
	 bbTBxx2a+wPrgH12revepLhGXvukyqgqII9ktbQ5yUi94u6roFzS54xlOSY+roE4wDc4t
	 /nLwMegg5oDTx/M5QnVs/UsNLX6/Rhd/Hqq4ZyWaSYwEtA22B1dMFtEskkORcQkFeTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggQx0R9s;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F52D60A2639
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F52D60A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggQx0R9s
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so425558f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331423; x=1797936223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=;
        b=ggQx0R9sp6jMJOtvrCwbZD379XIBk8UC2U3fF4ioec6JoCIK3eTcXduMyjJaWGXZpK
         ozcVqz0K0Z+kik7Q7eYZUsHdZeKTTkUuAK12QO8Z6bSqAGGyNRZYOuzW/rkq/0aeE1eF
         Ouv7c2Zk7KgZJTjuUjwrnccc0PwOMvIfDDQCHMaXVq6J1KAzuhXJm4f/dv+TnsXuzaiP
         AdzeP2IUCyLXs1ijKa4oPHlhbQh5LWOAgPKW30a+wTzf5c+oI/nKqhmzpyxaZNzSL6yc
         w4jVkiBkyNirJ+AQswXAmPnoqbSHnpz8HtSf/iwm9gzP3TyvHrvM8eXFLmyGgERJMGHI
         /FDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331423; x=1797936223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=;
        b=KHXCsK/rjErYeZp5h4AGwkLb7DTyVWxSWKSI8SQMg9dfwON7k16fbRy2flQ1vtrjc/
         zg4/IA+OMjJeGvkJRfTw1PEUXpGtN0YrXJ67mhFHisRwbpoEVCII/AbV6Ti+0z5gf3qD
         jpVohVI/2uYpzPHsQjlFAITghqGMuFzlT4nCXM7I+jY+GDXYQYv16KksLcKK8HGPqI2T
         X5osPfeZKEx4Ce12jYNDWGjKFcVfVOmNEJBrpB3fUFtFU779pAWqYo6+rEvtANrdp37Y
         OHPPzUU8aJJc+HJJ1jMBXIxJs0GqKCjgq0+qQoaV7wmoWLBoAZJxKvHUAYh/Cu1Y886Z
         5lWw==
X-Gm-Message-State: AB4q+uHiM3rfAyN1hoxN9GImVYsPX1mOPf8Vemp5bffwbtv78nngvJuG
	DNLWui2hgCwdtmG9TTTi3XtH/jel+CP9SKsOiTFyt1RdoFg4HLiDvL+VECRmppRf
X-Gm-Gg: AZFdTZcsJeZfgm7i42GGCFRtyvfjwMIGeyNG+FzkVllm0cOuznZ5mZ+cSRraZgeDtBY
	slekh5m16pSjjCSJvZn13GgloCkbrFalU3gBa80TvPCsQ1NPaJ7kK7fcEbqXL/OSjp/zK90sctX
	TYYPX4274alg/F/vWzYTIX9xrfUQSOK4P/g4pvGCOjyu8DCvUBsoQy7weNVfhLJDxFZURa+yi27
	+fjNvuGf29oj3JJlJWNk6AdWlLgUbCEVLd4JU4K7k4Lrb/kdP9DpoAd7X4IpTBUvPeDJ9AfKERT
	/5J9iL+7+MoGOYOvgDsROo6isXDAcfeoz17Y8txk/QDY6ldo5yj0R4ZiewnBuBXp9Tc2nf4VL/J
	RzGruX0ONbiBOWI2SzigF4IcYMIJRZ8w1kgsAlKX2oS+0Ei3B2sJgXBLHD+8qyR8knx7pbv+g5p
	C6t3Wg/6gbIPXXcwonPJkQ3IFIdvLqLcAeA39Ey4f3rWq/ZpA1rvUJYa/ZWkIXka8id+9Mf5YbV
	2bjcqiXTvB/uDwaJkA3CeFKXZQnryRRm9Sa+r8tbnqtX58h/ILwH+Q9+ekzmqLp/39k6klsmlyT
	JoC+8Lr58O3XS1guzgHU8zdY75O3HN7KcO9Hfw6bDV9dGRRenVlYVlRbzyN9iU/0ckhRfZ/HD2g
	qvswdAiaaZiCsRsvI3dl5
X-Received: by 2002:adf:e001:0:20b0:4b3:e605:163c with SMTP id ffacd0b85a97d-4e55a30706fmr11716228f8f.42.1797331422916;
        Tue, 15 Dec 2026 02:43:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:42 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 12/15] arm64: dts: rockchip: rk3568-rock-3b: power the NPU power domain
Date: Tue, 15 Dec 2026 11:43:29 +0100
Message-Id: <20261215104332.1959585-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

The RK3568 NPU power domain needs its regulator attached so genpd can
power the domain up: without domain-supply, vdd_npu stays disabled and
every NPU register reads back 0. Also give the NPU SRAM the same rail.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index fe5350f2f..95715a450 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -860,9 +860,16 @@ &pd_npu {
 
 &rknn_core_0 {
 	npu-supply = <&vdd_npu>;
+	sram-supply = <&vdd_npu>;
 	status = "okay";
 };
 
+&power {
+	power-domain@RK3568_PD_NPU {
+		domain-supply = <&vdd_npu>;
+	};
+};
+
 &rknn_mmu_0 {
 	status = "okay";
 };
-- 
2.39.5

