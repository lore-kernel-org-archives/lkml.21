Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.19.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918737;
	b=vTf3HQVES49uD4fpKy4z5H7LluLYq3rIOprhbw7IcwLiyx2CTxl6dIc2go4aBLh1XjrI
	 3aJxHE6+xyNM/xWMOg5ccyTjpXS7XVgznW/5KCBgWs/FmjW+C1lYivwoCGYGrUKv+ZVJq
	 PVblx0SHhDhTXai5kd6JYDFEajLWcF8iCS7XVQhKjJhvBDPl/LKjagn03Vd1DG6brzwol
	 4nsiy9b0Q/a76Hl239D1jJ2f1TjUzchjlulYFJ4u/Pm+8b69VG3wP2qtpWlSehCsBM82p
	 1M3EcjXSnCPE7FBwpm3c9HYmBSogxADLVQuMGo1pdHsL4IVnnj2oWGdKGYkAx8BNDTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918737;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=a+6tmimrCj4by3Mw44eINlqVw2OP0HiFTZ4cn7VQeDI=;
	b=HgoFJfNjjhQhI50VivX+MVNoAytU6Rr+SZp3v1mhVxsvOOC6BNPcQtli82YMXJKdrM0P
	 uCWbWax7rdkyNHY4owRjDXVL8pSfkW4GBBKVE01doTq+czJOp0BTuIN6K8cvAmFgrKtas
	 vw1ONDCxOSfaT6GdyfhuxKJEo5XTaSn01M453Lqk25cvq2FUhaMDiUMv88Kea6dK8qpVz
	 3uXi97c3p+4HvBJeSz3V6UANK+kDpJQR6k1tQWHDt655cAgRcgCX+C6kmxZ3x9qKQk6Ja
	 WmDcudKm12Wc801SGhlcX941M8+E+9ZbEUlfUFQUwiUYw7D5O4EWx2v0ysT5QESfMmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.207.19.206
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815CE606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815CE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918719tbbbb9672
X-QQ-Originating-IP: WxvzCWfS8y4OFMrFZ1SeW4PUBZwkxBeeswaSbLaws0Y=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:17 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14959120718463076674
EX-QQ-RecipientCnt: 13
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:07 +0800
Subject: [PATCH v2 01/10] firmware: qcom: scm: Allow QSEECOM for Radxa
 Dragon Q6A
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-1-213d08b9c7df@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=830; i=sophon@radxa.com;
 h=from:subject:message-id; bh=dsIIgpAhk5JJWeCSDCy2RF1bOI8nWLiFjAionASXv2g=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3fWWv9+buB5dNLTwI1X8rgWu4YzifXeOm+uz/Yun
 nXVikUvOkpZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAExEsYGRoak75tnx/aXyN666
 flG9IflwAl/D4XdMO/hnhHMx3p3o85vhF9OX7XmnjbcXxJq1VLzkVpnYocsaHXs8Z/+RN+3+bR6
 zWQA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Np3jRaTBWUGFocMVeG9m/1HzUQaTIhCWLnMw0pr6x9a9rOMqnI6+eQwh
	axxTD6iUltG8mx1COv5ZXH8iDAyen3Gh/6qGHK/xalKgP2Wv+FHR870eRuglcjwIFXNF2F0
	miwc6FMF+XUkp8eJ0Jxv9QPcqWOvchydirpYbddQ4pr1kVBWvRdWDZ5g96/T+ZiETFX8MBX
	oLrtfZLu6docyNK+HtoG6k+UR0B89lt1l0Uk1l/5UzPmAjwED4GyUhHqoPwkK/yptN9xn2D
	s4gafKyL04BQZPXJBddQPJ7fahf/z00kPagcQ83WZBTHURJtjgJf8OVzTSSuJpoP3lU1ufw
	a7F7SpMsbhZOsVqzwksYrMHbIDhOfoihFZAKgn+JWTyQydl//zTFkQ2Q1wp+4CTThcFg9LL
	0/QQyoIYyVdILJbBdxDCbWikp1Nko46zu1/+etSxT6Q1566vrPn0tP/lgd4qVWcpSPkv9Oj
	QSMQF33HJwGOVddfUPFJF2ARsqP+34xddeby7o2ZzpD6H8thZvfHN1z29L/7xsphHtOQKTN
	CI5dRGn1uo18HCQ9kCmp2JAOHxNOPUqiOIrSw19rFSm6TgGUWLzH0gjpcY9simnXR0AAZIu
	POTQweSJ4sNYjIma1uOaJSLuG8thS4aRWVaNyVAr/mJttN16WIr1hVRUjqbY8WrvPcaMGZ0
	0uxPoo9TjHPRxgJbmmcHmUY/VZoVYZuB9BagvQAOOvjm/plbdnni2dp2b+k6MG74JL+kvmq
	hfHxOt3tdry5rXNQs2knr2nFnL+g2zOi56c/YfTXazrZ5gwyh4DQw6nOgF03VBeQaqCVgE3
	ISQxoesNzpERU1iRzgWVA/RlQgwOu8QQlLPp2ACdBToYSUoy9Q7jZFWLpZGSWk/3AuDX/Qu
	LwZO3n5PIpJfDW/IIa0WaDumsW0tUbEHSMEsQIu4A4SFR2YIWrhIHsYX0ap/284YlmnXBqS
	pk1Wtqlnq8V4qq40RIYj0FmdRFu5x5ZaRLuLe8SU3ViJ89EoRFdSB/Ochf6tfB0s5TmPzFX
	RAEcTIiA==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

add "radxa,dragon-q6a" as compatible device for QSEECOM

This is required to get access to efivars and uefi boot loader support.

Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index fa94eaa020c3..d25919cc7dd9 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2271,6 +2271,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "qcom,x1e80100-crd" },
 	{ .compatible = "qcom,x1e80100-qcp" },
 	{ .compatible = "qcom,x1p42100-crd" },
+	{ .compatible = "radxa,dragon-q6a" },
 	{ }
 };
 

-- 
2.56.1

