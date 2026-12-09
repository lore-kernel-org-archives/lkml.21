Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816676;
	b=rhssDHnsUnH2UONgzn6N5iiwk5NjaE5+4eSMO51Q9A+vIz1JpNApNgdVSzU6XnnoxQNA
	 z1/0X7rJC5nNzIuoNlOXpm1KD39+Up+2byHqOeTdN3conaHaFSOl1iSdiWqb7nQZ4A5mK
	 TAWX40Td7lnP0bFSAURvJpaJ27CoKSKP+y2mbKWRTX63adIHv0pk7RvWpi5IxU9MRD0Fm
	 Vv7J16Fud+CO/G4OVHBnbd3DVY2CuhKAlWWDYdmXCPsEdbKvmTG/1LY40hA8DF/CaAJQz
	 a/a7mNfnIXycK5CWwbGKFbt3ovAMZ3oJMUOy3YFRRDlzrwFowO/3FbX2hZm3A79Cf/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kdwu/sNBtTbRZ8qB+sh1bu7elzGyPYXvhOY6ULSoS80=;
	b=e8f9YoMi3O877R4L2i7oNOm/4Cq4qmy23NRo0SbqaQ9Pbn4o4TsblId1bk6Ua5YPxGlk
	 XH+cLyBEonWaxAo9TlaOMH6iHoZS72YyAWtuf4tX935cSWA85db/0iLlI3k3aRPjoxd6J
	 o1UlceDPYuyjVFjwROO0jY30XE4FE6jz5E4kUAr9RBOsS6CH3gITAwNiGUDh7zbBy0ySQ
	 1nrg38uzkorM6mUt0+PxHjS/B8HokBAwcbX6AIeXa6zw88gqnp2xGkXMmD2SaPzhAGVLi
	 Uct4LHBg6X65p9vzai3UWz+KF+h/lBvFN0NhQzfhjchFHKolUHC6kDng2CtWu4caCow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpO6WTi2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Lp/n3cqQ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A17C606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A17C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpO6WTi2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lp/n3cqQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASWJl1407189
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 11:44:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kdwu/sNBtTbRZ8qB+sh1bu7elzGyPYXvhOY6ULSoS80=; b=bpO6WTi2RWcik2ZG
	UKkFgxCh4x+PI9+l9mAoaq6N7sTOLbPNqDqk3EymJZXenMTLt3OrtFJZ7ES27ATF
	ekrQgGlT+D11XIxA6zP6DRwMWf5jBsWsERTjmq/+YNgOjmklDxI1s0oLlAxB1NJN
	bIFGQv3PZhs7/4U+JCLnei8sQuI6pHvhsxV/moXvtM8dmOoPPR/w3GqYMjMweCMf
	K/cC1riNfEyBO+FvslpmAMBn1FNyfJBbd87FOz9jvwOS43zjQct3eHRC7j+4V3Jy
	xu8fnXJ8xBmAqVj0WJwM8SUuROshTbuoKL/GGWPaGGiJr56WRYHC2dC0RXihZ2W6
	2BAqHQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresb88s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:44:35 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db10ddf63fso129217137.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816674; x=1797421474; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdwu/sNBtTbRZ8qB+sh1bu7elzGyPYXvhOY6ULSoS80=;
        b=Lp/n3cqQXMXXsKjXu8kvPwKBffdBtaQWjqmLqa1Cq7x96NTXplZQuA+7YNJHVKZbsg
         oyIA+HUpVfGHmbGPWmjQCzpgjqyH7/31ZAgxTAMPMw0UzI6oI2riw8b4aPQh9RbTsOCa
         zDPa19GH3hcRXlcPqT57wZKaKRRhuWyqoQ12ubHkC+hPDM+zQCkD0gV872HkCKxhno8v
         GZT/FbbVf5uGnDb9tEiuDIdUB37sKT1a5Gvqo+BGztkRU7h3XWAZtt9/jkxhe5DmxiGx
         hpGVOS/qFafOdcWTPGZgBTKpbNWsfhBhUPg+btg+CbDi2J+1uWkQfNTyW8EGEVeGnnwy
         5ZtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816674; x=1797421474;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdwu/sNBtTbRZ8qB+sh1bu7elzGyPYXvhOY6ULSoS80=;
        b=vNS2aUh0ZRQP9sNPSN1VtDKGG0t2tzIDUVG5tgCoNotVwBdwQyvhVuTIFZlroQukEE
         Sia3sREj/OsBFsKcZwAo61R0MemE/z9CpoalSx9yMSu2xPOa40YGNU++AM5YouAZX1Cj
         gyLiQrm/twJVjtgt2r3hSWEFWNhO9KYmmUxyoE49HDleD0jktwMQHjG3r6yta0Vdi1Kp
         t0s5c+bQlU1yGlkEb6p943qzCESJVqft4UGmi8YuB8jLfenYiYZfuSQPt4wDypoF2Yc+
         vKfsLEvcGpfOtT5Y0Pp6MhWcbs7NebhsJ7TTA8Cu5Y/04IqUKMeQWXLwPUTVufutYLrz
         UcVg==
X-Forwarded-Encrypted: i=1; AL+hErG3Zs/1xX/6SzZMbhjTJY9Vme3hp3AEN6gG1EWKGYA2XnKCoYjnt+e3Q/Fmvf+TD4BwHKmvXmUA2H4nU1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uF79LHdS35kwjNUyqk3V4kHl9j3XRfc5NeNjBopocy0KTR6GT3j
	GwqWbFBqvKx3wqJJY36EEN0M57Y7Eg9uyOt/fOC/RL+7KBaJRRl5PivJ4m1LaRhcWTDSNjmLHZU
	cXfoaqWsAwx+utci4yVVf9MA4YRiGMCv5/TxP1ga2kedc4xYlby8v/lFtWnpd8YqpYck=
X-Gm-Gg: AZFdTZeJUixCgS1QSvt4gqSq+s0jauAIQG5RvLeCwb47V5CxIfaXFtS8XPVyZEGue+E
	3tDdMClihCFFrBl/5xlbkyNKlpYr+H2oBOyB6U5I0is/FcMZewc+zRJtb2ZQ6U+uvunE5Gg6rDV
	NbRSFw7600ocjGNbdLLzW01vB0C1q133/2wxW+giu7dp0ZuMxCqbxJG5KaPQN2HQNvUS+jVht1L
	zgVkc7wAwyFSTF+Uoc4q/5g7TdUb0LyVX9k0Hw6YLmVC1RqpEQzTsv9T/v9NMo9ijjr4YG6FBIj
	eYGk+qVeofTlnYGA3cnT1pkI+eIOSOhlAI/fr6VfeIDeii3my/wEBK98MQqHGeR3Iwue81VNgiI
	A6DpNp3fvcGmjYCHI54gOwIKQZzPbaXaE78TrlAMlJawu6m+ni3zC3eM=
X-Received: by 2002:a05:6102:3e84:b0:7b2:7490:fd75 with SMTP id ada2fe7eead31-7db48e9928bmr704555137.7.1796816673982;
        Wed, 09 Dec 2026 03:44:33 -0800 (PST)
X-Received: by 2002:a05:6102:3e84:b0:7b2:7490:fd75 with SMTP id ada2fe7eead31-7db48e9928bmr704545137.7.1796816673308;
        Wed, 09 Dec 2026 03:44:33 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm5721920f8f.45.2026.12.09.03.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:44:32 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 13:44:21 +0200
Subject: [PATCH 2/3] phy: qcom: qmp-combo: Defer orientation changes while
 DP is powered on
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
Message-Id: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-2-b2df06ac46f1@oss.qualcomm.com>
References: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
In-Reply-To: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5833;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=Mgu6w/8aQuD1gwQq6AkuH3iTYKCT3crvcosqCN8ya9Q=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGT8ZfsMJ+sZXGA3Y1OtoyVfCKKYOnBrGh9Pi/
 pqDQX5zqniJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxk/GQAKCRAbX0TJAJUV
 ViNxEACegKKjPqF9mFuiOOh1qxZY2hdWYxt9JORK53oeo2WF8ETaqVfVf/hksFQgIanXENzof2H
 STQHzhVrsCEoc/gkEU9VGkWiNVvkapj7HtvCxGJNk5EX+qBsZqaeqyZ/LX4p92SPxn8TJhrI8DS
 4dsnOxqS+0TuZtYkl8H/ceroPfEaewVZ5kpnYp/E+aX7qEoQjc8wOqy+eZpv5PMkVZcd5qdcL/G
 U7devOE/mYSByvcDXQJKvzn2iohr2tJJpzPqrZ5zRBJsP5iT58jr3LGIph0rnMgxhnjKHaFE17o
 AR+YEvvwGLHWe8car8ZQWHg2h/IyXvtWwl3ydc5hsIGmGmqV1qPC0flhHXo/ZcqlX9oSplZcJSg
 pKQD6Y/1bOavPTizMhFPPuL/ZcO36XqKFqd4Vyutu8ywj+8VNjzhfKs23EQSQpNKHNbzuzjRuJK
 iZoteSuOaH3n8VH1Yw87DDikEwN3fKzd4TVq0/mpUKAV83TENUy9sRqQSVY3noCjdqVJv9c89GC
 OIjOFshCkPjefzSDVnrAWJNM7nXZxX15ukHb6+UvgbjYAvK8jWaM0PWKrpKVwXDj2+77QVHiqxm
 emk6pOsojbaAD0m6pn2c/zw6WYI5VXoYL9zN7d1GYDrkQyI0nhEUNCAuiDVOlNwl4dIYCd/eJb7
 ajUQtJkkS6Qvj1w==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX2X/KAf016TeU
 TxGZvUAGVqBVyO9Zi2xWHeo43Z/vXl0+Xzkb1uY7jFIqOVYOqadRqv04qY3I5pLacfjPsVownf7
 h6b/Vo+1NBt7bDYgO8HzGaZzqhctpLg=
X-Proofpoint-ORIG-GUID: qakEVyK63AqCeGgTGAU3UAFFhn5pePuP
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b193f23 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=nijO8ig0EUWHUFNOrSIA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXxUcJTQBeYlc0
 UaC1kP80xElMcXdISQX5Bl+UsVD0G78hg/ypkfY/54r9mcRbataBD9XQ6+dkF8wy/GWtWB0Iq9/
 OClaGFU8uBUIwPN0M8FNO/iX+1w5W3YsY5svbPK6Q5OxUQ3/QaiKNPmVtv1FyGv3oq/OnIgFPxP
 5oStYdPcER6IhWk7hc6bcPP2AAafjUTakKr/cqDiDrD6SCgg3ynWjLdJMoHt6pDXWgq4iDxeEJj
 7nB3M/1atulRrAUfLeqDL3giAw3m+8kXJ9v8I++6vet5Y0Bmb8EEJQmZaqmrd8NEnczv54JtpFU
 RG4lwg3zk+Jy/iO6PII33lGQnELuPVgWJs5wtyE73DiHPRNyfPoJwNAr2soWGXUF8DoL2G+fHK5
 vQqr31I9RWKkfptDf4sOXNIZqIC1QfymoGbUSpF1ER7qJkYPooP5VD3PbsGjDRf77bjKl2t9KQN
 TTRkjaonyx+e/8TvFpw==
X-Proofpoint-GUID: qakEVyK63AqCeGgTGAU3UAFFhn5pePuP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090043

An orientation change reconfigures the whole QMPPHY: it powers off the
USB PHY, forces the common block down and back up, and reinitialises the
DP AUX. This also resets the DP PLL, which clocks a DP link that may
still be running.

That happens when a USB-C DP sink is unplugged and plugged back in the
other way around before the compositor has disabled the DP output: the
DP link and stream are still enabled, and the PHY gets reset underneath
them. On the Lenovo ThinkPad T14s Gen 7 (Glymur) the system then
resets, between 0.1 and 12 seconds later. The one capture that shows
what precedes the reset has TZ reporting a fatal error to the remote
processors right before it:

  qcom_q6v5_pas 32300000.remoteproc: fatal error received: sys_m_smsm.c:783:err fatal notification received from TZ
  qcom_q6v5_pas d00000.remoteproc: fatal error received: sys_m_smsm.c:512:TZ force stop

qmp_combo_typec_mux_set() already refuses to switch modes while the DP
PHY is powered on. Do the same for orientation changes, but remember the
new orientation and apply it once the DP PHY is powered off. Drop it if
the PHY got switched to USB4 in the meantime, as there is no orientation
handling in USB4 mode, and let a mode switch that reconfigures the PHY
before that take it along.

The DP controller also powers the PHY off and back on between link
training attempts, so the reconfiguration can happen there as well. That
is no different from an orientation or mode change arriving between the
two calls, which was already possible: the link clocks are off at that
point and qmp_combo_dp_power_on() programs the DP serdes, TX and PHY
registers from scratch.

While at it, take phy_mutex before looking at the PHY mode in
qmp_combo_typec_switch_set().

Fixes: 2851117f8f42 ("phy: qcom-qmp-combo: Introduce orientation switching")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 57 +++++++++++++++++++++++++++++--
 1 file changed, 55 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 8b4dbc4ff1dd..745d2c9810cf 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2653,6 +2653,9 @@ struct qmp_combo {
 	enum typec_orientation orientation;
 
 	struct typec_mux_dev *mux;
+
+	/* Requested while DP was powered on, applied when it is powered off */
+	enum typec_orientation pending_orientation;
 };
 
 static void qmp_v3_dp_aux_init(struct qmp_combo *qmp);
@@ -4313,6 +4316,8 @@ static int qmp_combo_dp_power_on(struct phy *phy)
 	return 0;
 }
 
+static int qmp_combo_reconfigure_phy(struct qmp_combo *qmp, enum qmpphy_mode new_mode);
+
 static int qmp_combo_dp_power_off(struct phy *phy)
 {
 	struct qmp_combo *qmp = phy_get_drvdata(phy);
@@ -4324,6 +4329,22 @@ static int qmp_combo_dp_power_off(struct phy *phy)
 
 	qmp->dp_powered_on = false;
 
+	/*
+	 * Apply an orientation change that came in while DP was running,
+	 * unless the PHY got switched to USB4 meanwhile, which has no
+	 * orientation handling and must not be reset under the USB4 router.
+	 */
+	if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE) {
+		if (!qmp->usb4_init_count) {
+			qmp->orientation = qmp->pending_orientation;
+
+			if (qmp->init_count)
+				qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode);
+		}
+
+		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
+	}
+
 	mutex_unlock(&qmp->phy_mutex);
 
 	return 0;
@@ -5082,16 +5103,38 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 {
 	struct qmp_combo *qmp = typec_switch_get_drvdata(sw);
 
+	guard(mutex)(&qmp->phy_mutex);
+
 	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
 		/* QMPPHY has no orientation handling in USB4 mode, don't cache the setting */
 		qmp->orientation = TYPEC_ORIENTATION_NONE;
+		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
 		return 0;
 	}
 
-	if (orientation == qmp->orientation || orientation == TYPEC_ORIENTATION_NONE)
+	if (orientation == TYPEC_ORIENTATION_NONE)
 		return 0;
 
-	guard(mutex)(&qmp->phy_mutex);
+	if (orientation == qmp->orientation) {
+		/* Flipped back before a deferred change got applied */
+		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
+		return 0;
+	}
+
+	/*
+	 * Reconfiguring the PHY for the new orientation resets the whole
+	 * QMPPHY, including the DP PLL that clocks a running DP link. Doing
+	 * that under an active DP link leaves the display hardware running
+	 * off a PHY that has been reset, which takes the system down. Defer
+	 * the change until the DP PHY is powered off.
+	 */
+	if (qmp->dp_powered_on) {
+		dev_dbg(qmp->dev, "typec_switch_set: DP PHY is in use, deferring orientation %d\n",
+			orientation);
+		qmp->pending_orientation = orientation;
+		return 0;
+	}
+
 	qmp->orientation = orientation;
 
 	/*
@@ -5172,6 +5215,15 @@ static int qmp_combo_typec_mux_set(struct typec_mux_dev *mux, struct typec_mux_s
 		return 0;
 	}
 
+	/*
+	 * The PHY gets reconfigured right away, so take along an orientation
+	 * change that is still waiting for the DP PHY to be powered off.
+	 */
+	if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE) {
+		qmp->orientation = qmp->pending_orientation;
+		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
+	}
+
 	/* The mux still receives Type-C events, even if all PHYs are uninitialized */
 	if (!qmp->init_count)
 		return 0;
@@ -5518,6 +5570,7 @@ static int qmp_combo_probe(struct platform_device *pdev)
 	dev_set_drvdata(dev, qmp);
 
 	qmp->orientation = TYPEC_ORIENTATION_NORMAL;
+	qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
 
 	qmp->cfg = of_device_get_match_data(dev);
 	if (!qmp->cfg)

-- 
2.54.0

