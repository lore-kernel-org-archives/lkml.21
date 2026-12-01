Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139189;
	b=dcUjhAw7xX745/i2qMjxvbp/F3022fJoJjo/37eIlot4+zjK2toCj4JOHld3kgTXG7ag
	 02KgsLFFtkxz6H4p6dwXHiVRoO6lcC61Sk0IYbKMi+VffcfdkrigAMu2Vdy6SuD2BnXSb
	 MvDE4kBougfKSNIpm5PC3Zb+4HY9++A/Os2ir+7U2XJZoowJRWLlhnAn0d+3K+a+GezQw
	 eY6kGOPdF/ouAhkaa5eiUBnThDXdtICsBzOO9uX6vcmoIbK6ZU4i/mC5V2yHO/BS7mDmz
	 wU4o9t21SuGK5PeWxRGCBaebojwfTvhWjYZ21oU9OeVXmz54nzDPKKgvUqfkDh3QrKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
	b=szJJ108p0F7c8WCTRsDjvLw0pKo6E8XxqnOzCLmVtb060t7sr7jZddY37rusuUYpwcC2
	 84nAWUgRqy3a8XdJSFGWu5kcVj0YA5HzH3FKg4QKvR9ngCcTPPubUCvMu0VgdSv7BhSqL
	 2AB+8XAQZv6cTIgrcrLeu74qdTS0B46hdw6zE1aosWbAw4IMrCug23+Xsk4i46fm15zg0
	 J7wL7WURJ1Hk0D9Sp+uWcJLoT1qtH1wApN1AWLW390Bk1LQKTpKEInBsQcVhSlweEieed
	 Kude1PY+aewV6f/vPHD1xkw5cLyEettk/dxMhYHUjYHx2Qyz1lJsLhyF+Iwuo3HdjXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RGNB+EAI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fv3WAkhZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3ED606A338
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B3ED606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RGNB+EAI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fv3WAkhZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Hca2931660
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:33:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=; b=RGNB+EAIrRs3qkbq
	WSTC3vZFWKoln88MXTTqFhiJr6CHvK+8jxuJ+kbG/9tyQI/wqKvYNxp+0n4TlHAQ
	JS4DVgopFMFyavYuHWI2qx+eHGgChJJQWVamvX8jca+2EurLeXerMoQT8Fd7cmxj
	A04Xp7kvf4DglGMor/fAOkRiGAVjYEH8NGNqQZHdBPxTNvFvFS0oT5D/NrAs1Er3
	zLb859UHv7M4p5ymk3Xnu9irQDwprjNp/tvYKOv0kFF9Ptlkc0stQvCpsE8iMiAD
	gSFzr8Izkfc1cOZKtCGZ6FMfGsTaOTWo9bzlO9w0PnlWS/rLlGdzsExxXWpXTndG
	GnI8ww==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb631fc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:33:08 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so9432971eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139188; x=1796743988; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
        b=Fv3WAkhZHfKOwo164giXfJtad2MZWCMKRtUrCIoMIcZqMx7Y5vRZAAxOurddGdbeRv
         IdN1JG1cvNvPIVcQsz6Nr/XG93jZTLVBa565xpHq+SFLugAEAOdRV8uFoLy3gy05hHnE
         yFOwesMLAEs9RGYsOXFp2SbkJyhRImw/OKp8CBmqJJfLj2YM2dtBAXWsWIxLIDWTko9P
         oVqjyj6vfgJSGheVMKANeCgYCNWEI4t9g5659kafBYWJb14AQBMDz1sHG3eiqd5Hwrhe
         mQ62yr02AyGZEUH1aT9AI838+AcmPJrx/uQOOhcaYP7I5MF6QBobeMND79POqfCXjUv1
         yOoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139188; x=1796743988;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
        b=2OhSwVH4gHHOHDNUPWY4Dj7jZSudqqzQb8otfg4gJPjBmCR5ZY+FlICq1CSCbBgXwN
         nXeZxwarz2QDez01eeOaCE7+LcvQGpd6aAukYSzeHBEYC5WKM+3sZ4yLI6gnlhksTFU+
         noR3NBHmNmFLwQZe97QI0oAIifBr8NPUnOsGXlUsZFKMshdzd1xtAfcXemxgs4xxqwNV
         PRbnnyALdFkeDQ1wU8wMwKBO6a5Ym/SQN4yR/IhBwfWojos4t1yFNGuKBJ/oIu5PakFB
         YjuKH7Lo1tRonA4EfyRQg56HAJo4C6SGgMFMl0N3AvYzrFk5FD4DFOxDzRzU06XbBT3L
         4CfQ==
X-Forwarded-Encrypted: i=1; AL+hErF87EOuI8fcuB5B3JuthtBvcibQyLVqh9VhxyuKjvKIWlOoTUFjw7n9gxeLdo8yOiovwV5QjgZMtjR9OsY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/12qkbxgG1TEQTZ5hWXgmJZK61LvkGd6RnyuDHnGqh/nzaFjf2
	+Rb1X1tITlqM2Q8NkuFKM7tiGSujx7RMZV4WbhP74ACtIV31tTKIvYQHsWr5hfgXZLwD1fxMRvG
	7gpKKYFNsLe4fD4oq9RRXXgzYA62dJIBzTqk/kYmpOaAk+ZyXFpmUDlosHFcFu1vu2Fg=
X-Gm-Gg: AZFdTZdPENAAT5av1XZ48Fdd5v/oBSMJJ6wZ7tD14RufwJQn4S4gS/d3MEpSHeQ5p+x
	wrIiCS7SjnYiy6qKjQLHM+Vo3BmJ9uLE7D/UJEF1c3wkQHv1ZGN7xemvSIzbvXIi2WA6L2xGSED
	BQ+IyCVcHpIDpoos3gE8A9e9rLn25UYDr/cfrLwFlQr96SSJfXguWTMXylsC/bSCzgLe5ZfKNhY
	V0SNG06A5bVebyYX7qafE4mvKyOUnJxRetTdbhVGhrN+ryuMCTLVg7QjpWaRoIWmVeQAUEzaLtk
	MAdi1syFhRnUbp5Yl2jrNYzsNM3aaBPvx6bQ9YRW6oX3Uu8khpkIAMAs0+uQSmVeruWmoQLxqbc
	G28LqKahPJexJBQsC89fmHfgoeanLKZRr2DMgfqvZyoISNIBB7UGb5u/k1MIruMvRlbqzGhGnGr
	anJom9
X-Received: by 2002:a05:7300:d08a:b0:386:240c:19dd with SMTP id 5a478bee46e88-386241b6dc4mr33029298eec.9.1796139187405;
        Tue, 01 Dec 2026 07:33:07 -0800 (PST)
X-Received: by 2002:a05:7300:d08a:b0:386:240c:19dd with SMTP id 5a478bee46e88-386241b6dc4mr33029256eec.9.1796139186728;
        Tue, 01 Dec 2026 07:33:06 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:03 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:40 +0530
Subject: [PATCH v5 10/21] arm64: dts: qcom: sc8180x: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-10-4d22c4b85e30@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1173;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=KCcMjr1u5LE3+jEq63xfrpSFdmElofczmGLFTFvjT8k=;
 b=vwFbzvNQAKWVRaaI9LG9n+K5iyD4Tj3dgIwt6yjrb+IiHF1zUCsXFsNjk2BdA10lzKKqx3cpJ
 iC/c0DWzM19BywDCnCPuQNbbjZh33oKmJQiZuNB3CibKE1GejAxD59U
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6iE157toHy0a
 R4ZEw9bWTEs9E30mAtoN/NUoCseXx3pjfrtrirIqXvlYt2O8uekfDjzmjAtAvaRCYz3c1pNhv6c
 tuYMs5oY2zMdYDx8QeokLHnmnOisTxI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX/MZB9cPSJ+W2
 BuXDavPeDkxEjYL5Ei28odGY8b5p3q7JDvxgof1ZFdgZ/5dLJeD5vS0gfD3aW7H2sslrwkmZ25I
 dz1bpH0HyQB6EkLam5wXF4UPtRV0bFG9LAcDW1b/33Fsv966rRjpuXoBQgVqmi/j5RdPLSmE2K4
 gXztXRbqOrloqzOJfQ47aw0DXfYncICj7AHuLJNCT2BrfLXdI8F/wadSl2iofUZVqXHha77O7NX
 TiQWqXxjfxnq73slQqt7YFu4yER5LYKoKYNsjut97jorRdkYrIicEVUpsh3EfhivTRsgp9dmgy3
 UjPaxNVGsS8ajy3+McQ2gl5e5NR69BVj3DdJJqFZsKrEul8RAdde1hev2BulJ5vXg8Qb6nRN7g+
 x+vAuNzeT5ubIrpM5+7wYAbQV3wSuaWwi9zRKQ0gfjetsbaReu5Qevw3Hd2QVynBOwDd3M2lyYN
 dS4cGCAkBClLyI16TAg==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ee8b4 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=THzGGTBd8XYxRjXI8TEA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: THc_oWSK7LI429cfOSU-HtxKaqJi_2kX
X-Proofpoint-GUID: THc_oWSK7LI429cfOSU-HtxKaqJi_2kX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SC8180x the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index be79608b7161..acd05eac700c 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2410,6 +2410,8 @@ adreno_smmu: iommu@2ca0000 {
 			clock-names = "ahb", "bus", "iface";
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		tlmm: pinctrl@3100000 {

-- 
2.34.1

