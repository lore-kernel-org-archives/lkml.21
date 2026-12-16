Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408710;
	b=wNgb/ZhPVX8IU1rZ72Q2w6Aww9aIwe2181E6QuAjUV4qNKp2Z1Y51nNgam4VOw4rAqI4
	 940Lqsnaei+pBtutkpzXhCqAudTwxvwkjTePM0RhUYAcNTUAZ/aaN9DoqFzAKxM56jrCB
	 WNXkEyLYw2k9TG4WvanKekAeAt0XFoyNfEHgEwS9EpIuYsny3F8ykf9EqAfcwOs1TF6CJ
	 FVEk8wdw238E5jHCmGvk5zI7y0Ua/Or36XTSizDPi9a3XDPjQDg3H6vFWS8dNT5SiZjQ1
	 GIP9ntgv5BAVfGlH1vGeqFYcemstD/2+DaeFrT6xKUn17Ui+GOv0gpI3mtOecvPdbbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XqB+QnmWu+YkWcUxmFEAmgpmZQOGUuX0FQFaLKDWaEY=;
	b=t7EGCUhB0dsv1wiO6bwBFGB2X9RNE7S5dFDUmOdBTawbQS74wN1coFAG2Ja+GgN2osDZ
	 EnX7MF9VwCfHCS4O5HjgiiLU1uYnevPpvdagj3Wexxk2z+fi3Wqb3xRLXQ6GRd6bDnZsL
	 hl8vUSZa+rPHpFl3UnpTZ9Hh5JcAPOJU/IXCRBdKGZ856NbRUZ0dUp+5U0hBFWeV4dD7G
	 eDzVrE3JXPul/3WL28IzqKkIOoEi934HSRUOUNf4oy3rJTuJvEmC1HxxmxlrpHh/LriDE
	 eVYvIp1Ov9ev6fNEbAcPZJsCRJlKWLFOZu6mk5RGOEshPJoiOloHZTWMBOlgIJhZA3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xP1ZF27V;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A55606A6A2
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A55606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xP1ZF27V
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so9410745e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408708; x=1798013508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqB+QnmWu+YkWcUxmFEAmgpmZQOGUuX0FQFaLKDWaEY=;
        b=xP1ZF27V1neOBL2IlajoM5dogk5wa9Sv/K6sGeJzesP9Dq3Ck0RASominlTpoNQfbX
         9qe1dbJMy3zxV6GL+cP4TAXQJD0bErv47tbT0+dwvQTZiIRBlYtE1McLZ9E1t1GqmS0b
         6J8kOxJQQ+QSkVe78/hH8EhD0TtFPNNyzzRVAPsDr0158BGRk5J3lKgpWDsIBj74qeVX
         is0mwncWrPjqFNAsxDHS63pqkobVRF4zICiJk8+Hk4eSN1Y0kbKG9xAt+ocXwMvRwabO
         O81Z3ajqMf9XZ3sOEWuja1iaFY/x+Aa8biMuAbNa4qj37aHImUVWYoPBta0RyTnOclVB
         +QZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408708; x=1798013508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqB+QnmWu+YkWcUxmFEAmgpmZQOGUuX0FQFaLKDWaEY=;
        b=MgXHpRS+n3HpVRiWCIDTgehikVcHhepl/pVAv58vkZi1rp+7x2VbWGn0J9tU++6rSA
         6VuTOJtpf3HP899ZvTdyUh8y4Vy4IyrOciQOgZBM+Ka0tAEVZlqXOdIvjctfFYLL5n4L
         VI4B6wZU8x1mGw/jxcCXlpvYB9Hm/E+OWwa5+lXE9SkHeHA10ijM3r0cfE2Sw6k8LEv6
         2kbl8FnMgVfshQym2uI2QorqQdSKeXjE9S+EGEy5UmVVfJwws35vsCp7aRI/Z8G2ZtMD
         dKNuDfa8jAjq98BP0WX/CiEWvcHC9vtnUiDhHmUemSpey3NDeEqF/k2tW8NOd05AzSL9
         Rh/Q==
X-Gm-Message-State: AB4q+uFcAD/1uI2P3/PFwqVgO3HY3BeASB+DJiKM6yosDMltqsgwRjmd
	LvdYlH0Me8hCkqwGkUe7n+IxTWiQuFcprSi/UL6zN2cTRjk/pjnjQ5/mOdwAzyKE
X-Gm-Gg: AZFdTZcQUxfvAxT4Q7l0L6UwEdyculqyP/ZHY+K5kuAMMgvULTvhF8wXfWxyhjhkgc7
	XIAVXkq4ZLx7qEkCMgbOHIlp7devkA7zYYUX8nzaTht5+ALIypCiIGuCRG6gCy/EMSE8VM/K6ku
	DxhcfwiohR7jjp47dngqBejQqLouTQ+Nks3y4mqXc2Oo3UsR6ENRcaZBarJ9d6cHD8KrJ79nKyx
	prczQMJtZK/coDjAatWwHZhlR/9wRASausLpMLPkNCdBA2efSqxGBRjmxn4XlHWLNqmZF0nsgBp
	4CO+vBvuzEYH+6d7QGuBbom14y4rOZrTHO2UW+UHVP69SlDJ8ZSH1xiqf8+QlYrfCdqAoLgeeDK
	m51fETs+2ZotMtAh1QiIjKxIRWI31Is2jE6EHbYIr5X8uShjZrOvfORkJdfC6ME+FgmOHQ3ELr3
	ASL5GOS4aCkXA5FzCcjzH2HYzohunUlDjk2oD1XAk2KhUcQqK5ztkC3umApcSeghPxP4AeWt2FA
	bFxl/hYNWQRQbZOiLij+OeDSuJtMMXAwQqxDGVrReN9Yo3b1Q9gWtFZna3RIXky0aARxxkepXlC
	B+vRBlWGaLiaSvTE8ChY4xKKy2QH12f0gWIhOGTQY4tbC5Pu68YsSDVdsxBfE0lMTpD+5Xn14Un
	hDIAkccNUArepUQVNztAG
X-Received: by 2002:a05:600c:4ece:b0:4bd:8168:edb5 with SMTP id 5b1f17b1804b1-4bd92c72b01mr35647245e9.2.1797408708521;
        Wed, 16 Dec 2026 00:11:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:48 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Wed, 16 Dec 2026 09:11:34 +0100
Message-Id: <20261216081143.2332759-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index c366f9cd1..9d618b91c 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -601,7 +601,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

