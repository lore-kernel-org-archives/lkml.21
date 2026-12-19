Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719568;
	b=B7qdQjJJMAScBAwIy0MZoqXwp+N4WrvYhF+wFjHXjvvQwmiXEGloHQZfsqf9EdQ3xKMU
	 uNa4ij9KNHfKvtTkzUvcOOSle0LS8/kmmwhX0AtxPOUXLQqHCIh2TtvQTcrAihq9CGnA2
	 cck63iSmcMlchYSBwmVra0/ami/GFU+/kVmztdFm4m79a6Ba0wb//4sJlX6+2mPDFqaiQ
	 h3Fy7L/DNuh8/Q/069jQoD/OQwVilNbuunlwQotMEJY+zbIXOze2GXE4to4JRTSE8u6ta
	 3DdQLWoS9Xr5SLe4dKKeHIcik9sYFXp9tuz7nEbFCBGRjqKyljfbaMd8m6PHT7XGdSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t81KjCZPppuYfbEypdRxFTsf2N7b1xx7hNSKq9vcjXk=;
	b=nUaul5Di0M41xlFRC7AEehAtDX29J3Gu86wVf02vrKLT/Fbx9hu7JOP2CT3MpJgbGQWT
	 935l8JmnS3T7Ri2DLDAU7AhXrJIc67dJvJFvJzEubUeK8oeCe5CNsQQDmElItgd2coSEj
	 qko4yhIw2YuiSu7fyouPkCGJ5aEiFO5Gf3EFN37oghVnX9BpBRc36FqwawjVt9qXAYuZa
	 sagCRvqaRF9noi7XN+c9qQA9JaAZzbBg+ABvZm5+tVmhzcJx7s3ubHNoTxXNRV9WJZFT0
	 MK0EeDsGsI4d1EJO4Fx4ObOJ8V4SPxQh0RE2N24arLnaCE87glLnoBkMYW4NQSULbEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5QY6jHh;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DED606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79DED606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5QY6jHh
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4069502c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719568; x=1798324368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t81KjCZPppuYfbEypdRxFTsf2N7b1xx7hNSKq9vcjXk=;
        b=H5QY6jHhPQJtl1E3Q3fgT3UrVavIHPvw7JYkR3hx8f1MpqWUNaagVXHBxtsegpYjfO
         RG47ejoRWPz2xbxja9zO8Nut3Y91xhFmUkijSy+0DmXjIowhpKgRqtlcRUBwIjP/xePy
         owZtRFcerEfMMjoW/xBw83Nvyoi/J+jcxj5zpYxwTD2uhlHyKAcpNl/7n8o7rtGUXHvd
         ZR/B+GxFxzwaKwmqiXJy/WFU282VflA+4DAPE2rpx/nXy3gZ4cx5ycbsIxs3F3fhwNIS
         OvomBmZEl66y1LJDTzPIkzh2btfIflQp7iQ4A4PqIx9n21dMF0mSk4NmP0cBXB1qGqKI
         ppPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719568; x=1798324368;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t81KjCZPppuYfbEypdRxFTsf2N7b1xx7hNSKq9vcjXk=;
        b=fhRR7cDsLK/jUNFAShXRbN1BbyyI6UdYpTI83QLgrRysNddCgj5fOVIrFrq5w9+PWJ
         GoyDyoUkR0wO3CIlVSrexUIFA5OUn4lGH3oZTbIAkCIxp596fy7q+B5goSAjHve0DbCG
         ID8pWcaABDDa2cmr9/wWg9UaWCijozTx4yM5/mA0wKPNYmjJ7klurbC489xov4vi/tD0
         DdN25VwO51qbZZ4L1rUzEQT3uZkgIUK91UKfmSWXSdb/OPkTNzwJ2lii1TstJ2GU0jyx
         YiFi/DCBGm0jbb5y1Gjqv38NSl7MZNknYfIdGsuArEnX2/3f2ku+YykeqBGtznxMDcpZ
         hfBw==
X-Forwarded-Encrypted: i=1; AL+hErGxnt+YDiJvMvsS6E3DnXvLw+9sA7nr8JuQHffMQNFNln0PdVVAjtAIfOk3iqISzyuIGOqPLv0d+sSDZnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVAFSZgOQ0hFIEDKlMVJliC99CfZNTNj+kihhnNuy3TQDXBAXj
	QtFmQk1wKfSApNnNG3w+LKqXD/23zrc40d8gdWQhjfjC0rrNMQUrjmSM
X-Gm-Gg: AZFdTZe/LvIgeV4w3f/zqyibwgOAm7Dwz1T1Fs8wGJBJsg4WtkxTV9PtDNlVzkwiOZR
	lVs6xG54e+0tfbGhknp9+D5GXVySE6iwjzu2nz3tzRpuDYl3zgBe1SNE7PxtsfPY97rbS4LWAzM
	FY28HFMM2H88sYdnSVhU9sYN6PUPv8Z8ZTiI3ctm9D2fLSS3oeSOAamqN38iVlKeFqyboaBy5Qf
	GaX6T4DTC7ItdDoU2GNiQBYaTJ0wb0yYOm9Gg37sxMP5jKagFQ5JIqvzwvWGx32HIVkJhYSPEUB
	JO2CaXExMSW32BLQGOrevjWCE4vYNN8EuZLXTZNfoJC7KdTNIZKWriSrp5/EKN2vWYfwGfYugW9
	XgzkTAN3q6WXmUo7IFVMiuSLXU93DSmp/rUMSjoiumV4aRJBBk7N4H4j0HNbEGnW8rUAHtzevxG
	WjubhzzK3FiKKGd0yB+/tM92skAFSt6237ltvZwY2Wqzh5+8rAgamDluQ8eGRquFzTYeytX6UD5
	b/c2lNdqdQY6a2jBPJaJHoKhtMMLuGRAIWSLM1arg587woYiG8a05pioNisiLDnCw7bfAxswuk2
	dRSssriFkEnW2dkXtegk9R96zo7JTZe5oVpjcxT6kLwWjDRDOw==
X-Received: by 2002:a05:701b:2714:b0:1b6:2e5c:5464 with SMTP id a92af1059eb24-1c14fa29c5cmr3316435c88.18.1797719567477;
        Sat, 19 Dec 2026 14:32:47 -0800 (PST)
Received: from liu-logos ([2400:2200:9e1:4098:a78:170c:5621:873])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm9613844c88.1.2026.12.19.14.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:32:47 -0800 (PST)
From: takanashi-tetsuya <isenasakujp@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: takanashi-tetsuya <isenasakujp@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] arm64: dts: qcom: Enable UFS, Adreno and Iris on Xperia 1 V
Date: Sun, 20 Dec 2026 07:32:32 +0900
Message-ID: <20261219223238.1640076-1-isenasakujp@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This series enables internal storage, GPU rendering and video coding on
the SM8550 Sony Xperia 1 V (pdx234). Each change uses existing bindings
and can be applied independently. The GPU and Iris need firmware from
the device. No firmware is included.

The reference device is an XQ-DQ72 running Sony 67.2.A.3.178 firmware.
The supply assignments and the HS-G4 limit were checked against its
Android device tree. Earlier downstream builds with these nodes booted
from UFS, ran Turnip on the Adreno 740 and exercised H.264, HEVC and
AV1 decoding and H.264 encoding. VP9 returned an extra empty buffer on
startup in those tests. A downstream driver workaround is out of scope.

The series itself was built against qcom/arm64-for-7.5 with arm64
defconfig, W=1 and CHECK_DTBS=y for this board. Existing DSI and
PM8550B Type-C/VBUS diagnostics were unchanged at each step. The
resulting upstream DTB has not been booted on the phone.

OpenAI Codex helped extract these nodes from the downstream port,
compare the compiled DTB against the original board and the device
snapshot, and prepare the patch descriptions and this cover letter.

takanashi-tetsuya (3):
  arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable UFS
  arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable the GPU
  arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable Iris

 .../qcom/sm8550-sony-xperia-yodo-pdx234.dts   | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)


base-commit: 457855803966543b2fa0d6407e87df50820ec572
