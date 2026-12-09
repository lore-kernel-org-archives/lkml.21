Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810551;
	b=XfN0h+7ikb38vcsvAnL4nfaqO32D4hvRUA/2ufTN83K65e1IBB7N2f3n3aR47uNoQiYf
	 SlmSCVo+rF7m8ur8ZwR6ceo8BdRbw+U3a1ffHwQmcQ25Lg6k8fKmfBVM5NbMlQMBeAH5I
	 eoHtsZvBLmFeGsmydrtYqTa2lRh6oNR+ClqOsLGpc6dTPVY/YojLajJ+b1Z0Rqvhd6Xzh
	 OCKg1jnsA6SAR7R4tVxEcyhfU7BQKx3I7NEzZs1F82Vg4+hBOoxJ6wPkY7zb1jni3v2kE
	 vLcrSvNnZ7Jeue4CquXUQC9c87SneLZAdovOHe52qW6IUdJj7efzJ43tKZsDVd7Z2jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pOcpgml/EHfc895HL/+e6T+BmWY6WioBzS2rdar0fZE=;
	b=0XCvGgxzVQ3n0PF3/wDwY36I9NKtM/O+l5eUcpucZJqJshvkYRiwIPCfCZ6UQpnMt9bR
	 3dAbn1UBgUtA+j0V3EH1AotZpsUjddAJSCK9Z/gcQnoQiFwLxqnHVeGI16g8urbpig13Y
	 Dzs/g1HspE88CfQ3Rm5AcrMAJIa4Vv26Rfq5X7Y8tc/zGbJSykOgdw8VreyO2C+wHB8AS
	 /nOljWDwZ/gqsRNfdSDs/Yh3jfUhbnhgJr3NMPUQB3BhwMcTjrMsfHMnZu/P0hqBwZTYT
	 k6ySkQl8mYq6CokDFbIWBKjJsoIwt/uph3HvsWZglkXKft2dc7cpQqHdPM7ZBvYzWCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Irsa84gX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JwKfdpSj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C61F606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C61F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Irsa84gX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JwKfdpSj
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a1421929196
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:02:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=pOcpgml/EHf
	c895HL/+e6T+BmWY6WioBzS2rdar0fZE=; b=Irsa84gXuinq6V2iAMWRM2UbJo2
	FHv7fm5Dz6UHwiwRobYDvMT3xR7pR6J/44kyPe+jhF414erQ1QQAI4xdqRXCRO1u
	i0hxwx39WCMVIyJiT0nLenasxAunw+PQX13YOy+7WSnJ6wzpkf1KCr82A+Csabjd
	HYWj2dyxp5lq9B8/Ns6Bho5Rb1FnGHmspgjrmKja83rp8LAmXuXCwGvtAXe//QL7
	ixbU5+/sPtAAVugQg62UDcllzcdwqVDjyiyzM9V8+hgnRIwUGIyAUjyNA006J3RS
	1lPCJAaHWmJ6xVcObg0UmcaALmCYCdKWhBXGvWFQSIrUB1OocBJFxbBdhAA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgphu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:02:29 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1129953eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810549; x=1797415349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOcpgml/EHfc895HL/+e6T+BmWY6WioBzS2rdar0fZE=;
        b=JwKfdpSjQDgPDVHyLNqqSsaw7baeIceBCn3udJXYYC6R2jnz2PISGF6XwVoGxxoOy5
         95ssVEsihm0QDaDnRpJPUNSj8j6/z+0fTy/ocsz2Ih3OBQR9m3Z0FEAFkPmsaNZRS/Qk
         NMCIFoLjos1YWGtvSzNyOhdlltXj08R/LPVDEtlACMI/l4BSftiZOFTF3VwHqqfjB0q8
         EZA0WExBTemhb4+wpigD/CM6VGRLzfzZteLFs79+uo/efCZVI3Zyxit/i++x488jRY/h
         4gdmpltxbIBEGsGZqWFARH+sO20czI3VilzpDym53aMRs0m2QJ4LyH2LIXCkO1r72hcJ
         7uHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810549; x=1797415349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pOcpgml/EHfc895HL/+e6T+BmWY6WioBzS2rdar0fZE=;
        b=qjqV+Mo4QZRnxcZijK60THy5/wSaarihYLile7WQ0erDPVYAiyyDagdPHJJ39vLhqe
         dnkOHOOsePJuMb7KBKctmomggJL7V2vM3SbsHNtVJ7Q0pajS8k03XlkXOQ5XTcIcQ3sR
         a6eP7kw+19rFoLp/EM1W8W/WmV9wVhJ+xjoEbCYF+VX1M//94gAKN+xteYG0eW/kCsy1
         +4cmqPCmZvylQKcNZg2VTi9QWzHWIXjA/kqbya9X552TuloHLK0CkRYTocuQdalaF5M6
         toIycf7jTv8ePGqRUJArERjWRFNgNO43E8AbpjO92tgrcDMFlMtBv+WGkFFUIw2pIgar
         UGsQ==
X-Forwarded-Encrypted: i=1; AL+hErGwV4xLhB2t7IuZjWw0KF3au35S5n6GvKOtQYYJ87RopHg897JkA7Rem7R8XR03HP0LbE9bAPfLZz53kRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqUSBjhLWPwOnOBJ4FoMeIUb+Y8IvOWnyUdqTZxL6oQp68pz+v
	xE5jB+ztI+mFZdH/W20R90+4S0wpjJWiOVIztcQ0NxxvEYXjJTjKiFx7RTtu0DA+409xtf+Hi3n
	fBFS1uAKrFX4ENgjfDSb5tWCtva1VVOFANyAo83AwA+8Xv8c11Q7m8/QLmW2oBB6depA=
X-Gm-Gg: AZFdTZfaT6bTu2bbGSl67AyFOfhOEyeoyGjzPFdn01Z9s1Mb5GVUwfOogDZsJliv478
	8o/N5XeKl7s4A+tJwUeFRiPnIj7QOHDHs9cKrYkLLvd4IArqtIwsKqKbEgMhjCodyfhrs5fVuvs
	WNBUdwFK0GNJtl8anrZnVOcK9X/Xi7Uf+FkKc15Jp4a1jurkwKGOLfQqykC6afMVO3+TUE8lfEC
	HJ++4qMSHRyySSKiYnRLa7DijDVrKlAlewRqdkKNNP/41VrAJtVF4cQmuGrhSbMpvBUvjaEP/Dq
	0Tas2MgPbeQe+cfXYtOXtuz/1qq/p44e2hVwyiXfsoR18ftxBPUIrvMFDCwL/wkfs14kN3Ik5D+
	D2w0ZR9jv9Oi42V15hJPIYzHM8aCuz7CMG9iJ2rDArwdQrd5UoQye7iLQhspqXIvWUu4CpF4tZY
	405/qVXqtGSWoqIZmeK+9sUAGf0LW2Oa3XEcSKLUzqHa5Z6FqeCjGi8Ui21VXyPfrjxw==
X-Received: by 2002:a05:7301:1824:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-389bc5b7147mr1955652eec.26.1796810548166;
        Wed, 09 Dec 2026 02:02:28 -0800 (PST)
X-Received: by 2002:a05:7301:1824:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-389bc5b7147mr1955626eec.26.1796810547460;
        Wed, 09 Dec 2026 02:02:27 -0800 (PST)
Received: from hu-nirjroy-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm7061063eec.21.2026.12.09.02.02.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:02:27 -0800 (PST)
From: Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>
Cc: Gavin Shan <gshan@redhat.com>, Linu Cherian <linu.cherian@arm.com>,
        Anshuman Khandual <anshuman.khandual@arm.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        ganapatrao.kulkarni@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com, nirjhar.roy@oss.qualcomm.com
Subject: [PATCH 2/2] arm64: cpufeature: add Qualcomm Oryon-104 to BBML3 allowlist
Date: Wed,  9 Dec 2026 15:30:54 +0530
Message-Id: <72f10d25c6a790297a9932c869887d5f8532a5c7.1796810195.git.nirjhar.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
References: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ucfinxELyg6nGf6XC18fxiUl5b1RyjwM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX03JHjxaZzfBo
 h9pRYqe48ORTJXpyEa7DRU/3E09qyafe6g5JrZFCy/OjIuS2Ebg13+VXBWPRjtqX0zdGPoGTioM
 YWMu3ULtML6bh7bZHbmz2KEzG1ZuspQDVLwSnyjTpNFeP7yynM25RCyF5xt54aJqkp2jCemMUJJ
 JlL1IERtPIeiFXJSPE0ebMlRzLaG66Fxwjvcpj23swu6MVWuNLl6UMK/OBCXwojtF3si12U61gY
 4UXL3L0zVmlRAhuDMiykp+07SLo/a/RiCtRAmSZVkFFK+7WBaOxdp8zRqs/RcoAUXCjceaufJW+
 lKXPvO3f0E6Ca3Tyjlsm8aoJc9hyFJ3XysovFawa48nJStrJ3dlYlperoWsHjM8TuFWMlxd/tJH
 oR4hsnnRpwKywJJ/PVN6ez/fd9cU7QcgkN8Gp6Nei3OJuGR7Y2ySICT6jn+7CEVZ+2BuPRxMsSl
 HovYKQaajfwDHRHKzLQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b192735 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=cFu3X0gEZ_VGLc87_YoA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: ucfinxELyg6nGf6XC18fxiUl5b1RyjwM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX0pNHObCPEe2Y
 zcr17scHehcmsOH40yEXJrrACXjY+mPYrNuRT3i+B7Hk5n+EVnoyLBrORERDqPeAsI/YBiHCbsX
 T49Vq0SYi8ORDCGAkWgrNZaDq6m2UR0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090036

Add Qualcomm Oryon-104 to the BBML3 allowlist so the kernel can detect
and enable the feature.

Signed-off-by: Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
---
 arch/arm64/kernel/cpufeature.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index c9c9a6889455..83609e5af9d1 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2029,6 +2029,7 @@ bool cpu_supports_bbml3(void)
 		/* Erratum 3683289 fixed in r1p1 */
 		MIDR_RANGE(MIDR_C1_ULTRA, 1, 1, 0xf, 0xf),
 		MIDR_RANGE(MIDR_C1_PREMIUM, 1, 1, 0xf, 0xf),
+		MIDR_RANGE(MIDR_QCOM_ORYON_104, 6, 0, 6, 0xf),
 		{}
 	};
 	u64 mmfr2 = __read_sysreg_by_encoding(SYS_ID_AA64MMFR2_EL1);
-- 
2.34.1

