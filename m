Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220789;
	b=W5zTd5201Dv2xCRY/HGFIK+pJP1MNOxEDEIXdB6QtvlrNiN+sJc3cfBJcr8wL2i4A0sl
	 7o/ocYo2PgdiPLFrmnliBCVJI3emwakkRHLBmTmmMVhgpzWFDMxN43cpZtbfg+WQrwWOP
	 RAaKWd4yJca1lUO81TM4Y4g3qKYXSJJfsf87Q35slNn+Q7NkJ9/c57DiF7DlkAS7ZHRu3
	 PsheB6HiXBvkYcT5SL2Skn+wz4V+YClOnER3X4dukit3xjam9yYA9t9Oyj04taVdIopjE
	 vlkvK7jq8XZl7J1GIwBisbRKrsV39WjA+a2rG7HLxe2O1MbN8Pp1Odz5N27xrPNTplA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lgRujLhM7aR6VRvSTbk9XkBfkSIfH/eGE4TngqXpp1E=;
	b=ycYNELTB7kC/QgqjSOGzzcVO/vOhf//UBGBoyneKYMfvBQsAlxwI2RrPqCFVexyBo1x2
	 6wydiUxf3rnFcfFHUgqVrJVB9fGxE44BMYiRawnDK2vswi2Rz7u6j/lafDi37dn9ms8e3
	 cAMjiyg23WYSULld3y1mONCRyrBAS04OWKuBP/2DIvLQh9tFKldeZhFqYCu4CLCDhH/hY
	 xfyGyUW33+S3n7I9hzlck6P1byyRm8+XiQhzyYwaA9LP7ON1T1OWN+aRJk8MAbH0XP9Nm
	 qhRvZb4Qln33ym+CpmZxj8dsepm3Ga7uU4WJjec0pqKBxaS5Ir0nRclqfozVgIiO/Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Z8/avGax";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CgwFvYvN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0C9606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0C9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z8/avGax;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CgwFvYvN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3emhA555477
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:59:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=lgRujLhM7aR6VRvSTbk9Xk
	BfkSIfH/eGE4TngqXpp1E=; b=Z8/avGaxPYf7i/fs75JxOgAN4CSCHd/dw3tmkU
	mnH59LmqLh/VrCZPNS8y8Gd8C+SDzifXX6KYc1EC9IIC7Zouho/oLgLur47//la7
	y9dbhqqd0CP5D5RKK4SN/9i16Xqa8oHFtlvdPN4IvooYog/4tylte0fVc1QMlgEi
	dRdOUO2EiGjj/IwRSksmuSIqb8R9teZz3N+hRkCFgfS+Vebsi17GdIJlcnLKGmCC
	ZiqjxVRZoU5/k3lRgl6Wf+Ao7kAnq41tRbsqCTPprDNHxXoIfHkkUF5WxHfcNHWU
	CsZot8H1TcRJpV7WsGDtkXiVcHCf0daRW9UFQeaEQi2me9Ag==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt49c3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:59:48 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a20873e1cso43927eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797220787; x=1797825587; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lgRujLhM7aR6VRvSTbk9XkBfkSIfH/eGE4TngqXpp1E=;
        b=CgwFvYvN1wmPnPxcaOQln7uNMsQLO4MDt+qG040UhC3lRMw3Ldy+mvSv0WjRIHfTFt
         slaxvAa05XxBNMvLetZ7IOyaFuyJwsA5gjfzpDEc7Oe1x/s1NAbq6ewcaMF2HGAtVNwh
         1cnKHoMW26QStoBAPi/D9n60mUxBSHlxjlzUrNSl46uQY0Tj+yh8HT8H7ti141yEYlgW
         18J/8jjq7l+pxJVPxeaV6tIYpdqWiLJuUxycPAHqVJ4BXaPQjNSjquT8d5ITaQcHjkXi
         P5aBMCj2lFss1nJFMQyJkEgF07vN3OnXVfo0dlPjnuIq54F6tkXlXkPqdrRgRNXLaH5z
         rn+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220787; x=1797825587;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lgRujLhM7aR6VRvSTbk9XkBfkSIfH/eGE4TngqXpp1E=;
        b=ll4/+lqOj88ilxrLUCFq64iyVULxSHX/DL0a88pHaIdpPyWqTeZ7VmC1R2mpvknNOr
         pa34jZt+TgVInZ+Vx8XGH55L8WhwRfde16oXpfHEDgQ/x4FiOLDDECSVl1X4vKqR0TAr
         O3NJQE8o6e70pnsrPaugyB4iJNKWEcruCKW6wGSBOPEyfvSoWrEAvDhr5N1ISpHtja7V
         L4OIyKJVSRdqnKaee02LqGV3EN2P8yv9Ox3TlglEI6/+yerI8mcfZkwX5xynoNB1led1
         diAH80BuaKsnM1WZxQuzugK2ybnwMnh10R4KY8YxXLEzsXyjm5hlKSaaCew7v8Ao/KpY
         h7YQ==
X-Forwarded-Encrypted: i=1; AL+hErEa1HdJSNjAYbrNU0gsdf+U5bIoSBqe/kBiHjcXGTwxwUBcovuHZ+AU5a87m1yL43KtdTgIlgVqUkUxDMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5Q6b8BHQo8VL8hXRxH9ya55pI7yER31lCOIwh4FcLuc1FbsG1
	2iLlZYIVGNqb9tVijT78c/S1hpk7ztqR+296S7dHhO7+0/lkRqZsrUAA585l4L/npRL4oq6/fCk
	e1KT3rqGi7yHoAfYwrD0F87EbNWia/DatItGxFagLtPJNIhuS3Mq591XQsNIiNXEURhU=
X-Gm-Gg: AZFdTZdhubPAfSxCmKkEvHcKzxmielrH0WahaCxghvSuTjvMkUmX4/W4czYGTUKYoB5
	geGIifdmJNY5wgFKGfoTqp3QdxJGTd9d7mg7vl1RrUqbc5AowYt8W83htCbdGwf7XvNKvgjwopt
	5dLBMdWWEulgjAPRre9rUeVwzS1R7In9aPyqAmHdm2oyqNJvoxIqHZRAKkA80fPKx+KGbwk+OVg
	JZ4lRMc09KbxuRzI/IEMPFszQ8OZRkJjiTDPzXbAearVCYrkXDzD6KhU0HYqLVtLESGCpNalFO/
	l1vg+w5roVYhHTT05sFhECdKu3IJre0vZvill4ZdEjmFEGqUysnDeC2mcApVAbx6a9HsTOw+mOq
	cUK0vCMivEu+bHVkkYtu3yuQ+erdoqImBIAveW7Lo3jbG92uYN7UKqNIaLZxAnhL8DxnOSZ69sY
	o781+BV9FajqTAIFhp9Alb
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr11686586eec.0.1797220787309;
        Sun, 13 Dec 2026 19:59:47 -0800 (PST)
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr11686555eec.0.1797220786798;
        Sun, 13 Dec 2026 19:59:46 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm41139905eec.18.2026.12.13.19.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:59:46 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [PATCH v2 0/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
Date: Sun, 13 Dec 2026 19:59:41 -0800
Message-Id: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAK1pH2sC/z2N2w6CMAxAf4X02ZF1EgSf+A9DDLsgM8JwBaIh+
 3cHGl+anPT0dAUy3hqCc7KCN4sl64YI4pCA6prhZpjVkUFwkaPgJWvt69q1I9NlpqXSPNcFQrR
 Hb+JqL13qL9Ms70ZN2/lmdJYm59/7qwU371dF/q8uyDiT2Mi2ECd9xKxyROlzbh7K9X0aB9Qhh
 A945B4jtwAAAA==
X-Change-ID: 20261209-fix_hfp-d94dbcd06d81
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>, stable@vger.kernel.org,
        regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
        Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
        Marton Toth <marton@martontoth.dev>, Jens <kessmeier@t-online.de>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1f69b4 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=kORdjwJBanyN1-aTAjMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX811ygDawQW0i
 aFMpbIxmrmv6SZG1lPdloxnRjxv74+MHJ5Rao0j+CFjw+WH/wkFBSpLcdBlIIP7iemt6lpZXGos
 voTNvPwZMIqt5k17wpB76+JBLsP3b84ISgUqIRyH4U2OvF5aV3aBOdgZoGsyQOpZCyZwSa8NoJK
 OS1m5PfTLPkcZceTW2w0GzQiZjJFhBxZto0sRoHC6452fIW1rtiSzQKge1DScvFcUp4A2vTpxHe
 XA4/iUJcpNadIwZHypG0gV2Y+mcOKOligd6FR0Ptafg7g/1fZlwMHF3eRxgL/IMDwRiWFnuvI9D
 psK5ukIUUJvCb778V3Z7F/oySR3e8rZoHhBSICeNa6//KrS8FscttXQZP86xCLWxRSKO1ono8CE
 lR0qYORg+vDbR30k1wsVzb4sGU4IshGx5bgvl5eR1UEyjrfcjOM95TqqRWEpVrrelnGIEhtjQsl
 uQaZtRtTMrhW0I5umKg==
X-Proofpoint-GUID: KRKGKS4jGLJhxmzqtBKveGAlYSJp6WIU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX6uplk3V9L9De
 ULICWB2JQCWsxDwuseetZUX+3bF7Oh3wAQeFadY5lFbnSz2c6olEItXqZsiiVEa+TMPDCYnKbCN
 DoSlbv/LBzr4rw2HqHuBs30TJNQO8CM=
X-Proofpoint-ORIG-GUID: KRKGKS4jGLJhxmzqtBKveGAlYSJp6WIU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140015

This patch series fixes the regression that HFP over HCI data path is
broken for the Intel btusb controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Fix by introducing HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE and applying
it to these Intel controllers.

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
Changes in v2:
- Only set the quirk for the reported Intel controllers (Luiz)
- Link to v1: https://patch.msgid.link/20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com

---
Zijun Hu (2):
      Bluetooth: hci_conn: Introduce HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers

 drivers/bluetooth/btusb_main.c |  8 +++++++-
 include/net/bluetooth/hci.h    | 12 ++++++++++++
 net/bluetooth/hci_conn.c       | 10 +++++++---
 3 files changed, 26 insertions(+), 4 deletions(-)
---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261209-fix_hfp-d94dbcd06d81

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

