Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197671;
	b=i+JLPHilaXpdPLzcMNc/pRzICNbh1SxwLCHV1E+JFaHQmAVJtVyZQYBHPbtzdEdxKh1O
	 //CoHHU6nT4rXPcoRCIs9jVQ426urfcPZ28v9G92gGwHXq8HCoPsAQAtC8tesSSxn9UIg
	 YDluUlz5xgeNl/9UQ+pr8Om5q0gZ6r9toabmg+AV0+VaCS2TUxsERQ9APZ+lG8U1X2cRP
	 TdHtphJd6yueZ6aMnMHGf7J8NsWqTZ1XgtnLGhqpIi+qgPvEjR7sbTOSIxUrdF83q+s/1
	 nZMND3AaZr/1qF27o8vMOK0KocuZ8tJEMIH+1HmRYQDNqm8ANkApalKbTJdw6OloAOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ks9tfaDPaZIpF5tOYeN4H1PdJSmQvmB68RBtVP0ttTk=;
	b=eVRp8O+/E8wnrFMXSI54l2jSPIC9YNiZm85oAmdaqZwMKzZWStRdYxQue/FGsfqFB3JW
	 fFseMD6EaVctMXkHz0cWrAzMS7t5HCExCKQO+K9d0vFJJyA9RBtmtqmPd8Qs+U7mMcX31
	 rpR/tyzzPJWTsenl5MCPFCtVBNYeIGCgzHlvbDB5b5T5oaJe+NSR9bQj58faI42AQhN1a
	 yvP1zV6fLcPad5m23Kh1iVpk0OXr7mGOvfapnBTO/vPLhpE90b+Q7JM6Nxu5dXYC/wYb3
	 xjjfT23XIVM274cu/iXXX6PR5RxANJYRbs+rqQZDd67INKFatskV54/v9tLKpzPA6MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVs46bnv;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E85606A339
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E85606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVs46bnv
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5578d07096so343147266b.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197668; x=1797802468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ks9tfaDPaZIpF5tOYeN4H1PdJSmQvmB68RBtVP0ttTk=;
        b=kVs46bnvyEhmgxFKdFpjyuEtqrAQmKHE5KClFefv1DYQecueYay60YtlnruxXiRtQQ
         pMAW4ws7csebCG9I/gdwGsoPVktHKyCDXTFjym1grchxkdVEkmcBaCV1Mmmd++sgFU6M
         U0sP7cUlVUz3G9BmEvpNdGQ9RbkGBYAKY+KJ7ejtX2TQyTIWTQ5xZvCnUlx8hTEG+Gpc
         sKOIK7yHcnqzI6fdnifdqyc6TYtbEXMQ8Vqt5qh8gKEtrzkGkUPoG/SNL/eA7EWy6Cdk
         D4x/HTBWm/HmUuXlzOejnG04z8ejUAaJeUuHSn5n1ldQy8pk6r/jS0IMm0Ny+HBF3buD
         9SuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197668; x=1797802468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ks9tfaDPaZIpF5tOYeN4H1PdJSmQvmB68RBtVP0ttTk=;
        b=J7W/sK5TKloIyuI21/sULsBvyS3xOVPWTStRUv2cF7meE5SZ+oAtn461TVI2e60Puv
         9uG6HLmFJwG6egI8LxM9Mg5COYHZkpGM+44CkRYpOkCVeI2VJrrTJSAtBkUA83tbnAI/
         y05ab0z6SvrWHwp/Guq+j4nGl3Ltfie40fusgZTIcCfcopzhnPm6X6rOpuP3VJrD9mdN
         AMQ5+6gDg5k4koUJ4orZ+NWqRk0g2SA5fOtIRHDcmQiab2fHrfNjYren9oejb423ANzc
         Vjkd/cs+7E5+sI19lp9lnzhrbIeQLZKDpyiwQB8y7G8Siyz67zaw7k7MlKjLzCL9ktyv
         vByg==
X-Forwarded-Encrypted: i=1; AL+hErEc+H1O1ic941UvyV32SwhV9EOrpgCCesbvYJr0qsktwp+yn2mXmPtaBTMMClspi4jULrjw0wZ/AL2jC48=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGn3RhSNPKOCPf00Ipe0TX4NVVWt2ucrogTaMn0xaBLVYJHjK1
	BT27Nb2AZVXb+B7xnuhxQFKaAtxGthsfcWRH3L1ybAKz+ffsCrN6YIs=
X-Gm-Gg: AZFdTZcyUVAlxnGln0J9gn3bEFFc9rycABCxh63/Uby8NsaWX8HGEIRinXB8UZ9KjrX
	NUV6Suo1hiA/7A09hOisCa1A+22o1C73rDFDkS5RFyHv8rMKV4pjIrz+hxbhtFTlUz9gNpcSY1T
	mxCR6tW0RuacJ/9QmFtv//RwVJ6T3Aglh8l07ElzguK40H+dRUnCP1BDao2WCiWrHT6Hp1h4orJ
	ToOlm7HKMzZKT5I8SohiTFhP5HoLH4mq2l3BOgv/b0bU76NNcUar/xpUw+6DGfigqXS1+sD82d4
	pPFfOkUuC/V/yhFDxQb7/FsCHMjHQkVreyBw8ILhKULVeQ0igKdRF1paBuIdwogXqAbSUGNAHqr
	/FjJHFCsPtPdkYMldMANfvI6IggHrE1/QdSgSWD9O3ZPQ5DfyafJV6PVrIWavl8hHB75o0z/S2z
	PGJtIRAygnZA/zJIs0tMUXbN1oT9Rpq05kbDqV+RAXCa6aXgOXSZ8ynmHA95xJNQkrbghHCljvR
	7rAbOudIC1GbHmKU/A9YJyGEy4LUEeJwjBvJddH+HO3L34kif57HuMMcgxKBHYOF3NTfgCpB1ZV
	FEnPH5ey0J7i2BiD1uSGuACEL8XXr4LFZ3p3EeJyzHwsUNooX2k5ag8Wm2X3VQWRc9FUuyyCU4v
	rNHnkWDzr4qRev7tBkvvdg3UkTBEsHU6WvWUNT/wKUasT2NXVfP+YMgAy2hZuQ9DF80XgZDX+Ac
	g3PIM=
X-Received: by 2002:a17:907:2da0:b0:c55:6a04:bdff with SMTP id a640c23a62f3a-c55e9e3501cmr396277766b.19.1797197668190;
        Sun, 13 Dec 2026 13:34:28 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56011595a2sm102867766b.0.2026.12.13.13.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:34:27 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: sm6125-xiaomi-laurel-sprout: Enable Bluetooth
Date: Sun, 13 Dec 2026 22:34:22 +0100
Message-ID: <20261213213422.81366-3-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213213422.81366-1-majidhhdri@gmail.com>
References: <20261213213422.81366-1-majidhhdri@gmail.com>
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

Enable QUPv3 wrapper 1, UART9 (with GPIO 13 falling-edge wakeup IRQ),
and the WCN3950 Bluetooth controller on the Xiaomi Mi A3 (laurel_sprout).

Although downstream trinket DT labels the chip qca,wcn3990, hardware
reports product 0x0f / ROM 0x0102 / SoC 0x40070120; qcom,wcn3990-bt
requests a nonexistent qca/crbtfw12.tlv, whereas the stock partition's
cmbtfw12.tlv matches 0x000f/0x0102 and is listed as WCN3950 in
linux-firmware. Supplies (L9, L16, L17, L23) follow downstream.

Tested on Xiaomi Mi A3: hci0 probes on 4c90000.serial, loads
qca/cmbtfw12.tlv + cmnv12.bin, powers on, and scans BLE/BR-EDR devices.

Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
---
 .../dts/qcom/sm6125-xiaomi-laurel-sprout.dts  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts b/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts
index 139f2b401af5..766bf9f0beec 100644
--- a/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts
+++ b/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts
@@ -21,6 +21,10 @@ / {
 	qcom,msm-id = <394 0>; /* sm6125 v1 */
 	qcom,board-id = <11 0>;
 
+	aliases {
+		serial1 = &uart9;
+	};
+
 	chosen {
 		#address-cells = <2>;
 		#size-cells = <2>;
@@ -324,6 +328,10 @@ &qupv3_id_0 {
 	status = "okay";
 };
 
+&qupv3_id_1 {
+	status = "okay";
+};
+
 &rpm_requests {
 	regulators-0 {
 		compatible = "qcom,rpm-pm6125-regulators";
@@ -556,6 +564,21 @@ panel_vci_3p0_en: panel-vci-default-state {
 	};
 };
 
+&uart9 {
+	interrupts-extended = <&intc GIC_SPI 312 IRQ_TYPE_LEVEL_HIGH>,
+			      <&tlmm 13 IRQ_TYPE_EDGE_FALLING>;
+	status = "okay";
+
+	bluetooth {
+		compatible = "qcom,wcn3950-bt";
+		vddio-supply = <&vreg_l9a>;
+		vddxo-supply = <&vreg_l16a>;
+		vddrf-supply = <&vreg_l17a>;
+		vddch0-supply = <&vreg_l23a>;
+		max-speed = <3200000>;
+	};
+};
+
 &ufs_mem_hc {
 	vcc-supply = <&vreg_l24a>;
 	vccq2-supply = <&vreg_l11a>;
-- 
2.56.1

