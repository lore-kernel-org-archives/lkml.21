Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918745;
	b=qyjGvlVU+LUqA9AUX8gZEut5gAcRB7HbZLRifKoS7mH0Tu+2MchOysTEDxXLj9Y0ivwb
	 /AONZKjamjkANRUKTCVJMeF8TkEXrqb/YBqbspyzMqbh6RmJnUMqJE9YmGEPUchBe+yvf
	 m8MywDT6I8KN8an84ZaXTqu4mab80NVLOjmUytkIjFtYlq4/HfgTN5D6aAFccFNzbdijl
	 1EkNtjuDFKfXbzJbGAAHYA1+aniF1e3CXAUreCNdKe7ZVQLdn9IS7RQSpszyuAqigZ00T
	 lArY6sG+4Iuex46YrHsKTuJB4Wo9E6jB199vqvv03OxylJtMDzSz305IhKvbL2fztlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918745;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=t5IOtqMzUKg/xFauST5B0Szg3ZH1vg7zowh6DVM79Vo=;
	b=gzURmAff9UufV192W4tFmPNJRiW/3kKYqPribOu++zQWhZxiueeAozoSfaNExCMJTJx0
	 GO+EGNCBdd0coiR0OaUQj3QYQBXRnmluVXwD7qH/x+P55oDRexf/W/c+TBAr5AWV6uYry
	 05SNDHxBql6ytq1k1wsjHh1OXFog0feKNWq1DQB1vWQjcEO1+972sfZvC8Z0+rUEXIPhq
	 PKlZyAO4u16CWAgZGPBYqwKe3XzucWK9/J6fYLx/be445bckvHuWaDrcbOHo9dagmLVlI
	 5b5lcdhR/VsHSE7rKHZnKw2mcn44nB7s6rjmqzdf9/2lyPrzhglBjKUrjGYT2qM4ISQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E477A606A697
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E477A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918729tf0a5f721
X-QQ-Originating-IP: GUbZOdPBpPh40ZAUIilPwg6sAc8NA7qNvax++cAJJJk=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:27 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8826607399953311421
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:11 +0800
Subject: [PATCH v2 05/10] arm64: dts: qcom: kodiak: Add I2C aliases for CCI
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-5-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>, 
 Stephen Chen <stephen@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=820; i=sophon@radxa.com;
 h=from:subject:message-id; bh=N4QOa2Gch9X6lWJUop42ZXD9rtaqpdu7Y4Ep+TBnAmA=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3dOn3x7ouRhD72f3xJftHJxx3iJ3r04935/qlfJv
 Vn2pRemd5SyMIhxMciKKbIoxDPMZa/MvfZUrFQPZg4rE8gQBi5OAZiI+nSG/37Pzs/pcti68viq
 tpkN9w8sf8sp2lktGJnbydpvt8NSeBfD/+jaV+LHN35WZX2/ym2ezu6Ggt6nW1sD/mnVdXz5zrH
 zMRMA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MmIUUz9KGMMdU8M7KVS558Nwc8LtDN0EZsHY6WdAR2ywLIGauYxEWmi5
	AHXf/6qMWCSHl8R/SRrMvN7lANuo6X7ZxEfpgu3RzIIfMJgomLTsbZCm4og1aXCmuWJR1oZ
	BHTClqeq0fgUMUQtvwlbzeCVeIsvlWgkeMfCy9oqhFTBpIO5lRL2hLOKkeAA2xn3Z4hGIn5
	DAwGg9dwZmymGclyYDAX2FhmY0xoJ1uoO/A0HNNy2Zks9maUtSt+yhTu1YCvdDOMS0hCMTy
	HrKewUJmQazAsbAbdctD0mKo1MVUtX5psFTxh27P5zKwRryNHW3o+Ey4X3EyL+LYq9jKf1B
	pUNpKt7GZ55jwqkjIAf5n8NIpTYnfuXfftqPqdq11Y7CftjmM7+EMlT+CjchDHiqbUVVUrA
	pi86MU6+hEjssj5DEdjmMl+9XDQQsUBEn2vbVQHPrm+Oq5ZBKAMAFENAxB3POOuRG980t2M
	u784HS37wicP5iZwITScVRhN+o5x0iC4lhI5raVyLy3tQxhs+Z4NNMfTGYcVyWowdzTC2eF
	QThAO7gjBNMm5OTYsno0Axo9QMMI1mCYALCehYK+8eWAjRxIVQsSlTDWvTqUjVtdwqteQ0q
	tKpD+kssLnBzU5yOOc5/eYAoeVeNo2zTwQgkCEm/yQrsgMA2rbSnj4BEhXsMQYohcyUILCj
	Y9xfyomVzq4+ta/I4HKebjAMX+fxLEXnBxO7qh/ecY18f6twWf/vljVBW1oVAkM/KJczY5a
	rQTbvPKqpzYsSHH0SvUVicDATaKV2erw9vOODWbjd5sQ7gB56Ol2yVJRjs2RJG3bV8VBO4g
	2aLhZ6NqNg6VZKQMhzWCMHbPMm2fUVOuSTziZo6orddyLC5gGCMZ5irys4bgT4oKK2hjeG+
	zU1SMaJow+KsdsKD6BRO/gK5ZXAJ9aKASKcjwAJeyfVLnT4kcHZT6fh9MrdGiia3Jn8Bf1r
	n64I6FWLVtBxn6s7RWSsVh7TYhEsCyLRk0xpip7mpNA31I3OOMuQMP/bLX7pnzm0MrhKY5v
	o39T+ZdhWAB81inCUvwJkXwbggjAuOhkXB2FF/zwMHEkJgeEk539XnoRWC8bE=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

From: Stephen Chen <stephen@radxa.com>

Add I2C bus aliases (i2c16-i2c19) for the CCI (Camera Control Interface)
I2C buses, allowing a stable numbering of these buses independent of
probe order.

Signed-off-by: Stephen Chen <stephen@radxa.com>
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index b1d56f0b04bc..5ebaf63312f5 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -58,6 +58,10 @@ aliases {
 		i2c13 = &i2c13;
 		i2c14 = &i2c14;
 		i2c15 = &i2c15;
+		i2c16 = &cci0_i2c0;
+		i2c17 = &cci0_i2c1;
+		i2c18 = &cci1_i2c0;
+		i2c19 = &cci1_i2c1;
 		mmc1 = &sdhc_1;
 		mmc2 = &sdhc_2;
 		spi0 = &spi0;

-- 
2.56.1

