Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626242;
	b=F5B6mqquFCXM35GA7RS0OL/Tb0YRDfEzyftqIHno9WfIW5vMZ8z0nQaOgOYCCyDE8AWE
	 /tFCuJVVaOD6HaqAriPzl4sCm5Zg2suCXeZprZzz3MK5p9n7jSt+oKV2RSn2TP8ySlH/j
	 jjrCt3iDlN4hG6Y9qT0EQzsCboljjk8XmoeDt5EZ8y7PjTHQJDP9eqULhqro3ShTj3fpb
	 CKMLG0PqcHSvMAFKIieaxCvm/FKwEu/sThgo2656c7ZKEjRpcsz9wWEQUm0f8guJTTCBE
	 7fP/nrRNzwFcFfNVz+O1JLkjEUPMhTFguWbx+v5AOqoXENDTqxuSFW1vkbYAW9xRF8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626242;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=KjFte1nMCz1qdkHlDv9FsVq4DYiD6ItL40+hx9VZqsI=;
	b=JVKNT4QDIwGNapXQhrh/704NFhrGLodF0hIZnnhCsqFov9X2I3c9sWEeWILC1XwVmJcq
	 nGZXTzxXSG71GzMeIfLLeYsJVwlCAK1OWtbubzuzhOZV4sLVdF5vCf+Fgrl7EEMaw6QyD
	 rCNxUHHQepCvpERAwDLb8Wb1AVqEk7ioTM5i+pcNcqlAGFQJJQobx5JCSdE0+KJ/mUtVk
	 IGxjKVhrJmxH5txFO//ttsuon9eejSXV1cwnKoBK96A3kHkl9H5POaAxKfpW49yM/brJt
	 S7lpMgxG5WkVNQvrPzpHfdld46cvB2D5jrmAFkRVT36OPhjydFdQcqfot+N4q5mcBdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB882606A31F;
	Wed, 30 Dec 2026 10:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB882606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1798626190td7c8c293
X-QQ-Originating-IP: SXHniuG5M39HMLWF9xiHZ0OXRPI8FY5OOmDzt8YwkC8=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 18:23:07 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 303016137356488464
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 18:22:54 +0800
Subject: [PATCH 1/5] dt-bindings: arm: qcom: add Radxa DragonStation 6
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
Message-Id: <20261230-b4-ps786-dts-v1-1-75d7b44a4204@radxa.com>
References: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
In-Reply-To: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Songjun Li <lisongjun@radxa.com>, Stephen Chen <stephen@radxa.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=888; i=sophon@radxa.com;
 h=from:subject:message-id; bh=3v1EPBnAwgiAUcaAn/zGnAW3amfGxp7MhMEyWYeqfTk=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmt9sVG3L/hr1erzn/lZnDFvmDl5vncTW+eOlw6bbtr
 75TUV0HO0pZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAEyEwYfhf0iJyEvJU2W6yUL/
 a0QOqr4ryF56tluuV5DjVHuhh5fiPUaGMw2/X0VdendF9KbAAZbtewyeNN1j3h3RVcv8Rzzourk
 bCwA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OOkIcXXGmR+0xnhijN0o/8yqMLdaEJ3tGqQgwLnGEuF9IZKl3YsH3tCY
	CsMb6Uig7y/sq4tE+64yhhp3ohmbUGXiIQjsLAVAFPTVJ1wz0HshdyN/1bA5iYk0zLK4z8F
	326YW/hmISJXvcw7z18x1s09wzQsB3LDdw3lGKS0Lr1HCB4BeZ0pHaRbU4lMTLRCIAYLuP4
	69xC8qiXso3RX+Y8XlYEQGuhelpSTc30YSXXwsvuy+jhU50j73Ik/Na4WW2xIfKB6JxYBNP
	J61SeLnjOsGF82cEDw2l2DWfyp7pPfMvQsVt9+rpJlm+zBIw29woEFaxffngC5C/k2Pq21Q
	Brr+4/LCyjY2eaCKxpLG+n2JHSd+ndTV09Cs95pXyTNphTYtRvboYxRpFpfSqn0DcDllwFK
	qXRmvg63bF86SFyx7YwEOmitmloy0MQl4i15T7B17QGhm6JNade/4WfsRvHdvXYvPtkmAF1
	6DAQV8o+Ye8PEbmsClHBQepYidYOQgFCikrFzv4xymLHTqHXLUIJ9rTR+U9Y9R4IDnzdX0W
	ub/+XRjFSOFAv/VHJjYEb0jr2vIa7xKam4JfotmyS6h52mx0CM6t7mJ4kO18QVyd/d2d05/
	KU+gK+WTTdt9O/C9+izCfAqFxuDIybfI+gt6lAC+GhnM7vpwaeQmu38M/BwjA0lRuTg6SEa
	J6Yjgek1zhOSJtUojefIGItVbFaWUNW9F+jvSuGXUPKCM7jHlGcRHl76KX1vkSN80aAif51
	EEZlRJWhtYx5WU0Bm+nLiZfUm61XCfSnhW2wNz5Frvn+dmajMtlUF9yDdIJue6j7qGMkQ1x
	k5P17Ms1keL5qxlNz5Cxhq5j4YvEdYjW5TAQJTDaBgFmkgvtDqTlYHklRquddVqDS4OKB04
	lInulnrQ8Hmz+X6EZTx3/H52qddZfIShEuoogsefJk9jiINEuyQ1PfPHZOPZRc2Wm+BdBXN
	PRD93xM5uxCbzFqjslHylDaJt8MHcz3h7u52081m4BnxSk+w9KpfbBksXHmcVrjLT+/Z+fn
	kRlI6T8UHp/QOcasCba2Jhl/tq9rYu7zOsV6wJTzMYM+pZ+Aavy3mBrXYsxx1cYmmP0u5SD
	lfvLuZy7ftv
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

DragonStation 6 combines the rCore-Q8280 system-on-module with the RC786
carrier. Add the board and module compatibles for this SC8280XP system.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..33a99ddb915e 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -980,6 +980,11 @@ properties:
               - qcom,sc8280xp-qrd
           - const: qcom,sc8280xp
 
+      - items:
+          - const: radxa,dragonstation-6
+          - const: radxa,rcore-q8280
+          - const: qcom,sc8280xp
+
       - items:
           - enum:
               - inforce,ifc6560

-- 
2.56.1

