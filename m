Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178524;
	b=TvcHS7pCVkHOZnQOO3BZ9/oIuTxTHFJ/xoXzFag7Op9lO7l4akEmjI6uXfiDqUBtFMl3
	 hGQ5C6g4Ldplqfwi0ocnb5/Fqdf/f2fh0QSi3Pm4yfzUQqpyYl3bUU4PwFWa4JOk+ADne
	 Xjv/rSe1+pl8/6jlXThIC3vTovNMfJnPqzOcUicsejMSxdspl+k+lK0eN9ZUQ60HXuipZ
	 MJhwJCJBvSFq4398CFdoIHH5He2MJ2G9j7RtKHHllTC6GVPSaiYj5zpsj1Pmhh8bkBBol
	 lrtMiwx6Ek7PdWcwKjlgLPBf0xKJ8YDDWz6U/LJYFSWG2w3uJZrKbhMJ3qVpsjThouw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178524;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xdCA8Z6t/a4s14W6/s9OsZoIV4SFMTNcXh1EhUIXbpw=;
	b=iuD3uoKhCMxqRAcgB+E1W2VGDnjmnevusNjI50zS8TE3fG84QtZy3pPGxS7bRvOffFkf
	 G4m9Qa6yohoUUolzCplVLrcPnk3Jayf7YjlZ/cK1VNdb0KC86pNntGFa5wV449MNadjHs
	 8/uoB6EgjxB+YWGcrz3h127fv4CXGjLvo93e6wsdb+rAPWmwBZk2Ps0ti6YOIe/YV6JHt
	 M1M9CmBjUFOABd71C1nHfxax9s7wPPH4f1TbIq0/4hlE5VsqRPhR4jZlGz8ykLMTP+9FZ
	 DXuA2BPVfKAoUd8g9kqqIyQRBbHmMYEwOth5r3JG43B0pYe5f8x3L8GUHuTMh8oF8Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RU2F7x+b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBCD60A382B;
	Sun, 13 Dec 2026 16:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RU2F7x+b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD5F21F0156A;
	Sun, 13 Dec 2026 16:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178523;
	bh=xdCA8Z6t/a4s14W6/s9OsZoIV4SFMTNcXh1EhUIXbpw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RU2F7x+bEkdnd4TJQrwNVQUgk+N5sXEpv8hQGBswaI4CWaf0kkwUqAhE/e0jSF8J0
	 C4K5hvoJTYo7KSPUsZThST2ZPftoX0OyAawuqL9StX6G+BejqxnSZdm3863u2aySmI
	 ICDXn8vfVAt39VY/XCMzoCKz+y4YHxJLbVL2ZzIGyL/h5vYwKToRR3CD6h/G2qJJlX
	 2asnKHLIEPtavWxcLvJUW3C/KyF5IeF7qgfB9TT9LRptRawFEXNp6cUPm6/YDj+P/O
	 VFlHcZ4f930ANa6wR6166dK7ZvehvTGmY7uFYsTSmGsWtxzmY7Rs+4vWbdUZQYCHrF
	 Q2sM/wMqVgO/w==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Zijun Hu <zijun.hu@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Zijun Hu <zijun_hu@icloud.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: glymur-crd: Switch WiFi/BT to pcie-m2-e-connector
Date: Sun, 13 Dec 2026 10:14:54 -0600
Message-ID: <179717849296.1234987.8879937649021340129.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
References: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit


On Wed, 09 Dec 2026 21:14:00 -0800, Zijun Hu wrote:
> Glymur CRD and all its derived variants attach WiFi/BT via an M.2 Key E
> slot. Switch from the fixed "qcom,wcn7850-pmu" to the dedicated
> "pcie-m2-e-connector" to support more types of WiFi/BT cards.

Applied, thanks!

[1/1] arm64: dts: qcom: glymur-crd: Switch WiFi/BT to pcie-m2-e-connector
      commit: 814fc5256fc087c5426d6df68f4c5747828cc2e0

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
