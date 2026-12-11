Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971948;
	b=Vp6YJEhvAMAPTMQlwB21f6f09986YlFkWNXtoB9hx8a98zURuWoM4nFMvXTXRQEb7+4p
	 7O6y/z/+BcuNbdgmE2LrCxSZ5u2B2XVVUyCEJJBcXzWIPuV9ms22fUYRCYbUOxRolKEhi
	 cCnR+5WdXaYwMKqMJDfmls1fTulhQDsksRQOmoPSVfNB8RdzxCJu/Mc0RLZlHzHFSxI/T
	 JZQXtn+gp69t4FWa/QmNhcsWS6IGZyFrYLoQ9NjwiH/N9gtNcVOcLsNzb4xy/fwQyBbpE
	 iut4HyUv8USCwHvB2VUPPU7hHHvneMzVTecq/CTyzSmO3KQHGw0+fHeYkyD2Uv9I7Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KBoirtUk+6ZCTpClWxmeay8g9lIyfLTYXWwCaXpFEXw=;
	b=0MX/w2xsN/ppqXKPVGIrVTvfp2V+YgjZn0BFz9k7s+P45aZukGr3I5nV9Bngk8mnR7oN
	 u1qCPPgBO4lf4Mkbae0i4l584miyqwbcdPRzQ3eQRnVz8X8VXChGjP6Oae0BA/yn/3iC5
	 LqvSSvW+xi1ApPAnAslOU8FUiNQm9OEJOCa5KvePy25yBIRvMcUJZuz2UYmfjrH6agMVh
	 ohWL6jAE4rRKBNKAArM670Vnn12RoDkRmufRHPmfTNbZ183My8tS2VhUDCbiH3Qqtqjze
	 0UDbyoHXSZ50R+AVvDHAgeMPEkJxfXHSxLSwQ55i/acrElwKjOqJw+Ty1WztAb1gPUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WvfvPv7r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FqonPoV2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068F8606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 068F8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WvfvPv7r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FqonPoV2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u58a2870963
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KBoirtUk+6ZCTpClWxmeay8g9lIyfLTYXWw
	CaXpFEXw=; b=WvfvPv7rWXIIYDVZ13gERi7JwzUpzEWerQYthDfeuO1MFG2M0EA
	m4jcztFU/6nWxDJ4ovG24UaCWRlVZcvfTo5olRfsHRgi2TylEX03rvOOgm/6p9Cb
	vvHeKr/ijONixjNcQRvyMUiPL7kv4b9ipZw38vN/jf2Ud0ZuRndI+7ypJXm90GY9
	3KhCl1HkiQrTlNBiaOEu083tjV1qNDOGHFbsHmBevYfOrizfXoeSHUl04IGeUfl4
	15S2ClizIQJuuH2SPA9NEBt6I60oRVegbgubkBfMuIoWEffb9xyVYn86+7WWp6SP
	Pc8Cvs856EQcMLq+/RQpCDtvJvgRO9xsqBg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb9b1k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:52:27 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso860503b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796971946; x=1797576746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KBoirtUk+6ZCTpClWxmeay8g9lIyfLTYXWwCaXpFEXw=;
        b=FqonPoV2qE/3GQcgm3k+itekvqNVTRwD/+xqFHbnqh1mqFNpzI65Adp6gC6sqEj6LD
         /07YAodkxv6BPQFZ/0zQLXw+R4qazDNkokg6HryFyf5fLLON3iiEtvoYqWLjZBKzQCYJ
         C+epgq/96+2Kz/roD1bOwYnAdgYVXgaEGE9PNRV5SDewjnOYR3g3tThC0tvhaQtjynVK
         ZZGfJpXwOqgb4JcWLIiYBQITF1uyK9Otb9Rh0mP8X6USD1DiWKOV8EhRgDBlIgg1lWJR
         s6V6hjFJwmtCbQNzFLhfA99z2HjCu+P5bjUyI/Xdyql527+YIxsF7RxkGoXbgGFUlBTu
         qpow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971946; x=1797576746;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBoirtUk+6ZCTpClWxmeay8g9lIyfLTYXWwCaXpFEXw=;
        b=fkOxN6m3AgkN0kCde6z/K5R+ZPnKyINvONeMmxftWORPWQCSznG5S5JzbEC7C4KbLi
         xL6CqrZwCGSWg9RQ6PyOWpwTj10Xalo0WvNv1D9V+PZoeB5DTO9qSe4Je4X6/KdhmJ6i
         aUy3AmMlLDUwkXtv/Fa0KiOqXqt0gJrvfdE0WgNEDS/NP/rYTkTU5c45aC91QJoh4c7j
         qnBXwZC5uzws918ifhAylsO7mCbDxeYg5OqAvUzCG7CMswSNGHU3CacXARJufwAgVZnT
         ZhQxAHSJ0dDavzcApt+R+is5L3xjfrkUu8udt3OfC3I1jNLQoyecbxTMVN6ADPYd/a5A
         BGNg==
X-Forwarded-Encrypted: i=1; AL+hErHDXkKND34Vxeij2BnrMhVjyETNgee1LwoayI7QWagkWJrP9kr4ANb/KqBtOVYHv7nr48RSAfRcqCss/Jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuDRo4JuIlgHe1ytOY7cBmNbBrhJMQk7szWi/9rIiLfis3bZRQ
	2lY2luegAHi/wXeoNCF+82+6viIW38v10ZUuiQ7hlO0tloAVcYuwXqVYq+pg5HKlRwwwfmtGiPa
	fbjVV4VEt+2wBt0zT8cVf6X14jKzsQ0iOoxYVmX9eQZW9iabrcKoXywrjt1nFpojz70zUQGpiC9
	k=
X-Gm-Gg: AZFdTZdUvbX4R0yCKHuE8sFyqAD0SZ+WJ2IkIVp/XuHHs31Vh20jeuYzlB5G1VElFRW
	Batqgy8XZ5sW6or6mNdBnyJ+tT9HCpeix1nlYWzW/7/MtLutGDuF7ANqH/auOTaYkoPd+69OVSs
	v8yeKsWgvC2EwKgczSu7FSXS+bGBu4cMpebI70/gexNw2W3LGPXr0DehFK436+VNiP8jTa3Cmnc
	QqjjgCXwfjepeXnEY2wZwEThVsDNqd1pMlQyYVVBXoQwL9F9ghrWiXWS+8Yze7qvS86PEch5Dk3
	UK9w/BzgrM9j0u3WlGDmgTK9LJmPUF/h/bPH6tjajzo8HbjIEAPWq0Tb/GoLvYlfi0lIZwEwpqX
	sXhNtqNrj4SuieyyjwWMA6RtAX2mp/P2rvxvh0HzotzXY27vA4H88/J8fR+17IBVWZeeYXvT+UG
	dtIOc=
X-Received: by 2002:a17:90b:4d05:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b8ba01e222mr1394651a91.0.1796971946398;
        Thu, 10 Dec 2026 22:52:26 -0800 (PST)
X-Received: by 2002:a17:90b:4d05:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b8ba01e222mr1394626a91.0.1796971945890;
        Thu, 10 Dec 2026 22:52:25 -0800 (PST)
Received: from hu-taparana-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1260530a91.3.2026.12.10.22.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:52:25 -0800 (PST)
From: Tapas Rana <tapas.rana@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Tapas Rana <tapas.rana@oss.qualcomm.com>
Subject: [PATCH] phy: qcom: eusb2-repeater: reset the repeater and program host CM.Lx at init
Date: Fri, 11 Dec 2026 12:22:20 +0530
Message-ID: <20261211065220.590630-1-tapas.rana@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: iI-fKc_sj1GQJKHHB-0x6-2NMlsioHTo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfX/tbD92uPn8Yb
 3HX4S13QrcCwOL5SqFTKO0k1Sz9ZZ4h+eArtuWOzixHc25Fo0zaG9PPoU7dlcrLblzw2GBZpmUP
 Ss/rVQppScoqDkSJMjBlPhRO5ARx9EUlIeMhlAUOMJZCPzZbjZTvdQLV0FWsV1v1KvJiQKUdoiH
 O/mha+0yr9tPMNWl0FrLCG+1o09RxfHi/T4QnTObTd3IngDTaG3MUVvkLOCAF1QLj5ShxCoWNZv
 MU40xcw60zfVh+c7f2XmnxrzSPLYQErEjJcsHuf71L+imthizskb6RdLPFOFy6uJjGAJQnscula
 cIvMr+ZNWNikRQAFa0HaXxWb2Pswhy80NNHttGlqPFnc0N9v7HAPuqML0xeP+lB5hw+xBu+25BU
 W+DfNSLUZmtJ9F5D7KSoANTh6e7XYahUPec9yMqUiyxCBU1fhuxR5Hyc3dx6SVmM751zPDo8sUN
 ZF0u+s2dFhK/3TwgKPA==
X-Proofpoint-GUID: iI-fKc_sj1GQJKHHB-0x6-2NMlsioHTo
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1b9dab cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=KzvK5zxCEOStuqtJZ78A:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfX3AlPzBiA7Vml
 0xaIQyjbMfi7petCCP3ueJ01Dq8via6qs38MONd5WX8OwABkYbcn+dtPMLnVBkKrOB6nD4C7Iyv
 7Y/4u2xxCoM+LADPp61DwKie6HU/8/I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110027

The repeater init assumes the hardware powers up in a clean state and
that the host-mode CM.Lx programming can wait until the first
set_mode() call. Neither holds for a device that is already attached
when the system boots.

The bootloader leaves the repeater enabled, and its supplies are shared
and always on, so the repeater survives a warm reboot still holding the
link state it had before. Unlike the PTN3222, this repeater has no reset
line the driver can pulse, so a device attached across the reboot keeps
the repeater wedged in its previous state and never re-enumerates. Force
a clean state by toggling EUSB2_EN_CTL1 off and back on at the start of
init, before the PHY re-initialises the eUSB2 link.

The host-mode CM.Lx programming is only done from
set_mode(PHY_MODE_USB_HOST), which the USB stack invokes after xHCI has
already powered the port. For a device attached at boot that is too
late: the repeater has entered an Lx state and CM.Lx is then prohibited
per the eUSB2 spec, so the programming never takes effect. Perform it
during init as well, so it is in place before the PHY and controller
come up; set_mode(PHY_MODE_USB_DEVICE) still clears it for peripheral
operation.

While here, widen the RPTR_OK poll timeout from 5us to 1000us. The
5us timeout was smaller than the 10us poll interval, so the status
register was effectively read only once; a device that is slightly slow
to report ready could spuriously trip the "initialization timed-out"
path.

Fixes: 56d77c9a10d9 ("phy: qcom: Add QCOM SNPS eUSB2 repeater driver")
Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c b/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
index 89bc1c89fc85..79497f86993f 100644
--- a/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
+++ b/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2023, Linaro Limited
  */
 
+#include <linux/delay.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
@@ -153,8 +154,26 @@ static int eusb2_repeater_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	/*
+	 * The bootloader leaves the repeater enabled, and its supplies are
+	 * shared and always on, so a device attached across reboot keeps the
+	 * repeater in its previous link state. Toggle EN_CTL1 to reset it
+	 * before the PHY re-initialises the eUSB2 link.
+	 */
+	regmap_write(regmap, EUSB2_EN_CTL1, 0);
+	usleep_range(100, 200);
 	regmap_write(regmap, EUSB2_EN_CTL1, EUSB2_RPTR_EN);
 
+	/*
+	 * CM.Lx is prohibited once the repeater has entered an Lx state, so the
+	 * host-mode CM.Lx programming must be applied before the PHY and
+	 * controller come up. set_mode() runs only after xHCI has powered the
+	 * port, which is too late for a device attached at boot;
+	 * set_mode(DEVICE) clears it again.
+	 */
+	regmap_write(regmap, EUSB2_FORCE_VAL_5, V_CLK_19P2M_EN);
+	regmap_write(regmap, EUSB2_FORCE_EN_5, F_CLK_19P2M_EN);
+
 	/* Write registers from init table */
 	for (int i = 0; i < rptr->cfg->init_tbl_num; i++)
 		regmap_write(regmap, rptr->cfg->init_tbl[i].reg,
@@ -184,7 +203,7 @@ static int eusb2_repeater_init(struct phy *phy)
 
 	/* Wait for status OK */
 	ret = regmap_read_poll_timeout(regmap, EUSB2_RPTR_STATUS, poll_val,
-				       poll_val & RPTR_OK, 10, 5);
+				       poll_val & RPTR_OK, 10, 1000);
 	if (ret)
 		dev_err(rptr->dev, "initialization timed-out\n");
 
-- 
2.43.0
