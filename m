Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594997;
	b=bzbpsnY1DQuQAmrPjtgqk6Iv5HhOUlG1xp7G+9LTayCSJn194EzAW10djXioDICuFjBl
	 /hGxnIxhRY97U/vLzjGCu7+m/dFqV0Lhibd8SvDobbnN1k8RweO6UIbAVgsMQWXq61ogI
	 gB/0lOGOda5Ll/vKLKIecligqzpdKWWb8F21XZvHLnziZfGS0dYoJJmO54Ov1eYG+9l5V
	 eKJOmYP6CAwSf1CfNkcElJK5cq7VSyxrcbAADnHyOYzeYkekZfceqXIrvBQ7TRqcbQfXQ
	 LxjBxAAw+s9ilVRgUvmjLuPS4Aj9fs9LpV3nG6UjnzIqXAYUne5uh3459A1zZOa2Tig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594997;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
	b=br8MFeETml3+E+h3auFecHZZWOA3gjL58Fg/aVmf8/DROdq/08qFJBQ/YW2zzekaFMp5
	 /hlJKrHizVV7DwdXSYhScYbdwku8Yr3P8ld+1Z3ZTAd04kgyuZQXaklXx1WuA/mSJMaTm
	 O7WRBD9+lNkEr4BZlPqiF/NKchC8tCWSjwk85uaB0w6ooicYpPCAd/Zz2fPDBsT/FLfSP
	 kVmNBxgwK/8xTPhGSx6ytOJqC5npvTvqAEYLcvW9MAQerQXcf+l9EKO3rEjeB2orgozxQ
	 39HRUvG/u4ehFNwQxEyJFJzZecU/m3JaOEuqWjYBVAeYuCbJ2ZmMrjc70wHL9C+bq7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Lc1g/xxE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Byw/Jj85";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8242460A6F6F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8242460A6F6F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lc1g/xxE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Byw/Jj85
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftEv3727653
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=; b=Lc1g/xxEG6VJ94/6
	bubUtEtRwXV4tvKGy6cMVMohGMwPegtgxQWNUAgTQLMx21Hb6xuiaN0188RUV4Hz
	J6EtKLJt7uMm0e5DeSzdeNvHwZyO1B9zCvZNRQz9UdMJtRosozLYZWn1sysvGMdx
	yb0sdgCTRDvWyUpzgY3Ts61YNBXz4+0Fq+/gH4JDiJZIUfG9F3r/MbVwqhwk9mVP
	bKQXufH/srVod5aMjPHUQlkndwnsm3P/YvfnNJq+yWgbQQOne+hSKDImr6tIImuG
	9+wB/LTPeRQ6sgX3ZKWiya57nmmu1YZLJNHQl+1SYEhGZOtHeRTiVWeypI+RCmp9
	gTG1HA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9a7j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:36 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-944138ed63fso313357385a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594996; x=1798199796; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
        b=Byw/Jj85XfG+KDGy3pfg12vXBzxVq9U13qvGx9zZKqau9T0o8h1cP2yIb3XS2YAVqY
         1aAD6pIfSUhROpXZRFbB12HEkw/0B815Anpn5PokH7AO1/ZKINWRUy6Kfk64dZhfbcc/
         lvW0WSKCWJLKHHkbFVkOcfdvN6zO3SJXhj8f5AN9NOCPy/RHb6Adp7Yv/iZ/pbIIWnCg
         nqWiSi0ZuWA5oNJvbsMY0vZVcSRx1PRttz0h3X3k/fHrVDfFOlgcFWEblx+vydio2FXh
         nTt07NDw5tfofTf+pl1N0/J4pZ4MyfP0oIdRfbYkl+OZE9S203BFomy6GgfmjfBmmsPi
         Gpkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594996; x=1798199796;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
        b=x0GFeXFwyKXWAKrYrr+QWgyD4fin8M0LVgMIvXGYlaWr/RTswOjEY5Ux0bVxcv2xKL
         fpF5iTER0ULOAp9wRYjRA1k6PbwbRPNbWZT5Hfgq3X0r+Ey42gzQ9H2khgCd0H8WHEp3
         k3jw5FTqq7Mbw2pO/5mQNkDZg63zEIjfUV2Dc0bKvtZCAN2DTQfLXlfA+AWQLkNyvrsY
         yCul0+pCF82a+pH6fhthaOjlFeKMlR1DFoqmdavZuMs0KIp0LnPkd8xLJt7hO6OAApbz
         vjd2D+R7CA+BMmBqkvi+kauGA2q+VWmbtHciKRHWAsTEMIYdQtjx8YleMRv9URK21tNs
         eh/A==
X-Forwarded-Encrypted: i=1; AL+hErHEW+zSX+dyT/7pahQn95P4cWLbgYeWx3pEGfq9X3WxZ0hyBZLI/bz0WWmS0ybeg3mRW4l6YF2ffP4zj6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ44/HUr1gz+qr9tXGaAJgmBEeYCNuCOavKSKdQNeZut8xQK85
	WYxbWoJvKvJb6DU8fZwP/PiRZI8pG009U8I44H9FUY29DOR/p9cdyGkCMzquyEWjOefknFGBdfV
	O3HPIsKWDH58UyDMUc7IT7mtIw9GCwlDWiOHQKaIv+zP5HGg+AU9kzU3BG2vpvvOpbns=
X-Gm-Gg: AZFdTZeHEFnJSBK/qU9TjLNBnwzvuINoj7TJ78eL4nfNgMaGxYxiO5X1+k/s7lVOWLE
	r+MdkyQZMtwzKhgTJ7mSoiL1goHIXxQ15vikrEq8eZ+2JVUoGBRs4sB8PwZ5UnMQlEWNGvZ6uWY
	ugYgTWEsIkiKBdAEkgg429tqPCRHSxlTPJlrXts0fa2B46j+mgff7sHOCyaeEYoWvGYhTObEOJK
	QGRkmXc9BkyV71yTRnYILUHDz/SYh+xKa0FD6FcftclkUvCcUIqkDq9cC7Ep5fkC/KhX8hDHhUb
	T6lGp8OquUAzVRvDRlhowdFqs2f93UG7FDuijKf/Ezj3oZ57y+KkTK5aqx8gEfjtpv29pNZxzvY
	POB/QZVs3dDGIVvGaiF8f7FOofnQepQRFYZuNxTB0w6HzOyTOkxequiFhXbRL6S3ay1nnNlmdxT
	WMVMn+0U8pXsaY9I+qFYuSJdxfe9Az8fWOYUtbzL+xRZ5DFLt/rzpzJq6mIwGHg+B5M7Ll4AqX
X-Received: by 2002:a05:620a:4556:b0:949:7497:7c22 with SMTP id af79cd13be357-94f13e1cb50mr885069785a.80.1797594995773;
        Fri, 18 Dec 2026 03:56:35 -0800 (PST)
X-Received: by 2002:a05:620a:4556:b0:949:7497:7c22 with SMTP id af79cd13be357-94f13e1cb50mr885067685a.80.1797594995376;
        Fri, 18 Dec 2026 03:56:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:47 +0200
Subject: [PATCH v2 24/26] media: iris: don't reprogram codec power collapse
 on resume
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
Message-Id: <20261218-iris-gen1-fixes-v2-24-5eaaf1d8b652@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1648;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3WDhpjh+Im0GSDkpL3yxeSkYiFwdH9sCWbXIsvFpv0w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR89V+Nm7ykwuiYmnSPwVu5flVTRanpSTunEE
 YB8W1l/Fn6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPQAKCRCLPIo+Aiko
 1RExB/9gkQRy7CFoNU+uUMoQCT5P0QTpC5c1EUCMaczh8wD6XOSJTxDz/80nN4nuM86upSjNHB4
 bVO3YVcg2fDpirL0SH7K+plaK3hL+Sdt01uvuFqkXp7BLFpfT3sgFiwvxGs7QkVw46RIyMOwU5d
 xzlIK5FLTdBJoszfV321Mh7+HLA0gUr4T5y+uDuy4yxWOAtFHWQN1O59iC48a8SSHKwLl3WbTwB
 m8WVBChPu8Gru0tHg5CIkaLMGq21TxFcOFE6/zFXS7EgsSxzICaaZ7lsYVly51SOFshNkqjb5B3
 MIKxtIjr7TLzwPinZBCmT9sAOH7e/4yHzpShOYM9t8yBSl34
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX7NyuxSHLCp9t
 RtcEux8qnxt1oH2+RcRSfghO/ze5HXPibN7SvHOWtMdrzM35vMftxFGKam4ZOsm/0lKFc+dGFxX
 Punj1oFm1s+c/+y3AVrlBMtqmVkMkzElq6cBgEin9gyL6qbWkmmmSwiSbNHwdvx0eSJYZCJbs7v
 oNCmn0ouxJBkkmqg8iCtOHLfeMymUXf6qQw0rDSWS6PeHO2d8BcchPLNQ2nJli50AZKQMmHF5d8
 hh79Gw4KBL8d/OqnL2MyT1F8UHDxAduqfTnfg6TRKhVJF8kK6+PHXoUUwXqKcvju0aUOENCGSGA
 dx5AIYdZ9ouexYwA40zd7Fp2GgLGxFDC4pJCJwIKxX6FgPB3KQ1lAPKK84sE4JJtIT4XyDcYQnD
 XcUBttSLyderFvpVenJ1z8TZxcH2aGqUZfsBRrPUVrssQrD0zxMlJJ5p4lCnuga8rq+O++fBEos
 9fK9SIDIgzPbOLQdgiA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251f74 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=oj3awCtuIBH5lvURozoA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: gn_3gDqGaZno4Hsv4EzN9mtE3bgepeFi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX5m1j5bVVL+08
 o9f/s/0U63IBAMgWJbjHM378xhKvTYBZEmLv8+AYsUEvKMN8sFZOihiTwqaEDCqOAfWzv2+XHom
 7Z865Y2DHboU5LUnEtDbrAuTQMqBj40=
X-Proofpoint-GUID: gn_3gDqGaZno4Hsv4EzN9mtE3bgepeFi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

Each resume sends HFI_PROPERTY_SYS_CODEC_POWER_PLANE_CTRL again, right
after the firmware boots back from power collapse, possibly with a
session still open. The property is already set at core init and
survives power collapse; neither the venus driver nor the downstream
driver sends it again on resume.

On QCM2290 the Gen1 firmware occasionally stops reading the command
queue during long decoding runs, and reprogramming the property on
resume is one of the differences from venus, which doesn't show the
stall on the same firmware. Stop doing it.

Fixes: bb8a95aa038e ("media: iris: implement power management")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_common.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index 7ae38a2d1b94..0ae3d28c9a2a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -147,7 +147,6 @@ int iris_hfi_pm_suspend(struct iris_core *core)
 int iris_hfi_pm_resume(struct iris_core *core)
 {
 	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
-	const struct iris_hfi_sys_ops *ops = core->hfi_sys_ops;
 	int ret;
 
 	ret = iris_vpu_power_on(core);
@@ -169,10 +168,6 @@ int iris_hfi_pm_resume(struct iris_core *core)
 	if (vpu_ops->disable_arp)
 		vpu_ops->disable_arp(core);
 
-	ret = ops->sys_interframe_powercollapse(core);
-	if (ret)
-		goto err_suspend_hw;
-
 	return 0;
 
 err_suspend_hw:

-- 
2.47.3

