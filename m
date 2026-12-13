Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155381;
	b=vSLx677hCEV/cV6yXlulchk+07kc2j4XFPVuaipuzlFBK0j/FVf/XMSTlb34QlNHCLnp
	 AC3pNoTvPOjkjQXO4SrWzhse8K9AWPzBfc2q9sip7nUiMjL23arq9V3mBz4VeHj+oLiyd
	 TZMfoYP77BrH2dt8QVD+vNJOQDe5jN6YGj5OSEW6E22o35TylWJrWh5u/4r2cx141WPth
	 W9pQtJ0fRsO6n9wmshGoq/5taqZ1Lm7WpFd6uQUOvwXY0o7DmSwgpm60S3rcVvZmlUJT7
	 oPaGMiJYbCyNJK7wYu2mZW2dAOH9v6tID7qBSBlSSuiQpRZjTMxtwJi1FubEY18LIcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155381;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=a+6tmimrCj4by3Mw44eINlqVw2OP0HiFTZ4cn7VQeDI=;
	b=PT7h7dwtiOTOH3iqX24lABW4r/yJSsWcM8P/r8cxo1GpiQwt/LxKvMd8W6EdmAsvF0R6
	 w5WKogGV8nnIy9S/bRIm1slBTzFMvYtkak7JRzOlTRYrJfdPNRpgOJBQy8cHEguRxb7/p
	 vsozWcxTOAkO98fqwnd9BBjxNtChqYbK9/Lu/zDsKOw7OrcgfFWriWXMBdlTatkRX5Zzt
	 mtkmcS6DJAM9QaKMUdVzUmbIFp0Uyx58TvsNjgzHlt/SZ9iqEMv0n3s7XQ/6OAr7INvpc
	 PyIzkpQE9ktg/i0A3H6DSrX4H//QvoWx1M9w1+EBizEG/QWyZPn8IpA7wTVy0cDQqlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD634606A327;
	Sun, 13 Dec 2026 09:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD634606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1797155366t3f69ef3f
X-QQ-Originating-IP: eRg4OsU+Ri/Z4wJpL52jM3U7uB9WFGEMqFk1fhNPNsQ=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 13 Dec 2026 17:49:24 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12799461276745379536
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Date: Sun, 13 Dec 2026 17:48:59 +0800
Subject: [PATCH v3 01/10] firmware: qcom: scm: Allow QSEECOM for Radxa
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
Message-Id: <20261213-dragon-q6a-feat-fixes-v3-1-d8bd3ca545bf@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=830; i=sophon@radxa.com;
 h=from:subject:message-id; bh=dsIIgpAhk5JJWeCSDCy2RF1bOI8nWLiFjAionASXv2g=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlyWQrumSdWFB118Fqz7eDkvjl/a+POfws+8bTbe6Lvg
 saiRX5rOkpZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAEzk9jaG/5ELOg/uM7lhc1zS
 ZOIbDbud2554dvElzT3wqktsmWxkYyTDf6ebIctlv0gfOxUfe+Sj87Qw6QbjScc4rK//FPu0iIl
 djRcA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Nr9+mHXfAFYqUUe3Mm7tTuuFgKzZ6GYLOlveioTUagOkZgUmj6Lfw0HO
	TdVVl6wUPzWxt9dTivn140CfaSGf2UOXGPMzJnAqN8PS7O79ZXjvFpkyq/QWDSBwFWN3BcT
	dCbpNApcMomBxump303eWalEi/f1CzRcN7KN1lEOZ8Y63HYdg3aCGND6TZN1JWtlaQ/7PkM
	Iw/58PhaN9FYoFFdNhHdse/InDNc47ie5VY5gpk/Lf+hZzZDqU1JG9TOBoJ9SVklIIQx1iu
	W8V/VlXlD/DTUj0Q6cvunltCTIuQxxsYMjEeF4z3e23PVV9Mi+UDiFuZqywXA8k+jlc5kOZ
	0q1B+wBPoly0IxD7tAdJx6w79XZNZi00pGZlNs7oj7n/XRdEbZZUPs7mbln2uIkM3PfNcr0
	8spD7UsCCvMKFVRQRty0myrp0q8KmpNYCry2k5GvbOATrDPWwsdrUeyYyvkB+EV5Q4Rz+xN
	5guBOZk/T//vd6WuZGqr+AAUFI4alRw3QFoLbXyMJcWtnPh7fd5fz8eQNfc4xVNAmvqzeDt
	ksurKR+/XGvtCOUeA8XlqgYBd7zpQc+LD8vN647n8vAWD24G3vwT3x/G/wzrhJ/CPb+xcjf
	frDhDIcV+qO+hF/hlrk4F3iw2J9m8nqZrgN++dEKhQQFzL/0uJEnIBxK3S67lPWer/WL4xe
	6DS++BMyKxu2XsQ0ggi065Wi56InkfWApSCP8MD+MSyV8ir6i1CQ1rE0wqilfHmBVeETFp3
	PO2E1aa+NE281Ko/w1FDyJBX2kWDonBtysFG7U6tNdri1SfLZ77FnpZSswMsMQHM9KYyTJA
	GIF2sMGbesGeqWSFzcxyngvq1HC8XHkYj/4ZIjqSm20v6zhE5TWwuYo58O2faHAgF4viRKh
	o3GlO4gNWV5ewuTlEZPKmG+5DehYvC9d2gfrGf509JX6Z9VgKmMVkVnKnOZD5M0SMZDCjEb
	L0Xox2GqLxZsp6YE23RGrF7FHqN4pveF/+1ItD0RSMSc4sxj5rqOK28Vr2BmIy/KQv0Kciq
	teRakVM66+k8zp+aBho0NdjlRKym8=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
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

