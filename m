Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854241;
	b=HNn/FNUroNprfWL650S/I+p298FWAh5s+evczeDsXfvHVeMYigvT0q30Rb7cLzz6LjSR
	 FGtJqbDqY390Xu/HI0hHup3/a6KeIKex2ivaXz2K29thv64fTknH5tyW8WnQhLApm5GEe
	 WK3jaD8OSkPjKS7m8/CUmyHVNcIOG13tdtezKJF+RPygW7uDwnpivxHa4Eu+kjiKJllxg
	 rzc00YQg14wFlQaODZVOdVqw2hTcBY69lrwGLozzIjJlqrcCpO+a3tXV9zHPjC0nRdtcG
	 gPvr+/D3KfKG5uV1fSGohKgrXCxr8YK+DkhQh7w9PWuHZKtnRZL+RqL6nIMV70L7L3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
	b=HpsyBs5a+v2eZls5dFMJvPEpc+uRepwkj5ZAv7VTcAHslAHMd29Z3ypaMmcssNY/u03b
	 tVeMSI4kaWKbKsIvHNAlxWr7DLABK2UxqtplSgSaYMV9+bi4qrqC2ihsJUOc9FkvGIJ3G
	 cYluTvZPTMQKIM/x6G+LkOdld2Uhkz30mqB5VKSoc9ZnV6x6Dt5M4Pu7WeSa4WEA0+tTW
	 VANX5TBVjnIjv5W7CAjEyCDEZXFEQFHpIaakY/ejw461It9BDKcQOIY1TUWt19+sUUjXi
	 fR+FL3N4LP6sVeLNhOcCniP2D2v8/J2T2l4H+PN0Ez3hVSdAfpRftOMZUYpD8DHsvRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vV/Xg2EL";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D83860A260E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D83860A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vV/Xg2EL
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so30575045e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854240; x=1798459040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=vV/Xg2ELi707lpk3V2eqxZrq+KSs74AOfkAjPZ92Eq/4gV6GBkHBSXbG+8Co85SKZl
         Gyra2DiFWKIlr8/t2UzSS93Cz1rgpZntQ6UtSWU2dJIThYAq5hOf1KbAfzRlKM0om70c
         oV24plp1ohyyUl8PSziNGdBBKYZEGNHXYh2p8bbhwVBK0Um2V0U3iOm+CyTeKhcJAVgJ
         7znTuwR0dgVakVpONzVoY/LT3LiX2shNWr7jGI6+3ut4UZOeeob3piPvRHN9c4wOFP4k
         OEwzvPQnS+lXAiRrKlZVsASqanUee7z4Zcym7cE7U3lTg43AQC0B5hLEnWt0pBcD58Ri
         SaqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854240; x=1798459040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=xlVlrfcWmaZEZbDGG3QAaGjsH3nxvwrzNx3+sMXtHu+kk+9Dh0vaP9sDbqfAq5KjIU
         eNJTtxHl0M5Vna9B87LH/Pr76lbMShc7s5XToQe6caCgO0pcV+DWXeumhd5YLrkp3b7e
         8U2unGAHfO8iRBbVoyFQDvMchRDD5At30Bcb3ckSRNJI7wBAgB81BCQYpbZXGdG7l7x2
         eXa+0aMNn1NcUomFQFtQLTCI6/h7oi47dpBnsfVVnKopvuYEiGpg5vj9H0R6H9+W67FP
         Chh4qe4iLDnfBgec/u8DBGRL/YsszV6A+qoU1szkb5GeO5IVCD8coWEjc+3ElAqjBFau
         4Bjw==
X-Gm-Message-State: AB4q+uGbuzfffPq/sjwmXfSz/pOzuvLBs7w357GX6l+YdcmIthp3HZQH
	wPwv6xMLYM2hkyMFhdYMOoA+fQkjc2ZCmXhtZZjrJ0q+wOKAfZB2JrJp2mvI2SNv
X-Gm-Gg: AZFdTZedYa9qUeyLUhyOZuFIV+TUTkk5K0riY2yZIA6XRZZKVMarecTJ98YdeIRkwrt
	/4ap4jtdwGbtQjdD8WT/p9pN6el5O9NC9SofpfosP+565yL8pi1DaA7clpBYGs6Igg0FsqjbMwQ
	vOpq97bGItAhpk0HCKOyoeWadz2HgH1dwAPnRNEEee8y+BjUpjoIxm+pwp6AuW69ERgGKFFQU1M
	y9o5KQjhnKGvxsIpeWZ1E+nUcT7/N+kjaEY5hizSS1Fz7wATVu+qlQKqoklJmexk8k3C6gBwIYp
	SleL4NGFInSixxJ0OxzqvwQQaBWmdwLYC/HO97VRPGwNOtNtjCp6a7kWrV0rmk5SqWT6t2/tmJD
	xGKCnThsMzoi0NER4PFzQq120BKrUqKuJmB60Qkbt4kTDxsoXlFSsjz815NuhAR3RxQTFy21rl9
	SJoxXgry7OAgdljGO7/fTVMQGADFfDUABG6L7ZAx+D/34sul4IMDFDxGLoVL+e+9RlUiiaFFR+w
	Oc2+gAvBJTdB8taUMrMnVadCPzSBGi4XseIfl+sgf+X5YmPP7qGEoYIhPCGzEf6p9m+jYDSMt21
	OYX9QsXi0OnUlMGq4c72JZUVVgkAo52eFi0PtJJgqx8doqYmTiVxvDt25KntZJjSSEiLaRMmDRe
	wCrKDlvMIn9111drEqPjsL5j0F2GfTwdLrPXHoqlX5Q==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdb2567e7dmr115503145e9.31.1797854239970;
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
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
Subject: [PATCH v11 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Mon, 21 Dec 2026 12:57:14 +0100
Message-Id: <20261221115714.99826-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu
(binding added in the previous patch), so the rockchip IOMMU driver
maps it to the constrained (GFP_DMA32 page tables, 32-bit DMA mask)
ops.  Leave rockchip,rk3568-iommu untouched: RK3576/RK3588 DT nodes
list it as a fallback compatible and must keep the plain v2 behavior.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 7d16dbb27..2117ce4b7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -29,7 +29,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

