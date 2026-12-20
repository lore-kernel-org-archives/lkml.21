Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808395;
	b=q2psgPwXi+DIiWRO6r50CIddIeTtANRaUsE0TcnvXwqGRfaIdgyYDDg8or6lJ4KSGqci
	 DppHWifMe9+UqI0XRYsjD5FPSPpGcwskBUWNoovnlbqP36toEbONPQwWyPEkUB9FZ+XWH
	 vXTTrSuiuxkyPQFJ3GMo2YpJZMSzdmCtvWzBHWuxd/WKmU4yTqwYuGeoE9tfGaUlNLJjw
	 IBVGcpm8wWUs231+pyhbvX5jRT/VDMvvln32I2ehqY4J2T5a6+lfD/D/B4qifHnfHMHxm
	 7+7VcIx7rJalAvGlgBBxA87oO7lu06z8Xrw5bRAJ6Elf63drgyzlhSFIdajDIMYMe0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wT87b28bubWHF16AKmzcf92VLuNrN0wkFoHkiIyzO5Q=;
	b=Vf8YYSeb5fSVOxIJzp6FRra4x10ICkQX7h18n5iRwNxHN9ea7axulj2zbfBXl55PjtK2
	 BIQ8JkHVSj7trh5uHrqARATBJ23Tid7HSCnIZyeI57UC2khIRtQOnViNy0VRRfvTsD7Qy
	 iKTF1KzXnJOp60CGQ4zUAP9o5MTrvoZYbBXDssXU8Aif6+rdOImRVEbSdT1AwxZ5tNcTE
	 K0ybtgCJt0HkERMqEJS7bfMhggMusJ/hDCKH+Ilyto+dj0luhDV6dssF0wQA3UyFp1qyI
	 1oo4Cky64mF+e2zL6/fk2L6Z4h0XbjyFFYetxlg2lab35rqSXla9N6zNU6keEktUpsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niD117gS;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56A9606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56A9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niD117gS
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso36400995e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808393; x=1798413193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wT87b28bubWHF16AKmzcf92VLuNrN0wkFoHkiIyzO5Q=;
        b=niD117gS+UPqUCPLVJnyHgpBq9fnArkkrXbmc/vofOXTOhyl0P9mgLhvBQhzvqYYIl
         lKkF+kG2j5HU6DAnLrbGUKUpJQL5lGy1plxxlFlZJ1Z2ELJedoxuucdP8l8QNHabf5EU
         KuM8KKH+EpJguwXBml6o8ZYbTO66+8W4iZazFX1MoRArmYsi68uQi0zikTlak//yX+tl
         sWgAqfTkV3KARIXwrWwnvf2UU0Jwy3A8SKRP5zE7mL87UD9gtZMjEHllTID1bMBQjO1C
         wqRos9CTwSBjaURPxXGOv3MKTZogTMlpq3d1SRCst6bfKLboc2sR87KKpCC4ZO8uif7N
         Vk9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808393; x=1798413193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wT87b28bubWHF16AKmzcf92VLuNrN0wkFoHkiIyzO5Q=;
        b=mAf2Y1soCa1DEoStheLKgFPv2YyeuNusNB+Ns3CtEQPIKMWdnC83Np2ow5NCHrhYvj
         81Utjou+d/XfVDxqKfNWVJOC87Xj+CxFNuiJhHbS8RN7cYooIAqPSSJq39QI6a+6aNhn
         EZyqTFnrTG4iqN5uroCUHVv0mgu3yqauNlvCEieim4iYN3Z35LchaJnw6ezRh/rOn70N
         5XZtXrZk3GqaMTHNKW6RYm+V4nyMeAPCDsUFizOOOlpqQefmYlMsMc6a6UUAvtUk4YBH
         wJnhXVmYEYV3y5dP4uloRwe/CM5j99yO6XRzcWYQNNHGOqG5Kbyym2/W7nCk7ZvWrE+s
         QDug==
X-Gm-Message-State: AB4q+uGDkKfonlbwpemcj+7BEMCWDJvidY8mEu7kjVOYcVAxzEGuddq8
	4cnEzr6lQbdzearjdiJOQO2u3Q0Vzh1K/HHktYpGnWfBre0IJfUWqpmnDBomjKb+
X-Gm-Gg: AZFdTZfLzhvTW8TMrCniPvvIurDXXj2VNHVoj8gbjR/XoV10f9TajObzVJVba3jqyAx
	JUUOCKD83dtkHfQQ6dPNg0FMf6uy87nhp8eeLPKQWs9+SLAwOBxShYlHXaR1RuXIIle5GLZfG50
	aP01R8zOB5YwXZMKvvhbfEXs+ZOhwVPXbHW14OSZBt6s5yXN7BG1MUS7wNLJyXY+QVi0caNJ3FM
	dg2j+cRp0l0zT74cH80LoexbzmFXeK4tkzwr9hkXXtEo48Jn0sT3GpTmUOgxA6un24Bj220BMoe
	7LDV2fMwTjiQkYwh3O2K+j2Ad1uzrLEOYvju0xY1QOz87nx3ESq7lPJFfS0Tmiu3EtO+wkqrFwW
	cH9VSuGyqu9+q25bjdzw9eP5chAbdGaKH7PALtxcbitN6dldHx4sD7jR+iKcxd7aMfn1BK6SLiO
	eXc4UM9mertREcssQv4/OgueZuwto17wHstysn4KgxbC3ELifzMeLZv7DImn+ch08/NuG0JGJoz
	jLB8MxLDbcs0+FTWwDokUUtd0WOlofvFXqXU5bJNJYcQOCBY0GJ3AS/wxTf/0S4hRO4eU18TT2v
	tftUP+KaNW/T3rQ46QFuD5Frspx6240AhlbVLGkTJ35zSPs/p8r/mq86GYj1GVm4xAK+FO0N6Nr
	AwkskjGjmtJMGRixiFlZRxY8V
X-Received: by 2002:a05:600c:198f:b0:4bd:9711:25ca with SMTP id 5b1f17b1804b1-4bdb2482212mr98840845e9.0.1797808392956;
        Sun, 20 Dec 2026 15:13:12 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:12 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 04/13] arm64: dts: rockchip: rk356x: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Mon, 21 Dec 2026 00:12:59 +0100
Message-Id: <20261220231308.40951-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
must keep the plain v2 behavior.  (The ISP MMU has the same limitation
and can use the new compatible when its DT node is added.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml | 3 +++
 arch/arm64/boot/dts/rockchip/rk3568.dtsi                    | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..2c275d59d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the driver)
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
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

