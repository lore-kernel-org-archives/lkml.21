Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232707;
	b=CMfCoA7pLQmwCbPzMxQ5XqxA7Mj6jvuGfDt0ZUheaAHrnqrevlNHGpLrJF9pt3F6xkrt
	 CACSAunCSWebM4HQOVRXvbd8d8ZG/XjolgYNPbeqBuG3LIl15chukzIEYI7aNcxXEZXYF
	 sxe/gxuxm5dgQqVT4+gkjI4oXREuymRzrJtMOWbevWYZ/kunAhZ3mS6djviXExRys3TJy
	 y8w+bATUhMOTYahG3JC+vfh3Fkuu1EBPHqDkhyAx7rPgGRXoLLKi59g9HfAUtMRmqo32p
	 5oCzXHvL0LEC4iD2mokABBUhMl+HpLnwRcer9U5k4PRlvZ3/aK5rzgrxBJSCFwd00wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232707;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K07rqIY6OMGvsMbp2cQ4VzR7QWyHeaqF7xldLB5186Q=;
	b=nSYgBp6sswE3Ef7v4v+Qiju+j5D72rMADNcJYu1mNAPA9jGtGHHjJ5V7K2/8f/UQHK4S
	 TJ7bWndimOwo9z3ETU6pH8cv4K3uqJXGTbC094rVvqbESZhmVM1bEUCJwJ2C/1sLn1Zgu
	 KMURQliIJCNgNOL08ff+zNrn2q4bPd2T1Ob+RvQEWXAbhqWUbpbmtyl9/bSdqDpGUaLJx
	 tBU13Ka0Q6mJgbx3zJ2KJffutdfpeaAtFWd+gF4EiVb3OvHqx1e1iP3GzIlRsETy+YCf3
	 NrUiMu/o5OTiO/u3me1+vtE6KZv8olWTs+OrgP3VWqsZeNlk0LIESFJONuUk6urTrYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bh5Eo+fY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HEuUWCHP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB15606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB15606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bh5Eo+fY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HEuUWCHP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f8nU944327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K07rqIY6OMGvsMbp2cQ4VzR7QWyHeaqF7xldLB5186Q=; b=Bh5Eo+fYix0hfhWq
	ZPXDc8bXY+SHwtnfgt1XZBwjlxzZGZnWAa2rAhw8ozLkMnQn4pMytrw6sYXf/Drh
	oc4WzGbi+l5zfWHaNsowHjl+bziQGaJwvDsQ6PYcBKI4kC0NRuv3kFynn++nuAhT
	wjCd1q3JmQjgCYMLF1w0RLbxUSB94QXk4+Ff3oqFdu0966rI9vHWshWyhjzqFohD
	sYMO2oWM2Zknjao7DB1WhCxiHD9booAdabcduxx6DcU6ygAHX2qIKLdH9Awdxxqz
	pPEqi7JHhMtW+SNLJ5d84Z7O6aSQQVNcLq4rkKB2D+p096YuKeOl9n2q+ElQKZHT
	YPJ1yg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhcujc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:18:26 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so7601070eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797232705; x=1797837505; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K07rqIY6OMGvsMbp2cQ4VzR7QWyHeaqF7xldLB5186Q=;
        b=HEuUWCHPkScoLj8PCqZCDzW0ENCp6VUoelafYwuZfmVkyvO+UBFVcaBYL1B+9M9y/h
         67b867xj8PuOGSpfOVcrk7SoApdclab4O2i78YnW6kvmxb+F9cCCElqn/jdcY/cVHvhH
         aOEOQufnC1IkAq3rZ8h64yssuTLgzp1CfQPU24upPabbiFbMlpJHd21yabHzQiKo7Hqr
         //wZs2jigQCNGdRmGoVDatkNbMO2eo/HFqGcqYnEEQMTTWbo7hd5qJBN+EhnAVHYczGN
         v7chaoib12dMhEv3f8qootgXBHuY1G+AqL65gDPM4JfMLF5Aq+GIy99lOg6W8ezBZIAD
         ziuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232705; x=1797837505;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K07rqIY6OMGvsMbp2cQ4VzR7QWyHeaqF7xldLB5186Q=;
        b=LlIWrMtaqkzcc+SKOfo4QTsyULEC2f2GOa+EU5hFXh3oypOXGBbA9uf8NQWQJKBiNu
         crQA6/MRPcdZoirImZy7oAOmGF1kIJVsZ/gHHEOtHdh/N1FDTBo9WcP5SzqAXytgg9fC
         X/ok3T9L8PP3pH2I0xKG2D6L0QEcWBA9Y8bCzgQTJ2qK0O2mlPxDN7GBsGERlCrD6EAU
         75+X3HCLoGUd/IDPOMQaTad+UnVVHHfU3C/lngwSPXi9yWOA5b8CyRpK9fyYIH67hUui
         64ExvZ9BWvvTX8scEiXgOGNpPc6FT9LVh1T5vjUUx4kSWian5HMtYb2bFNwO8esYhwXK
         oEYw==
X-Forwarded-Encrypted: i=1; AL+hErFzKCfUEaRVg4ZA0qASqTANNmQZL9pEsYEolPhmbu+PDZTN5wONYETew5o/GCM01y+kkd8Y90HH72kUCgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnIAA7VapfUVRqbtupp66Xc7//NigZtYF91DcprQQFfokXF3Mh
	w8PHuvvdcOtOVMgIvhcE40dkl5eyYbHYPTHHW5M8R90JShxGD10FMqr/DLxEyaJZUsSXa8ulU3M
	xsVautxGb8nXEA5MNt1QRJRoggVZJN/awWhz8j1JDouVBH52ZW05M8HTbYhbGB3WZqkY=
X-Gm-Gg: AZFdTZezoV7Arhe8bhO2jS1jiqEXW1gdgjE5cc7g1O7V+3MYEIA+2SV8n05DBwxmH4Z
	DE5c+KVy4veEFbjTpxpK6gjEYtXyQidxPY2vX34H9db2T2llIXxUAIoVmhv+JCnY19kksblu5TS
	rGESDzNzOJ6nkdw4SXp1CuVTJsLEea/rhG+gKfvNBrOOqEQWFVlrdd+dsxM0F7ptPjzj6W+eXLe
	UQCeEaSOpx2oO+L3WMknIZ18jP5E6lFt00Dpd4+cTuccGvWFZHDWBMHwt1QW7/IdMRwoanPXxib
	V1/3pKqUW2AtoT/vsc/aVk0tWDGVUDjhv/aNgnY//0MolAm3m03Oy4wDY+pBbG20DKNHelVDxVA
	X4EUYU6InhzwFlYyjKy4aMOmVlXMbG72nIgZFkjLkAzNjQLZzKYX1xhNZJtKGWy8olh6HW3I1Ny
	5dgduuqQck2gWNGipqPGpymXPnEkliKO45+i3y
X-Received: by 2002:a05:7300:6ca6:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-389fc96e361mr7299597eec.29.1797232705322;
        Sun, 13 Dec 2026 23:18:25 -0800 (PST)
X-Received: by 2002:a05:7300:6ca6:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-389fc96e361mr7299554eec.29.1797232704543;
        Sun, 13 Dec 2026 23:18:24 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm23461674eec.8.2026.12.13.23.18.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:18:24 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        yuanjie.yang@oss.qualcomm.com, tingwei.zhang@oss.qualcomm.com
Subject: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Date: Mon, 14 Dec 2026 15:17:06 +0800
Message-ID: <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX3tUwSgDykoZR
 O/8+Dy3uVLqibiuiXLo9zBbKo4GI0LGZDrLCgzq83iPQuqivKoZos2EE6VqHgIb4q8wbm0UTUNX
 0Yej9zREiBESFauLo2WoL2g1E3yYh12zX2hqk2QY0t/eQTgLwooRSmHyjCYcxseUKPohoX+JHRd
 yUqmYVkWXUrsqF9HwxCoHJvfq6OxoerSxQ4AZ6PaSffjHMuMD0AM3jMH2j0VNy7Pfi+f7zs/Nqv
 +wKsEUNkUQqc+8QhdB88pcotYJInb8x/ouuePub1TMBrVYhnJauwM4Fc6Rz/c+PyioMCh7WecCS
 2KC/ZOSyiqjVG4gzXWNdAQT4uFRxeecmB5dDQgqKc56AURu4uUqSFpsoU4mLT0tGlHyczV2jB4r
 dBgD0dZcx5/aU9bS28VGLi9DMpvYyR0DZmzsT+FnzjaEWHY4utz6QGA521LB0yXQr4lIWXfHpr4
 CWseP56uGEzJN+XXSOg==
X-Proofpoint-GUID: FCO9JGQC9hKab9koEsfHNM93xfLdw5-l
X-Proofpoint-ORIG-GUID: FCO9JGQC9hKab9koEsfHNM93xfLdw5-l
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1f9842 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=RF0DpVfAOTr4-BxIoAwA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX8CoGXj1BWM7x
 KVbzY/NhaE3a0Q6z6lhoNF6sol9VyjNqFnKeR2ivCNehuSZDsw/RhhF7rDU8Et4+Xak9bh10NW3
 R6mztBYxi4PvfeRD/U1tuFThofO+DwI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140028

Add the Chrontel CH7513 eDP-to-LVDS bridge, which identifies itself
with the panel ID CHR 0x408c, to the list of known eDP panels so that it
gets the generic delays instead of the conservative defaults.

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/panel/panel-edp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 66bef06f2c5e..26c288af9ee9 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2081,6 +2081,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0A"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116WH2-M32"),
 
+	EDP_PANEL_ENTRY('C', 'H', 'R', 0x408c, &delay_200_500_e50, "CH7513"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1130, &delay_200_500_e50, "N116BGE-EB2"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1132, &delay_200_500_e80_d50, "N116BGE-EA2"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1138, &innolux_n116bca_ea1.delay, "N116BCA-EA1-RC4"),

-- 
2.43.0
