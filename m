Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155381;
	b=mZuxgFXDJAxfeoMgiRlyQW8hRe39ASZQMU+MOtDuLBi7QSITPj5giaNjtrQFtVK2XxKO
	 SN4nBUpDSMLeMrTy33tewDiLGXf8ET1uxas7uRP/BizSlQf7M1jAITb+wUTbKiiPV3Koc
	 g70z51fYvJ2o0MnLFTdxndse4XFlU5igA7PkeiYFIuQqs3fKL8dxp0cdV3cQNiiDvbiB4
	 ZgnOdgA6y02N0SShhT3hdof0/ppfa7z0utmfWEmDvuwAa8DL3TE6WrzryjF/mPu1ULDvQ
	 Xy7Bb3OE4cD2fO6f4uf+ZVenx+XT8PbZM3zBD6xRpZ4tmWl9QgtapFumakQaGcj+w5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155381;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=qEmIqU1Wn0EX9VQWxgoCwWsQbCEb3kybBcTh9ypQy/4=;
	b=ZvWCxkQB5JnZhzxQXoD4dD3mn3L+5Y6GU3FraJcKB1gUNJhrPT9Tjg5Dj3dsl/4K6aYY
	 x3uGKc7CAWooLFVJ0r9rYocDE5ygWjbjwaFcHU/5ufL/wE35Ug/Ck2ftB5JZMtKmsavTj
	 UH1JwGIcT2VBzILryxHHnP41uNuQ8qRJu1RaUbaP+jgyzBG+LPKw9PU22UkiJ+9lOfrCj
	 Njc+0mbYoWJ/6/LM47NCzR/OqLHkWYx9PowqfdaQJYwo5ulFf5/qCH2Gfg8n8tlI4FM9f
	 jj+fuZGmTVgog+pcmQ1mbpPh+cGGSJaVxqtikubkrm997OWs2RarS9JEM660ouRX4Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9273606A32F;
	Sun, 13 Dec 2026 09:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9273606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1797155371t4cddc3bf
X-QQ-Originating-IP: XYT3Y7t6Pl1cM2ErT6wSq66+BvJKprBOTIYUJzTBiP8=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 13 Dec 2026 17:49:30 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15283384457810900714
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Date: Sun, 13 Dec 2026 17:49:01 +0800
Subject: [PATCH v3 03/10] arm64: dts: qcom: kodiak: Add sound DAI prefix
 for DP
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
Message-Id: <20261213-dragon-q6a-feat-fixes-v3-3-d8bd3ca545bf@radxa.com>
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
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=991; i=sophon@radxa.com;
 h=from:subject:message-id; bh=5OMKqCF75b14IO2b7H+WtmmG98fax4L/ZsXQ1x88dWs=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlyWQqR+t089un85g9EfueqaCkIu+0/Ou3Ck11Se0PL2
 w9eXmLeUcrCIMbFICumyKIQzzCXvTL32lOxUj2YOaxMIEMYuDgFYCL5txl+s7orbte9MoP14eGg
 0JhlSlpzfnAwrXO5oHv7gKDn9J3CjAz/c5y/L/hXMctj34ubH1xbO+XKOD4+vOB8qolTu9ai+AY
 nCwA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: No/oIRePo2U4fiumW9tnMr2IbXezEucX/6Sx2P0se8NzWl7hE7BwAZcj
	FivcvJfXnY10nLyVgk0rYDZcZ+OVj2EOlsFYToYo0cY+ETa2Jj0R14EeyCYs/oZouPTnCKf
	q1QXcwdDXZ0XxfCYFxoCHsyBkJ9q8iz0WkYtL26BKM9cnitrObEJqIPu/cE+pQgbWYf+5vm
	T2OIjqL+ulc/RkbPGR9Fv2TxC1AmyuXyY7evzq6oRqHJibKjtlQ2IAO9ikkNMwE6n5TFmPC
	Co8GdVXUYwdeoCrD0QY5khBG5IPrUo9ElUi39P4m1jR1cW6GTyC4wx+DFs3LtY2ttdB2EzV
	oLjkkJD0nP50WMK9GQYcyq35oA3NcRpGqrOMqjNGyAePktjLVsMQ1nhJu4LvoCSwrnOCgmu
	1SZZQ2NlPeqqCE7Oq2BTdkld6SJWU7Q0ZGGxI71av49EJ/vfuZAOgVBruC+fc2N14sPaavz
	oF77Sjh96ykHuWHMS+rYco5a6XCo/lwgATBeA8u1yU5dJd3MDVaPK7H8fcFL3vI/NjurXUs
	cRMAipudsdSW09jUJkLZAO0NUXZYBkn37a8adfWuAXG1QYFbqYLvLI2pV6VlEVkrA0rvecV
	j3jYEF3AqhHLgrfOJUY4N1dTR4X3KCx1HbyEdcWS8bX22gdt1OYP7cACwuoVMa5ZPYPdcjy
	TRONTt0v7+YbWKfS4ee5my8XgGYaflBp/jgVZYHgcBYPBJWabRMiSZjOj7OvU2TxCPMXF3N
	82Ohz4VmA5ZOTV/HohtfMss7vxLfAqL8RHsnPPzVVwtXc5Mh0HWmB6uZYITde4/egZr8LLp
	VFbi1NEbm8A6T8VCQ0LwNv0b//D/OdyQh5K9VWfEdOUbdymLxdmmz/AryRHc/1gv24NZFt8
	FKQSTcHqN3A4LvpGXtHh6HZzrkbq1jlJNyXlvrxILBtm26YbpQdLVhfbN6V4t1mFBTGvkKX
	5LpZQKzM7r1oHbMTWv4PQAankHIG1vvjAiIuABTVwi6ESFCduhrI55F7MrE3Ag3xwoJILOL
	+kys/r1hR8X4xn1jr6NAhN1A5dmXiQQa1xK93W1EXqmQO1uwSsTkpboaUYvva/ye98OTZnK
	bRcJy76UoyZ
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

Sound DAI devices exposing the same set of mixers, e.g. each DisplayPort
controller, need a dedicated prefix for these mixers to avoid conflicts
and to allow ALSA to properly configure a given instance.

Add the "DisplayPort0" prefix to the DP controller, as done on SM8650 and
X1E80100. No Kodiak board references the DP DAPM widgets in its audio
routing, so the existing sound cards are not affected.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..b1d56f0b04bc 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5738,6 +5738,7 @@ mdss_dp: displayport-controller@ae90000 {
 				power-domains = <&rpmhpd SC7280_CX>;
 
 				#sound-dai-cells = <0>;
+				sound-name-prefix = "DisplayPort0";
 
 				status = "disabled";
 

-- 
2.56.1

