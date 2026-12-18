Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579873;
	b=w1qrgntc3rLNsANuvzy4bMKUeBYqnICyuZ+QI5DdQilDv5OV4bs6UcRaa5TEIQ5t55ZD
	 kwKafxWQ9/z8cvSjpTzKh8/tnzZF3gzGpMO1fAr/m9wduq35EGSvRcAYgb3FxbVkiGw6J
	 +hlWDHcP/SVQEVASzfctDZgljAbgpGWrCuW9eVKujURhsOBSG2L21SuCWtcd0Fp7wTurp
	 ltda39cPQ7rMFGUOtyBsEKVHK/rtQafaq20tn3G2GYeH2AdapOzcope5tSJNqee6O5zBn
	 2SADLk2h2U8b35XiIA+7k8D1Re5qzYAY8MgDDfVBmCo7F/wrq5w8CFv1ZQR6RzAug4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579873;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=I7Lma3QDf+yJ3fXIZQUWLxr1nZ9Mb9caYgDGULshrN0=;
	b=xsgkIHnrGTrAwgEJHKIbAXs/6kfrxhTImRzQ+JCA03hs0Y9O6TLerETLNDwqDvQ72OCG
	 f+jfVFB5j31FR8AYORj74ESF6MnLOmUh7R+vbDd5VygKcUKpDxYWMqhmyp9qK6hK83Dpr
	 jmVk1t3VtrgcLO0WJTBb9r+rwc04ZdckJGoLJy4G2YQ6SP/ZHf9eRi1t8kjBCHuGNxFjo
	 ORgR3BGEv2t9C1UvAQ9tZsD6GgDbqU4SnWvE8elgJLV7lgiL+jixqb1eMI+EVGrbXQW8r
	 vEqovPflJnc6gNm0JWyERUySwNHY9jgbhqPmgUQhI70aQrhbuzu0T/qMBti7HnF29Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciE5b5y0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJEMoVEc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C11F606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C11F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciE5b5y0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJEMoVEc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PrHg1844128
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:44:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=I7Lma3QDf+yJ3fXIZQUWLx
	r1nZ9Mb9caYgDGULshrN0=; b=ciE5b5y0BTtwIByJYQyfAXH8lxdnddLNCjLpYq
	RV7h7F3Vb52OBvHwECrgvYDON2LsVBcuFarOx2d+GhLi+cnWN6MizA2Y3p3XELJQ
	ksTDJfr5vnOrezON9fLdN+vK3Vkerl/IlxYsZOp3WkfCVVLiGu5YUsY7iGyiQ+4R
	hwfZIecRCJlECjigTG2MFLpScm1lKL4F5wmj4RCy7yi2/Urelo/c15AW/puucDhL
	A3DN+5y//VZaD6fS75XVqKs5lMCeV+n07OHPFl1uCDlHiZK3KeJuDSbOJutwGmjg
	6jsyAUASPTL79zwQI0zkZuzOHbuWQbAQQ1WqHzFOrr1h0kbQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0a9n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:44:31 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f08491d837so11670635ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579870; x=1798184670; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I7Lma3QDf+yJ3fXIZQUWLxr1nZ9Mb9caYgDGULshrN0=;
        b=EJEMoVEcsmp+WKzK56ohZQoSdoedCInN9ct0S48GyQ7xg1alCpswvD9bgUqOaDbUmu
         pHcRDUjBXpzKaIPDZS0q4uTwhlIMfPkSWb36uigeR7ZFlm2kotOhumpHXcywkbcFtNjH
         a3966XuS+b1RjxZwxsBwVBBDo8Spq5k0qjk/mXpjzbQipYUgFz0RkNhcPLGkqsv6+Oxv
         Am14p1w53a/03zfsuTaxk3/FsoQROnYckM6Bh5wuHj3RjI9cTgpeEMofZnHAm1y5OZ4U
         xZuvW+gXZ5krPsEFLoIPHLb6/Ek3xyX4XW2VyrewNkBJLeBnqNN84a2cpxefQuZqP8qD
         43TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579870; x=1798184670;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I7Lma3QDf+yJ3fXIZQUWLxr1nZ9Mb9caYgDGULshrN0=;
        b=q+QodQYQBGuyPEpKRRHvrAzr7jbs4BEGbeVpNJTJelwdLzfp2z0VCPawue5WLWmOpM
         oRati+Mos/XIzURgHUg9d+dH4E44ceGQZMXGYuHk7HhvI949ZGjz29Jd3z9n8WnmHg2a
         Y1sXcYKDo+636cs1FTFPVoK3rzUIH4XuUmuZF3NrssFSAB36vRK3DwuL/q+rZp6eN1+U
         0ik5IxYbGzjpN/kfip1fvAhDicgzISwazGvGBnj9QllYPJ5T1pkA4pnDxuNG40PBX0r2
         Kb9qD1NoSpDJRTIt04JJr8AmWyo07wGrq9Mpg4fsMxcEGRWv69T6tr1cShYj06I/xy78
         ZBVA==
X-Forwarded-Encrypted: i=1; AL+hErEcDCmALuxBMkGxpa3ax04Y5QpRfX1GA7Gqw3DB3iPXSnJWtwt0yRlp2jhBZ2u5s/qrTGTN8lW99lXtlic=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdef1bo7J3NpwChXPjD1I+KKUXtQ40s8JBJEtAA7zgT1Y/gWND
	TsACQwz0h04aQQ51fx09fxiwM5csghokUb/U5lgz6AOr1/Y7KHHXK2L8h1CnGkfo58q2bH1AoaH
	u7daUMUVo/mbnEPpxHP8hDM3rHA/5xNq7bbwAQGgDMtzELvSVEBXDRlgOemWUd2ce4IU=
X-Gm-Gg: AZFdTZdzojM3djqem0JHiuK63COGFPBNQvvr892CY6XnEb3L9Wqoa/qs1s/mjNVNX34
	HqyNSyLVJ/HYWG48wwkE/jN42y15v3ERkEzqfFFuEKtw7+0njdFHo3En4oLo/qiZYNbf0O4gvqh
	7x4LScDJHsm3C+6MuHHF0cfkmLY/HkSrlhvxqer7KDgtiSOZAnJ8lrCEJbUDDWJYhq8dmWe+HfW
	2K4pnLgfEZ0jPtg+eqsn1ZrMGrcQJVLFgSmj7izU4mZjWfjxFQWv01UNy1OimnE5woAt5iI9xGV
	MRLiDdT96Ghter3eBP53HIxifj55P8Mu8/0nyLXNZ+CI/Gos9qvs+xa5diw2k8QHMSsyKDKk8bM
	JXkA6dLUUzOvlKqXdC4LYLsLdlsokZEV13+X6PQkDJmwpkR775N3WqLvH8aZCqULWGMKXrrgmKD
	GesjpNyxTh8SJsWeBL
X-Received: by 2002:a17:902:f64f:b0:2f5:35cd:fd29 with SMTP id d9443c01a7336-2f56b44dfc1mr12850515ad.5.1797579870408;
        Thu, 17 Dec 2026 23:44:30 -0800 (PST)
X-Received: by 2002:a17:902:f64f:b0:2f5:35cd:fd29 with SMTP id d9443c01a7336-2f56b44dfc1mr12850415ad.5.1797579869910;
        Thu, 17 Dec 2026 23:44:29 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:29 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Subject: [PATCH 0/3] phy: qcom: sgmii-eth-scmi: SA8797P SerDes support
Date: Fri, 18 Dec 2026 15:43:50 +0800
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADfkJGsC/yXMwQ6CMBCE4Vche3aTthJRX8VwgHWKa1LArhoSw
 rtb9TLJd5h/JUNWGJ2rlTLeajqNBX5Xkdy6cQDrtZiCCwcf3J4fMiW2IamySSrTHZtTM3OMDjV
 i78WDynvOiLr8ypf2b3v1d8jzm6Nt+wCOLKCbewAAAA==
X-Change-ID: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=2088;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=Aln3wf2Jczvjp8BrgEZEy3QXWOhT3VX40odiJbPMyxQ=;
 b=MJzYb5gGZbYd1jIWu8ZhJZw0a9ruOsdPnB1a28deSeA0xQW9LUGYcrI91/9x/Mo5fEnx1ZfVQ
 yGfYfhbYtNWDxYDnfsPcd4E87xS8Z4JZGWsd0dR56kbiLWrEANZiTGy
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-GUID: RULQ5XcBcPEBWcybvQvR5px3yNE6Dmzx
X-Proofpoint-ORIG-GUID: RULQ5XcBcPEBWcybvQvR5px3yNE6Dmzx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX8AtlNUgY3VLy
 g251Tv4JsuzjsebbpOLUyBeDOsdhzeY+Ozo0+2xUdZSovf3OdxcO8X1YHlSm03ye+eg6XJWgop7
 59yAseggtMu/XjOLY2GbqJwW5yms87uhZsXZShbn764jKGtD7FMbS8/m/vG6zN0ztl6jKv/9LnP
 79HFIkqJnghDodzmjSHGaOfmdozdCK9rlLe747A1OSVrI+VUrbKx67G1teJA4bDfuprM7bPp6uG
 1xJESAr9K1dMWp6qfF0e0d34kiZ5Uids6EUpgJuN/QGYumAFrpfHjvXy+gYwRZ8Hf8Iy+sjBVPb
 5eCo69NxXaEknizgWH6LlWrVZw+dNFga2eVUv3JYB52yx7qkh3U14uia+DdDY8uQs0JxFJSU8gU
 73JKte6RkWoRzkJzDnenzSWG+qyOvcnpHilJwUTL+yFxG3ml7o3dx1XMVt3g2vtzKIijuh9IX1N
 dMABZvPDE0Q4t1YLW+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX4hCvzTxTAY7m
 3U5eOm5SOjYInwxnzTnJ6mJ7DyRdU27RecdkvM4w/AqJxI7K/4aF0mR9LqC7IRn1F6IwIBwnjPM
 nS+yNVBZt2gkM4ZTFkj8KNYrJybxuXU=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24e45f cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=j0S5Nvny_TmOyr5gw90A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1011
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180030

This series adds SA8797P support to the firmware-managed DWMAC SGMII
SerDes PHY driver. Unlike SA8255P, SA8797P supports only 5GBASE-R,
USXGMII and 10GBASE-R, and has two SerDes performance domains, one of
them used only for 5GBASE-R.

Patch 1 adds SA8797P to the existing SA8255P DT binding.

Patch 2 moves the driver from OPP to the performance-domain API so it
can handle more than one domain, and describes the supported modes of
each SoC in a table. This changes when the vote is applied and dropped
on SA8255P; see the commit message for details.

Patch 3 adds SA8797P support. set_mode() takes the domain and level
from the SA8797P mode table. Moving to the other domain while powered
on isn't supported: on SA8797P the SerDes is connected to a fixed-link
switch port or to a PHY using a single host interface, so this doesn't
happen in practice. In USXGMII the lane rate is the same for every link
speed, but the firmware scales its bandwidth vote with the level, so
the level has to follow the link speed; this patch also adds
set_speed() for that.

The users of the SA8797P modes and of set_speed() will come with
SA8797P MAC support in the ethqos driver.

SA8255P keeps working as before. Tested on SA8255P with SGMII and
2500BASE-X: networking works, and the SerDes vote is applied on
interface up and dropped on interface down.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
Jichao Zhu (3):
      dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add SA8797P
      phy: qcom: sgmii-eth-scmi: switch from OPP to performance domains
      phy: qcom: sgmii-eth-scmi: add SA8797P support

 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml |  45 +++-
 drivers/phy/qualcomm/Kconfig                       |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c     | 283 ++++++++++++++++++---
 3 files changed, 295 insertions(+), 34 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e

Best regards,
--  
Jichao Zhu <jichao.zhu@oss.qualcomm.com>

