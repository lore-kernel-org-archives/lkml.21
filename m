Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462918;
	b=rVohMG1TAh6yKuL3LUF79YTFbbNp97AvcPyQSxy2zHWIZtcoaY6P1Rh0pIbG+e7Ez0zg
	 e5Xt06kWXFDmI9NVns0hSemUDv98ecaCiiKZSyowRTrsPNfMuqI+evs79Y3MXXO7ct4In
	 1AIVoGu3Aag27YsBOS5yUfFjGqlRHrueP+RPgDEaFfRUHI4e+Pl/GDcMGvYzgwr7bDCsg
	 GlPAbpFGHnKnv3Lv/nlKGzuRsR2qwk0bidRHxFh9hsJASwFPOvnzFxvYcm39Q40CDoGXn
	 6fGDzCMUpihLdjKzT6hdlpUavzj0f6uiRL7Qkg/mas63H6XFDHVG+PkoWauR2wy+4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uAaBRo7WWRcomCKuql/UEGZj3/HwH70hjdpvV1i3rFU=;
	b=eV4sWCi5EVfX4M1v29BrPF7XvCWykkcZuVnwCRglSCUHbK4LawaggvrC8msGZtdeQ2sp
	 d7lsh8Ko8tYhGMG0juOvJqg5ua9WQSDgPw4tGPDkft9ID31LvsC63ftI+dTTN9a/8hKC4
	 gI0sav7QL53I3KCwd2g9OOtbw8S22KN8smHnZHpkzJRzcjCfVbSEZUaKgyJ7KXX+/Zyjy
	 fB4hE5o5fv+gQqj7Ie6f6WJL3e5acsuH0hcdMUQRpILtIxGT4RgJ4lEKcGN+FfXIJ2l60
	 eC1GqaBmGBfOJl2o8MhhJXZ00ikvgu1ndVwZ4GotpPW2bwnc/+7QgZX9ASheFiHpRpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZTkHBqrd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uz4H0PfF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B7060A261E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B7060A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZTkHBqrd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uz4H0PfF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6rUW2540708
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uAaBRo7WWRcomCKuql/UEGZj3/HwH70hjdpvV1i3rFU=; b=ZTkHBqrd/A+7Lr+E
	v44cqs4E34wvBYoMCwOdjz40lV8UvljmIxzZqPvAYvbRByUVjFVa+0tJcd43Z2km
	RvOPMo6lHY+ye8I4SjpOcH9dQDyc9quz4STO7GCnU/M1zcNhDE4lzzyexpJqgQyO
	pF6SzmMcvuep/uHwTKb+zk6MAv8q5Bsml4sg6GzJYIViXyPdEMuDu9ajwY4XeIrz
	nDgNKT7h/8yBf38ko2sYkNeRn5pYka5tFhl4QksN1GZ7NEvNbcsHGe/Sc2CrLMWs
	pU9OsI48puuo6hY6OFhsKlnFMG+FYgZve6Vge8Mckyr45pqfGtz7afw1ZjufAqJQ
	kn4VrA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25c5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:17 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e82c0d587so28750485a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462916; x=1798067716; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uAaBRo7WWRcomCKuql/UEGZj3/HwH70hjdpvV1i3rFU=;
        b=Uz4H0PfFov4hBpFWSTdIHLIrnfvgHcqI8+ai+ByArwI2Rw82zXvp1vCUpLGuVnbg+4
         RRX7wl7rPLUuzT2X5Fab3/iHAOhPk7JAXWP4aljNq3T3NifxvbSi6Th71SCrM1glRXbo
         9tDjDtnBG1xeQVnTrClT6Ftoh4yNOObwq+0XBB19PSBnBtKHNmJDcxCxtUga4pzBxshH
         yizWsIRldVujZm/7xPDV0fwbl9rOquY0W3CfAdsEOFvS69inWOofpbvdYAb3viaL8a8y
         xNlURTLjGUUz51ACQv04cwLyxAj/EAyGPy79C7R486vqCghdSLbH4LqmO4luJ/XidXdv
         g4Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462916; x=1798067716;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAaBRo7WWRcomCKuql/UEGZj3/HwH70hjdpvV1i3rFU=;
        b=Mhokxnc6xtfc2z/9uPmnQyS+ArpiShiSMP2SIAJwKYGEDxP6QGLczVmHPGnGe+kHNq
         esf2WpxT9IAQJPV8VQwcikGsQEGaNCvP/eoA2FmbQPMriV17Q7B1p66aYeDPyVGdeeAY
         QQ/foMU+ktmNc2IMlKRqi4HIe8ENbxF5Z43ojRyq+orepLJNHClxq1gS0WJ6z96ytlzd
         NMHtQSL+69C94jd67k/i4xb6kHnJCz7eY8aRek5eznnEvgwxtTUTZtDzRuK2agVGv4nO
         pdLr6/qpULviykjgPWyYyYcvfFCtwBDRyceQ87x7FHZmgwPqkddX8VmSSt/sbzGjEcsD
         NjmA==
X-Forwarded-Encrypted: i=1; AL+hErHwQTjPxLv1REBvcBNwlS0bycfnBo+9ECqzQu9PAEoV4kQtI4KMaAs+0erxxMh8FVgalCoGW8P15yrSxSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIy0UzXvHEZoYECeLZy5LT8EdU1YYgkUzMS23l2lzi7h2EdnZ9
	+quGlqaZZj65q7BPvhadLSqu7v6hYshwFCEzFcm0Jt21tbkqNMWFBvrdyNiblyQft+NTjihqhrc
	0IiQe0xTtPlYqquUbH9EGflXFvB3Pj4J0rfJ+0MykX/g61AOyeZHMDRYoizt0OV9kO3D4G9euaT
	o=
X-Gm-Gg: AZFdTZd+qWtnqWi0Pb5Yq7RxOgA8mVrhASWXBzp4o0543dy+5/ggsbb6+HjDp8r5dMd
	5CAfDyBit30ccvof+X/a3JAGqMR2UsN428VIj1dzo0wnTijOLnCDd4wPSOV2cMxWlE6k4KX7Vaw
	mccnvKlzsmQsAV6R5908yirrnAOEFmP33vgXSyFyhk7fNiR+aFQ/1iSYA2fP4krfbcBICmjY88p
	zoug1Axiig9ZAXLHbBhitzlFzv5QVuOD6ailLY/JNCmPRY06hwZwRgxYx98ydV7XM1NO2DitTV7
	/gVKzaipc/Ifmu1KgWZwumXmwLj4OqYHZKrl+fr4qmqdXUcIoiSIemZ2Nth7FUORC+pLMHo2Mxj
	SgPz4RxkTvSHt9N7r8qK77szR6u61rEn2UGxlQH1VkOmm93sSF/bMMDe3w2BFTR1WV3YqjPF9wJ
	oQgyL7s1URXqJrgA3BpFufJvB5DAR/GoYSndRDoOJpw/tZXwgu0IgJi5v+z0QE8BfUQV6DkQU5
X-Received: by 2002:a05:620a:6919:b0:94d:2a68:829e with SMTP id af79cd13be357-94d7f977582mr669170185a.23.1797462916051;
        Wed, 16 Dec 2026 15:15:16 -0800 (PST)
X-Received: by 2002:a05:620a:6919:b0:94d:2a68:829e with SMTP id af79cd13be357-94d7f977582mr669162885a.23.1797462915418;
        Wed, 16 Dec 2026 15:15:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:37 +0200
Subject: [PATCH 06/27] media: iris: don't wait for the interrupt thread
 with the core lock held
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
Message-Id: <20261217-iris-gen1-fixes-v1-6-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4174;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=d8L02QB5O6MYOtgrtcDvZ0N+JIOvFVt53GdySrNbDqI=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aydJJLyze/XMtXLvOS1OZfk68wvXDygaj9xAp226i4L
 cqMhfc6GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjARQwf2/3Xx0bMezTrm/Kq1
 SF2voC45qjBPn0mL41r1nLnVJ/8WTUt3trL4sYItuc17cRrr0uNLk1fvEXMqlT1TKMXKKy+m7yu
 0p577774w1dgbRyWfTnCvOSok7F4cFbSzXOe4Z//5yllrSzbdPy+6T14n+lDzzl49R631rzzTrF
 /Oa2ba5XQ2xSvo2uI9sz5/cVzZfJjZceeS/hz+bfO+ahvNarKeV5yZnJK+78BD++8cDzrspdg82
 blW/k11r1qz8ZBZxWEHlgMyXtp5Wrbrr68svFHyJKA5Tfz8TUGNlR42URULF6rtPHKs+tAOx7I5
 zxsjKuOK8w6/3jH76jEHK/b2q0ar9n44P2m94xt+3ykHAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+5EVYb1ic2xu
 dlqymLgDWMB5qhmeJNJUdLOoTeT47DF1yPBl4H/et8LubonPOcopQVFEuMUhb2H1A5IQba9Lgsj
 ZUKHRmwJ3J1LC6VSayuU4ZHe1J6ySzjYYvESkND9uTCSGR3K8hqBokpAY1Xf5qBUqvslB+Kgm07
 52fCtH+tdCdyplwgdqAqu5ql549cO/O1QbysA8QBD7jMQGgQShPt0IVBYPKxBqN+agxLwv0l/SK
 p88NRlaww0/C3fjiZ8lOzmZ/qDhGY1X7nsBI4S07sTHKaxV97cbJwVXVCSR42N4z8YOAWnz9tsZ
 PFtmckbcj0frArukESFLvmpbyuezYpwBzoydmsQJbyRASK8/IvfMeebTQWriUdsYVD9Y6GsLJmO
 WIAEYYFWY8lhJ3PM+Pwvs/UjxL1NESs4kNFYi0s3P9XolMmYMB6LTHUTHaJ0Id7K5HsYCcEPROG
 gFBASOnhLrGyOrFHzhA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX5JwEJ7QbRre2
 DzDnb+1DMOEn2CHDNHHeVbB11CAscJgcU4m2MUgqcv3gzaEPaXqYQtC4k5zZx7txZrLKHjG2ya2
 8ZJ0EKGIq05OQM1WgQn6amD7PdOhi44=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231b85 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=Kb5ArSUYdVQ7MMHu:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=rlGWdPSHHPubxB4Rw2MA:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 2dU-9-YdwOqSVCctIAz4zREuUJvoBKvI
X-Proofpoint-GUID: 2dU-9-YdwOqSVCctIAz4zREuUJvoBKvI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

After a firmware crash on QRB2210 RB1 the system error handler never
finished: iris_core_deinit() sat in disable_irq() and the interrupt
thread sat in mutex_lock(&core->lock). Every caller of
iris_vpu_power_off() holds core->lock, and since disable_irq() replaced
disable_irq_nosync() there, powering off waits for a pending interrupt
thread, which needs core->lock before it can do anything. Runtime
suspend can hit the same deadlock whenever the firmware raises an
interrupt as the core is being suspended. Not taking the lock in the
interrupt thread wouldn't be enough either: reading the message queue
takes core->lock too, and a response may send a command, which resumes
the device and waits for the suspend in progress.

Go back to disable_irq_nosync() and stop the interrupt thread from
touching the hardware once it has been powered off instead. The thread
already takes core->lock before reading the interrupt status, and all
power on and off paths hold it, so a flag set and cleared there tells
the thread whether it may access the registers.

Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.h       | 2 ++
 drivers/media/platform/qcom/iris/iris_hfi_common.c | 3 ++-
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 4 +++-
 3 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 134fbe60a7ff..0e6dfbcc6e4a 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -78,6 +78,7 @@ struct qcom_ubwc_cfg_data;
  * @hfi_sys_ops: iris HFI system ops
  * @core_init_done: structure of signal completion for system response
  * @intr_status: interrupt status
+ * @hw_powered: the hardware is powered up, its registers can be accessed
  * @sys_error_handler: a delayed work for handling system fatal error
  * @instances: a list_head of all instances
  * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
@@ -125,6 +126,7 @@ struct iris_core {
 	const struct iris_hfi_sys_ops		*hfi_sys_ops;
 	struct completion			core_init_done;
 	u32					intr_status;
+	bool					hw_powered;
 	struct delayed_work			sys_error_handler;
 	struct list_head			instances;
 	/* encoder and decoder have overlapping caps, so two different arrays are required */
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index dad906d03fdc..7ae38a2d1b94 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -106,7 +106,8 @@ irqreturn_t iris_hfi_isr_handler(int irq, void *data)
 
 	mutex_lock(&core->lock);
 	pm_runtime_mark_last_busy(core->dev);
-	iris_vpu_clear_interrupt(core);
+	if (core->hw_powered)
+		iris_vpu_clear_interrupt(core);
 	mutex_unlock(&core->lock);
 
 	if (core->hfi_sys_ops)
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index f277120e80ab..177b619231c6 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -234,13 +234,14 @@ void iris_vpu_power_off_hw(struct iris_core *core)
 
 void iris_vpu_power_off(struct iris_core *core)
 {
+	core->hw_powered = false;
 	iris_opp_set_rate(core->dev, 0);
 	core->iris_platform_data->vpu_ops->power_off_hw(core);
 	core->iris_platform_data->vpu_ops->power_off_controller(core);
 	iris_unset_icc_bw(core);
 
 	if (!iris_vpu_watchdog(core, core->intr_status))
-		disable_irq(core->irq);
+		disable_irq_nosync(core->irq);
 }
 
 int iris_vpu_power_on_controller(struct iris_core *core)
@@ -525,6 +526,7 @@ int iris_vpu_power_on(struct iris_core *core)
 
 	core->iris_platform_data->vpu_ops->interrupt_init(core);
 	core->intr_status = 0;
+	core->hw_powered = true;
 	enable_irq(core->irq);
 
 	return 0;

-- 
2.47.3

