Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799859;
	b=xsiTbD15rqRXcHBFCHBcwkAZDksJ2ooF7vYfHhfiuyoysdfrk4mhiGl61f+uzES0d6bN
	 YRASIMkw/YUB3Gc8/5dP316B75h/+VGbc2AETS/VJED0rOmnFKIpnDjwNbmMzY+v2dE6n
	 I8qvgUh5xzkGFlRnM8usqOr2WrKAHehPb1AsRVtDrKa7dWF+vD6VEHQFd1L/noJzx5z3H
	 zAVZM0xvRin5ts6+RyWITdHTrlq+JyOqxTmPQhwE0q7C+Q6ZhHkxPtJl1Re3W7uLhcjnY
	 ohzJNLxUis5/utgS+d7M09FHuos0CYmm1o8ATZDWpXm20rz+H3ompf/lfBuYiADNjuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
	b=wKGwxFqgojTOTpVYDRxwl92sOuu4WrfTmvM8HzfqulXXKet3545jDx+ugrdN1hZpI0Go
	 n6FaQ5MkVthNP+xSuYRqCju/9PuHHTKja79oUjjFYlyyGmidum+ONIDKVoXl2cfmVHOvG
	 fl+0TuX8piJ0TNEvmuvbaqErGJookrufOK1WIbRVu9SCdOlrgE3/iEffW9gQR4tBx15YP
	 zgv36TR2vWGhavXSFkwHjtNGjitx/jhY9wUqC4t2O4TuAH5gCPxGnUu+KOTYm7PgZEy6p
	 +RxO7ws8dGHSuAhN8NssEA6IWBH9Cb07YGt4RgZK8qbKmRC7H0CtMpSMikdAXaT9ZDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ20i3dx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPg4DZqz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C7A606A681
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C7A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ20i3dx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPg4DZqz
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94PpiO3868418
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 07:04:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=; b=eQ20i3dxLhcKHMZk
	dMUDO4Nq7QkPmZCyGMT0dbZgLdXQjTc3JZu2YCn4ePiA36GfDEOrkvIQ+XfUie2Q
	t6vOMAumIWwGe0shx+deWH2MEPR+tQBcQDv8GeyRbkPw+eJEGDi2NI8vfe6SQqtN
	Xl/DZK6PUe3f4AL6Q2pZmr27c8061Cwc80XkpKpFPzgUVJfKNiwKDiruam4r2Ybb
	mBLh6TzAAspxBc1kloEvSwwgN5RwEAZbtRaFR6NWqf7wDLGgTStgx1fTBdVXui5H
	X2joc2+dbMm2HXtHFafg1xF0bkRhouCnbSoEXNqxu4VFNsdkuyhv4r+xQSEucrZ0
	WyAYIw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1ab0g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:04:18 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so2265095c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799857; x=1797404657; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=kPg4DZqzWM+7MUQOIcowvzKrbNgeYOwcZtzKfoOCs1bqKwRK9N2vCgWTqYQIQDb0Ud
         AIFbT3A8siNpMq17bONX1+IHtxB10d1puy1W5XFUqO+9w3BT4tbMPJl7wgUDLDNQsjG3
         nH6CW4hq5rOJTbKOfMwF8dhKJfOGNR45Ey5CtPN06ZoiGBCDe5KKdwL7w5FAnTfnZB60
         siAXrkIdUxU+V4AwbXIewo0Q6uZ0SRHN8MKTQ7/5l5Owfx/WU1fQM4991Rautttu+duu
         rLe8mBGZzjcuh3pod5lpXdxsLN5AZZ0rUTPo2k+IX1VgDus5KfBNynbqVFpq5vujpmjR
         LEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799857; x=1797404657;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=lSnXNmSCdsHgDd89Gzkzqne9KMPOIkcvr+4jI9TTdU8Tk32THZfy/AECNhY8Oxf+5e
         eKldhNeJbEdEBnxjO8czR74fHY1m0BtEn7KyU/kRwY2+HT8YoGZcYo+03b4t0jJeK8TC
         1Gy6nNXpLzL0EBNBo0rD6o5m7R16KC+grZG1KnynBwuNyJdHJqsaJRspl5DyhAwSRBO1
         kDlaklx1fiROMWHAyALJ7o3Cz/cfNr6nZhRfs8apwsRIqKY903Loo7F2zceage4132zA
         qxYjNH5WyTFO3T18xgSqbQafB1TAuols9UZgQD7VNJHEYFfxWGhCiZ2DlmAkgn2oavjP
         oKYw==
X-Forwarded-Encrypted: i=1; AL+hErGtpSyt8KwXznorGWwuL9GDiZOTCC9bnZHW1pzicZ2YqrBUoAX1CLOT4vx3ePb8NEC7XTgjDVqUwXWYNFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KC25zX6PY4kPbj6Rqcm4IK7SAPv1lt8mCXNsNGJXPhX8iWmBG
	qKJ1xJ5Mp0VoV7EO4zUHNfADmBx9DiRBGwr0eu+F8DW9TOEr9fxh5stTaNaU5ptBU4pIvCtX29j
	Ytk5QEnhCce1wGz0svdAgg2Vj+fhq1Az3SwTrri1i8NqTh42DfE9sgUo582WfJhC/iFg=
X-Gm-Gg: AZFdTZdyK9wsM4hy7e0eGZ1gwQ1Oy7VuXEAr3+MesbPxF+sInh82i0mufiSPe180naA
	M/VdCOlSKyPyE5q2XCwvksAlyN1t1fkmG/h70VnKDLnekOnhXM/01OsysqBURZrBuNQdZLJ35W4
	Vejb6Tn7VidFA902YX/E4DxRBeWh1qvZrY4DEjqkmaxgzphyeBvX0Lf4gUY86X3ddMP1AI2FKzK
	l64rsN7OaSLdzOPcYEQ4iflpci4vnOfzV/bcloZD3vrZozZ+QcRdJpFh23qVWFny/cA2K4N+IHx
	Cd9Bj4dqrUNv2j5+YkUmmhyLTUPZISQqYCkPsH7O/a5/DnttVBO9zii+zlG4NlHVo4YbtAtxo/a
	9yzbLwwOrfWh/CClUJny7QTdnjvCF0FWqm+9Hkuup5w/dUdyLzATEInrhADW8RwXfL7VJalunfb
	wuJqeO+DWJJg==
X-Received: by 2002:a05:701a:c9cb:10b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1b5fe81fe27mr1326916c88.6.1796799857245;
        Tue, 08 Dec 2026 23:04:17 -0800 (PST)
X-Received: by 2002:a05:701a:c9cb:10b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1b5fe81fe27mr1326887c88.6.1796799856626;
        Tue, 08 Dec 2026 23:04:16 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm4812425c88.1.2026.12.08.23.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:04:16 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:33:45 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: talos: Add opp-level for UFS gear
 speed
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
Message-Id: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-3-8811e1b91326@oss.qualcomm.com>
References: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
In-Reply-To: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: kXYDR0o1CiuTkwWYdRQsaEV_xHYlYfTP
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18fd72 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX2+cmzwQbezbf
 emy/vqgdOt9c76ywQex/SYEyT+aGB0dSbaPxCmUvBHBoPAg0ZTvG6LbkuWijlK/5z4Tye5JkJW0
 SOtSipDNJzCvgoxKfw8KbYt8JiFkVCcLcOfvWNQ/C2sHjrAMlcSpikqnBKO3BkGODPLGaF3varn
 u8rudZEMjbKNn8qODXth+G5fh5Fju6lHh3tJRGtO1rJbm/MEY/XdCKH9bEuVEx4pcJb7P3YtNB7
 H5OIcw2+drSEFX07zGJnfDIyAYEQJmxeD/tCqXcAbyqU+NWuH6cnlZkYGJsufTs4bQizX/N6LtK
 CxqPUbXmigz4T9Lcd+yEI8GS1Y+nkXz3S8IJ44yu+vBuyzGDj/SKtcuEc3Mc2ymQIZ9/k+jHr7V
 T8KiY4SsXyhdi2RPZ9xznAxyoNIrBb/8xt4ofmASf081hQoRwnCsOs1S92sM6iIhj2lBOUjjLky
 oPqJSm12RtjFIoJVXww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX914JkmMIb1mb
 XuFN15AvUmZDUipZXTJAUc4jjWj95v8ckNVxamY1HZHHWThy0UDxV2rTfqcSwaiVec/yeorkQ2T
 iNzqoTBaDy39+eLSKjO22KIsPDxt3R4=
X-Proofpoint-GUID: kXYDR0o1CiuTkwWYdRQsaEV_xHYlYfTP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090024

Assign the appropriate UFS HS gear speed levels to each OPP frequency
entry in the device tree, enabling proper per-frequency gear
scaling (G1 at 50MHz, G1 at 100MHz, G3 at 200MHz).

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..b9e21108637d 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1498,6 +1498,7 @@ opp-50000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <75000000>;
+					opp-level = <1>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 				};
 
@@ -1510,6 +1511,7 @@ opp-100000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <150000000>;
+					opp-level = <1>;
 					required-opps = <&rpmhpd_opp_svs>;
 				};
 
@@ -1522,6 +1524,7 @@ opp-200000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <300000000>;
+					opp-level = <3>;
 					required-opps = <&rpmhpd_opp_nom>;
 				};
 			};

-- 
2.43.0

