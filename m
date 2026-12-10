Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918737;
	b=rgqfn4FbfwPsE0ZOF0FNhOKZJOzhX3+wpoHQWo/+xpmadE2UQqBH0WxEKNvHomLT/Yrl
	 Xy1mWkEKjqKWu7PJLhHyuoPifeZOgLgsVcaffk5d6cRfJ//QOKRwd6YEe7XIrQxs/08W4
	 HNRzWqcjh8nL1Wg8CQAWrv7hUrbyABtr+SkW2CBiKJi5MhNuOHo3TMJaluxjtow7Lf8+v
	 UiaupO3xMTcHYCtVx/k/iDqIWZectFzF6VV7q6Y16iv5Kff6wSehasvDLCWe3F/ewwZ8/
	 osHGMBQW+RWFz6AWrsrZhqadft0oqqgCwXg6ePFftI/6B/vJYmFpD5qLy65ZZk0Tq4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918737;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=5ZQ0Il6zTCr0L0277/hFmEkkC58ekDUxyuezrSZwxZo=;
	b=QOx0hDXgL1OFvOSBfM9wBTwBIDmBJtF5nDtbkL80oYAHtSGFkQa0xzASjDvtRhWGPx3J
	 oqrMCaCLliWb9dIao60B1mi+ULHO3aOWK8ZhgcFA2Mtuw7GCSrRadDhsn3TLXqRM5tQ3w
	 7xRQNQTxLYB3mjxW8G/7PJDGQZZg9DGWpXa/B/BNiKOA9TSD+M9gNmvBj5b9gz39lxCzw
	 EEYw9BEvzQjLBEmlhaNdX8dvKyhOVUY5KzntUcGhfvpA+3F8rEUT5YiCA7J3Ew+TUSeC3
	 0XyVFzxnbjPErq8aZ3qc6fYkKY2JARwD89rCvYH4ULNAPzIvdUImSsSGi8NMJR7Dx4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB89606A338
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB89606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918721ta202c943
X-QQ-Originating-IP: 3MNOcKWd0jonRxUh6YcBSTLZNMlM3QPAjgwIwQFgRc8=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:20 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1694824192911397148
EX-QQ-RecipientCnt: 13
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:08 +0800
Subject: [PATCH v2 02/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a:
 Enable UFS controller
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-2-213d08b9c7df@radxa.com>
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
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1365; i=sophon@radxa.com;
 h=from:subject:message-id; bh=f6KsOGVMyfGDMjsAVQ5N/x9HSWM14fPLuJ2zySjsp8A=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3euayr/OvmqDYPeVv0lD386/ZOPj3sS05Xpat6+w
 1xDbU59RykLgxgXg6yYIotCPMNc9srca0/FSvVg5rAygQxh4OIUgInsX8/wP3ql0ZyG06zbX+Wm
 nBLmLHNPqJSbOcNYdnaFwYdsA5HXlowM3Q01JWn+lfPjc/Lq9WyUs7uVjty+6r3+TcmLwIv8YdO
 5AQ==
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OGvgEoGelOUdT5DHzxesJgzR7mQxBt1K83ex3wLj/8pD7eYtxsYbK7PE
	qh70F/nPiiXY0o9KAlisR9BNl2z2cTNN28Qm7hQYxQL+OnNEW0T8RkwTdjXJjWrqUTZSeUZ
	/J52HLyoSbV+HMpARStCy+PldN3UwgY74OC+UVP0wbeG9z1pqmugK9YvuOMTluGZo9feAEi
	+BOk5OVt3C+mbPfZQ+zPGyTdv7tyGv4l3wEUESKyGv5Wtq6MdztowA9D1AtyEUkHDDbkBA3
	rXTCSa2l5Wdqa2gc0S+BxrRm67cvAjYRHW5lBQbsDXiwlSApI9Q+nXna0mX/di1XNs3MGYw
	Z8t23BlRDyNKO/mQCjPUZlXjdHGP0QrCbQh2QE5FCp+y/2jmr2Y8Fs9bF9pw0x7fu4W18N5
	TOWH39aWkZKJnplf0WoSV5jbsUyDtHzy0HEvebtjzz6UxhJ7L+PrKBNm6EZC8iZRJJkF7+B
	8Uv/agsI7ftvxGhTbcISbWfX8wwp7e+yvVnVwuSOpTapDWxatEN+HR64GD690yGUt3oPhmf
	8/yoq1roaqTb+AnZRV4+aBeogb2mm3pj99hDCS1rgf7+nahUh57mJ+DgBVU/hhJJX8+/mto
	dzXN2q6zj4sWB97x4All8BTMUvPGUxuJrp/e3S+cci7ZWY4M7K6tfDrOv2/HfLs+gb1QfBM
	l1trJ2+fkhLzhFqTMVq1mGS2EuB5z73WEieyUX2oAVC9CFUGJ4ofPDTDakUvLK6Ou9IZDE/
	lIhsv1yk7T9Ow7Vs3uJqFRx7Oo12SFCRBIjKCDM0los2LpEeuY+ZLniilpFZenK2k0bbffU
	kig4TqbHtdj7gic1SklcGOz1sWsHPBlsIZ938MNncaS+mo5Z1dtfw+4svlsWSr8oz6CnpwP
	Tu+H78/1kSnE4NqWDH+5jj3TnclpuunRUYmHP2aJE8xk6b8z2FcSVZVc90tDL7PZcQYqifw
	rr/mP9H7kkS4q4jZ8OE75Y7T9oKoKSSUZraK8L3wufGpn7ZBY23BvlqGFn8ln/v2fYpuExw
	vuSwexKp/yPKRc1uMia3BZQ3I50CHWvkHotbgVIeJigN7LdjKLla2t7vLFgJ0=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

Add and enable UFS related nodes for this board.

Note that UFS Gear-4 Rate-B is unstable due to board and UFS module design
limitations. UFS on this board is stable when working at Gear-4 Rate-A.

Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 .../boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts     | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index 45c7b8c2db6a..6372b6a9538e 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
@@ -975,6 +975,28 @@ &uart5 {
 	status = "okay";
 };
 
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 175 GPIO_ACTIVE_LOW>;
+	vcc-supply = <&vreg_l7b_2p96>;
+	vcc-max-microamp = <800000>;
+	vccq-supply = <&vreg_l9b_1p2>;
+	vccq-max-microamp = <900000>;
+	vccq2-supply = <&vreg_l9b_1p2>;
+	vccq2-max-microamp = <1300000>;
+
+	/* Gear-4 Rate-B is unstable due to board and UFS module design limitations */
+	limit-gear-rate = "rate-a";
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l10c_0p88>;
+	vdda-pll-supply = <&vreg_l6b_1p2>;
+
+	status = "okay";
+};
+
 &usb_2 {
 	dr_mode = "host";
 

-- 
2.56.1

