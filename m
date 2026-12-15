Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331043;
	b=x+06+OMX0lXAGMQZeKXtARrdeiQBH6nXqjSovas6mOkrxn1ZRKhu5nJ4VwxYl2UBkyly
	 +deLSmrk0FI9ja7ls+u3iqgXQE/WXDwh0ZwyKzE602oNfA7g69DernzKKOXpMz1ss9QLo
	 EyRCCzss6dihr4adQcYvhT+3SrjxcKEHD7WpwkyOnAGEpYdmTu4GayNBNDNYURFzahMLZ
	 Ev4t+FKc16UNJ3z/KIvxKipxO8I8Sz7Mh5wjD5qqNyq6oF6GkLiemG/RP9QJUALbEAASq
	 Zae+gMLa1YvNbRAQ+XV/naP3fLw1BKSDPVPpq50WbkuhmbwGIJ2CY1LDtB0D8syLO4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BrvSV+xQ/8b+a7Uc8ZS/47ewTSX9lzJFLEXah+lz1xM=;
	b=o3J0ps+HlMuQ7vCL/zdI+38+TQ+o5YlWoQ8PCImRMqricpnpA02VwOsqnquwWVAxplp2
	 fy+7KOe33sDbRikSvp0gtOp56aWtl2HOJwj3nVHHQ4xaA1HWTddsz0k+enlaXE8PduKoa
	 PH7WTI0NOP2t+X5flSgWnToeEvSUhwwJdTFVUfz+cQvHh7mgVnW0C4HE4ouCcECqouX81
	 XDiAcEdnOU+STCPTOKCJDPxniRdUEHf+oA8g6aumgqzzGFdvUwum2BqJU1JEBlqxeKXHV
	 YeIaLU3YfVQrd4gd3mJkjez2d4RV1y1f2aQiTXEiOM58bvRDw+6UmDmPb1Ec7zdCogA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZ0nvKS2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nspb1BSL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F13606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F13606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZ0nvKS2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nspb1BSL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nGJa1748712
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BrvSV+xQ/8b+a7Uc8ZS/47ewTSX9lzJFLEXah+lz1xM=; b=cZ0nvKS2wqGs54r3
	TT7ieomuwNOjf7gulXZ77R+g/qTCedwZO0W2AUwKB9ZPN2FjVpEWxHdfaThyTG9u
	I6Xf7/Rr678pbVtSiOCl5tRIYUUIgfOCa+XnMvCACyTNlMIvT/V5ZWvm5U1F37P3
	/eh6RHzPQEhgag5/FDU9Q4p6USu4nbJk78+X+jgt2mGkEfYmjk5pF7h4QYsbF+36
	jFlHzEupORufAobP4T2PINtUO+jtocaO6DOuBsaa9FluDxIc7B9vtNDWEG+Hd/pW
	5jHEDW0EfcEKhgWWreFWGRFy8pazdSX1O/TfnWENaL5LGrJpRs5KjCL2ptXpsumo
	twJv/g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma11ht-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:37:20 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eaf4e4f92so7317901cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331040; x=1797935840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BrvSV+xQ/8b+a7Uc8ZS/47ewTSX9lzJFLEXah+lz1xM=;
        b=Nspb1BSLfhqCpJjMDHBZTHQlIUcAaTeDsX95/YXcqyDne64XS5CZeGERXK5NMBT6qG
         cKIyxjCZl1Bif2EyMDTf11bBtbW33iAIbuovT/vp3yR0peQD9lklpN3RbDw6fHS94D17
         qJS9RtwmZpf3+b85JEbTZ8fgUlukdYob5m6yqRSnyRy5WJSHlraRmU/e4744YDQ04oEX
         GQYiLwmuMp0AxpQf3/aPjoHQRjwYfEjlpiwBQT3QIyUik+4oBmH6/HR/QY2EufhbXklU
         QTe1MZufdlKkRhvMuY0+DHp97Shb2FBdKVd7sfRzcutD8WtaZDrfKY9xCEN9Q/pHTDgC
         dSWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331040; x=1797935840;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BrvSV+xQ/8b+a7Uc8ZS/47ewTSX9lzJFLEXah+lz1xM=;
        b=V8rCSwaqMV6AtWtBCYqRRZEypVdMgicxWjUVjmP4MBB6bk1BateBFZlZ7ZGrzY8iVh
         1s7QIkYLBay3vIpLP42nVH8hpDArjnIhJsQ7Wes7gaCoOmf6PzCJBJ1MS9Wpl+fDiibQ
         C5N0JmYoH+BCWt4d/LVBmGSLaKs/d4uGvAl4+zyZ+sGIUbOVO9Qy+V95URvjWjtQZrgB
         WjgNaeC9yhqmfZl1x/pMdeJdtnOK73YzFslRQpdaJogXePLGAwsOStkhX6xiqFhxlNvG
         Krk8veW1yQAgb0j1E8FfRKxk1pSTz60u+M+fdDkZstRAuEpF2Yi5RsZlrWLVpCVWyBI7
         mviA==
X-Gm-Message-State: APuU4Z8s1U0DNaTGPSVfcVouWVbH3F2j+/3APFRR36ns4BSS1hRFaC4u
	QaUSbLPvD1+SA5wEOR5M8wvrJylDNDo2ydnlpNit9/zbZkJCmEVCRv60v2Ee/25KOInckXpPmf1
	JvIb89fcxLfTpNRE8iZKSC7mauaUI9MXsrWuf0x4U/3SxiiItTBYq4lM64/nkWVsVYpzQJtk9N/
	CDGw==
X-Gm-Gg: AZFdTZcxX36zTM/wx8zM6E5VrDgk5zyUlzmNgFuNPHoJ8bskZGkryqZd3vBz8LqkT7u
	JfYSukROjSQIqDDZt8fXDqZVPps1zhi0UGWN0Vp83UDpIJWlAc2rUZwAUh4eHeFb7CfmIjDCk3q
	xL0BzjNBN61i/fV4CFhXg9LPZP3ww3CmM2+HM1s0uanJdKNAflF4l5kXuJNtIFAVoqqxYv4Vj+A
	HrZtiFQcOXTp61NqnofZAk0BOpZtvKdf3+xivpGsOLdV+uiTQL0ZD0c9T6KORz9hdS1KWuxO7c9
	7Yr1hvGrsLKFEWdFLWyYFL2n+vjdU0gHEL0U1T/IHOXkV80bJFtkYn0vwNmkfoieKKV0Qt7Ogqj
	Ao2j5cXJDiwbSC3bLvKdNCkaiez/w9pI03gInlRbypI/Hj5aZvBLi4VJZ4hRJTrVDGyt/6P04bi
	Od339guy+PPn63W/v7NorwtuTf
X-Received: by 2002:a05:622a:14d1:b0:536:9a5d:5e79 with SMTP id d75a77b69052e-5603025c1c3mr29449171cf.54.1797331039385;
        Tue, 15 Dec 2026 02:37:19 -0800 (PST)
X-Received: by 2002:a05:622a:14d1:b0:536:9a5d:5e79 with SMTP id d75a77b69052e-5603025c1c3mr29448841cf.54.1797331038914;
        Tue, 15 Dec 2026 02:37:18 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm254198055e9.1.2026.12.15.02.37.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 02:37:18 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: linux-kernel@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        devicetree@vger.kernel.org, linux-mips@vger.kernel.org,
        Paul Burton <paulburton@kernel.org>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 2/2] MIPS: malta: Rename ASCII display node to 'display'
Date: Tue, 15 Dec 2026 11:35:43 +0100
Message-ID: <20261215103543.26650-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215103543.26650-1-philmd@oss.qualcomm.com>
References: <20261215103543.26650-1-philmd@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX213Mn7EzKqqQ
 2yvtV3O/iVw+lVDPgevFaew13krXegZyAGrutI08f6SULQ3PxKiKM+R4BgGacxAmqsxXa2UMG4U
 O4ZJp3JTnOzSOSJ8e0PvM5Sxvyhkfgg=
X-Proofpoint-GUID: ISc5D1mTbnlJxeevhRmjuzrAGPPxN8Ku
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b211860 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pnWWjdNhJ7vXZtAucjUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX33lp5RUrdKxC
 6tG9sw5bk17HyS7oP26drUIdEnUDQm0Jt5Z488RWC5YhAHGrpgJSYWZXJsW/xGPewu6IjoBlPsV
 qnZT+0+znqrsOfMj9RsSTYxM0LyPkaJIwn+qFRB6ECDf9Ps00N54XzCA5xK9sZniZt0R/zkAUKp
 zKOxHIkbrZyp6bthpCD/kvdQNeECxv4Hfcxvtz1h5Dcs6Siw9s5KQNYZku9PivC6Pm8Xe/ADfyP
 ATSECGK0zVpUb36C2BMdnrISlaWZb5B7ZRCY+dMMq86mx7U2Lg98XMJH1lHCiWhSA38jRCI6wH6
 UFggq/qCRajBrBK1SuZihhVMzhiWFhMG3kB4VNOmq+LYEMAAlbxZT5J3Zxs3XgxHv4L7VgJ96T3
 keHv9K0WxetTBGFcuVckMPBKghlxwoKNmzHAD5Js5MUpzVyc1L+rqExMSpX1z3Wz+mXn6aUU8lA
 Vrjeq7+2u2rT902B7CQ==
X-Proofpoint-ORIG-GUID: ISc5D1mTbnlJxeevhRmjuzrAGPPxN8Ku
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

The node has no 'reg' property, so it should not have a
unit address: dtc warns about it (unit_address_vs_reg).
Use the generic node name 'display'; the manual calls
this part an ASCII display, not an LCD.

The platform device name changes accordingly.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 arch/mips/boot/dts/mti/malta.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/boot/dts/mti/malta.dts b/arch/mips/boot/dts/mti/malta.dts
index 23aa531da465..9c1235d0af06 100644
--- a/arch/mips/boot/dts/mti/malta.dts
+++ b/arch/mips/boot/dts/mti/malta.dts
@@ -87,7 +87,7 @@ fpga_regs: system-controller@1f000000 {
 		reg = <0x1f000000 0x1000>;
 		native-endian;
 
-		lcd@410 {
+		display {
 			compatible = "mti,malta-lcd";
 			offset = <0x418>;
 		};
-- 
2.55.0

