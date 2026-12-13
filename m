Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155391;
	b=GPzGj/C5METUfVnNlieI0qhCZbFV7+4pUAJIM3//XIgdMlOuiQPzPskyb8JldcLW4V5P
	 dYqjdNkXkNySDw9WXLmyVHpmwu5S+zPmnpOxjgWqsoThi4Fbd93oMEporpTTdlVoHGdLR
	 4a8pfLTBruzdLobW8mTUv2jPK31HGnMvvlpOI8oNmQQFNIM1GbcDL8xq/a2UovJ6260LK
	 QdY3HjpEtaexLyKG+uDmUhdBTbYt51oAo32ykexcI+OTTMls1i7qhIf8W4zEw+Mp/7VKC
	 2SnhATZV+NawS/+LbhqulvZkmwPVilBYdEbyWQhrB147kYGq2xoxqNBNZpdTtvFBqVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155391;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=paK8mfuq2IiKeXJlLfhNeF/W2Z+GVgtXqLuVZ/v2qCg=;
	b=F5y4W5rBBpu2xqXsqbh0kD2E/mCAuTUTQ/tJcK0UmH0EkgApoYItY7+aLjnkCwqopPfX
	 NWBOkqEa2nWxokrf6/osOeaIs96NhXJFncoB88x6GQmI6WeMlqIzzJAXFVavf3D5uy/AV
	 WCUStS7xlTjISaeyGPMHd0w39kz+isD5Mto5FX7zPZ5FrKSfXtgSHwvsbRqDT9duiMKY3
	 RJHheU9bG/yxwVpZg/iQpzvbFCe4oErQHgQj+PrNQ2v6ZFwyKidXsYu2Q98dYvQBS8sCE
	 MSLW+tz+vcQLZnewTIWWGVtc2jNzfexAwhb2gn5+0rHkkvohQM+9WcY6L8ERZggezPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A51606A32C;
	Sun, 13 Dec 2026 09:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A51606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1797155385t51a5082a
X-QQ-Originating-IP: mr6nijlJswPhk/n/GzGmmn2495iay5rBGAQaM2hu2es=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 13 Dec 2026 17:49:43 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 18321370820951789948
EX-QQ-RecipientCnt: 16
From: Xilin Wu <sophon@radxa.com>
Date: Sun, 13 Dec 2026 17:49:06 +0800
Subject: [PATCH v3 08/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a:
 Correct GPIO_27 label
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
Message-Id: <20261213-dragon-q6a-feat-fixes-v3-8-d8bd3ca545bf@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=995; i=sophon@radxa.com;
 h=from:subject:message-id; bh=4gSfvjoFgSsrzdptbsWwLwJ90s8IzzSt7Iv6AF6tjIk=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlyWYqfWKfftVq+4G12cuNmoW/CVbNPCjSwXrZebyQ9q
 VDi2w7ejlIWBjEuBlkxRRaFeIa57JW5156KlerBzGFlAhnCwMUpABOJcGf4X/9vetg+YZHaFd7n
 JL0nvttunnJRep6p0o8ZgmlRVdoKlxn+inLciGfNUHPWrfSOK1+qEsp75ayo5YqM4E2zzlWfj0l
 gAAA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MbhgWlip7XdXuHuLnG7unvdkS3ZgYV5iKUjTn0/f7N2hqLQaBxMH4ZoL
	f659UA0REahzVVJ/aPe+haDlO9UF1PkDbUD7/9bIFquDrR0EOxAhXWkm8iYaLXzX4Cx6vnY
	2C74KjcW5sIewwM6IRwY2ReDB/UZ/TmmfCmiHu9NITDQqhvFtdJyV41SlsaPVrCV7SCyAG/
	E9TqMXxR0Ot77xVYLJGEwWEjgz1HXxnd+0+xgxMHTdznja8Bhfujq1q6r7o3O3y/5/WI3av
	F8sj1lQ6JTblzwvVkNLSqmF0CB+hvokEj7lcKk8bHlFMapCdoxnGxGkL+DlsUS5oG2OZ7hn
	3notEnA9UlAfkyMEzPcDYa65VRIDa66m7HpVf56YGltg5F9t/zcwbN+a1TGdti7yTSJT/10
	zAvl1Au8Prokg6Uz922D+Tja7us2if8hJXuzO2KdToGD8LKTp+XabO6ytaPtfwLGuzwgARB
	VNfOvLPYseqHAiLij5dOH1gONnkY2qyE5QURo7GNargRgY0rz+t/uekCjGk1kQre1fBY74Z
	EPAMI3WkOEoBWLytRrqS/6v0Zhb2q7+KRdya7sNwnAzfn3XWSl339zwc19z+DQfuerjAHhr
	IBPAwM9YYI+2JI8FGXaWKSc9aQaPtHYajlHE5o9kiq8AaZa0so6UU73kEppDai00HQqdlFE
	ZdQv/oCzGr6kdvv8XWMlZH/xpJvPhihlAkYP+e6LvhBxbcHXIfwLX+FTq5qBRxx5nzUeefN
	jCdfR0GxSw27xwlBO/BYOnjBWZc3uLj94uDWvtbv7dnhubQtvGjbi1jVNGg4Hi7/ke6tD6p
	XA/WRiHI/4VEDE9HUQoMjF/TJb669aDvjVsdK5Snp/hNnpf+i+l5zJnAX855bI7UNg0lHeW
	A4zrefAiYy07w2et4kdUTife4kenU2eZTaG1atYxIJGT3zMmkUyNNCrimcdUIvM+OQ7xB9r
	FgtISKQ8sMPz3gvDT7jlMHfhYxU3yXkMHNVDTuA9Fp0SroyEnAbB5RaiPmXiHAU6sNhGCMz
	RD1TUDtSOEPGNd3yMEfRyVfTyNQVZWdAH/avw34OwPv3YPZ3SkFzxsHHJnXHBMsoIR0pbqq
	g==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

From: Stephen Chen <stephen@radxa.com>

The label of GPIO_27 is wrong. Fix it.

Fixes: ef254b12ec60 ("arm64: dts: qcom: qcs6490: Introduce Radxa Dragon Q6A")
Signed-off-by: Stephen Chen <stephen@radxa.com>
Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index 44334348bbc1..493509ae2030 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
@@ -920,7 +920,7 @@ &tlmm {
 		/* GPIO_20 ~ GPIO_23 */
 		"", "", "PIN_8", "PIN_10",
 		/* GPIO_24 ~ GPIO_27 */
-		"PIN_3", "PIN_5", "PIN_16", "PIN_27",
+		"PIN_3", "PIN_5", "PIN_16", "PIN_18",
 		/* GPIO_28 ~ GPIO_31 */
 		"PIN_31", "PIN_11", "PIN_32", "PIN_29",
 		/* GPIO_32 ~ GPIO_35 */

-- 
2.56.1

