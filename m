Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501127;
	b=D3msy8d3LIVgp5VLxqAPgrObVhtfWL/FA5yYUA8agP1e/Bi7FAo+JGTnO9+u27awSlx9
	 GzPqtPsIrRobLGPaYRB/r5yiY85deGjW/BMLaM/EWZpappUtupBNAkgIpxRcnS4S9+nNg
	 aD45X2IuofG1Yyv2AlDTAdW4RL0aHHoR54mDfRCmV0ux7lS1IM/S5Xb4JP5/gyQiPNe/8
	 8YT1TN8LQBKCv5RPUHgaJ/SBRafZYhGLQMrfMKKnxi9r9jpqAS0VDsW2iDxO9Zy/JHPWv
	 l9urUS3Y8nb3bjK6q7nPB6FD9vNZwMZyg/+uwlwy2NpM+v6yXf49G2G63LBP6PPTT7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=r7hDGKCoFPHKW54TsrvxMJpBHyA2s6ruzo1tvSD44bo=;
	b=a2UZ6VuXrTSK4P0VKWw3b+JbxFgraQRmHxbJ9GQ8Bh5RpFSAuAN3DAA+W3ZwAS/5WDTp
	 +y7trwRRN5i/0LIzlmwENfEj39PMEXiz8GYcFgZ6ezCO9kL+QDWtoZHZTa4au6ry2sZB5
	 xm4Ctn7rPldnUdj4ntLjiH5OVs1RGUVdIM9RwE61v+cFseg5VcaheFfxSkSVxjv04MtFH
	 0bfKRaULBIoLJYqL2st9+AhqKRMFYaXNDWhHeSxjijymPdlTmkaqi4iwB6HQHMnA2fcFx
	 Y7VfcSHTG2Z0gVPlXJXjwyyzrpjZoMQn1qtnou2cO30avUFYwAHBe7xJwEk9ZsteSmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A66EVu9r;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55D7606A682
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C55D7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A66EVu9r
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so5928145e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501125; x=1798105925; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r7hDGKCoFPHKW54TsrvxMJpBHyA2s6ruzo1tvSD44bo=;
        b=A66EVu9r016kLNqk2nY+qEsa7ecJJGa65NJCT93Qkvaglb3YiCuphbgiq3DPkIMNEl
         AnRR1pNseSYeKMHbyBnStbzIs66enQgjq24IsoHtPcfGTUxCky2KMJGBJa9nAtaVgRoP
         AhtpKi85hIlvpsIaWCl9q2EJQ/B7GnzgPskWYZbTXjg/9eXdmQZ2CCw/bm/KOMu91oQU
         p3Ct2MCQU6MhtDiqzK+5gPqe1vGSQsNYaihr7E6cErl5ETXQ2Kx2Ek1vmIN4DQr8YrlF
         gO3Psx6Ky7kPRkiyBkbVC+T+4whbV9fsCSRUWrVHstUHeH/G+zkb+Ndx9RIEWdN2sUio
         zF1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501125; x=1798105925;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r7hDGKCoFPHKW54TsrvxMJpBHyA2s6ruzo1tvSD44bo=;
        b=JI6mEa+dtkRFm3DpLk0ZDkGsMyIH7I5riAmQ4Ej4zRuifTsE1IBUpGH79QvIpSHCyt
         SqhTbln4J1wx8TSNZI9uQcpYZ7ccON5SbHS/AiIITAPNLYWKtF824zwEbZ9++mouLgpV
         CjPUdJwgxPyDgu2ngWVcp886xkrrlCFfbnEDONTEhoch9kWj4Hcmmp7dTWYBYnqrgUDe
         gy9WuD2RK+INP8EFihMB72DUCcwW4J5EXag+QrIfkVAb0qu1d5FUqLJtonf4HupJP28y
         6nMiIaF2QPTAh6bOb0nskzcYzw7IRKwZEZJDH6LUFbh2MzBUmfdBF+JTuxac7em3X9d9
         Sz2A==
X-Forwarded-Encrypted: i=1; AL+hErHZH9/GOOjOZip6a3x9yWHT/m2J2f6VnXtyth5NxNPZrpW9GtGSS8YIviKvXW/k/uVql3ffszja6NSINbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFILnqZEr7RVK2rF8+Vivx4RjNNl0FEgXgkKviJAy7p9QOMtPmS
	qZ7jFrzAn/wNv9AWGd0rxkHYhs+0D/tZ2COjA1FlnatcrZ7MfKaZd7E0ZlF8sEnzltE=
X-Gm-Gg: AZFdTZfMnDrG10uepof25t8gptXyPdnGaviGBSnt7d6xCWOMFN4it+pnt0yCWcRVvjI
	/zIDs+hKzRwPx2uJWJgzmzcT4eA+nwAkM3lhTNbJPhCnA+uTxHMYtw+6hhZBxKjgikNmakIdK7k
	FaQSTp+YyvUlqHUMKstPMXQb+c+iU4EhDDB4+vU2qGvhWU4JD5DpV25sR5+6pVnvpn+oxZhaAka
	wMNZC5N+PU4L3w33BdkwkUIMuqMoD948bRqVFUn9O536LkNR4tkaMIFRAHmF/HiaioPnLXQN+uZ
	JZFpmX6791gypszfhP7nkBfjNNvfU0UMLIg4cW5PmDI5vB8upPPqXhMXrGRXPZdnWVIZ/QN/+7x
	yyqPoYlzEhtGjltcOX/Gn2CbowtQ9MaCfNeGt/keVeu14ZGIOIwgm+co2dRAwov/j20+au69xGL
	c7Le5HrXpYa3uLnUOxZUFyCudWWhK/GSAtfo9ZqhHcgtgkR0/Nzh1N2M9/yHN0a5Ah5UnvUJBtA
	M1gakRg4WWbPtW2k5lIs3JR27tUlK1L6tpaFpPICy5rNRm5EnvGi/HHT0qVtxGKWCAJL5a/c+IG
	v+sXiJFejT3fwaS59PW4pUPRZZUBhYlGNIp+PvMaIDae7W2WLifEC1X9IUQBT/qad1YXXVo=
X-Received: by 2002:a05:600c:6748:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bd9e0b4b5emr18939025e9.18.1797501124783;
        Thu, 17 Dec 2026 01:52:04 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm207390805e9.3.2026.12.17.01.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:52:04 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:52:02 +0100
Subject: [PATCH v2] arm64: dts: qcom: sm8650-valve-deckard: add
 chassis-type property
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-topic-sm8650-deckard-chassis-type-v2-1-22f0cb98fc35@linaro.org>
X-B4-Tracking: v=1; b=H4sIAMGwI2sC/5WOTQ6CMBBGr0K6dgytQIsr72FYtDDC+ENJpxIJ4
 e4CnsDlS16+982CMRCyOCezCDgSk+9XUIdE1J3tWwRqVhYqVUVaqgyiH6gGfpkiT6HB+mFDA6v
 KTAxxGhC0Ohnjcq1RWrHuDAFv9Nkb1+rH/HZ3rOM2vBkdcfRh2k+McvP+6Y0SJNjcaFXqsnQuu
 zypt8EffWhFtSzLF0lZbAnlAAAA
X-Change-ID: 20260924-topic-sm8650-deckard-chassis-type-72388b577e1a
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Abel Vesa <abelvesa@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1651;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Uc6+6Mml8yeK1S5ZdhccR00gJ+FY5CR4719UP6yFa3w=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI7DDwB11ZG4RjaohmH9zh4fQXCd633fl1MFDXbbC
 ikFzYDOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOwwwAKCRB33NvayMhJ0QMlD/
 0QT+5eqamaR5xUulHqlHNzUvEco6rISB6c2lKfG4HMJv9dA3hb35MvCN5FOrYicqnXXOSA1asWuuw7
 pSCJ236wfZnWRScQRDKoWyJzyVoBX40ujbEMkX+6DI4cK3f2wTmA7pJ78wYn9gmsB5/Qv7B9rAxc2j
 b9uGxgrpy5WefgZoc+cGLeDiKZVmIjkVVoxv9U9kd9eu28d2x4R79MvamMNt17HTHywiLnG7Z2DoTt
 QqEYhVLckUq1RYtmu+BeLjzdL/dxetCwzFYlkLjPNcqrpVddb4pUBB8clW3bYwN3+B7xbeBvqH5qwc
 LdPO6XsqySkBYNQH8LkA0Bs4q7Y3O82HUBJKKThUE+decccjo+ptYJboHNoJYDGhnICfn4aPU+h+ST
 QBDHLBK8hfGK7G040yzRIYz60YDRoPTL6O85gjrLBBDEQ8L0pN2BgFwvo2tnRjJSEFLSicziHLpy4K
 VZUHzpx6INXjhoiYf0BHjzc4y3U7lqrmpOPlJ2hPAL4zwmm77rjqxnbqysj1EjCGJv1xuumprr+oxQ
 3W+eFaFK/UHPsFYUlX5v6wP/xJ7RDecp9D14W43ZqJin2qM+oQ35dhEVVWqXTYxgp/n7Mr2PyEwWUr
 wtDleCQkAs2Kqufm3jT4swOQYU+kTJv+ftndyCsALEl2M99OUQ1e7TSJXZOg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Set the chassis-type property to "headset" following acceptance in
the Device Tree specification [1] and dt-schema meta-schema [2].

[1] https://github.com/devicetree-org/devicetree-specification/pull/87
[2] https://github.com/devicetree-org/dt-schema/pull/211

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v2:
- Rebased on current next
- Link to v1: https://patch.msgid.link/20260924-topic-sm8650-deckard-chassis-type-v1-1-a58729799bb4@linaro.org

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
---
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
index 789da3ad2d6c..8bf1fbc4c407 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
@@ -42,6 +42,7 @@
 / {
 	model = "Valve Deckard";
 	compatible = "valve,deckard", "qcom,sm8650";
+	chassis-type = "headset";
 
 	aliases {
 		serial0 = &uart15;

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20260924-topic-sm8650-deckard-chassis-type-72388b577e1a

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

