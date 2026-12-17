Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479829;
	b=fjKFI9I3cVrIqZD+UqKgJI28B0/Da183lWHx2zHbnRKRn3pOQAyUUxerUmcuNg8WDi5a
	 nYDIUwnvEvV6CPl9m/i0lY3v64T7Up/ZS+FHNxnNPo4XatUH5CEBwE130CNOH9UkJT7eM
	 K04xqgGzIaUsTvsS2QDnQf6qWr1fD7MfeZoNreBcefE+lIy/CJD4KL1klRbEaY2pHv0UG
	 jDNHxxOm1M+bpMMIShJimYJCPziS9wQ/GQFJex+eFY6A944ojUBYkpddkl1n5K8VzUlq2
	 SvYE9MWe/pVK2DeBMph1wFmDDsrYCeOdG001b6/QQFdFptrl2yENRobpeiusUQ7/xUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=;
	b=ORxNvuVh62rZnDSSe4e+STM9268SCXD6QUFDAP1eENX1uOMOCh8wHxcaAbFx3tFlJUm4
	 ZUPMTA9kRPiW32Dlpq6/Yz8O1aJkFFF0mYMvW3/fAaEvNZWRvzR14TUDCCzAm9dH13U8t
	 GZo/vEFrvDTW+JC4V/7/sRDqWRj/HFcpWTKwiShkLA90Mw6qMrKQNnrlSYkDKelSaqs+S
	 G07x/6RIbc6OeiePH9+vT6Q7OMRw3Gxu1h9fmWMAnsku6gCCMzW1T/RZPp1hNX804iwlb
	 h1gTyQqGCcceYICV6l3+H1PulI6+hAsqAhxHBsET3dTCyRi68s9ajYY16M0FAyzDakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgFd55dd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1YI7Ktw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FF4606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FF4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgFd55dd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1YI7Ktw
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b4om264584
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:57:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=; b=kgFd55dd+DdW1KXT
	emxRzW7ACp5yATUls05R7oqsPoNpraMUv3FocuW+6yt4eC5J8QSLfzrapPZGk1VV
	kLzG8CI2lcNLxHYS4dpjPKtmrr0H+6rRkj1CXcPkSeGTg5BKnvMh6/ZSulTeGbzm
	zUZ7zM/zL2XE/JPoJrlPQCV4uYmc1T/JOxNAP5PibpSQxXcRj6cs/yetq/qjswDm
	cxB4uPT2k+A6kQytrHSyeTaZCVfv/l7oSHNNNHH8702L08UkmS8SpfTOyy8tAs5i
	uLUHz/yBTNgbT9zbGdoNN+LAc0EQfMW/ORAho53NRfZoIi1E6Tk2ts5zCl6/vmzO
	tibVOg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cu37v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:57:08 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e052d513b9so244452b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479828; x=1798084628; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=;
        b=N1YI7KtwJxjZWlhnCfSNrWDD0I9VRRsV7WyklSV/8JodCbDFyoLYzE7755uGT7moMu
         gjE5dKrUO3FZFQUB4l5UpuRQwHmDT/uuhsHqpC6iMhoBLtji9D/vdNpZua2QYoxmFjWC
         G6vNMY/uTBIKHuOSi+f5mlSs/RJF6Tn/71cvvT2nNhEI+iIlKUo+E2fS85fq8UFFMCZy
         GJtt1ERneSglbDpt33YWduntIW1c1nrA8TznLQGmtxtmoviUdhVididHvP0b5CvAjn1Z
         ELwqFUIXepLxSYp+ck21uDB/96ABJ76xpBLsYJQalOjj2CUUWpdkW0U26ds9i/Bn3VcN
         ZvIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479828; x=1798084628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=;
        b=nuhHqobCbIc2anyye1JeOkMtuwSV0JeRq51XUEv0xCFU407CGZK8apjUGHw9SgFyhb
         tqFYqizetGLXVUtMJp+J4Jizcbd9p5xwtBwzqjC2p4D8h3wRY5NIVCzRSTS7TA58EbXv
         YbcbAYhOrmpPctEVuQgEuNGTndLylq9KFlKCGMOsfOnfSqocYo3WGijmwdnvpf8NrmBa
         s1Jn5DVKSnZaX1S6lMGoK82zB8wyMQpAdsVsu7TU9ld4brBnFNekEVkWthiU0IZX4uDk
         XTuDd5nFZnh6vYK4bNW4jN5aNUA/T8zOhGXfj5NJmDeAMvhzog79wr2dVyen4+05oytC
         NzcA==
X-Forwarded-Encrypted: i=1; AL+hErFQPaYQeeeO085LF8CrmKV4RGT0Egaoip/OUIYisIcCzmYOJD7HKlAGtDlIHoIeDqoqbK0GtksvnlWtWK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4Syj6VjlOJPIHmcSIfUKUD3Uhi4Rq+sMqRWcnOP7l5c0FLq2J
	uqiEjnPuD0eIN7QKP14u1Jtm9BD20IPnwilzAFQ1a9Bq4LOBg3c6p0bzNVASb184W3J7812A6yq
	9r+PVZi5of9QzTXcA+3cVKsyY5hBil3gBpbsQoBnNxt0SodMPS/QSGR5wA/f/HTooxqM=
X-Gm-Gg: AZFdTZf13IADs8+U7i7QpWhQXQ35s+GJK0q5orXkGJqjpZTo12Yqo8AL0hVnhbVg+eC
	9d7SFDonmUFMRNANib5llBZTreTaD/L5EhqbrK82bv/zd9kKc02IjANFl4fAezD/KSu5pAbflTD
	i/kr8dafZpmR9UsXS2mQc/jim/SyqTb1UDbRTWi0K7jpueM7v0gw/dnD5sRMrcz1u+xb0a0aixh
	7eWfofYhy8aiPvCikRiwl0iOTyj+6Mb/7pikIwrK55sUNu/g+uTkV6UbV29W8GsOVRGO+nNSH/E
	PWOs1Ga+R286q/MwzApwsR7ztVRfRIQn3l7mTAUCOVLoIoM9NTFvOBuKXbqUTHZK2mFH/TLsM/c
	SibnzMrDhfs0brVozsodCoV4GCFDzwnMyh4pr8g/ZTAmBabkPdP9WKGFV1hQ8tp5I0Wy7zIJJwc
	vO/TYUh87J
X-Received: by 2002:a05:6a00:988:b0:8dc:8857:49d5 with SMTP id d2e1a72fcca58-8f20ff3d54bmr366652b3a.14.1797479828035;
        Wed, 16 Dec 2026 19:57:08 -0800 (PST)
X-Received: by 2002:a05:6a00:988:b0:8dc:8857:49d5 with SMTP id d2e1a72fcca58-8f20ff3d54bmr366636b3a.14.1797479827599;
        Wed, 16 Dec 2026 19:57:07 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:07 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:10 +0530
Subject: [PATCH 08/12] clk: qcom: gxclkctl-kaanapali: Add support for Seca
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
Message-Id: <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b235d94 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=JNwPRTsG3bbizOLTzEAA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX+yKTasOFRa7f
 9kA1nC200Vw6arDhj1eJ+Tn/5otLFrbbU0quc2ZkPX6YwZvrlvw+qXeaBSI+yZtDE6UDeZDUUcQ
 bz7CjPDGeagMBGzoqYZi5d439abIieo=
X-Proofpoint-ORIG-GUID: kxJ8rULg5zfd9poA5Cefw1g8kNwsr0K5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX0ZFWHxmpl/Ey
 aMVctIwK2d8EAwuwRZFHY77l3BXxxd5G4ONn34/doeg/P+eq8O+81zFp67MawKx/9UL4HaBHEfO
 mqV223nV5WtSI1BfMDj6DKVJuvfhtmBG5WSfntS491Bd0y/9EQuMbdZv+37C0KewduwvowglFdM
 uBDjJqO42ORGaYSGrPCPbrxTSFwzYzrjalogiGdi5jHDitnkCsJI7E7NbR4AB0lZoC+ynKREWrx
 9Xp98gXeQclJfmc2yIF7112WcCgXcgb1lWwFwFlXD1h/75oo+eHUxjwBbVmwvxRylRxjblGCKy1
 82zHKvHhX3YiyCp7U3cdSASZGKcSyAxzgo4gSjzK4OFLusgLRURIL6iQpDG1NH5qOAbgBBr3aGI
 HKfzAvdDoUgHtepN+2DZH9ofdUBX6ZWa4K9abfMxiiFu9ASfvfk9BcZJUUI+p1TxAQ3ZuoJ8TS0
 u+YLJEhuvy5arecX/NA==
X-Proofpoint-GUID: kxJ8rULg5zfd9poA5Cefw1g8kNwsr0K5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170015

The graphics GX power domain controller on the Qualcomm Seca SoC is
register compatible with the Kaanapali GX power domain controller and
exposes only the GX GDSC, with no SoC-specific differences. Add the
Seca compatible to the match table so the shared driver binds to it.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/clk/qcom/gxclkctl-kaanapali.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/gxclkctl-kaanapali.c b/drivers/clk/qcom/gxclkctl-kaanapali.c
index 8b71dc66ebbd6d1b5fc238cce28dc0fc109bcb9d..6d9813ccdedb791c1737ff035855b1bbf029bf91 100644
--- a/drivers/clk/qcom/gxclkctl-kaanapali.c
+++ b/drivers/clk/qcom/gxclkctl-kaanapali.c
@@ -55,6 +55,7 @@ static const struct of_device_id gx_clkctl_kaanapali_match_table[] = {
 	{ .compatible = "qcom,glymur-gxclkctl" },
 	{ .compatible = "qcom,kaanapali-gxclkctl" },
 	{ .compatible = "qcom,milos-gxclkctl" },
+	{ .compatible = "qcom,seca-gxclkctl" },
 	{ .compatible = "qcom,sm8750-gxclkctl" },
 	{ }
 };

-- 
2.34.1

