Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392259;
	b=cULOPFgTKyxt8RLaVLwvwd0xRaIGCt/41nu8hkZTmJjuski/Wq0bcVoBaWSH4Eb5pH9M
	 0yqMWk20gRfvtdI/GbwZtuwr+WiOl9+mdQOd7PmpJ+fQXPjgAl52pO54dJLtM4mr/0Lwl
	 zP6p/VZGH8Jjs58exWSLmeGxlDuA3KVOJdBudMRGou5/+y6STn8mNbp1SWEAMuCydUoUa
	 58QqYCy08iN9tUHycv32RDdPT2GY7d90WnNTp7Ok21AJYBXQefsjncAVDOG0Bus3azPbQ
	 Si8Nwe4tiwQtGCL2DiGXkw2Ymji39XoRAoO/LEKpR/NcIAo+rec3Qyun9IGSF6eLX4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
	b=EvgSOFrClRN2KnCe79cblVfQERkoTb4uNsqi0dwP8kV9gXZRPkcTVXQzzjg6P9AR5WXh
	 XTvmuRcfYrChHKl1GdLK7/RkqxErmlOiuewMYbQ/7mIkMlsrwxcjC8QZiqNFKFNJmMMvk
	 SG/578cgaCQCmsa8MLTruxFHsO/SjJxKlaV2pxr9e53C9Tr5fsND2tpCJCiQ5YNFA+6yv
	 T5Xm5xqvEW8E+grvGlpsYzQiL8ZqBkT3Pl+luAvQpXxNbx2XDlZ/ch1v08GlZSgzBfjYu
	 /EGleB4LDf7rIKkdftGNLltO1vBrQ2FEQMI/Sbwj3J3TpuQvZHdwzVjQavZYApI3dvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJqRfyKv;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC61606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC61606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJqRfyKv
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so978903b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392258; x=1797997058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
        b=UJqRfyKvoC40Fhir8B/1G9y8mparmmzuGKcR4jE0hdJTjRQBIbPMKlhxN7kFcRd2s/
         AvV1sLPiSpa/FG7DP+BbBjEWsxrGSYsm0HmPCHEAlsUJDG5Uw5t7VS6fdaaGa1pWHujq
         AINgOkA/kQkUKfHVYbOJa1AQz5/LQAMqvPmoq3HrVXnWfcQXkd1oVkyjDyV0By4CmXMw
         7QxOpy3SJAZ5s/KD/VZ71SjzbTsdt65MvCaB7FmzQW9KWc/+/JVXXH32owA3sC/iOovq
         qTzKb5wi9+Mz5jL/JCUfrSRPW7M1vywtH/kpTU0bkZbX1rZTOuVMPb7qxmPVUM/ixYw9
         W+PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392258; x=1797997058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
        b=J1aJm3X8lGZ4VKSRNNlediYTU/FLNOVZluvVItqftH8NshbulnVLSDNM/NuVxo1ndi
         1IVJfH5V4tjKHywOt6nuVIKWrHhKNMOyh5R1nkazSbDUCgKuAgoo5/KQwUbxIz446Hka
         ewG/L/8IxKDXn4Ndh36EG5vxPtFnpeoldHPhdHvRjM+KMmmnnuLVAHWNFGTPfIl60cqL
         dlCcahl4MPqnC83PoLMOwHs01EReOIx1Fiu9mRIhsD2Seu+QUtE/yLD2GM1/aGLdb6H8
         dGydJQCkjwJMbUYFw4D15jKPGcXBx8v56BPWgSYWQwGB8KSFoeDE92g5CR1SHyGqIXqi
         ijGw==
X-Forwarded-Encrypted: i=1; AL+hErFeIE362vtSMZJRYfUgUpHBLI1oyAANPGwCxqB4jyeFx/ik4hjn7HLEbAi663SiUncfsneP1tcFXndvqP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMff5t1Endlto7dyc0/4RaU4n6nNN6QmMln9e22LoMnah89/IZ
	KPss7llMvBR5oRD+IlfS5iGEk/uiVlSR0R318DkFaGnzn+nWusS89UGP
X-Gm-Gg: AZFdTZeqapR7F/uHhk5vxZDWnxgIKQXwa4ry+V3PaJrQqwhyO0B1L7/oCPOKKFULfon
	i7EKaVy7ubW8ISA963N2XGlT6hyP+BLiFq1iwN/2sWloD+70bhmKATcEbXyz8dklBQGjqu2VLu0
	iUzzxZL5y5TZgb2WcaNpLFfQ73smNrggn1fqsyGC983VLqyAyfVUIL0+iu857Jc7DxFoShutgUr
	X21VwrvvDVdtnIa34ULhaL1lKZs1CHW2u/87jqYk4fTFXb/YZkO1bU3U+QhhfiEgNpLtIfb3jBD
	tJTiGc4Fi844PIZfgA9I3+RlcYLw5vFgTm89W7kZzswwwgzkJCnOj+d6EHvPnWXE8HijNDooAl7
	c2sM12um6fP3ejTRlDm51KQNA514/uQxBvlBH/+L15tS3ooiK8GrLICSBVgnJnweu1CoozQMWV4
	UZiqfvHC4X28y4lETpWTi/VNObVB8WvBTiMsUAn9yKv6blSsScCpK02tK4WAsYb+SBjazRzK2HF
	/vzBcDemOu1E9yVe5+J+zpQ6v2yslEE6//MFHLJwiizynuYoUaaMG9oTm8fLjHjCYm87mIsK7AM
	ovqI520HEEdzQOBgRYV8fzH2p31da/otUfo2bKlRD/1yp0W+SMLyt0szWa6IDQsSbiXb
X-Received: by 2002:a05:6a00:1819:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f08d6c5616mr935634b3a.35.1797392258079;
        Tue, 15 Dec 2026 19:37:38 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:37 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 3/3] ARM: dts: aspeed-g6: Add SWVIC and SSP nodes
Date: Wed, 16 Dec 2026 09:06:59 +0530
Message-ID: <20261216033659.46486-4-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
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

The SWVIC address and Cortex-A7 interrupt routing are fixed by the
AST2600. Its SSP also has fixed SCU controls and can use two of the
doorbell channels for queue notifications.

Leave the SSP disabled until a board supplies a dedicated DDR window
and opts into SSP ownership.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi | 29 +++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
index edf4b74f5aba..3b2e66c2460e 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
+++ b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
@@ -72,6 +72,35 @@ timer {
 		always-on;
 	};
 
+	swvic: mailbox@1e6c0000 {
+		compatible = "aspeed,ast2600-swvic";
+		reg = <0x1e6c0000 0x80>;
+		interrupts = <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
+		#mbox-cells = <1>;
+	};
+
+	ssp: remoteproc {
+		compatible = "aspeed,ast2600-ssp";
+		mboxes = <&swvic 0>, <&swvic 1>;
+		mbox-names = "vq0", "vq1";
+		aspeed,scu = <&syscon>;
+		status = "disabled";
+	};
+
 	edac: sdram@1e6e0000 {
 		compatible = "aspeed,ast2600-sdram-edac";
 		reg = <0x1e6e0000 0x174>;
-- 
2.47.3

