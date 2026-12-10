Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918749;
	b=LRT3Z3j3s8ol08FFSnfh1VCvF8A0wcj5YPpspc8WljCn1R7kzsDiUp0OsWIw67BQ5s9R
	 7z8KRG6WO1xuNEHK9CR60+29emm3p/Mujgs4h7sf0Soh875PO9NBnUnxldu/ek9TeXwJq
	 l0G4PNKekWXzqUGBhBFOKYtU1Z3RboyRjhcjfnKGlcjySIsiqIZ7Fkm84QLbnSTqHdzmj
	 jrIF8LepDNXCCIjMHKU33UbbyHQMPAd0iyxAhQim7l6m3LTsjthDsS3/xvU5QyXSpd1WU
	 +ak/w+KFXgsx6Bb5nzAOkzuoziLnp7eZjukuVLbCw6yn0pmBzzXCRbG35OS/ozINojg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918749;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=NlRCWEjIPsvtjtAvNcZeRxaLPiVJ/imkhlVbTSZHK6Y=;
	b=0NRnjJp6DUvgwcCRfgPxlWTCUI1nGXxhEP8tnC2M3CTZxHTBtZ/8dfkP9epEzFguTW9n
	 N/5q/sM6Mva2uhYmsOtKNWsNnyVOadR9OYhfDQuSHbeXZjHNYvgTu7qIemD8+6SstV7nG
	 bjKesX5NAniR+Oi0aforlR91FaFvsmK/MVcnc/8zdzxnd6iIYpxR+ABn1DE4b4yFW6eCa
	 cCRUDBjeWo4CuGsPhLDOT9oameHwNJQpK3SgkJLdhAFWlyXT591P5ob7jutDiR7100o96
	 D3XWhPhYQnj4H6sm3KODdLI01t3Edpizskkkw7qqlORCIut2FOoBtMQXQYlQ2UK6x1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21003606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21003606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918739t00f75923
X-QQ-Originating-IP: aT0hFfEQR23Dm2gqc165raAsNg2OfmyylGmSD5ybk5E=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:38 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15836488017462685787
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:15 +0800
Subject: [PATCH v2 09/10] arm64: dts: qcom: kodiak: Mark secondary USB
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-9-213d08b9c7df@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=784; i=sophon@radxa.com;
 h=from:subject:message-id; bh=GfZ9ThSJlXXAPwzoawCMY4yQkaEgOSqhZJjp0z0lNag=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3epsVzY8Knvnsbd+2/uNR9dObewqOCd9KPGaaZvc
 zd9OHp6XUcpC4MYF4OsmCKLQjzDXPbK3GtPxUr1YOawMoEMYeDiFICL1DP8sz/+yCL9uPnpibxH
 Xe97CR95kBxfHhiyb8thgbaJx22PeDP8dwx9vm6VB8esADPNpxcjJ1YfPW776vB56wen16lw1mk
 7sAAA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OKkKo7I1HxIebaqPckyWHZFoG0x7NLqQNcODEZgzKJaJ5W4OFoOayN5O
	S8XPwHIXQoEuSPHEuvFg6lObNMziFstsdp5zjdfraqxKJqrzIGRjzeJQLSYKN8Dp4AvyBxd
	v+xIW5TyHHZQczEHJOCFdmhrcPQKRMN1lLbh62W+ImluwHn5jaxgH7MW3BZZcPakJBWMMQg
	OLJuCbzSQxJoLOn9g8al7hqFYo6e9NnetpfjlQqTSY437hQLyHRY6OqzkKNrUeZQGojqkhz
	Cm6sSoiHpR0Npd16wzukvnw5wuCvV+5ymP8SQsrOA1axRf8JnhKZozCzRfxyDiHRXbS/Rdi
	aOybgWLs0qfcfAj/aThPzqJVnrZ0PohV+Vf3POaM+50VmjYXB0pEzm1UZV3veg1tze5O3p/
	7LoVfqwKVSYIvDRfecELZ/tRsHv80PupCzeAYaOp8gDj1PLgE2h/i4B17pko5njyyMDtdBH
	FusbuBI9CIbeZK6e+vwb/WPil0Xjy/sHrgY3aCveoponqRJGcym57XD/4uFQPfrgNz8+dH1
	rV5Zs6Po4ZH21jeRuHIfhxRMRmFZaBGShIXHnGIGhmg4dh+OXh50S1fabPFZD4Nk8rXPsSd
	hKVXbgYP08oRtwVx/5ZzumOLdCA6TnzelxokoGgbf41dVw0XienawOmKEeRA9x8B5Qbykn2
	8wKBxB9zQxh8+NpA4Kw/ApQkFDkDmH8XpWwq4HWXIsqkwNwgptZbzW0IPGPl0yF05z19bjk
	1nIio5hwSjFqi8/y/XXH3pomNQ3owX6wGJTrNspvCEbt1MCcPCFhaWhQGajKCmNiPMRE9rw
	zu8WcwZflQ9kZXMSc7EO9NJUaqb7Q8SOFw+XPWgoNWl4d5s6ia/k+4u+XaWvy7frdMX8YaJ
	uezq1xycvOWwu1I7Yc0556To1Q8w8ztobjn9+GU4xS14UE5IOkIzdAH3zj87fmHbk8jLOMX
	Z65Vs9ZihI/puY86Iwi3JIfW7Cfkpannbwnj3hNsGqJ6DvbaOwehZd1oREvWn3qKo8pcO8K
	8h0T4YwHTPUzxwUW7IOn69Q/1a/UI2XyGFALTGAcCDuBBsNm5E2zWRox9k48OBz0KE8qjOH
	w==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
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

