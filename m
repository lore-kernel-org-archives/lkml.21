Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985610;
	b=xyGPl2TGNAADhVez4d10b73GwWWy8TIrGCrFqmyVpM+8k9178r7xuIt5hkD116T1E2sq
	 bjlzCfgLoXKXq3/4tyydZJMw34+Puh30ajGqz/fGwoFjCPIWNPhCcfyn3VUCRxtmHo8nc
	 Vmmeoo5nAU4AggNmT+u8BoblGE6oA1GCa9HGWYxXFMKg1m9OKgauc+Re544i6LJyoG3HQ
	 s7FJ31NnCQzuBZKzioeXrk8EQUN7KPaIW62/tCA3z/DqogcIQYWuyK0QrVVnxb6V9kLXl
	 Yq1TiRxW5JmvSakhJcAdHgomXtrse5zb/MqMS2O5EZmbKbeEIQoh/qFTzvXQWHUfD3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e4i9eTLU+Sa6cyMdc8WnZ98+G3YAeMfp06CkSKXlP80=;
	b=voMr9u8IHjShsO/9hwsW4Pl9E8IP5gIFSRo0H6bNbCp9RzkESvHo1Jobol1vBbtIfgLz
	 y95Nx4amESNaf0OpNirA1Fj/vPTTx0O8i/EX5lzONT0AfOHtFfiQ82mNe4rox07y7y89J
	 DKyta+8JQpk5lQGMEVvR+OLLD0PkowwW+kFaVHejFO7nHwuu/WD2fhBcrx9ssI593SZP8
	 YTC/ZoIVZcjBKkS7MzdR4tOVAjHCtPh177dUJ0aunddzvjSs4IxSfRcnzUhQuaeUQ3KMF
	 iFhvhjvFyrWKMFBEueMasFswXwHuc2DUOPlpDrxODmZ8AftotQmWD4b8kz494nzMeeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ObuZcPUq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNSvQmVU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84FF606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ObuZcPUq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNSvQmVU
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qCWH3115222
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:40:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=e4i9eTLU+Sa6cyMdc8WnZ98+G3YAeMfp06C
	kSKXlP80=; b=ObuZcPUqWv2zl905j0Bir/QS65c7oxOX4693xCg3ispEzgJyceR
	0MArW0XT5i+rKSgx2vQRgwnYQnGoyquSxntGpEWbNFRdPvVECeQ7i78nk7ZoYslk
	EuEmnNoCJNgt/PJ5XtSmG52b9gjumPVjSDJan8P9vLJ7FwdTaWaJABS2l5pWulZe
	0u32X3CCnUNZZY32HLxe0oTDnYPHujUw8oQM1NNgwuvoDSP17dJhja+JJUnDEqFm
	HcDfTIQQbzSJ+uo9X8VYh4QkWVoKXhchaZ+zlEOtye8DDPh12lrkSRE5sXvkthZF
	uhn7nAj9zgu7GzZSkKkDjfxFOlsqe46Gbnw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjmvv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:40:08 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921246186bfso15740906d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985608; x=1797590408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4i9eTLU+Sa6cyMdc8WnZ98+G3YAeMfp06CkSKXlP80=;
        b=GNSvQmVUAcvwdcvLKQ+9M+B8DvXZ9/d8GNOdmdQKaKTP7SbSH+kEOqqfLO5VjCYZ0d
         JnWIgH6z86OIUdiphGe/oc8gKnfZi3lEVmT2ErP/o9q339BZvQReh1AOZvFcXVttakDM
         hB3rBxUdaJF1obFidfFNM1/pwWA2kBwtWyYEHNaIT32YB2IOqERgpL8xKonlgkKH9mWW
         j/aTnINpFj7jVcVYR8KgW0eJINI2H6aCaYIDe2L8gOquZoLVZVH8+EDaicgXpWOV5tSz
         5qaF18dGjxg65S8LsJ2ZwnB823ivoHaAAlM/Z//mZNNoIeZ6oAwHtSQ5GEwdzsw6YBYD
         Xd7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985608; x=1797590408;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4i9eTLU+Sa6cyMdc8WnZ98+G3YAeMfp06CkSKXlP80=;
        b=PjfnJHnGbuLCO8V0cUsGixorWFazOVm4QdeJ6WglAIVyEV55nOVAvACWuJtyskEyQ0
         gZtyjWN+T15azL/LeAUnndRmjlfyBIZP1whpvmiSvAHPWM2FwAO7ECtM0XdBhZ11OiF1
         Sgv72uSc8sI2J1X1tqwCKmTWIuanmFHyPBqjtggJuoXT1bEKHbsXXPnG3AEaNv0MuK27
         jxesx7iEgEsO/IO3y/vIYWZdfFeydBN76B/Drge7jLL5HHj/NygRlA0BlIAx1TLWO7d4
         qXyPqMK/R+KU6ZE0n8Grbzbu0/Uc4rR2lDzMtWqYap/9I488psMZ5NT+eflHdW41eBKp
         sOjw==
X-Forwarded-Encrypted: i=1; AL+hErGoCHLtKlLp635l0ZhWpk1MwOtlOzpHgAaejD3AE5Dmum7LCyfc0LxJsGy4z1+FUnouFVOaQxTSiWmYs0s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NG04uMD6zdakUFVKxXrWCJuoovHJ3Pc5cUY5mBHxIwPYDWJMh
	Ce67f+uxQzptjkuhTiW6y45lgLc61YZRBbuRx0USpASzdd+Xim7yKKQmXmz8BVcHs+6kQW8Fkh2
	yXr2lebstozD/hu3RHJm5qoyB9EXS8Z/z3u8RCkSx+wQzG6AgDohZFswj5Xp9y5rSk5o=
X-Gm-Gg: AZFdTZetDQwxazqYJnEmAWFm9LPZyT+AFVLyQDtgfGcJKBWfUAU29G+CI5vIKmWvDtn
	w8DS3232axP1Ij1pCYVOSqpL62l6r6hfFfaKsZcBu85wZsTTzrGCVv7TR2afS4+bKDktDZBj89Z
	GS0YQuQdfG3Kjf9kvSpXGD87IylSDD1j/h106r5+AK3Tz/+4lkH2TouAVfbbT9dxv6jVgwOzyEd
	HLgRpyOeAPJDr8MHFFoTtMI8gtYkp5Rg25CNBn4e+lYI11BXKBmYbaohwizTjhG5FfNZ+vq1ZoL
	PzZc66sCftL5NsnlqNddUCjRh1IsWEP+sYRZyEIYy7GxeqBw/58LEAnG2M2CrX8fsyxgwSFmdGD
	4J5ul9CMDVcjcUGwFJ/rfsfR0R2V+502dRvv/L/J5tp/OgBRGyOMlT/YvJioaomeHMqabTFHkZQ
	0tCHUuWVgI1Ty0vL+18rMaOgOr6Gvle8g33mctkaerYQpRR9b3/aB+T7+jZzJN+RdoAO+z5scf
X-Received: by 2002:a05:622a:316:b0:55d:339e:1f94 with SMTP id d75a77b69052e-55e9909dddamr38030901cf.28.1796985608101;
        Fri, 11 Dec 2026 02:40:08 -0800 (PST)
X-Received: by 2002:a05:622a:316:b0:55d:339e:1f94 with SMTP id d75a77b69052e-55e9909dddamr38030651cf.28.1796985607594;
        Fri, 11 Dec 2026 02:40:07 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243caccsm4352551f8f.35.2026.12.11.02.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:40:06 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] Qualcomm pin control fixes for v7.4-rc7
Date: Fri, 11 Dec 2026 11:40:02 +0100
Message-ID: <20261211104002.40420-1-bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX9fTp265BnKSs
 cEn2/b7719U5BvC8tJRCqjqAike3hknZ4TcxKhgNLCVvt4ZnTeNze3+aUP19BipPg75xukCO63I
 Ffm/9b9MNOKhJArPBg6JvWa/0T9que8ozSSlzffgUDJnz3ppkIN3KsAshYzXMcB5mzX9Jtl8XOj
 L2lE5OxE9YnK1QhrZ3Q9k6YPJ7j+ivBoyLM8HhvbOILNugoRY7n12XuBpUZsGi5ufDjDUcO/0lQ
 fh3HOwSrAuIIPwVLG/GHqNL1FCu1/p/dTttdNC7J58bIuwmzvwrSOQ4TYSwq+M7rl7ngMOBU43a
 q2QbkUoZij6YI9DdrMRfLfNwqdKNRgaTK+nCt6a9gud/LQ318ZiHcAPMcGrGK0Lt1b3CUvBZeh9
 DRS7FArg+Q4Kzth3GLmSfw6E02T+sZ5sFQJWV/GqYKFm8qx6EwSoHW7b4ZBAZtosgWygxj0l+te
 2ARiJrbdLEr05ZpVCKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX8SnYhV8lgRTF
 HYe/XQ16fTR/kFRsZfoWXmzxerzGgkCUhwqNUHOZ0Enkjt3zdiTjZbrcKPjXB3Spm+llZ+mM8++
 mNuQmAn7XGh9txtgh9xhvCXwcZ4fxqg=
X-Proofpoint-ORIG-GUID: 1RscdYKez5PNg1nM0597OnklP4DimXzp
X-Proofpoint-GUID: 1RscdYKez5PNg1nM0597OnklP4DimXzp
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd308 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=IDKVoB-BiV2SU4AZgUgA:9
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

Linus,

Please pull the following small set of fixes for Qualcomm pin control
drivers for the next RC.

Thanks,
Bartosz

The following changes since commit 83ce5ad7e1115b39f71fdd961da6b1b05bf2592b:

  dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO count (2026-12-02 09:34:00 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git pinctrl-qcom-fixes-for-v7.4-rc7

for you to fetch changes up to c871c47ef4a324764275fe36e05b5cc92e73588d:

  pinctrl: qcom: lpass-lpi: Don't touch reserved pins (2026-12-09 15:50:38 +0100)

----------------------------------------------------------------
Qualcomm pin control fixes for v7.4-rc7

- add the I2C strong pull-up bit to pinctrl-sm8750
- correct the pin function list in DT bindings for qcom,ipq6018
- don't touch reserved pins in pinctrl-lpass-lpi

----------------------------------------------------------------
Andrey Derkach (1):
      pinctrl: qcom: lpass-lpi: Don't touch reserved pins

Julius Bairaktaris (1):
      dt-bindings: pinctrl: qcom,ipq6018: correct the function list

Zhendong Liu (1):
      pinctrl: qcom: sm8750: add the I2C strong pull-up bit

 .../bindings/pinctrl/qcom,ipq6018-pinctrl.yaml     | 48 ++++++++----------
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c           | 58 ++++++++++++++++++++++
 drivers/pinctrl/qcom/pinctrl-sm8750.c              |  1 +
 3 files changed, 81 insertions(+), 26 deletions(-)
