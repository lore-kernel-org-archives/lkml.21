Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155396;
	b=aTWBsQ9DYOSih2bY2j0gE5kVA1y2/C5QzDWp9y9wew3ubmJNQ14aVLKpjlClT7krYIGQ
	 sJY0KFGKCXr7YlxRnrI9j6xUKACicfAMMkbvDQkGyx399qusQxi5f2C06o0aOV9SM4uBH
	 XloeVZP7reEEAPzk1NQC5SAlBwiyW0hgkIuNgGnB8ajFSOz3onQooI0+P26nmqa1P+hQb
	 YgnjQDbsDnhZ9emuiy/1lpF7gWKZ1cFm+DmAhH6dttUq6v438teXHNakLq2urj4C5lZc9
	 JLgSU8BmKdPX+5epiMMXiVbU9itnViVfggVLCh0wZ+ZSPwAV+XjRW7vL2VY+jRvXHwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155396;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=NlRCWEjIPsvtjtAvNcZeRxaLPiVJ/imkhlVbTSZHK6Y=;
	b=U3Xct96BVJ4ojT03lt3NbyJK+I/9140UHLyn3c2djCmG+whj2TNEJkISfhgWZ3GwXNzo
	 0YezgnJx6uhxN4D6t5DrtrotJJk/11HJ4kPr9jobEZGgj5B9JSgiGRkKMpoyoPaen8OPu
	 oWL10BGyM+M7nHJZG8a9RL0tqa7IPrCKty2MVewLWqSC/ikpweRLpSbnBNgwpCsWQ1CQa
	 /Hrbk6Y2aZu4uJ3cD7s9urZwrsCydj2tnaN7pHj2QAtdcJmhTv3esAz01YbNV4AYGB3Zn
	 0+jcall2eYtxJYM72WlxHaoS/hYAFarK6vPwXG7yOyByFUuRqRWTvnTsv3eIOEKGkOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA22460A2618;
	Sun, 13 Dec 2026 09:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA22460A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1797155388t5baf1b8d
X-QQ-Originating-IP: 4r2oXNr0fQ9P+3OkIibxgkEGyNoTfsP4eTUM/BWeAFw=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 13 Dec 2026 17:49:46 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12653465622638700495
EX-QQ-RecipientCnt: 16
From: Xilin Wu <sophon@radxa.com>
Date: Sun, 13 Dec 2026 17:49:07 +0800
Subject: [PATCH v3 09/10] arm64: dts: qcom: kodiak: Mark secondary USB
 controller as wakeup source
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
Message-Id: <20261213-dragon-q6a-feat-fixes-v3-9-d8bd3ca545bf@radxa.com>
References: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
In-Reply-To: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Shigeaki Asai <asai.6265@gmail.com>, Kel Modderman <kelvmod@gmail.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>, 
 Stephen Chen <stephen@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=784; i=sophon@radxa.com;
 h=from:subject:message-id; bh=GfZ9ThSJlXXAPwzoawCMY4yQkaEgOSqhZJjp0z0lNag=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlyWYoJ22qtnGpLr3V9SPq927Rd2OqrqT9nU0cxS7Ln3
 5vbvGd1lLIwiHExyIopsijEM8xlr8y99lSsVA9mDisTyBAGLk4BmAjDdIb/sZ9zTL3u7P/a9Ul+
 gVdRU0drYWR015mYwl27657ZKvFPY/ifKuB75nNanPA3ex6XBJ5b2/4zFx5f9eSYWIbfDsmYiHA
 WAA==
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MoCey8H5NsCiCylLNDCx/P2KqblfoTorKvNF4XuLa8EaAFHxX19AQQow
	PX/Ql+3nLGwK9uzjYrLmDW4DHycU6slQHas4i/M04L8c9ftAAo95nyAh2jE5r2E9pSYFUMY
	ygvBOjCGW+/DcXQt5zg59B215r7xjWknGMGkWI3Rbp0EMRwyjx6/pnX+F1B68xXSfAbsMZT
	zp84lt0VBMEJ+aex3YioqttJ54YFXCc93d5L9aj9gaSz5yL1KCMfYmZn9qhAOL7w4ALuWaG
	WdAUxozWJ28dbUjs12eqbwvQOGlXwwQY+wavUu7VzI39M/KlPkCBowy0ta+Rl42dp6/uBXN
	EOFEWpVrvf5ETFcBre6Z+ykoLPdM3ZIuE1E2uu3mbxZZ9+o1w7Nxuo2LJwSRj4XbS+t330W
	dU1i5nXAYj9Pza1quz3WFYkE7ekDlfeRZbUf1j0ze9no7EPtJInr2qOfq8eaXNEmTgTz2nw
	IBsFXFfJVRTkZaWq8Kuk8lFjE4AM3oFj+kIlD+lZ1zPsTSp3sLB2CZvpzJVrsm/CHIRWlIL
	gQuLyJqUfCOOND+O1ZdeyU7d7sKjlo72dBQyz1B+of4EMwRlisdjc8TaHtKaTudYEgxw5NG
	bZAhJB8+Ku02Z4ZYyiBvngs/0jITbGWR3isEHoBnZ4pccuSaEgwqWE4bxmR4pxnBfA4Ukrl
	BaifuLZDorETXQTEX4BMEfsDUwFGUixn7BcTiaQgL3c78Z6xtdGUWqRo6z22hypL6TFkGkv
	VTzwfbqkapOH5kho+VoAs8crklXuxazfgjh6vncBfxQVYl3K3RQWN6Bc71o1Kt4xbxM71D9
	ZLIhMHX5N7Q6rTGg1jixGLhc0PyUGqVXOxLthFVeX7ZbtzNUPW72jhRC45SZPk64dH/+ELA
	vp2YkgBvd/ryjQrsL42fAKH50E7QVFe9ACiBR8dSV8N6YYvQWWde/zzr/VrXTaKth3pbzrH
	1XMlvB0XY3u1qzv4dZ090hZaGkQv9ShbOIfL91/hF7pgxM+8lbg6NAwW03TT1VZeYEUvc/t
	18IzU3YM+b3Wsc09mSJKqBPgrFbSPRwsSyLVycOikcNJE+WSS5QcONc8u8cXDGnfNwWMIoY
	D3Na4cS2bFlnQ3/sn9hntHW9ZqkIzvZiA==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

From: Stephen Chen <stephen@radxa.com>

Mark the secondary USB controller (usb_2) as a wakeup source so that it
can be used to wake the system from suspend.

Signed-off-by: Stephen Chen <stephen@radxa.com>
Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 5ebaf63312f5..42f28a8c9089 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -4450,6 +4450,7 @@ usb_2: usb@8c00000 {
 			maximum-speed = "high-speed";
 			usb-role-switch;
 			dma-coherent;
+			wakeup-source;
 
 			port {
 				usb2_role_switch: endpoint {

-- 
2.56.1

