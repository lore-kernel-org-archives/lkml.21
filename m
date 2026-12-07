Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619652;
	b=WjhP+RyCrcz6gTon7eXrK4zw16/+Me2O8e4xfFOGUfnTb1NtzUqtWhzrVIU3KU3Rd5l8
	 0c08cqnn/FXgcdTwmbaLDVaOYTGB/goHbMnN8Aft3ihmSVWd7MaX8CM3qrSjX1vYZ8wgw
	 VZpPwwoZ4o5HYKb140RWQuAvd9RRaQ8mUYVzYvCUlkmG7GuP6g5c5wh5Un5N29PfYg3fM
	 1GHWf4bWnLZSdFZBO9r2TjPNxKiO7XVeY7afl9c7KfYI0l5sYRL9lyRWTAgeDwfJuhXGg
	 uKMlWqgNBmUNMdXdnJWCyneT1KxJrqueYJBtSfimFqacqFpUPJ3df031C+4W0QmGMCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619652;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=;
	b=H2YO7EirnE3uDoWRCPolv2wGjHUhxqm/5pTLCUxDgboX36lhBisHTpD6sjY7YeIVgbE4
	 6WPsfYergjB6woFf9NREOLcIuM3wMlDXj/qFvy2utGA+VsRP6M/NgaTDUIibvEM2f9FE0
	 wPUY6SINWAObUXVnkbU/f2heQZcy0uT6Gjzp+yqgBz2tsruUwzRZdXio39uZbrxXlbrMB
	 EPavR83lWWlPCO3Sl5IDIWU4616wg0574GRZptKQv4sQBjyuWXamqtDquI5HKLzmEto8u
	 i1/KBCJEpzRVAXa/GRUG5i8ocylKplM6wikDNgW7ARpDqFxcLwDaZe8Bbflv3ZLiN9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKKZhKm2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fDBbOQv7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3AE606A338
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3AE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKKZhKm2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fDBbOQv7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746cVx4167369
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 05:00:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=; b=AKKZhKm2yB24GLjH
	TL1pIC3UUdIZdkl+YQ+RUzcXXX8l/ZJXGjO4iZNZC9F6wG+hcoCHQa8c4aIey9hf
	V8xCWw3Ho4WX8ukoxW3abGVIzOYSwugpWrLeXt0FlBSdK+JHngt1KN7cHyaVCuhH
	/B25ZajBNUJ/MFwm/TuXKBxXPXThclm7ZP4MtS8NMppIeEM8Vugct4hox7Wr75ox
	CTk+JP3zkv4Him5m7dzBlrxH4sJ6vvD4FMqHFBfrE0OlIuL+sPqJTx4wvm0XW4hy
	oKy6Yob7RCFj0qlauVuJ3zFsR5gsMyh0rGy5CuqmtYKykyGqQIySVYILROgsrrMS
	LombFg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr5gjt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:00:50 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so4678710a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619649; x=1797224449; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=;
        b=fDBbOQv7FHc3nhTGpw8zStOth2bheNK7+s42XmOkhTFM5ERTFjnFmGgj7TA1ZVJzpl
         YXH7HFjx+YwKhq/x+G1ex+BAwJMOJTzU1piLFQ7M4ATPtKZsSOGJfqntABcFxBj83KOx
         SmZKu30UtCS3oRfPrctaVbsxCdaxyGe4caFxmiF6yRNU0OGaHcc6uARZiwjNTNzvaugX
         xG+9tEKUgUTrJK1dDcwgbpJgYNoSacrGzi56bGlqEVk4DyMxtCLrMiNwW8kjGxzCE/jm
         0Nh03Dvylk3IdH4givLTzP0F0R84RIPaJISrLGsA9LagPTcfeblfKcnD85uEhx47Sy9z
         IfVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619649; x=1797224449;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=;
        b=b3E4efVMZupLHg1DOsCkOCgjeAMH9bzPwvHGyBfpE+JG4gs78HGNipq2i2afZXEWRF
         CHShOlDJZS435xs8b1l+5/N4CocG+wSK5o6dHREACgqyQCHtEQjDRMxBzuHgVCw+h8fq
         V625bXyRUTe4Jm5VNeUkG8OC2hftjKvu7A+5g50jb6uCddRCnKWYgSPHESbf7kwJWGLX
         dhjqXWB9/rmJcUHsEOJ3FczZSXHyBKPgroOPzQo1i20Oar+WJLV53UWISfvDRI57VHZm
         JAf67qo5HZqCoCOQgEb7SL3w6kbCagairWRiRxa5/NBJkFO/y0SvJ3CILgmct58wZJpI
         NZ+g==
X-Forwarded-Encrypted: i=1; AL+hErFUp46kTO8ZEocwYtw9Rqv2qnYKO/mkt8fG/lZ7enRL9bW6fLLfPYRIUpPzluDluxqUCwkqu8Da3ppT8bA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa+bCqouqg/iOW/t9lBYpMTEB8JYwFJauyw8nCAhNDR2M+TDoY
	6vPzS3H2DJVf3OBfDAuOiwtmmknDPPcisLB6/2UcAWnNGbeYZiyjo0fBoqflogjaXFRF/4jBINl
	E3/npdcfJg6542stWSaBOSrNZ4l02QgxfjISpTjlVvtvlCIhDz0/B3qqOFRbc+NyP8tU=
X-Gm-Gg: AZFdTZeKwl35gwsB3NuZ9od7OOzzxxUCX5Iq2CXOxBZd8Ny7ljCoGVtMKIx35Er33t0
	ngVCERFOxeJDK4d8w24X5zw5h+tpcErbzMvXu1UNzq2vsEiYO4m/b5zaLAnxMrbtvl1zjPndhKw
	uU8xtcsyvnl2Rv1+b1EbhI1kaad5ZV8renczimQw4ENUJC/Y8C3+K14AT0+4ADnaUfI6aAHLIIG
	Bfzg6+ssAWwALPZ4xOsZ+Hd4Q8CjtWsUFdZY+7ss7phkHndOeaRm3aJWkbxzHiwjS2Q0RqdH/3B
	DU0Eht/6KWheMffHVv7JFSU+UR9yf8n9QJrQesbhuqibP/4jV0efBVnK5hdEYfk7wCWBADTN7Pr
	jYeARLFIUiKXzY5w6nBND4xb7dVJo1RDprOJgFfGEslGW6ZzBKoWuDA8MlSsOcRUpGy4tkBDpPA
	4EH29EELWFir2SeNGnkTGEScZ+5eRk
X-Received: by 2002:a17:90b:3d88:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b5e046a36cmr8218283a91.0.1796619648800;
        Sun, 06 Dec 2026 21:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:3d88:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b5e046a36cmr8218230a91.0.1796619648309;
        Sun, 06 Dec 2026 21:00:48 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168ca65bsm6563317a91.4.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:21 +0100
Subject: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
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
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2365;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=zYRubnAELMYozriy8q4RaJAMtYOu9v/VXSi2ZIOht3g=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1sNQGm8UCa42CcgGGfdEGzpEHYrLGxV0CHl
 /Cn7k/gXDyJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9bAAKCRDBN2bmhouD
 1y1lD/0cOBiBFls1tYQRWHKqcAOjmm0y+YvDVTHWahxjVrm/Aroaj5V5PZsV9Sw0QjQMpAvPEXW
 AGyZ3DLbFdVW8MGQ9/ManHCsV+6ecvG+T0CfElzID0v37jhTxIS983vFqf9ITyJF/6l9ozgfpt4
 Z0js8I5XaJ8S3B3OZ6+fWC2VY4bpfqES+WyG44yK07TOf5pl+eOiAcAt3FaYp+qhWnW5jjbTkhe
 wO1sdkLxAdHMueKmQbMNDJxK+Iz/3xeStJ7yYhh5NWriacnVJcp4Uee0s7O7AuWIentJMNP1kKM
 uuBIb5ZY8or33aF+OeZAgaQKBlb0u16C2gOnMw3WJAtfc81SnJZROXFpofUNsNqQI7sWGpbg6bp
 UkYaH4U9uieKq4iW1en5ep0r6ZkO9csQEmYwThTPYop6S/cT0S07YRI3a2ZXWBrKZ8vxlt2WJHp
 EOLNofFRh6HE7xwZqY/htLMuUNs9ajJ6lrXWYzaQYPzOcqEXAJomK93dzkSAD/PwXHjdVxEcTxQ
 jXPU/OWgbWfdWrFcQStqtIP4Tm8V32osvnS4jrclRy0ACw8X8wOXxBiVcyk0IqybO7gFPK4JS7F
 PS78tacvlABYLCf7edbcZZJw/JrmvgGxITsgR7ZczW6iym8LMTDaQlK0vl4lFhJ7WxGrfAI8QjK
 HJFH08FvJUm5kAQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-ORIG-GUID: 9CBs_jRzYequDx4ZMOciJ6Zjito1pESj
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b163d82 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=okbY6iKQDyIq8oE6p24A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX2B2kK8145Gn2
 EDe9cycVgCx4bC7021IvzozYKMMUN77RCP+vgygMsN/5RlT/WruXSpAD9ELkp5glBy0N/m2i9ar
 2rj7S+AC+TRa8UXqjgrtfmgy3lMUIhqWqgy7N5k+cCU2VfHeqzmY8M1KW9WVNcnbBZ+uCABtZal
 yaoudDg+USuWJveTjulsu/a2T5arO+I42UY4L4GUF7pLejSVjJrQOfHm+Zu3cy6YE1l8MQ2cs8f
 2FuVsFd6+oqA3ng+bPBcQ49zP9vO/u+XHkbTpIRHX/oNMJD3VUczHwR8v/IBdmKnuC/BN5/58ss
 tJc0U3CuxWp0vO1KKq9VOR+/33nEj8pwyYgoQLwpNL33rVHMKZP/k4KvcrSRCX+bpiNquUb4wCV
 RN2ktecibHIqX/7lb9WQ1tLqCDxijJX6rGcqUOD0Ps9DzHJzRf3MKCbte6KwXjBcGtoi7SXEphD
 JU8EREUwgcIaxN4vIMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX/DaguwwB5Jvt
 NqeMYKEBz3tAqOWhogTmJVJvZK0J0nl2ea8T9NmHP/MfrhcdRxaOaRuU7OlzMNYN0sAylujVx2p
 ojGvPd+qkp30irTuOEvRvqKdFTr7NMM=
X-Proofpoint-GUID: 9CBs_jRzYequDx4ZMOciJ6Zjito1pESj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

Allow scaling the domain rails with PM OPP, which uses the pixclock
("extp").  This allows proper votes depending on requested HDMI pixel
rate.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.c        | 12 ++++++++++++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 10 +++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 6c41d064b440..ca3966b17a53 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
@@ -366,6 +366,18 @@ static int msm_hdmi_dev_probe(struct platform_device *pdev)
 		goto err_put_bridge;
 	}
 
+	if (hdmi->extp_clk) {
+		ret = devm_pm_opp_set_clkname(dev, "extp");
+		if (ret)
+			goto err_put_bridge;
+	}
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret && ret != -ENODEV) {
+		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
+		goto err_put_bridge;
+	}
+
 	if (!hdmi->hpd_gpiod)
 		DBG("failed to get HPD gpio");
 
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index 760d4721b201..655ca0598eea 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/pm_opp.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_edid.h>
 #include <drm/display/drm_hdmi_helper.h>
@@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
-		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
+
+		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
 		if (ret)
-			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
+			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
 
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
@@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 
-	if (hdmi->extp_clk)
+	if (hdmi->extp_clk) {
 		clk_disable_unprepare(hdmi->extp_clk);
+		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
+	}
 }
 
 #define AVI_IFRAME_LINE_NUMBER 1

-- 
2.53.0

