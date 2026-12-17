Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500273;
	b=NbOBB8BNBNVzeq0CxUD0ulXajFKQ+Tw/agDMiC8boDWccsZJ6pmNpJ9bJn/Kfvq95hh0
	 Tnm0OMr2MHdzu17lWAHShZ4NOslLBXi6ufnxbvCHo8Gi3xc1gP8731+CgZuHUw+wgcmP7
	 GnhwEZ1dvyeUza/i9moba5LK0EgjDv77NF5ARp+vM23weXkwGpF/dGic4kRBY3baZ2pOw
	 7JjFsHvI7PVPW04qZekm42afXUolVqr3dhf7Ubv8lLhdTy47r+lxm63jKNZOqMqunnKFk
	 iCiWeSIjBjp52YC27NWyyXlirZqvJfCVjGHs/DAXw8+Q2bh3THxAKeXN4qTaEwuOPYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Os4Va+NtG3pmHyJmJASfRsiT3IToZXSZ8zhZOung81Q=;
	b=IWdMf1m13mrteCY6Rhyl7YLT3wzWLwgE/iUgoHarMBkJw3eMhRYpqxeLogJ2AXQ3vH1J
	 VpN5u6aJB/5SWciOfbhDlsfrygtS3AKNjLdODiPkIcXxr1+PsBEHBzcdHrbwQm0iR13bW
	 hDhvECQdX0B+gO19lRATZHnYRe9exYc3lPNoodItpUQU/YX1+QH6xIGsVGwHJo9UEf+Ol
	 FJNiG6obY1K51S7D5kLPRPKIvmrctGuYG5nwsg8qXpC+UznopEBXypCzMCjdFlLWBaTS9
	 AEcgn3/89cHbdDRsA1HxWrj62ZODtSqFu9HPDDM4iX/RlpRzD/hhEbEFPJi6Z7WBRLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yPjku6lS;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528AE606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528AE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yPjku6lS
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so4628785e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797500271; x=1798105071; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Os4Va+NtG3pmHyJmJASfRsiT3IToZXSZ8zhZOung81Q=;
        b=yPjku6lSlJqQ9ZG2xHExtfOs5zJ8W9nCvGtuSUBbcAIEyz/b1e0yXHsQ89QjSNZFHI
         yRrQaXWjj96eH1tVuCVavmPhstpapFaeqTNa0God3MV0Nppj3mkD4wyD8wTh7XX3aRkr
         gSPQ2Wu8eYjla6qnozTUvyG6lbuET6SiUrkZjaQ65Bt3WnNweNrUckuyGuxT65UgyHCk
         9qJb8FtmWZRSQhPo5q2+5dG4AGf7L0xGMNPCZn6BUMgmsUf28hN0WRATZOwAe7gHdmXP
         RpjWfrG5ZCRLbE7Zho8bATipbieHcKiscCCkcidTsmUbSZGV+c2vtYsY74kjFGyzdzIl
         25ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500271; x=1798105071;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Os4Va+NtG3pmHyJmJASfRsiT3IToZXSZ8zhZOung81Q=;
        b=YdNuSgXvlN2T1D02hYG5Jhihh2Ker3xrhYen5RZN4EbTHWo1ESY0ced9b0QvffOTsw
         eGfjSNCB0Zr96UJA3aPe8DY9z7j4pp1xh1K7XdPToIwP/gU5VAjIrwAhGx9oBkXiM5EC
         70rkkgkXC/23ruOVZrBkvNVyKtiwRYGPKB9HsWG3B79LmlRNR1VkYhfI9nzLXu9pGUWv
         iX6Gul7J2A6Ey9ujTGFGi8hP/qkO8e0/YULd6Pkq0R3/Q8wxGQ8mBypwmidCHvyrYe9Q
         DCqtXkpgZEV+UyBQdnBW4j4ty3vOLReAoqsB/NtMTk6Wj/OTK+/0E+TocIdzmWyYkkgX
         pN0g==
X-Forwarded-Encrypted: i=1; AL+hErGmnfqwNmCa9e0AlZWozPzabhe11RlvKYBcEB+3WTW0suS+L1uVIYngC7WPr2MMJqFu9y2hb/jNK60h5jo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXDda9SuxjP58MnIXzqrOd5CTJf+wxdI4w1ZqOvQ8QcCgj2fHZ
	8druHn3elYYbsG4wrRenQ2vxM5xFiRWHZCpar2BDfclxDTqRGU9rGulvn9lcEMvCeHI=
X-Gm-Gg: AZFdTZf6OjTwr/NIST0dQU+zkFOKr9JFvrkKIkP3VrULtehtqg083dIMceyzYgj0GxZ
	CI6N0pClv8NtnaN4zRCsp8Pdx8QTjenHCY4yXzJt8FTJ0SB9IO2KNVCK7LnorsFzeUFuOIjTd27
	lndOcKJlYWGTgGWDTj3irpBVW1bs44hW+8nvV97Kt93iH+n/GKR3774bgzM40rTpDqWvyVYYAYp
	ZbsZsDOrXL4chdGYJisSrgev7jOV7+zTOLcfFA3ysSqHz6K/locqHFpjytzIHOtcYoadSCuxkRe
	/mCcNGp5hFrGqFqQlI5K6evnjFdAbde0dl/KghLg6tdaNgyakrFISPuC5d0XBw0IpaZd57I7y6N
	uWQOCuUwxNxgTkN61BFCSanQT3UMYAIWQWRgq+fqCy6bop8HBkr/M19vYR608xOkosYxdDN4Y0e
	ad6iG9n3KUwZLyNSJZZ8AJMXUBmOuDUWoTA+1D8eWOApodmk9NYrtBwoOtriJN03QI6ZwW19Az6
	AM0P58xonISPGh5hAFWNRdEbvnKG6wd5vHqOSrNJNBRBsk85pczC+/3ImVTf9Y172QfnGj8JOG9
	4D0gybRkWkkYHrA6RF54/rBF90a3p4EAupU31ZL4uTazTQqjgSk6jXvbZkd6jLLGEmqeLfI=
X-Received: by 2002:a05:600c:3e1b:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bd9e0aede9mr20451465e9.7.1797500270496;
        Thu, 17 Dec 2026 01:37:50 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm92862075e9.4.2026.12.17.01.37.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:37:50 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v2 0/2] arm64: qcom: sm8650-valve-deckard: enable the
 MAX34417 Power Accumulators
Date: Thu, 17 Dec 2026 10:37:46 +0100
Message-Id: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAGqtI2sC/5WOQQ6CMBBFr2K6dkw7UFBX3sOwaMsAo0JJiwRDu
 LuAJ3D5kpf//iwiBaYorodZBBo5su9WwONBuMZ0NQGXKwuUmClUEgbfs4PYnjMtoST3NKEEZg+
 tmZI0VTloTKy9oDa5TcW60weqeNob9+LH8W0f5IZteDMajoMPn/3EqDbvn96oQEImkXRiM6x0f
 ntxZ4I/+VCLYlmWL9YOeTPlAAAA
X-Change-ID: 20261210-topic-sm8650-deckard-iio-max34417-523bb925a7b4
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1318;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=CUxzRfsW2FFWTQUOP5nOkp9RkOai2IJrZi4niziB/E0=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI61sGqgynEW2RsFeHIt7J1L1/kzfVYT1nhqgbvcn
 te3GCHWJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOtbAAKCRB33NvayMhJ0fQSEA
 DFc34kZGcPMzfASQrJAN9nb2ODLA+ZHKfE4mQG+nKo8ZnsvUhcysbqSb/5KRacvzvP2LEYcEiPAnwy
 B+GTijnMu0TPp7+bYPcM/yknGYTtzbn6zKC+GwvqEg+sem5AzJilEX4jcCyOSAvdFUO08TTYZPw965
 WmtNioUz5hiJxvDKslJ0ijEc87cvPwd/2y1fjoaPK52ZuX3kJVW/ieIJA+sb/ab8qyQzBgcLiKw5HC
 cTlh42qs3Cb9XLZUetHvqqut9tKn0TLSiN8EAYiG8U+ReM1Pq7VZ0mxKZB5Pf/5clFmvClUkMq42hS
 uX6B0LneBQ2F32BsGLjLksSz6Zg0V9a5uHdZzmoWkGcphkHgLyr++jmSxVc0nerOzRHIozxHSXwjWe
 qGw2cuFMUoq4Fcdo6ayYfIeLeum0FOSKMLrfWpugitGP0XeIlowH/ve7ye/9SKBN/2Xopwukb10bbl
 3uaK2r42MuweAVVhk2TxqGdiq9EA7AfxAJ+XULq6H4xPNE5vBNhXVNQWkKyrSip9VWjKoBu5hpnK8i
 GZffLR5k1yPzKXtgmLpqR+A95JJ39ZMi3SOLPMRZHUWv66xPeCoQWKL0+A3s2W7+hrVKrGHL2yDJz4
 W035QouHoK5dIV7+MxNE4b3sxOewM88QQgy6FCNCFdd6oLim2r66bMKrYRvA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the MAX34417 Power Accumulators nodes and enable
the driver as module in the arm64 defconfig.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v2:
- Reordered nodes according to i2c address
- Moved #address/size-cells after supply properties
- Collected review tag on patch 2
- Link to v1: https://patch.msgid.link/20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Neil Armstrong (2):
      arm64: dts: qcom: sm8650-valve-deckard: Add the MAX34417 nodes
      arm64: defconfig: enable the MAX34417 Power Accumulator driver

 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 101 ++++++++++++++++++++++
 arch/arm64/configs/defconfig                      |   1 +
 2 files changed, 102 insertions(+)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261210-topic-sm8650-deckard-iio-max34417-523bb925a7b4

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

