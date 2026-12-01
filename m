Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139141;
	b=s3qXACwPEeTCabnWlo2/CIhFHTV1A+qpiRnpyHKCTGAZ0B5Jth2vr8CYV38R1m+66SuJ
	 nj3D54PFjniMcyNq5RSJTB6A93/0lr3RwcxrUSOgzDw0+H0CfvDbS9+AjfqN5R6iLVzvk
	 tC6Dcx9ahnO0/JUcKv05Ro6w3QJQoUHuWpkQ4CQZPwdqZm/7Ql7mrgSE03BcYPn0jD673
	 6JKGrS3NUAFMCWEuNsFyn2AkU5VeAaJMv+4UJi6EgswpkO7ZWvgFeF8Ju9TC+42Ci2wgv
	 YOy2idRrA33zEeOrG8Y0+FSKiCPKbXE5Y/c8UWwJthKhY67IkUTQBnE0ycGI0yD36vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
	b=gM/BRaOnsLY8KaNPqCxZZrsIwRjCakjKdurf93DuOS4s4+t/pL6UVN6uQI+vMb8X/3Kg
	 VFS3DpBesjGvuXQ8y5CsOSY/CEMsGXYGa3K8gre36sd3DdBOm0rw7LMBTlGWS5LTsDkgs
	 lHcgrn0Z5zox2A17oGByVI7rcdQe1iWDGl87sEnG3u+HH90mdN/5LUWK7hcO4+6s7HqmI
	 D1yCS2+AlHBDJOXL4Tg1IZFcforwHfACTfiYh22HxRN2bAkkVeSPdUO6wfyy+85M3PgOT
	 tDmGa1wvieH2D6hiDY/WTeuFQJxfPxOSsF8cnqOWIEIHIRX7T/URdIs7FrsM0A7kp5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckRaHDu8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPtMLTVn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0344B606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0344B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckRaHDu8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPtMLTVn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7FD42931603
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:32:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=; b=ckRaHDu8Sd8fjWQU
	7VCpv6Fy4xmjRTuRuYWi3NvQNaH2m0ZukHjff5pwr2l/pHoE/HWEjJXE9q7GtCSf
	L63bAgzv/u5HKgPfnLmXu+ad9cy9b7NSwJ3H0UFVxEXAB+WXoixJ55+KrPVFeS+0
	q6TcIdA7ANBJNt1+Q3U553CgN2wewWuQTnTajaYDZZW5OQnF2NpQxkKKMniLj5oJ
	yq3CKmDYapY8+AfyrZB+ShwRv7TAg1hBMtyOreQP2/nk0Y7jhGZiwMJyIEZI2sqz
	1djHEW/vKkIwf0Xu2h0cRpBmpB5OWREp35aOsZ0eJtTZtahBP/pczbREownQ8FdZ
	1yQDAg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb631ax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:32:20 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869accaac2so7694734eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139140; x=1796743940; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
        b=QPtMLTVn4rzbyRludKyoWtIwGKpcN1FMVm8zoQn7GDc8Gb+hnjlt7/O15AoSY+K5tk
         WPMpsstrLNcZoTxEdkwoVn8cZd93QR8QWIY5hbAZIqx8k17gTEAj+2ns8JySK5Te09TV
         pYa8ry/2X76mRSRNnVgrVin2bYE+Ze//jyEvMFNQZ4jC6wXIXE+7jCtkZZKmXEtP4tEq
         3X4sbiQgSgGL83RWXw/v9MyZUWyMYXWOplp/pJ85qfffKQfCh+hhgFv8cp/fZHz+yE+j
         OYQRyAZfeS9p6ScbBe3Jpii6351eaAPLoXPXVmeMDceIGhE/TOTRpqgngYY5qvHRCFa2
         sEUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139140; x=1796743940;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
        b=uMI44FP/eVZp8gb+XlBJbfpDeCkaemUE3htJd7orWphYr+vUApPxcNmSNYV8Jnqh9r
         qNTSrhE7MlR3zwcGOeucyiapTceN6pFoGquFaPjR4905R6gUhONk74g9cOvl086KXt0x
         XiT4OpRUvR9mitl2d6wdOge9JamTDTkxyLrtUfzGOnkytsG64s9ebEDqi1/Srm3/Adf1
         nNgSQkLSu2n+ci34NZrohhdSjw5A1w/ABHqA2tNAGRDzSXFR12bFk8XFdNf5r7cvrmCS
         QLut4/HZzo3KO82/IwPyLKdTmQVX3vrlAQCDd+0nhcBSlnzpw82clIsaqilmuxDjMCrm
         rATg==
X-Forwarded-Encrypted: i=1; AL+hErHxGYccPuumcr/oQG+H7vNfg2Puoj/yMxrljY1O7NoAz1RTxW3xl/itdGvtzZWTvNWpG2AMEB8su8SLho4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8chFw1lY2o4iDdjleMvtmRaRreRX6BNRxoeR162BJGBPTNbjAT
	6UTZdtkwzthUFW69NZyPXnPRB+K5aPq/ua+UtLC/vucrn+husbQgt4XzyrfRZYBTO4/RN972qvn
	g197tJaPBBdpS7RHb/GCosCZsGsbn1A1liK9BMsfFZ/Xc9BpbL3bzLG4RDyFPkZxflz0=
X-Gm-Gg: AZFdTZcyxdAAlvv0GfLZLhNSf99SsyDQvhBy5w8XhtAJeRuZoP5I5g8ToH1WYmc/mhv
	8Viv0n51hA+7A/XcOI3/DPZTyazxYR42zSpx9qytRzgnyWAkbLoKCHdh52Smw3q9Xm7hGwk1+3T
	7N/IIQAPAtkyJvy7E2LMBbr4BZsI1kUOjtZM7UCd4GXfvMYR32eo5yZV/Ndlem5VMJKUwhGHjs9
	q4BsefBGvqZYo1vBN7aLBfPl1dB/VfYKq644/XoRxG+i6fA4z+GYeGEl5FL3/i+FYjIk194toKM
	kI7NieOqSWrpCJg6yVbpb9ZQ+xuLUGy90mP+I79fWBsY6MSoLOpGCKYtmDdXeyR9rXKQqB2kVfI
	uwraD0EmXpIDHQOlHRrtlPsmbQDVBhsIqvEeOwjf7Pq+Yxk/RtUw4x2yXNm1tXjqfM7E0Xdb3jG
	EimsIg
X-Received: by 2002:a05:7300:d58c:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38715876cb7mr4353927eec.7.1796139137239;
        Tue, 01 Dec 2026 07:32:17 -0800 (PST)
X-Received: by 2002:a05:7300:d58c:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38715876cb7mr4353882eec.7.1796139136484;
        Tue, 01 Dec 2026 07:32:16 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:16 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:33 +0530
Subject: [PATCH v5 03/21] arm64: dts: qcom: kodiak: Add GEM_NOC
 interconnect for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-3-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Val Packett <val@packett.cool>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1179;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=FKUHukCpObT0gY+pOR42ZSULE/0KsOTRS/Z8Ul+SS7Y=;
 b=GqAdpTDUxVc+fLTYBPhXfOju2xcVyhvRbp5gzLU5eHB4zJaISAX5LQylp7FYN+umeaVb3YAhh
 h//hGziI+WBAAgrUOWWJRAX8C37RHdDrydvXjNpCmiwK1mSFi5Kzj2i
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXxUaDRc0rT+vm
 W43Yn2nlhJ+/DEBzBJtWLfKD6ZpxTKcDJJHZUirxjQ4qRDBnNdZq2B22Nw4dBbmerlnpEl909N0
 /GZMjumDeIf7Th6rTSH6uzYHHTGH6Q0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0jPwVLb639i2
 hdG1j4xhvLOIryzO51YVwd/cVJrsn9g6zapbLq3+8PWUpYeBDllKhC7iwAZmuql5+oe/Xt/KN55
 Arq4lvskRCbuyr3s0VxzoiKSwqgzZTW68ud8vdNakT62vzvKmdqmCt61jfQIT/8+iadr57TkGDH
 tS36IS29dkjrBVSTZLE0OwoFUvCQUBQeGvpMa6JWDddjmQLptW/w6GpG0ySJNXqsrL3ITxKcSeQ
 jj7gG3FEO20YRfvHQscCIbwukkw8pWgfUCkur96cht64SsoszlmVoPf9RfPlCpt0OGM79SQeb8C
 3w0uKPFRj748ldXYfzkbwW/srXgfNW/xajMAMVfm0Bip52UFUJFQjLaYH4TVWqw2biYIKkJFU7l
 EdCyMkrfbsgQ3XM+F110XOhtdQ8XYZpGGmWkjXyQ4NgwZn28hiixQZgvdzny1iUj/0xmgN2smV5
 D/8O6oCwwW2o7envdbw==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ee884 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=wmxX9RSyIuGEu2EnybwA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: tDvy0zMo7xHdQ3x_xRDMuMizN6KAFB3z
X-Proofpoint-GUID: tDvy0zMo7xHdQ3x_xRDMuMizN6KAFB3z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Kodiak platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # sm7325-motorola-dubai
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..c142c7cb509f 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -3413,6 +3413,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gfx_0_tbu: tbu@3dd9000 {

-- 
2.34.1

