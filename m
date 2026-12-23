Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016348;
	b=rAGLDAJIctp+kFQRD8k6rQMaDPhIRlYhcAmzr69svSVpX9dsFipRN4+COVCHtp2rrSSt
	 HSycHRvU4PFauvTqr4wTLaorSK12vviuqDHjoov/qsgomY9fxHUWcyOfI166S19j8V0F5
	 ZD7WQTXNWKZtASpI7Mx/rqIJklWDMkTVoXswn8rNXT20hVwMePud3leaadGI0gW2O08sq
	 gtdN0/X7uow8VN6PIDGT65Cmd47je2O0YyCvWDUKCUOoE+nIcvONkmro6bwZisDHpvIwL
	 CL/VHj/UC9PJRQwlTW4Zij3Fo/H+4toMHyKrZ5o/n0zTp5YOBDxT4ldXgh8hScJmF9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=;
	b=emqOvmLZfDrMiIEqrOrloTfMrZMxdr4pQarMyZ0SU7b+wTDqQkdOv7gsASyj0QOrpgPb
	 pJbWJyGvFio+zcrozZamDELYPXBqw3WMS060CpUwA4W+rt64DsF2oeKwGQ469Ri1Qhsia
	 CiX0ZLJd8u6USkXQM0yhWAkwwQGx0YkBL8wHxBGWr3MI4Pky+Fwuf8SHjtrv/IyUW/jz9
	 I44DIQ34LFTOUdfGQN86BR3QUyu2h70nT2w+B8RNRNTRlxfcsKOBAIxYzXyk0nYkDmHZb
	 FJBivo3kAcdgtzOo4GdI9kJH7T/j6SrJR3kHV8XizL2XtKd+CGAXCpYKdbB/IWAUBzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZtmg08m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRS9QONM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B38606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B38606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZtmg08m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRS9QONM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7p1ow2160184
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=; b=YZtmg08mYCa8eaIf
	KDspnqZ3culyMFcksblKUlIHjcjo3PZnRBWB8cz5PmUV0MQ0m/h4nv06gw8nR6Ys
	EBwdrRwmwxBsPnyHKfeiJ8FSMXygRetjwzSmv2K/p/wyTInMZGhZVWCEBT7iyQrB
	mnms76YGuaadnM7mHhG1BRgq0uh2J0TC4Ck0CIg/7QTkb7c3kNtAOUP8D5qyUQFK
	6FkWrFVKuPVq2Z6zlKK14ifDm7EFEFa8co/fjmmbSgbqeF273pFVrNq1h5uT5x45
	NPTM+DPb48PgglGqUY2QmIhBfveeOaFuvqivnlX26TGrmqQr0u1HAO6eFTs9Mec1
	WyGA8Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8avv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:06 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f79fd09dcdso1147655ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016346; x=1798621146; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=;
        b=BRS9QONMdxsIk3isC8xBZJP/1rSLR7LYo62iBVTICJrsRyldsBW3nF8c1/zFrlOXhd
         hTIwbkV/mstRZjU15Z6YCF+9+tbwBdRyci8d+sV2coezRT3oaBCrpnIMNkPEznmch2QP
         h8Lk/MD5zrKD6GH87nfk4oUu5IsrKrIQnTcpeshfjdcN1PNUCakxVmE1upz0srv4GUeN
         RY2hizF7HnwTRbIp8oWmP4I7DpJYslqPqgxT/pZHkW+i4ScZKu6ZGnuolL9v5gxKpXQH
         xOE20eYUfTNhBuXvMdA6ZC3+EA78pXGNVL9PRIxG5sZ4FQl/+fkptRS3Qzbjpo284yOi
         3prg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016346; x=1798621146;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=;
        b=ZmhTPQELgmmaHfd87OBH3i0oBoPspAhOA4AaWdK7cZ07sIDm1hh4fCu4mpTl9HP5Kr
         OlG80kcBLJWyN2wMiOslqzdHQRn0YBKe6jsElDru8gvHDDe/FdQY9ZTLLPemHChZwkty
         CwqnTHPigdM9TWseAVVetAk8FrLhhPD1wLlc03RV3/80jvQJJyU95ArVYG6LNmavMDE5
         EKuaY50KWJdG9PpWlzZp0hDPR5YJVGS3F+kuT6f9Sdu5b7i66yL3vvvFMuJKxOcrPdiw
         FtQYyzjjQMJqRf1V2Rg4YjvtrDgR/CIR+LPd8o5cdQ8UDxsUngCitj/bpHhPb5bm8vDK
         EZmQ==
X-Forwarded-Encrypted: i=1; AL+hErHobg/T+5sxthFC8HGJ43+1zdtcreFozRZhAKI8eLKir8+Y24fkDqGXDtX6J/KH/XZsEo3w3NPAe2Ios5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn2Zj3sW1rFG0xpqYBHUdAMa9PpnE3h04BHpzQfXgADgsRM4jv
	vDOdnZwEP2cdLtnQE4pFyQ3gUcf01wb92WPwe4eQzCQ9M6XDj3pcHyruNh41IwpJBp1Xv51RboP
	HTDkc2Mgbv4/bLpbX3PG878Tpzwtv7g0MmRSCFLup9lfsPaGyCjSOqd3gXIN7baioS8E=
X-Gm-Gg: AZFdTZcXnOMmn9JKuius8PG8y9KmITYBoF2/wx91vuLLbeMMCYXbRyyTRBbobFrddSG
	Iz76HE6LXReRZXB062Jr2nGh6naJIc6Mi37Lsk9qpj4A8ZU1bck1BQTlQg4IgZIxQcdr8BE02z4
	hhHewO3B6u4yIwVRSt9Qz5pzgIFbNKUhQ/0/5se2VpkRPZzrNuoqzoVBMoBZ3cRwivyUtohgNH3
	RkxtKz4ku4wutiJJ5zMpqTKX9paSGcY1qobFlMAiWAD1diA86Ex9Fi96ShQjJ0yypn5/B00wqb/
	Jztb1byar5OhRorhldq/jo9OwBPUjJCL7RBM+zvgALdRl3CMdCHU6eEH1eKhjo6VlBJY+5oGQVA
	KtYeBtKgiL0PTd6R2iIMgClfEg4eEn+SDtOxlV3WTWb+wjdfOPPKCQVdtd4Jd8QgiYh1gMtCPGK
	anBuU83PMdasKGlGUh0IP7Bo8VIUniVbWCVfUnfAs8FSBleoaAZQ==
X-Received: by 2002:a17:902:cf12:b0:2ee:2557:4069 with SMTP id d9443c01a7336-2f7722c8b4fmr44178085ad.23.1798016345743;
        Wed, 23 Dec 2026 00:59:05 -0800 (PST)
X-Received: by 2002:a17:902:cf12:b0:2ee:2557:4069 with SMTP id d9443c01a7336-2f7722c8b4fmr44177785ad.23.1798016345251;
        Wed, 23 Dec 2026 00:59:05 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:04 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:06 +0800
Subject: [PATCH 5/9] arm64: dts: qcom: kaanapali: Add dump-table node to
 SRAM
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
Message-Id: <20261223-memory_dump-v1-5-d2c00c463ee4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=1225;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=dX+ONVtHhdZaEg5nqjqDNbDtrskqRG0uwdvBnVroMTg=;
 b=arh4UkGRR3FmaiOBLMYhuckKJ7wdy44dFWiimhMiVv0xjr1+AZhXjreLwFSlGrGL41BvELLi+
 Ic91jVdO0uODxY+VidR1Vu8kH1BqcY/WYfgsQo6e4JHtGSo+0aytYTQ
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX+cAnVy3xSH8f
 ElL6qYrrHy+Xt06ESu8BkS2UvOXnkIwu35enU2Ra4Ve+bi6wIllK+KHBmUr6GriegoPyYpThNNN
 3ZLsbqwWeyzJCdMTgss6lscToq6u77I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX2ojZ8qpTFMyK
 VVrf1nmUE0rulpHiGc3yZqDU9NiWXOFyjTeD/8fCEPukqdNCMA1WZXnzMXK1flRqoCwl+u5u5Bg
 z5+1+COsHuQaRvLBhfvG6xEAVyvmcGiWx7dwxx0RwgPVywJhKG2wmLI1F2QNkJBucQIQn7sG+w3
 Pg2ccn0C9sWrxlsFiFaRM21Y2Vcrp4u0UyvCeDAQP3c6sTs9xJvOmtlzNkiODotmade31Qa0EIw
 lVaivao569lRh2CxM98cEYYrKNziGk5MABLflN6ykuX3YdpnrOV1kPTVzHqgoX2cYDj4P6X52IN
 7XggD6Fo8X9SqAD5nMHg6e40YUe58ejAJwY3ndNnLHroqKShk6AAzpu86kIip2q96GaBYbbV87Q
 dyaqD+r2MrSyGwqwkQBgJO9HtyP3jqnBijMkOp8jFXMSV4y+21cDDepyHEnY+DZWD58pa7bWM2Y
 maBx3eQFuGcAwMBQ5bw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2b8d5a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=wCtTkUWZHO12G19cdbgA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: 4aWb7dgIMCaRZy8JtCD9m8tX-XEANNWc
X-Proofpoint-GUID: 4aWb7dgIMCaRZy8JtCD9m8tX-XEANNWc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Kaanapali firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a..9e9f9710d55b 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -6809,6 +6809,13 @@ sram@14680000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,kaanapali-dump-table",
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

