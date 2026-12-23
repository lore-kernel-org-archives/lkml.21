Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016343;
	b=q1PnRdVuxOY+jcLwpgk/uTmj1qMtVf4GzK2GZ4oayBjtE4gGeFr4y39mcGtsQCd8FDti
	 bPvNXQjTzAlflnKtf1+O9pT6+fQgLpY/fCrOBQXYBrExq7apz+FHerLmCQtduEaMyQOpE
	 JP47Bkd/3BAZx+H7YQdiLLH/czZXNQxQPjxHkGlVfgFGq+EwLmtv2CsNZuQECzciDo37D
	 S3dkr/P7Qck01oIVnoxMXFdzV2E8xsV9y3sxTCWl5BWkBKBHPYlZ9HE+b8rjU2VMHptD2
	 ZzPY/bvOvldrn4ydzHouP3xtmJcqHu8ycSbHkrYxjuUuJ+UpsNo+XCyN/GSJLqo8IqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016343;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=;
	b=MBt8SHPc0oF6wB0LoUzvZrh5F4GfriJmBrdO/aZvH5L1bACR8ZmL4ybm2zRcrLfyiBy5
	 ynrYzLfRFR1ZQz/ynsHZid30Y67KuAmma91kJcu4Y8RSCo/LeAi0OVrv3S+SwsAEGCyxZ
	 uF+gn4KxnRahFN7TDNKsye9ZJwkvF769riojZS6OOSr9ztT8rQynnEyS7STtHyR45Whb1
	 qm+N+JzO6xQ23seadR0CPaftl8Sro01xNs687lcT+CuQHGzB7hB/woQWiN3FwfL0pZaup
	 ZkfTSZ1mv1z3unDUk8F1Zsc4P+oyNSWaTMQvM6v2soNZiTQZ1nHNmIK1lv44q9KCFbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUPLxHbA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Guze+0x6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2196C606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2196C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUPLxHbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Guze+0x6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7p4Gh813411
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=; b=oUPLxHbA4mJHip7G
	dYgghycP73IeewqB/A9POPxMb+cwkuWWUtrzaM0MqN9j3iWzPURdTNtn3Rgz6I32
	nM2QyWDnRszOXuN94n9hmQZuBvayuvY7xQS2EFgSOoWtHfwU/XCBjI4kLNtsq+93
	K6LLgVopCkssrQp0pEbegY0jwcYRJEcUUY8gn4bzkoW7/uH71ZffNVuojwWblA1D
	bQ5zBHU4IqzINIC3H0ARTQjxIDVebs5dAmgySpLzh2MGSMkBuUSZGOxGYN0iQQXc
	8bkGVHPk2Q332z9aSe36Dp53E0C9P2dFLPhL4IyE77aFPF0k5wSCB/e6fY9PQMm2
	ttkBMA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30c3s8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:02 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f586c53ab6so19193605ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016342; x=1798621142; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=;
        b=Guze+0x6geytTlSO2gIdCNDzFU7Dgp5pcLftRv/EFgk4aA9BameR8D1PsBo2kGXEVy
         QQlb2KPJVKxdhPziWmdHhP7hDpefdNvwhatJzbIjJawIWZ8WyiXy71zCj1ogeCskD91F
         uRMGGxKwQeU2Jx49/+1nl37mHY22ge+LvnAfyt+QVaadb1V3lsP6Oy5YYZ35jjil6j2s
         iWzciq/1PhNcJd3Hkh5kCvr0f6On5FGspI4XPvH+UDZAqvtYQQMFknQa1Wkq2XJn9siB
         ZdNaAiS3wBq7mQANQLI2hfdvKmdrWwqP67HnvOuReaXpOxKJkDGj6706URluCD22dMXF
         oMyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016342; x=1798621142;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=;
        b=Em0BuhtwTbECUxjPi4PNpfndOQMfOkYTirundYEwhuqhLAnllE7iSOTydtS8x9eb5/
         xl+TDoSHJ2m1c9K7fGrCCp4NwYa//yVu8GUCXSF9f2o+UMZj7UhgSbXT2mjKFIp0PRAz
         eBmUXU5ZQ8TTI9j8rdvc3is+o52DqaLI0sdLheqpKWwitxKrD/d6t2lcvu4uS0ubID3W
         z71oEJnH5R9qrWZXo0hxNQ1nB+O0JJCq2f7sUZDQemMuV0TXfpOs9pZyHNe3k3GYdbaV
         8cCuB9wd62zTr6HiyZRQq6kXFw45lpZdUfO6z7oRcRWYhoQvkAGse2Qu3wEQDiZFo4yW
         zHPQ==
X-Forwarded-Encrypted: i=1; AL+hErF7E6TMXdGxH4FYo57lv7/r5jY9GU86RCq9L9Md9zKZalSTEyVFniUHRSIdtJ5Q3ntM+wF64oQuBZm58Mo=@vger.kernel.org
X-Gm-Message-State: AB4q+uENanpbgFPgpBpZuZej5d4yHQVnFgpetLEHM9Ve79w8ZM2v903l
	cezqB86pd4VEAhSu4D1X+vgHQcQQ19nFKuKC3lKxgwIimRASmUYl8ZP1ctR940XT2WdpGu61GFn
	VTH6WMHWIhZGp8ptRJZa+nZZ3SQ91m8axBtRogEHh44pPOoD07uCN1XsPqsS/Ga3ijkk=
X-Gm-Gg: AZFdTZfOKXCrlo+9yf4VxW49hUT+qZ+EQS9KqHOurmr2kdfb0beIU8ZbHmss9YrC5zm
	1c/UpJmCpr8f4IOJERT/9ctErc2X7CYHQi3MSC/pI8hfcCmrQ6m3D3dQquU3d9+CCvkP5U616zd
	01PH+yWwL0Dv2/VWGjI/qt8IYJtVtzEOb3stsO8zTlvmk+7519Ei78e7SMjXmqmjvXRDac/70Qf
	UnowN3OL/lhVEESkGYlNjSFUdcHcBnv0pfIFqF4p/PH0s/DFVkUnTLpgNsKoKGL9ExFQFRluBqI
	oZVQ+pr0HR9cezyEBfb5IlDitWi8rfHNA7e2rWfwoieTmhEu+JXibMuwKp33N0USfu1CUMTPazx
	gsQDodZKsXRp0KNicB9+7J7CZc35TdgmX0AwF8z0r13sIx3XUyApovocG2o4WGAZ6vFnKzck/Ke
	YVhbPVUM6emarkCDN0CzEkc9TdyOJbQBAb/0GOvKCElqHcb+ZD2g==
X-Received: by 2002:a17:903:230f:b0:2f7:5a9a:f277 with SMTP id d9443c01a7336-2f7715776e9mr37858365ad.0.1798016341804;
        Wed, 23 Dec 2026 00:59:01 -0800 (PST)
X-Received: by 2002:a17:903:230f:b0:2f7:5a9a:f277 with SMTP id d9443c01a7336-2f7715776e9mr37858145ad.0.1798016341337;
        Wed, 23 Dec 2026 00:59:01 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:01 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:05 +0800
Subject: [PATCH 4/9] arm64: dts: qcom: lemans: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-4-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=1210;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=ACmUHen0uKvfoAqX7EBA2w2Jr1ruqR9M2nTB4xV+/A4=;
 b=L7Dtfv5bNuwwGvNV6LIfDnY0tjrHGB785/MMvkx1PHJGD7oS7GO6+aw0TJ3uy1f27tyPB+Amq
 8hKyoypJW5KCwhxOR61nzCp8zSZVdgtfLMIBB4OOq07IJ24yQiqeqfO
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-ORIG-GUID: lQktGxWC9zcegbRxXqfpyPA3YdL0YknM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX3mkjjeKpoRez
 xxyvZ5BDWqLV2hIUD6iMtHRmj8Cx/uOwnM41AwHkO7ZgvHNA+emwSLPSf4VPL3wSKBkpWusA6mS
 ZkeFkZZbLhcx//Oxgj/P8guNLQtHWdk=
X-Proofpoint-GUID: lQktGxWC9zcegbRxXqfpyPA3YdL0YknM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX8p6GERRQnSC2
 V7HuvFCxfa3Xcm2nAAjeXykvH2HOc8WTuu9Qbs/rcMBvqLeuq11FUVkV8BxrX0ktYzLL4fuvfzB
 7M+Wh955oCpIjn3LBfi+lz9JGeDsPaB//mhBFA/dgNucZ1JMDQ/HxwqWlMMdBYwNrcTBjtCL54p
 fFVjRsQiM0RvFcB2HU65MujsML8gk/cF0VJU4JYP1HfPfxq+amDX+xQ5HGfDEkuHo0CUlTcHDXv
 DFSOAxv5zp+L7qWATg/dwTdoegNlNqd0HABR4ZgHBOiOmhfg9Ho1OAeyWSYfk5jZ4DhZbv2rIo3
 ECPEkTZRJjsk9+L55WCYDzVZHYKrVq688sG/qbcufNU0Zg8vIu8vmuzfjKG7Sas5piDalmihuOw
 ancXYkkrAN7VroIJhoOmCtxUQxNhK4pe4szTMezOFc2snj+DQ48Hvw7MXc4gkc32aEyTiiH6CNl
 Fea0hP5zZ9GaHF4N0VQ==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b8d56 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=CwaOhjkCwhcN7lXlxcYA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1011 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Lemans firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..897319d54733 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -3824,6 +3824,13 @@ sram: sram@146d8000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,lemans-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			minidump_config: minidump-sram@1c {
 				reg = <0x1c 0x4>;
 			};

-- 
2.43.0

