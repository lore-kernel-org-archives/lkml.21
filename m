Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232701;
	b=bQdDqOIzMIEXkTA94EXmD2U9P8lwZXQk33y6orOX1ZhG9LQDVEcaDH9bB07qgfCw+PrX
	 c4l70d6OT6mbS3JvUoKbQ3o1X21prgC/IMEVHUZpYs/Qb70cHH31+bwPXgUx26iCYJc02
	 o5o7SPbRFatcDAKi7/ymJYQvlpOXgsSVkD7NxwVcYSh6Uuy2B1IuIntvMoeiMQcbnAkal
	 fmgypt8rquwPGzhG0lBAOHFJeJOysz/S+14X0diqCodADAvEcHumx64F60K6J0r/Qcoib
	 KgetlPPCPKF0Zbo6zExOwSFSmf6oXMJCj6i6aoqGP35FIyy2iFxuzXWGazG4b1/XnVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232701;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vVg45lveuLGuvpwfCVEnh04bmYxDDIuSZeXgfkHTk40=;
	b=0/ZFsVPs7LQv7VfrcJ63aoL54rXNICAFiBKFVoirYdFuamg/7kRyzmo6J+UCcBr1hNMr
	 oqIGoQkXg9S6FPZQ6rq6qDMX7su/NE5tJkdM7NlPZyuRxPGktzFR5YJjhjtYuHADkObjF
	 UkZtKxq1xvi/v/7pabaCJQlN9u4cWpos+cROdhFNCdSKaOKJ+aEzB0F1LJnXHn2sEjweN
	 DoHrcYEqgK9uE734IbuIA8m8JL9YDECjTpMFdw85nliwBWrGRueIsIqo7jdzQZIs1xz9d
	 ks2dseUlnbuNmlMEWOCiQgYO+LXIyN1UttgYCbgPb5Qt6fiPq3c5bZi8VxkKzVmUntQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pQ/5TTA8";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ILONn4gd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2666606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2666606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pQ/5TTA8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ILONn4gd
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE57QOo1946659
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=vVg45lveuLGuvpwfCVEnh0
	4bmYxDDIuSZeXgfkHTk40=; b=pQ/5TTA8GKQFM5cXmfKztXs0+2DwIWTSE3uh9P
	4nkTqj3s4PbzCKPLigxXe8OFfSBxpsuZzWH6+C1icqCe9OFS7b1cf7lmqcJtqwx6
	jiiJwjPpcwoRBxTdWHvg2FA191Iwp6sHjmayr6dIE14wkL9+wqo/k+l20YOySQ+Z
	ZewK+khrL/2BWq3vwSv9EhFQB0gpL5RoZLmftBU0Ackrp4TnFI+38aHq/HfPR7OQ
	AtXdkXo7hFriYNcdnRXWgXQrYLDHV5nY6Wuk4sXr+WJNv5g0NdOsf+bV0ACU91R7
	9PwA+wHZ6blqXAArZIuCjHsNbLAIA4xO4O7D/c8NRfIjGSDw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1grckw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:18:19 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869accaac2so2434829eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797232699; x=1797837499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVg45lveuLGuvpwfCVEnh04bmYxDDIuSZeXgfkHTk40=;
        b=ILONn4gdxKvOISNOPuotthaNp/o48LIc3cUaViExAsDhtnUvCeqVnXmdSyO+iTOxCj
         MUz0q475zVMQp4zEvAx1uswGqMrI+A1MJYkbNLcGef+rnlD0rWF+qkh2FPwH1TqPxAtd
         fmOljHYQgQSCrqq+J+DZa/WeyqMbmKLVBOGGufjzRClp4FwCekaw3X+Xwb4bDd4MqueE
         SFseZZGRj7lRjfxqIbi+NWhxygpJJXpwT+baDZzHrsB+So27o3nOBZukTEDohS8Cr2w2
         SIpIwb/4Xe6mXtg7czwQifeQ2b2J+Qm0wFr4HU0h8FWRXzRabpqRKgOqK2CtoL9I5/m+
         1PZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232699; x=1797837499;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vVg45lveuLGuvpwfCVEnh04bmYxDDIuSZeXgfkHTk40=;
        b=kv/mV24xwWNxOdzJYlmj0JYjnWPuxVGNnCB8W2lfZWXnpEB0n/qn+7R+rnUs2/4Saf
         uySLQ2/dKJ8XZY3Xx3yA6TjH0S7ZbppWwh0qNEhjxvM1hJXLdaCt1Q3OjDsaSXAkQAZL
         Yqcx5A0EQJ4ZFVFK09dG3tjyhgSA/DQUoEpJ/Hovzv1M5l5p/Fqj6rUK+3YWJw5Gh/FU
         1G9i8ezA2I0/bMYUQrbW2BPIASNHiCzlO6nJAZ/pkU1CFP9+Ux2oXv+R+PxQ77gN5VdF
         rP2eu7brJUFhlU3yN/bMyTdNvgWmqKF6+ST7v3wZ4KD3HmXUc+uz0/4FPc8MoTP8qKem
         FHgg==
X-Forwarded-Encrypted: i=1; AL+hErFmdAA7fumqLUzWGfnUtrPTm3w60PAwDHlzLnDGzKRv4p6GXAUiADWHOPqn6FlZgV4/IS3bbemmHCci2UU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFY90wPNl1FonKmEk6DAmZMa6L/J0nPrJirenr9GAi8HAKBCJ+
	Dvm5EqAttpugFHQXlHDn8He004lwQq9e3ZJAyRnTxT/Vs0OurVfKpDTgibpuU8wBToms/W/G7CO
	PWmDp46hixIQpr4RNhLmnIjXJ5i6soJto76ZsjNzFOoW2/l7aO/NDth4/AAalBna2TZs=
X-Gm-Gg: AZFdTZftXu5GtZdpe0WBzPXEncKfKYG7gKqWuJOIq4MgtXuOMZsqVfp5KhfiqPz9fc3
	qAyMVGH8Xz7rPuZ3ZbOSpvf3lzdvypxKUiqN98ZQ7bVWTEgJfNWa+opGyq6Tc1S/C6SRrx1agIg
	ByxqmLYcAe8sOPpl1YK4TG9R1/rj5hH9NkF7uwyyrvGW7HO4eg7U2Nzf3iV6Fdf2aEDVTdCzeGv
	qPwNnl3n0oizn7xDWoeiGtn+70vcKQKYj0KTqUvFwl4/jtZiFFsmD+pkCZBXFtAs/Wr0gLbg2CV
	hhyTXyLjfKQglx54rxO+8tmCFxsUWZ3cV4tQpZEjpWFoNGTsn2N/hkSAMmevDQPE2JuWtH2CFPy
	U5CmNZkntBBCJK8D+GUW02y2/qBAjW9GS+Jvjfneb3es9mu1UmyK2GimA/N0gU3Vn92U0tCc8AU
	uaR2i1xgqADXzMHwwuwbunBy/2SDIMF78Cy0Gm
X-Received: by 2002:a05:7301:fc0c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389f4879bfdmr5673265eec.6.1797232698825;
        Sun, 13 Dec 2026 23:18:18 -0800 (PST)
X-Received: by 2002:a05:7301:fc0c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389f4879bfdmr5673241eec.6.1797232698275;
        Sun, 13 Dec 2026 23:18:18 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm23461674eec.8.2026.12.13.23.18.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:18:17 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        yuanjie.yang@oss.qualcomm.com, tingwei.zhang@oss.qualcomm.com
Subject: [PATCH 0/2] arm64: qcom: hamoa-advantech-som-db5830: Enable eDP display
Date: Mon, 14 Dec 2026 15:17:05 +0800
Message-ID: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261130-hamoa_come_edp-75c538bf3b11
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX0MUZImzVETpt
 zRz/cEDK51TcAvxVHmQNBQG8ecJy78fv9EeIUlDKG62QBPEsueRIgAO8D/UaIhzDsndaCqbfzc8
 Fa4uWVSMoLrvAKWvUuV6XKyXjQda805BKzmUBKKL/ST1JxUYJxZ29abwQuEESRptpYjpQbfz1KS
 PqIgloyJszk1YHCS0XVxeEX78rk8pH9EDZPMTaxUrkBCY/gPWrFCZlv0+ICApawRnsNzMHK8vor
 qDJbn1C4YfttmK8Ex4Fn5huIPCXLJw7hDYTHnrAETaNANgRP96BufSB5VO1Nur+zguxaiHF0VZb
 UO1rE7OuWhhNeGDrd5dHqcVU8J3g1SxRkHlWSfjKtz9uF6dMt/6uxp3JP3znABG/kJrLwIZigL1
 K1giUPK+RXNPPzEB/Jh4UrYswVYtOye4rUxuAoAbO3D5q9H49HGQpYMO5spN/zKCEvluX83PEqz
 Z5Vq0KwGa5Eewnlt/CQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX2BEcpqhJLrhv
 oU/RmZByth9nmiPjP6fYAPUOjnR92weYnRM4kcKJpZVsKRrHuNqR744lNj1eAjW2KedHDaNifdX
 tDHDNcpI3gbVCf6bsCUUgRl+Eh6kl7s=
X-Proofpoint-ORIG-GUID: qiLMld50pZNMcBdt7NcFf-Qd8KXP3MTh
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1f983b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=FArfFA5oTz9Mdx8rLAMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: qiLMld50pZNMcBdt7NcFf-Qd8KXP3MTh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140028

The Advantech SOM-6820 routes the SoC eDP0 controller (EDP0_TX0/TX1
only) to a Chrontel CH7513 eDP-to-LVDS bridge, which drives the LVDS
port of the COMe connector on the SOM-DB5830 carrier board.

Patch 1 adds the CH7513 panel ID to the list of known eDP panels, so
that it gets the generic delays instead of the conservative defaults.

Patch 2 enables the eDP0 controller and PHY, and adds the panel supply
regulator and the PWM backlight. The backlight uses the PMK8550 PWM
output, which the CH7513 passes through to the LVDS backlight control.

---
Yuanjie Yang (2):
      drm/panel-edp: Add Chrontel CH7513
      arm64: dts: qcom: hamoa-advantech-som-db5830: Enable eDP

 .../boot/dts/qcom/hamoa-advantech-som-db5830.dts   | 89 ++++++++++++++++++++++
 drivers/gpu/drm/panel/panel-edp.c                  |  1 +
 2 files changed, 90 insertions(+)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261130-hamoa_come_edp-75c538bf3b11

Best regards,
--  
Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
