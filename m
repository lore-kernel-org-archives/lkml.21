Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011133;
	b=BvJZsDw67kIHiXIKV6a9Y0zdlfhOPZWF+JkC5yQDj9BiXu7X44nwzOQbyDpA7GfgbMT/
	 sud+GSl+agK2gMpQDlBxwjdTIkwZuqNlHYmZh4r0GnVpW02I1Fr3ry64N7EsPePX4kBLv
	 Ee3MQttjWknqkr3URMeYt6cgn9t3p/PSOBpkffxb9Zwd1Fn85hHuatfJ0H1zgr3ukB7q9
	 HH6Sr81NyOiR5cG2AhDWwCJCm9s2F2mG9PzRrxjdPcSiASE5WpNS+2z214I2A1JEjFA5w
	 +G/JI8uRrIaZy6t+jdJKSaNpgoVAzZn43o6a2h2nHYgSMtSuwrcglvPaFicn9Is1L1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j1Q4FafTKy06Ya1gWyGXIyhXwwh45lF5JCZxVkshjjs=;
	b=QlpAe4ZS7AfAM+xL/j6Du9UimerLKXjlc1zNMLO+DxZrvigfEkBcbe4yqcAGxGnrtnpA
	 YiE/AA6HoYUlgaS4jl9dRt9iznKoU220WEn1UruZzpFWisjWAmK8V3KPl1uylVikk2b25
	 CK5uSUrm5f+0ljatftYLDODehtvaFkIj2z2lkLYM14ag5wLP6N4Lrdwz113JyYj4xi/4W
	 GN5Lid/vdK6Xl5SsbfiHSDQU2h8c3ssV8yJN1WJSC7V9Ivg0HTjtOj9nFsT4SYz90pIoW
	 Bqs7p2rUaQUyAoOh1wukWWvZBDLxs0JeZrzu3wxOT7hTaFzFmI3/Xp5VHQamSciqG2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfT6slWW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJhHGOgF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0155C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0155C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfT6slWW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJhHGOgF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4TvK2013874
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:45:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j1Q4FafTKy06Ya1gWyGXIyhXwwh45lF5JCZxVkshjjs=; b=YfT6slWWwD6Orv+5
	Y830O65IacNn2xkQntu3iqApxgg1ktrj6Hn/L9x+wwgmRU0FDJefdOCol//E5CAl
	+1elURPHi32PAU0eePi1OGm8LK0n5aYGT6XiB4Bh4e34DsVec5r21ACMzGerMT7Y
	ZGrLHjO9LAMmQPvyuoe9AMB1iLEGtiUY0fCJXxDlMT6/SczxrRNaCZhLgv3oz5g6
	Pcod2yHftWiDpVOq6f24a/uYDec/BY3d/+RrPF9275LpM+I+D37/Dguo0mvqYFyc
	uyqNTixek1bmipPytCdG1zQcQcM356kYQ2Dne2L6VeKQlnyd9p5gu7uKpkea1Ezk
	iVl6Hg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nr68b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:45:31 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1135082a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011131; x=1797615931; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1Q4FafTKy06Ya1gWyGXIyhXwwh45lF5JCZxVkshjjs=;
        b=PJhHGOgFkD4sWVClbmLNIdHiLvGhgOzKlW9+dGAyr5GoALbFJ8hyTEMlpdItwPXcbf
         eLVZPvbT+jrSX4e34LnSYdvg3JnDxhDvcSAjzncdTdEoSoNI99pMOlfYNnUE5vb3vU2a
         yBSAUvYwT13/w6aJeUwE+NYJEvtYSffh3kE3mGBLKKg17woQIROqWoa8Kg6jZr7L0J40
         ROEDjbgvzvSoiUfuk7x6G+f391xxSGuyCBbm0mGKUtwtitpHuMjvO6nt0tQra5Iwgru9
         A4iS6dvtn5k9MA7iLXG/w53pGVte66GgFXEI8Bso7CVOeO2UmxjDKRmDAjFEIdf1QNkZ
         2VCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011131; x=1797615931;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1Q4FafTKy06Ya1gWyGXIyhXwwh45lF5JCZxVkshjjs=;
        b=m/Tu7Zg3r+Ju6amNYAAc0Ov2Js1/KDNh1s6nFyY3lt6M/uyNObUeq3b865ym6Lu0Y8
         Zjx2oYZAgoLw1rLEhzs3KdTdEMawYOq60bja9miwR8iFQZtPxqG7NgYumRk8WTFgM+Hw
         rg0hZRAUnGKMuFyg9+oGyPeo+YNufaLBsNeF2aVtINfXMWrblMfk5ypqEPr+5tWXtvrg
         7UaH0qNyxwm+xEco7L96QO1ieQ98qkI5DPeCnMYd2kNIBLNlM0lgJ4WBS2s0wAFT8vJ/
         43B2dHetAyW7gAtF4c+/4GuS+bg1FSssvJAOKvtwhYZnvP7zsAYTCrsNNXIdM0Z1TPpP
         rLGg==
X-Forwarded-Encrypted: i=1; AL+hErH4hgl08cqVWgFK5yMd56zz+VXPhDYJybBek8yF/e/N967yQOdrE2YY4tOpZkTTvpq4UgQ8sihUwEJbuWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0SYu9KtqE5dkfPm5fcNC09Or4ZPPLd0epQy9gLuZO30aF7QBc
	t+EQzfPc8LAoiXW9hKJv2c3PBeDyWAbrMADbh78UhNXyZDFt/qURgbgLNVzeoh+K6cN6MRIDCzF
	TY9wbckqlW8Hj7mv2JPVCjlvDcWG11Ek4cSNecMapLDuWsGqIYPPHkUGIHahJBXjgNrA=
X-Gm-Gg: AZFdTZfiv6lac5pvQqiVNdsVVZDRJUVxAL1bFxDsFQu6LZFQvpDSEZMYFiJIH32cBb4
	Qh4D7gScpRSv/PAVxONisIzi/IE/NfhrZFgGgDgismZeI4I02hOXhQe6+9si90is3law0qJ9eTM
	hRvPAUnaJxJMbCQffqlWjpacHYi5x6nqZdHhQlc+Yk81u1IoFFCaM3rsCfSSrvbPkDGqxwxhev/
	P2uX6pJBA5d81smp8pj3wnSZ68JA71pec7utaDbjPkqUoeJKBYzC8ON5gZJT4jk6ElYM3czauiL
	8pnuHU5bLQBw9kpMnhQ7VCgUsMX8SPc0NXk7akJIcYxW6R5xokCq1ScW35cb1xpAWOqUWR5fJdM
	IS+BcjE6vJ/BPqqTVNhEgVi2J8XHmO8L9KowZzX8oL4mCR6vt3LcSMEFlqgVOExxWr8d8spgT4Q
	ae5nVhHkc=
X-Received: by 2002:a17:90b:258d:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ba87434cmr3105062a91.57.1797011130837;
        Fri, 11 Dec 2026 09:45:30 -0800 (PST)
X-Received: by 2002:a17:90b:258d:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ba87434cmr3105043a91.57.1797011130230;
        Fri, 11 Dec 2026 09:45:30 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:29 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:36 +0530
Subject: [PATCH v4 8/8] i2c: qcom-geni: Use geni_se_set_rate() for setting
 source clock frequency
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-8-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3289;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=8XeEyiAwiyim2D+fKnQiFceqAoLrG5Ys7wjfM9YSJCI=;
 b=K6Xx+HfHAKcuWSnTXuKDIg6ZPXszkhArNHrNHuj88qjmj57XBWnoJd6NQR9S/nQauis8p6wWG
 cOP0GEFeUBHDzM8+RTKkAtVMVuHhJnPssKr7io1sso8vXywlzqF5Mmx
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX5y+SWH8LaHUV
 B1FzEKAamKp4Yrb6pNbCm8UZu2AD2NJNfxMb3TBylAcotok5LT3XXKdsM5npjkUDtBGaP9FtUrk
 yB7Y9Vn1sQKBx7qLGRfG6ungXYyxjSk=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c36bb cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=V8jFpX-JU2fdHFI84kkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: l1XuQUYzq4kypEoEZi0325kokJeQuvff
X-Proofpoint-ORIG-GUID: l1XuQUYzq4kypEoEZi0325kokJeQuvff
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXzH785wxOY0MX
 0DwJZbIKZNUYrhIT0UPTNDaSuKs76n4nkKPLpem+YO118w3qa15obAnYDnFW3b253z2w9M/S7c4
 Tnzm1q8IgcwnLxs6IFrqNEMfsNcKNQQCMPNXLQvHka00HjkugSXzfPv//xtANRgw8c1PIAoTgiR
 nuDZu5SMd14C58H1d2JAA5Y6nuFhWSvj+sDN9ESRTZn2tY7k3ZNXgSQA+u1fZuEUG2lDehbLFum
 o/rLq/RdsOE18EjSknZyXG7DbZdAm5Omhio5XrtPxroJlePzt94Vi+dVNhuq2FkS2qufNPI38rz
 FfpXirEoY5tN9AtTQ4v+kbIKxyGP/IIT+DCwY9ClqD/GcjZEacd0Xui9yBJp9Wbd+qL6OBnw/C/
 uFGcjv5mv8TkdyT+Mw0hIc6iko4Sros2HBrYAugNzaIR03P7gUtJdXRufv8cWR0ZZ6xbiDwQuLT
 4IYHnTHEW3qIlqBFf0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

GENI resource management may be handled either through the Linux clock
framework or a firmware-managed performance domain. Source clock
programming currently depends on platform-specific callbacks.

Use geni_se_set_rate() for source clock programming and perform the
source clock configuration from qcom_geni_i2c_conf(), allowing the GENI
core to abstract the underlying resource-management mechanism from the
I2C driver. This removes the need for platform-specific rate-setting
callbacks and enables a common code path across all GENI I2C platforms.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-geni.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-qcom-geni.c
index 63a97fac757c..1f0deed4133c 100644
--- a/drivers/i2c/busses/i2c-qcom-geni.c
+++ b/drivers/i2c/busses/i2c-qcom-geni.c
@@ -16,7 +16,6 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
-#include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
 #include <linux/soc/qcom/geni-se.h>
 #include <linux/spinlock.h>
@@ -252,14 +251,14 @@ static int geni_i2c_clk_map_idx(struct geni_i2c_dev *gi2c)
 	return -EINVAL;
 }
 
-static int qcom_geni_i2c_conf(struct geni_se *se, unsigned long freq)
+static int qcom_geni_i2c_conf(struct geni_se *se)
 {
 	struct geni_i2c_dev *gi2c = dev_get_drvdata(se->dev);
 	const struct geni_i2c_clk_fld *itr = gi2c->clk_fld;
 	u32 val;
 	int ret;
 
-	ret = dev_pm_opp_set_rate(se->dev, gi2c->src_freq);
+	ret = geni_se_set_rate(&gi2c->se, gi2c->src_freq);
 	if (ret)
 		return ret;
 
@@ -1046,7 +1045,7 @@ static int geni_i2c_xfer(struct i2c_adapter *adap,
 		return ret;
 	}
 
-	ret = gi2c->dev_data->set_rate(&gi2c->se, gi2c->clk_freq_out);
+	ret = qcom_geni_i2c_conf(&gi2c->se);
 	if (ret)
 		goto out_pm;
 
@@ -1288,7 +1287,7 @@ static int geni_i2c_runtime_suspend(struct device *dev)
 		}
 	}
 
-	return dev_pm_opp_set_rate(dev, 0);
+	return geni_se_set_rate(&gi2c->se, 0);
 }
 
 static int geni_i2c_runtime_resume(struct device *dev)
@@ -1303,7 +1302,7 @@ static int geni_i2c_runtime_resume(struct device *dev)
 	}
 
 	if (gi2c->src_freq) {
-		ret = dev_pm_opp_set_rate(dev, gi2c->src_freq);
+		ret = geni_se_set_rate(&gi2c->se, gi2c->src_freq);
 		if (ret)
 			return ret;
 	}
@@ -1349,7 +1348,6 @@ static const struct dev_pm_ops geni_i2c_pm_ops = {
 
 static const struct geni_i2c_desc geni_i2c = {
 	.resources_init = geni_se_resources_init,
-	.set_rate = qcom_geni_i2c_conf,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
@@ -1358,14 +1356,12 @@ static const struct geni_i2c_desc i2c_master_hub = {
 	.no_dma_support = true,
 	.tx_fifo_depth = 16,
 	.resources_init = geni_se_resources_init,
-	.set_rate = qcom_geni_i2c_conf,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
 
 static const struct geni_i2c_desc sa8255p_geni_i2c = {
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_opp,
 };
 
 #ifdef CONFIG_ACPI

-- 
2.34.1

