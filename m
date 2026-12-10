Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918746;
	b=ndwtV0XGjaTGKBdpo5MtQShezvZ5TvGFGHK3sfheclw9Oa0pCDYqm1QqnWoQmBXI/H8Q
	 Evkic+3q2rjDkvUpguFS+duvInfwKHtbklNp6svEidTTMP0kHhN6Y3XqPxUyLXlIEE4u7
	 xVMMjSKJB2TD/jA3mCtUl78v+i4ELBFyOkktns/viYe81uH1Gtp8sBammgKuSFObTWgQr
	 ahAF9YhOfUXIkbXZRDBmaUP1lkkU5zy5TdETPjuhJE6cKAsaKajY5DOjhFCqKP1ve4FMV
	 ENiXcFiNzww3AU66ei11UzaFEgLcl97ef2dLRNU0FrwE6+qGPoyCC8nqVoy6tLyMtOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918746;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=mK5yKmWk4QtR0xT/U7WJxd2ve05aI2Joc9rO6iwXf1E=;
	b=g1+pACd8IzgRn5XmMxWt5Ghr6idYHbegzcaUPsaaiqWGH02WE/HM/CdKkMLJX2P1tiNX
	 H7n2wJGbfZ2tW6pbTCOQjVGn8rLT9ok7UJ0OI/0uU45OepZuCzeym/S863qrZ0BFWXqFh
	 xe/JtfjyoGM7ALJoCI3HPqTRKRYNKVV17lUCKGigTwWKNuoa3k8ItMha+w8rTR4GjEial
	 L8oaJ0I89CwGx09kBvtbQjOyZez4vjWOgCPqW91V640FsbPbxIGsbx8BYTUEsO+vWz8Dl
	 EX0Ia0NPIi61M9axmoug2Ahf7vSwDH41ZpnAQZ7PMPantzrM0J35smAgQQzwmcZHhGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43968606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43968606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918732tdab10d7d
X-QQ-Originating-IP: xM2bxRRgjSi8iACfNvmqxD9BwWUnLVLoKQ0jutdQSOU=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:30 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10912811960336385021
EX-QQ-RecipientCnt: 13
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:12 +0800
Subject: [PATCH v2 06/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Use
 board-specific CDSP firmware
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-6-213d08b9c7df@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1212; i=sophon@radxa.com;
 h=from:subject:message-id; bh=Af9WCKDkZRaod3e0sphPvB8J0NKS/oChF9iXpSucQ6k=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3fa+K6xSX7K2P8zkDtki5ru+RvqvQo6SVtrU4qUV
 lb3TV/YUcrCIMbFICumyKIQzzCXvTL32lOxUj2YOaxMIEMYuDgFYCJf5zIybJfu+NI08/XJH/7n
 9Kzm17zMlk44sCl4l/Vm2RbruGS9k4wMe8Or86+dt1Xk9exyaGXhas/ev6s7UDZxTgGX9CeVXG9
 2AA==
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OO2wLqYBHUeB2+DHc5FhdLPicDHOByYtLKjbMP1zMGJczdq5IJpN38BY
	tBJHA1YUV/z+iGvJqZiVUMlIG6AnYxaUQb9gpdiSkKJB5sQnAYXMhf3J/iXZwdOx/N9fOdD
	42KbaUkBO2wTZ1WShVIWWYPjD9QFPfUVjhLTXhEPrB5FpSiLkSK+yNOz3U7wrzCRdR4jiVA
	fFmoM/jVEPFahdnOsSndJ3G3s8NK2ZW+X4sFy41RExWCES2e6SFW+vAHI8MV6nSPSLi/eZy
	eyRYKcYEyajWd9LAooJtlwyvGoDe7uhfie3m4b4y2NmHxR9ilfh5jjjbdB6pmoD0sSsckCk
	o3Bz07QELlS6NtPt9Ck0LqNO/xJGYRXIHJ5+bftFXQw0N21E0Ti7vqJoHdyrpts8gTf0VxJ
	ZWf+uUk0GBGI/tKgiXOHOBGwUUgD88/csSyyeQBzhgbZa3jWvoyASUR3muDezk/psFm/GrJ
	1JZb8w5mbCBeWNzVhSBdxZIK13ZEpyKV/SBPHfE+uN4oLyJMDHm3/gcWlV0B5cIk/0ZS4mO
	GRsLwqlyy6c841oalbxhLaVcdX75tLan4hSx1529ZTP0Ftv9kdNjkHeXSVsmsKVDG/rBKbT
	eeImvkHudcIFX2zso3NPG+VPzeQUqqf6iBvqk2ebBZIFgEbkU30/9odcVk3+fEcyKrm6OuM
	eYHuY14YsktwZadrJQUnnDQCsqPHxduwfyGr4Ul9+gi8V7fLjwUsGvMr47WM3O3HI+yP7rV
	M03j6pXTC3Z+8NYFSL/MN2ujHu0tG+KQFsKaE8o37nolunLNt8pQx3ryFMiQYAl6zVke9n9
	QBhmXc59+Z/xeQbSQ4io9ImfYUoLPd6Lf08rDeMo9un7fwBlCGiI4hWqZmjl5Doovs+jTWQ
	B5/7lAzIX88RzT1OybJ9XbhiTE8zliwhdWAyfy4rfQ6yRwzZ7AxchjIJma6p4RxI+xF41Xg
	3Dcm1nRYli5Ud6slAnz+40zuM1//UIWVoZ/z5ALlQuPpYJ11QkDxk3e/WIfrMOB3zuMZf7g
	tScXdqk9UF6vN4+EpMehWlKNJV/Sn6eWh4VvQ2KdZDQAPbf3Fb3nxbwqUcsdk=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

The official boot firmware for Dragon Q6A has been switched to the
Qualcomm WP (Windows) boot firmware, which is the firmware Radxa ships
and supports for this board going forward. The generic
qcom/qcs6490/cdsp.mbn does not match this boot firmware, so use the
board-specific CDSP firmware, as is already done for the ADSP.

The firmware has been merged into linux-firmware:
https://gitlab.com/kernel-firmware/linux-firmware/-/commit/a7bd257ea49692c97699dddda8646d9949a46d3b

Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index cd5759d07ec5..efb14702ad5e 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
@@ -798,7 +798,7 @@ &remoteproc_adsp {
 };
 
 &remoteproc_cdsp {
-	firmware-name = "qcom/qcs6490/cdsp.mbn";
+	firmware-name = "qcom/qcs6490/radxa/dragon-q6a/cdsp.mbn";
 	status = "okay";
 };
 

-- 
2.56.1

