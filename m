Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347907;
	b=VmO+RUF8E3kqAnTzIHaatRXhWFL0M8Cdn0RGkv2xFiHs/BTALs7IXLO92eFYZRsht7dc
	 w+RWou6WggUbPtqBLP6rkjBBVu5hZwQJcngjT2J1JSF8JaWVRI8X0zA1eqPN3d8d7QBqG
	 dkmGxf76bzU4oSR66zCqbr3GycDxE72NEixJYuh3ahuI4PJPYZp7JMCe9eoeyvM0KVziz
	 bRJIKcO68+jRTz7vOEbB5/cHrVgPN6TEcX8w0tU0gOBWDb+tTKTpT0H0wcSuwmQhZTGS3
	 b+c39HKv+jPHY6MODKAuVLjmFoDMdTLzPu3kjPBCkrG4rPeTP3CKw2+C5Pm5OqmRcYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
	b=dJtuLHW5KLwbHQjE66cPQOrpwQ8/FhtOSsgpsXKEDvUxmSzfouq8I+KFoMk/o+O/EjsW
	 M2OEzKjtPAQ06dSbbrIsg1/EK2YZK9Fa6XIjiJVwTCphyZQSyNgqA9NELc50hKoyBnvJO
	 9h7ViS9Hldlzic4FhZP2Uppj81EokxykKVoRe5a374dzR4E7X7f2MG8DD9PB9/73TuPe4
	 KudJhtGjMrVCeQxIId+9j58bxwFeavOS3iNbgCgXjXu7GUeGRZ6MN+S3OSdr3iKfToPpJ
	 NCX/7W3lpEQqoQcWbJ4sMM7psJrccKQALi5nDq4GGold9oIHFh16x66OMb5X4q+Rh4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pC2L6zo6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnssbpcR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE430606A69A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE430606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pC2L6zo6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnssbpcR
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1pkW469230
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:18:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bRH0L+3oLOaqHTlv/kKkpi
	Q7tJ828FQmaEShp/5IwxA=; b=pC2L6zo6mBllckQAUmYpVxsQ0xBM/kL4ci9ZI1
	A4GCQHNuG9uYdar5tjNC1+KN9S+rAI0Qp7U/kKfnHKWcpO1r3egNDwfBoxnUMwWw
	bk6tkhfrXlih53vyFIiNG9sVOGt6GdPfMeIeBcZ7dt/PJoqE4Fbn36/AskVKe8hJ
	2pjLjJGlpLQOl81fK7zv7MO734qOY+3Ckp3IrZvvabR4+1x8si8LvnbY/UtxGBhD
	sl2EZtb6YpJCIoZSJl5cryJFKiQFn2FTVhI3dIT7QZ16Ub8EAStmqPenggC5dcKX
	GtOczR1pt8ZJXw7/pBN+eEpmrs8165ncZdA0/wKFMyJuC6ow==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt2f2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:18:25 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01759ea54so846126e0c.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347905; x=1797952705; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
        b=KnssbpcRtjia2vjwzVxSS9jKWzi8liy2e6tz8LJBvt+sXImevdediINVImv17+m4Qk
         M5+JuJkD/dejMWSvTVvaLUnM4tQTNQktPCxv1TvdEFwo+e+CpnGntmp09Aawp3ffvB0e
         fCOmGeqncmEUa8iZkyGPHV0OM0F7wjJeRUAex8suBQFdLDB8fooQIX9ujncfaPK63FFA
         y5BVFpPTXqpjuJy9PV3UxvSpCCtV8VlcmtM2wAOD7b3/IR7VOoy7fAD7EroSTqkcPIF4
         g0Zcx6fov1nU3mA01nUYW671RHihN96dpceUROuyw8dEOjUN7mK0VxQVVeQO12qUGI75
         MHEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347905; x=1797952705;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
        b=ALyK3KRyv04QG3N75X6AUdY698gK4TjPM8ZlMQY4EFOeIhWoN2NVOXbbS1ifUn1LNm
         webunVJZCi8vXRR/VdgpfTctQy1vzEVQp9LUeAMM8XBsjc6UuQzPSisfgcAl+K5mKpJV
         R7kwOUs0OmObM7g61/O+Fst2OlrFTt7pwC+e3C0Qla/POJVeNNPAuI/u45Q8+3pYL8I/
         OkFSADH9uHKt7EP+ueuN0NukYvxg25c3fC4OrZec/c43oOCtTqTjXQswiRe/kTPZoNh0
         dweo+iWGkQgkIYLQ++i2dbmrnlBDJ5P8h7lTMjHYTTe8DLDuY9WUMFMCxaZ1UHwQTAVs
         BFhg==
X-Forwarded-Encrypted: i=1; AL+hErHZr2/HEQaztecFJCeCqHioLZYkRArUys2gOCNZEA79hcXZ9Z+WUUlTICkf3gDVcGmylRyv2Jzq+TCYRgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPhAE2aR4bsasByokVYFf4PafKSCUNBmgFq+W2E7gygSIO0MCZ
	nOVtomW8uTN0gERcbpszOWAGDWVMAURcwEwPPv3aO53kA9+oEfedf7x94ReCZV3lcs4ewYU0cEW
	PS50FAUp1k6fmqf0D2hU2lGdzizrmOUZVh/+6avdSmFQyuGtRe8ZvOuHAY8fCPCxAcTA=
X-Gm-Gg: AZFdTZcO4+r339i0h/TFeLS1V2ITRd6QZ6wkh4zQTzHwuOB2UcoB5DgQIVuMtyIxF+E
	+iLa7z+nqAK2xijiKSX9PLXUsnO0LJUDtAUFVa9GNjPY/gkwt7OW7kPoLt7iAI5zga2VymaNq0W
	ynMM6QPj19vBMD5HHwU86KFM6IRD7M5bhsRHcfbH6wYCPAslGwdIiuWX3+MootPljv8jssRmuAW
	RfWggbmFLOl2vF775aiyMWWyxJ+8RR4uf5dediU3rW8W42VOGiCamW0vkLI3avoWd+1uzyVFU1M
	JXTO9kBQ5+3NFhup44LfHff/fITXBmBTy0fmLm/C5znPouHzPJApsM5tKbXf774N8TP1iAfwgrm
	5B3l93hu/xZg670KAYqOQgQsAqQk2UijqJ4Fd5hDNMBf4aKmocobp37lUGqnJiqFXmZUId4F4kQ
	+Rhl1Ra8MRSqNHEZifyGLAU992EMUfTTpN1OtB9z9ms6wmJDG2oXsCh8dtLy0MSN8l8QOPVrXLt
	g==
X-Received: by 2002:a05:6122:680d:20b0:5cf:dd67:cb32 with SMTP id 71dfb90a1353d-5f1a140c3fbmr524524e0c.6.1797347905148;
        Tue, 15 Dec 2026 07:18:25 -0800 (PST)
X-Received: by 2002:a05:6122:680d:20b0:5cf:dd67:cb32 with SMTP id 71dfb90a1353d-5f1a140c3fbmr524501e0c.6.1797347904664;
        Tue, 15 Dec 2026 07:18:24 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm4232707f8f.2.2026.12.15.07.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:18:23 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/4] clk: qcom: add the Main and South-East Global Clock
 controllers for Seca
Date: Tue, 15 Dec 2026 16:18:18 +0100
Message-Id: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADpaIWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3eLU5ETd9ORkIANEpqSmpRpYmBkaW5ilKQE1FRSlpmVWgA2Mjq2
 tBQCwx2flYAAAAA==
X-Change-ID: 20261215-seca-gcc-segcc-defe0861386f
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1494;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=up9XBwQ4Ukkb0efqtM17Qqr+9mMpVrBfNQBmvIExXWQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIVo+ucVtL9qq5vJ1WNHxs6xd6O4UkabBrYu7M
 8q2awScCTWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayFaPgAKCRAFnS7L/zaE
 w5NlD/wJ4Jzn9CT6VVXCYUxrDQmeH5yjH/v+nBf/sgF1J9DSj/8QGHouwz7QJU9pcH2Ak8Y0N9r
 /M6sJ5UB6GXgYTjWmdKR1VfGa005wvTgYd63ePXAB4KjHS7xJACIyy7U6jhG987xTETb9AxekKz
 xkv6VlQzIGaVLwGnw0FJ8QYm4DPR3oSi9wAgXpIUbRhDYy8ygC1wj7J5xK9VxDf9sXlFz3icX+f
 lvqgRr6zBxa/3G7cTR2COd+kV7JYbHbFN3nguuveXfaQrXisCIx8mV7EuiIMjo7qLd4odkKqCaI
 C24uNH71fnLMIVBR+Xc8sIq/9lD9WzIyrPYDQPuPO8eytmbo/az7vd4Z+vK3zNHv5OOGRAr2iQN
 GU1gkW58RTxB9HUFGYuSI3zoKDisBELQC7Mib2kM+3S7/tIIYRMiLVi5TjEEXV3TbnaPzINjQgU
 sQqOZT7chwmnTmRdYdWXvGRBYdr4jLG/n8QKqTEqKLS9PQGzC7on+lIOdFG0qKPd/pY3Jl1Ys8C
 LiMsqygAUI2s9JFfQcPU85P1F4O4B9jSWbRk7bVJU9cPIAbZjbJV3J4HW+BUgBF+CNc1oL3e0F4
 w62YRqe2K15j8rZA/8Dppl8grbbZzgroisSukABDTkr1cLdn4w3uycXht5AQ++JkWG4l+G/4Yd3
 GOfr6ui7SaVhHwg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: kOf0SGOIFvIJPNzgasbTvTOgHkMrduy5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX3DG6Be0vhMNz
 xWHAmGOIJNY+JGRbRFK4QBPU/3AlWOV9u1p4JrCFd0IOPs2vIA4PP8B3SgWDhdWmzzEgMHEYSJz
 B0r81R0SoNMxG1p5kGYi8i2z1kf3GIo=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215a41 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=rCkIDCbRJlG8v-UPw7UA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX/JcmzTRoUkVH
 LfGlS3cDfdgkNA4HLPXY7Dc9p/qgdvzqzwEy3FY8vP5jGMmW9vWUytWfE8rZ26Mu6Ng4bbd57Lf
 M5cfSI+CXtMTp3M0X6vO4x0R5JRnpcK4ykgd4mqWYEayly2+LpL8YNkbqI1cLggTFn/SaFNG08d
 dzVz735JvqaZrQHwXX/xG3NJMQ35x+olcy19KsizwNRQ3Po5QoG5xK6z9eG5tgwbGJvZRLsyuwo
 JwkWb55BfOGiBnFrxbHD+Z+KaS8YOrW/dOpuM6Q5S2uASUMrDyoGlvDf0jMe7Cv+1f72+0pCVs7
 7Zpcqk2kWMV1Qh5ccPv6ms9wyf2aW4GRz+9ii8WsILYVrTOyiRi9Tig5nRL74Cw80+zxZuI+XCX
 CeHgUH62vPlm6xj2jxLLLX+2kfLLKr5VIjONFT+GVdUGoeKpv4U6TKd+GT81uHYoY/q3PZQsmrp
 p+WOf9tzgnxOC8sJTTQ==
X-Proofpoint-ORIG-GUID: kOf0SGOIFvIJPNzgasbTvTOgHkMrduy5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Add DT bindings and drivers for two more modules of the GCC on Qualcomm
Seca. These were not needed for basic boot-to-shell functionality but
will be used by later features.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (4):
      dt-bindings: clock: qcom: document the Seca main Global Clock Controller
      clk: qcom: add the main Global Clock Controller driver for Seca
      dt-bindings: clock: qcom: document the Seca South-East Global Clock Controller
      clk: qcom: add the South-East Global Clock Controller driver for Seca

 .../devicetree/bindings/clock/qcom,seca-gcc.yaml   |   58 +
 .../devicetree/bindings/clock/qcom,seca-segcc.yaml |   57 +
 drivers/clk/qcom/Kconfig                           |    2 +-
 drivers/clk/qcom/Makefile                          |    2 +-
 drivers/clk/qcom/gcc-seca.c                        | 1716 ++++++++++++++++++++
 drivers/clk/qcom/segcc-seca.c                      | 1005 ++++++++++++
 include/dt-bindings/clock/qcom,seca-gcc.h          |  138 ++
 include/dt-bindings/clock/qcom,seca-segcc.h        |   68 +
 8 files changed, 3044 insertions(+), 2 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-seca-gcc-segcc-defe0861386f

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

