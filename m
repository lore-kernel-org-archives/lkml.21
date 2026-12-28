Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475476;
	b=RDV/UiyJFWABXLuZOkN3Ff39GE9iptXjnAYufa88nM/+YX80lZ7m/etr8Y50XjvU+fXc
	 bOOrkNUfRwNbId6QqDkoIY6eT5jIMhO5KDDjUWK3P1z2DjaOXjBpaJZXos84dsvR0a9EA
	 oGlqNErzt3rLVomAOBzxGv42XZ2BueDy0ZjmJdli9VVSOOS6HJyJmtj71PUY21KUxhB4x
	 uicqFTmZNUZ2iTEG+Sqb+u5QOtHA75N5GGIiF7T7UsjjtYMv9wvjhaFIJx9ksInormm9l
	 mRKbjbOCctDhbR3ixjGactHMNjeDyvAA2+6ZNZLTqtnMuQE3MUN/t87KfedLQM4nTTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475476;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=O9TLU5GtcL19GE8J/J3sX+Cvv6OD+zVVddj4UO9hS+8=;
	b=Z6t54jZfuNoap8Y1d+q1QbGwZ12CyMy7RegpbBlOHM35GQYyOajHVKvMj4/Xq8gQtE9O
	 RIA0c+iirgWi/LBVELGWB5KVQZiWkVbD1QeGvATlBQYQx0neiNzSjswP12SgEVgKgLf6u
	 o7Eb2QkolA9fEUT6XdI9CiOeEwVAJAJebB2GgYI98dUpXpLMXhE2jGsVov9JlfruE4zc2
	 oHEar1ze88ZeDPdaKHzT/vxeBS+jt72g18AJJ7GFJ+KH3RU95oyrJDfDYrgS6oz4JzpBW
	 NrtB9MW/ua0go5pXpcvGZ0yUOlr1hOoNJJANfhDKTQvpZn9W+NYzKZhcR0gtAMF0F2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=crT7I7ss;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E474606A6A0;
	Mon, 28 Dec 2026 16:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E474606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=crT7I7ss
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=O9
	TLU5GtcL19GE8J/J3sX+Cvv6OD+zVVddj4UO9hS+8=; b=crT7I7ss1jjeR1bvpl
	H7M09w1sLNMEE0czK5yDHBgYe+Faro5TXPQGpwzQrPSntL/rEds5lMuW5ryexLK2
	Uvy07PflleOmZRXz29hPe6AJJ7FScrTtapuYwzBsRM0kSbsvq72AEgQV+MSaFdZb
	oiKVcZv+P9lFUzSr2VSbxw38c=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgB3LJjKjjJrEUUPOg--.3099S2;
	Tue, 29 Dec 2026 00:31:06 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: andersson@kernel.org
Cc: konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 8/8] arm64: dts: qcom: y700: add rear camera VAF supply
Date: Tue, 29 Dec 2026 00:31:05 +0800
Message-ID: <20261228163105.6792-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-12-dts-cover-20261228@163.com>
References: <river-v2-12-dts-cover-20261228@163.com>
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
X-CM-TRANSID:PygvCgB3LJjKjjJrEUUPOg--.3099S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKFy7Ary3Ar15KF45Cw4rKrg_yoW3urbEvF
	Z3W3WSqa1kZrW2qrn5Xrs3JrWSkayqkrs3X3srXF1qqFyaq34kAFWUtaykury7X3yrKrWf
	Kan8AF98Ar95tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU81UDJUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6ws9QWsyjssVVwAA3C

Add the rear camera VAF supply phandle required by the OV13B10 and
GT9768 power sequence.

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi b/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi
index 6f07dc370..58b0d7d8c 100755
--- a/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi
@@ -791,6 +791,7 @@ camera_rear: camera@36 {
 		avdd-supply = <&camera_vana>;
 		dvdd-supply = <&camera_vdig>;
 		dovdd-supply = <&camera_vio>;
+		vaf-supply = <&vreg_l7c_2p85>;
 
 		clocks = <&camcc CAM_CC_MCLK3_CLK>;
 		clock-names = "xvclk";
-- 
2.43.0

