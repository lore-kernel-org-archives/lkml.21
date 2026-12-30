Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626266;
	b=EKuXvJcxHYq8CI+ervcb9V8EdeCJmgG/nk2dsDRvkqBgEdntRKHoSQh/79ODElu9W914
	 CPXaz8OSBT4z0MWloeRCmdlGJrPwOo197n/jBBxvw7sHK79GWk/GYWDFBzuCHA+yLwryV
	 qnWv/TMw5nTxWSlxEB+1KbYkiUDAyLwVScpATeQeqjwGiF5+gzArl2OkIf1RQydYPz0hp
	 HeNuFvVyqj8BrfkEax1E2atVNtmlO5NdiNVKEivMlKfhp17i2KtSmvUg0ONJTppRQ8a0K
	 CIqLtyTdbhRIl//irAy926nNc9HI7NM9sIgW2h+mX+e4kAKplC1Olcq2JmRIpnWqZ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626266;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=tTGPDFCaYI3XchewSCXZibuP0Z1TtJ4+GH0DKVBONmE=;
	b=25BR9jA6BufoESIvBPEr0TfFn2sXUJThU9nYayD/boxF5P+vAxrWmp17DzFSR0eutuI9
	 ro8RG4WnRbAkUXyKlObwEjWOB+NvfAbYEOvXoLM9pGfivWFBF3rb+JXF0lIjrUaNMjnF5
	 FBUxB5ONBafJN3cgoV9Xu6xhs7OyN8riCzYCtLbAn3Bi1zQC5hr/dto77EGBckQdfKsEB
	 9rvWNEqow03a2BYx6EI3ZtbvDjEk8diGZFaS78j0IqK9Qz6xEN0SxRBO3vA7WVVDNwYBS
	 WIpJ2XQnWdqKBppOqZki8huET8F1NNwliJsIyjgzmbPjoKtYPSmlwqDmWmwnDGLK2cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00357606A31F;
	Wed, 30 Dec 2026 10:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00357606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1798626204t9934ae52
X-QQ-Originating-IP: zre6eaMb5JntguC6iS68/vorFcdQGG60IrQjh0RGgBY=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 18:23:22 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10052174718892033065
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 18:22:58 +0800
Subject: [PATCH 5/5] firmware: qcom: scm: Allow QSEECOM on Radxa
 rCore-Q8280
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
Message-Id: <20261230-b4-ps786-dts-v1-5-75d7b44a4204@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=943; i=sophon@radxa.com;
 h=from:subject:message-id; bh=K3uodKk4SUL6WPo8V1W7qS+TwYuuASj6S1S8wtpdfps=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmt9tPrY0R3r19yYfV8+83L3qxttc+R0c94PsZ6eWzP
 lyvfffZrqOUhUGMi0FWTJFFIZ5hLntl7rWnYqV6MHNYmUCGMHBxCsBETkcxMtw4yjDNxEHwysOn
 keGee1i+uQg+EE9htskRYJ3oYFN15gbDf7+9Vff63v1t2rlxKePRgzO2aV9c/nNa2yn+M7abOFv
 3pTIBAA==
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: M/c8U4pHab0wk51rRrLKx0Ctm8HkRX2xFoVI+lx7tFt5QvzgsTL6dhFB
	esUvQYdiGtaCTheJQjtOFA418tnl0AITZNAGhKZCldl5YNVFstZPHY25PsyfWa7qsJUhat+
	jt17RhAA/4jzA3ls1Jav8sM2GKYla6EuzPnrXoMIW9OK4o1ZyVjw6YT5y9TQA6c8lKZYzrh
	gil4BBLNLePkqw5yLUDNDH1CIybF33gI3LBCSgMKoD3lNLAQQLaPi83c5f3lJ5BWOwcB3DL
	GDUPQx7XAS50HCgjjr3Phkw7C0tHRMKlg4vvf7jrP82UTiviWfK1aiXclBLv4yQhy/3dWMi
	5HU7mIXpe9ng0mce2k3lvKmmNmaYJKVhuAHk8YVu3kn9t2B2EorN6W7SvqfzI2Vb0AFMIy7
	I98BiZpywxAPDm6rZYFAlowcQtc1PMI018F8tZOtybM2IX2pJ2FH1ySw/eorOHY0cII6xQk
	LHXdGSB5XMnlpDHXJ6Km7t7L/lRqGIHioyuKjzeFJllDCsIwfHbRl0lUfdHjVbN1VK9ASPH
	AtFnSpdHSbkyK2uArSt4087MFlc+WfBYp4DDOUd5Hhfs9t3JMiaSpzR71EXb/y2A13G53DX
	sdNZ/LW3PdC2klXqXJbChRLO1mIEkmvgO5/z2NTQk5I0PK89MYLkcCnZCddkJn1s7aad3QR
	WnJyuxUt12HiIsY2i08RTD7jHXnYXPOQr9YdXKf/DGs870130rX8K6r49LhPmFnaxsfuSuz
	feNSWzSzenDdzsAu0EJBelcKk2vGRPehq2mv5K1RTp5Tc69SpLvZiqPiEjQw4HWYDpqO/10
	slO0EEJ3X13gVOYfhRJVNnA1IKOmm31BoZMXUyJFz4bWzDPBtv3UQIucKOB2lM9JswutA2x
	2b47NavlaN5fGXPMK/LUJO6//CnNX0sdP/Av7H+cX9I6DvPHRWPNvveP+Z9sLlWMXBNbS7z
	hHSz0MIoEw6d4dpiGqOa+/X8VuMVOFBnIC8RJe5P7d9o2pfii6qYA8FMpyynvoNItn0Vjhh
	cg3SnfEl3W2zCme1iisGWKHrUVvI2ISJJlSveZvErozE+/AZsOVPzLwiP9Fp0+HAZCZ3CU+
	nMI7luuLfcEzjdVVoijnjUZ47eIkJuZlQ==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

Boards based on the Radxa rCore-Q8280 use the Qualcomm UEFI secure
application to access EFI variables. Add the module compatible to the
QSEECOM allowlist so that the uefisecapp client can register its
efivars backend on the DragonStation 6 and other carriers.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0..862db6779093 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2273,6 +2273,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "qcom,x1e80100-qcp" },
 	{ .compatible = "qcom,x1p42100-crd" },
 	{ .compatible = "radxa,dragon-q6a" },
+	{ .compatible = "radxa,rcore-q8280" },
 	{ .compatible = "samsung,galaxy-book4-edge" },
 	{ }
 };

-- 
2.56.1

