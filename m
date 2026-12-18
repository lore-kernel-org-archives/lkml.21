Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594963;
	b=en7EKgNDn05ORd/zKOMj7JmcpJttkKBnEiffExb/BfE7bHCz/cLhQ8dYzXWkKZwXI5BK
	 kNMffzwmuvZkUNrXwTlUmE2Vt3mUOVYIA92BbkKuuHyKgETMOYq+NiozgDCYoPpx+wyuU
	 ul5wRmSrijvcfxon7fXNylssH3QNVFhO+pY3/AoslJtPMi6OTu6qaeZXXwVXyoi3Fx/xs
	 6XDvc1XJB7cOKR1IrgOsyzHGxK0MP7ZOidznmIBqEs7KAn0WyU2wOPfxlPVHDr+3JGKOF
	 W2Qe9KfeM9Y2BkIkHkBakPYyM2WeoPHk7lmkgAlWh+qBdbFDlju9VN2/hsQRADL3Zuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iZ1mmrLwtHyndH240l3/rRhKwTuPrX09xHEZrrbCNMs=;
	b=Dv6UgYpLWuQQUYVG5FvDaGUO79OnFVGf2Hp3o6RPLs17rlVKF3DHzTKRA9Yrquppj0um
	 q4ZuXa3hERVFHe2yExIyFchDN4Z1O7oJa8eBWEbW2OkSH1CVokEuiVCqwvK7WiKxQzCuv
	 f6mlYvFFP7iEcTBRvmaxt8FM7xZSRSBXvUshFI79qiMMY7El1LrE+qurt4yqJofxAntiC
	 76yF69bdoQqWhY9SL4ZCx23nDp9Z/69BevXkrf50stQGxQkE+ZuvHmDL3vRg1T/ZxO1J1
	 352fK0ip4+I/ufe+Ysw8lNGaQP8u+/vuPGRTw6GAnhxuZ5PAmKchXxMmb0Twf5Z8gzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpOEoFq4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNFvokFK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536BB606A685
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 536BB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpOEoFq4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNFvokFK
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfepb471343
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iZ1mmrLwtHyndH240l3/rRhKwTuPrX09xHEZrrbCNMs=; b=FpOEoFq40c42SXiI
	TGFDV/Q+IlhTbR8RFTe/phR4GrPN3ytoj0hLPwna48QWjLhFa3iO9yU+CRpyGXRP
	lbnaHygAmI2tV0tD3sSeiwes5trZq2RXvoLPRfeKWmLUzAo9/hHuLIjO8AwZXqfL
	YVs2e5TmBps18tZD0qPT4c4LTuvUdX2YPNTzi02CN7NCdPvWNk2tTm1laJCzHUn1
	GoN9Jexnspw+vIAsDLWwU4vdJSOWDa6D67QTUgskxBxb11v/1WpJU3S7lrvcatwm
	E5Mif6ESMx3S9dJQ3VRbPYB8/YuWV2WBiS+plXQXxWAz0q3OVC4LnYUY0WF05D3i
	/vyJAw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9t9n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:02 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639f5so342374885a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594962; x=1798199762; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZ1mmrLwtHyndH240l3/rRhKwTuPrX09xHEZrrbCNMs=;
        b=GNFvokFKD4nXqUJyxwUjio0bITARfKFVisf8Je8OHYh/ukirXugf6mWKMnqxlLOe68
         finfJnPAJ0JYY+Na1o6nQLd9ckSTM+ebXJAKnS02um1owexn2AC0A2qvIhI+7kTtuiJR
         B5Gz4E5jOVX+DUJ0dVedCE/TZEPqTyceLwH1gTngG2UhaUgrsmWw4/WS5/N49P8L1p1F
         rRa0ddjC+Cd2pKwwCBYNboIeljfnuQwQ6CpDOUbwkQV2nhNYbqOCC5xqJzBeJAm07vHZ
         Xfm6Ds/KFwhE3JPKkGaxrNb1yP8ls3H90cInS2omJv0DjesNNa8+iuTwqY7XCt2FsD5k
         n1yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594962; x=1798199762;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZ1mmrLwtHyndH240l3/rRhKwTuPrX09xHEZrrbCNMs=;
        b=kOdJE/8Q80bqu1/ftA8aU9v7Wj99UVsA5VNMw+BjdH0dfMPleTa8wEIYZeI72sD4OF
         NLAeqE/bo13z8YAnecYXhNavlH6I19Y+lfpiSvPbi0I6rLCC40otPmyij7KFu+zyx9Dr
         9A3FfuHzwwneb/lkYDdA82B4FXhHP4T6S+TOOWDUWQwJeDpmMYrMd9lYDUUOpzIrJoXP
         XWUhfUrfUgzIm357ylw6I6CFGDF+qNfJb8oWR7hV+jBCKIxM3rtGoS5GOCNWNIVWp+v3
         HHrMMYvxBbSAylz3rESo2AwbBUXT28fXZQkgcrB5BoAi1f31a8PG2drJYT6oa1vO3A2b
         xViw==
X-Forwarded-Encrypted: i=1; AL+hErEdpqsqKFO5keF3z90/UXxZwRqoOFj5LSBXO3A6zr/INjmHohXMkkilI75dyv35tDpsoQQ7xypyEuQlIlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1ueP630+O06F8sRiDSzAZorcDK3Qsj1UA4niEhHN31hU38+Cz
	jlYycrIvy5zpB9B2Ro4fkFEfnVeg6l0Ny06CuAtp9doiLvKXeyIJhnzyLnXieoAESVOGL6Sdu3F
	hczd0w/l0p+Wp3Xqk19084PGxPbfjspE98dYP+kuA2w0ekwFkqIOu6NrjP2h6tob6Cj8=
X-Gm-Gg: AZFdTZfc74X9WciEWv1wDKpCiQtYIqYPuz2KsjRU0IEOOGd1ZxYXYiFoTweJNm8FvQM
	rIxqrLuv0M2L1gFedLM6ZvmdX0mo8Onxnc2BpzFsCiB0dYyJAfzp4YoWriENTnYGlpDZCkdyG9N
	ysFQ2AU/Gn+/DkzwU3+jM9/poMs2QP83rd1MWFupFNVvNkNeSiIWkEev3NWnsIYmpVFPpyFNcHi
	A/pOpLx3t0PLaJ5nkX38MC1e9tOpUFzCR9tZG1XgXc/5Q7Bb82yFRxzvg8nfF6z1D/BnizIcdd0
	nA70kuoiBuT5EWZ1Z7UW6w84PioK41Hm7kGhA8755tLMSzP5XLPMHKF1RZ/HUuaGjDrlrvmdH7e
	fSEa963HTa4fhC9qjrVV1RCxhJjef5QpyUL/FhRZuwGQN6zBR3jTF+0s/Ur2JHO2kllqNP+zEL0
	zZ0CzzjRXuT/tgINta+Xik5HzR9JB2JHCRqfH9myJqrg/sATOM7Ws+5US5rkaUxZ8Xa4DePNIT
X-Received: by 2002:a05:620a:17a0:b0:94c:b0f5:7aa5 with SMTP id af79cd13be357-94f116212e3mr1033820085a.32.1797594961633;
        Fri, 18 Dec 2026 03:56:01 -0800 (PST)
X-Received: by 2002:a05:620a:17a0:b0:94c:b0f5:7aa5 with SMTP id af79cd13be357-94f116212e3mr1033816785a.32.1797594961136;
        Fri, 18 Dec 2026 03:56:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:31 +0200
Subject: [PATCH v2 08/26] media: iris: restart firmware that stops
 answering session commands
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
Message-Id: <20261218-iris-gen1-fixes-v2-8-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2554;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=a2v/+GHyE+6q0yzx1ITj3739Bl+OG/rkN18yLL2oweo=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGslHzWj4+Uwr0bsR6VAGXSJRgjUjfE6OEOjmDTzhREXSO7G7
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJR81AAoJEIs8ij4CKSjVN2AIAIsI
 dd/mPvJsd5qhAgKaOwHxugdIhaXgSaLaq52xFPyMBModEGX69kvJCj5GpuwgmBZq+o8OBmbrzQ3
 hjwPr5mBfS2kpD68PHNdz0ExRX+1l0mnT4A/GRKh2UDn0/1B1MBxI9QxfWlwCxW0NNNnEoWkuki
 CJS4v61tKxHx9Hq2SUl/1G3Dh7P86gMmLvQdtxTzpfIX14uqRgwa8wnv+AE66tvpKDWvg/WS6SN
 orsrCDT1Q9saPSV9dfDkud1WyqEIgGIiuvwwqGMyr08vZh5LCGoLr62P9nYODSaq1d4bWsMm+q5
 HYB+1mQqhBqjAG2ycxG5NuqTuSsmhBdJDz/hjrI=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX0idJsus4WG7k
 1ylHrrS/mc/Uy35qNdCSuxrw25BPkBBkiQpebCLJUUDrexyvxHS4NEYqeXqnc5c/1Zei1oueiDq
 prLVQs0FYawlxoz9gQQcB0m435LGwU4=
X-Proofpoint-GUID: Go07ml5-aU1yKNLlmVzb8dVH_j0hQ4Yf
X-Proofpoint-ORIG-GUID: Go07ml5-aU1yKNLlmVzb8dVH_j0hQ4Yf
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251f52 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Ah3NbxCbvrdYrf88O8cA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXzgVfhTtZkW+Y
 HQ98WjjgYGetwG16B7emUqg307U24gd60dL5LiOarQdGoGZIbGvpH5OfbZbmkt7RpVxbICDjFZx
 0lB16vR9+Oa+LBGRprQGwb8bXD6n6oKLgHxLFc9EqtCSfvx73aTsHTxWI53Cx/7xQLOaDOtRJJg
 smpQEsMKfsBL94MZlxizK/qsqkZNr2hN9hIu0Kny4gyHx+SgVTa2Z3Wg1Hvtvt5saSnlUyPVAEE
 /hAcIYrw11ybtsKugp1RFqemJTmWqQ6uR8iEFxfDXAWmNhoisDb2TJQ3t/YZ6d6JpNbF/EU9FB2
 cNU4Mw9jg0eifOHLrQZr36BWR7Xgy5BstWPbIiSyZHqrPSsQjf+WIX/Xt2Nd3u3zopVm3YDVLKs
 LQ1Vdt9JOBPC/zqd+K3fA8NbOvY7vMvPk+GlXXjOh2tRX3rAX4MDXHx5Pg4nkFKQZxeL68SKU97
 zrFtPRqLM0GSulunQhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

Some streams deadlock the firmware without it reporting anything. On
QCM2290, HEVC conformance vector TILES_A_Cisco_2 hangs the VPP block on
every frame; the firmware resets the block each time, and after the last
frame it sits idle and never answers another command. With the core
idle, the watchdog does not fire and no system error arrives. The driver
only fails the waiting session with -ETIMEDOUT, so every later session
open fails until the next reboot.

Treat a session command timeout like a system error and restart the
firmware through the existing recovery work. As in the system error handlers,
this puts every session of that firmware boot in the error state. Leave the
firmware alone if it has already reported an error for the session: it is
alive then, and other sessions may still be decoding.

Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_utils.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_utils.c b/drivers/media/platform/qcom/iris/iris_utils.c
index 1096cc4b01c3..e775e3ebf59e 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.c
+++ b/drivers/media/platform/qcom/iris/iris_utils.c
@@ -67,6 +67,22 @@ void iris_helper_buffers_done(struct iris_inst *inst, unsigned int type,
 	}
 }
 
+static void iris_restart_firmware(struct iris_inst *inst)
+{
+	struct iris_core *core = inst->core;
+	struct iris_inst *instance;
+
+	mutex_lock(&core->lock);
+	if (core->state == IRIS_CORE_INIT && inst->fw_boot == core->fw_boot) {
+		dev_err(core->dev, "firmware not responding, restarting it\n");
+		core->state = IRIS_CORE_ERROR;
+		list_for_each_entry(instance, &core->instances, list)
+			iris_inst_change_state(instance, IRIS_INST_ERROR);
+		schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
+	}
+	mutex_unlock(&core->lock);
+}
+
 int iris_wait_for_session_response(struct iris_inst *inst, bool is_flush)
 {
 	struct completion *done;
@@ -78,6 +94,8 @@ int iris_wait_for_session_response(struct iris_inst *inst, bool is_flush)
 	ret = wait_for_completion_timeout(done, msecs_to_jiffies(HW_RESPONSE_TIMEOUT_VALUE));
 	mutex_lock(&inst->lock);
 	if (!ret) {
+		if (inst->state != IRIS_INST_ERROR)
+			iris_restart_firmware(inst);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
 		return -ETIMEDOUT;
 	}

-- 
2.47.3

