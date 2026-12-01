Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139255;
	b=gBCrwzb8NYRAHIdSNoXfJwT8Z0qoEypijq4oNhU8Eq77utLkTaLHjFBUTkjv1d4jrnAH
	 Fo7K/CyROoAElLJhCqtYGSXWPwlgJs/OmpAVWP2OgjSHuZhEupPOJxTWPYHVdy1Zcnx9d
	 HOLUuwH/ZVn+/OW7xTVx/KsFNczypPqQqblKOUpbn2xFUm0ySZ5y1IwBAMzaPZz+qxNZJ
	 I5Pc5kyNWczdpIFne/cn/H76R85eaQ1j2JUex0TevW90YjjRS2Umz6QGaNO1rVbShbExH
	 d/KxQmuGYOiiMCUK4jTtDFHNjMCcP3f7HpHj/4CDGx90MCm3v5bJ6d6LQ81iW2Nwg5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
	b=WWj2lIbOWnAd7KopayouygXwwLcSzurCRxEGNsQPcZzbA2d1WXslMJxivSy9tb61kEDO
	 Tryb0INNaUgWH+GBY6ARWiaugjlWb6XgLaXZEDChd+X/j6qXeJ+nDQWHbQRqJYvYPavF3
	 GjUQdLX2HX+NfMKtKsDpFeqtg4O+uKFKCdk4iEB8c7gnaPs5PBmJOPP0A8rpKNi7D5SWH
	 uV8KGWdMaSSXsMhvQUE/5riF7JuHoK7zwDw2RviBIivfRk3vkGmD3JcEPGWortUir21tn
	 z2HAcuzJovb3ymg44nll9/4NLsJFkabbupN4j7gtHvEznJc6toZo+jS2qejMBXsmM9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKQxqdGf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lgdx2Rzi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F141D606A330
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F141D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKQxqdGf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lgdx2Rzi
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F88xj2103068
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:34:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=; b=hKQxqdGfUpIDEqXR
	lqzVKeP8wrLKlDhMZvDQFRJxO6W/F5G3nAUzTEqiHOUtRVeMW+zeoAiCBmMHhz7A
	tDAQRKJ2eneHlWogmZisxIX7CR9kjuhCcL2zq9mO3zSFJu+I7Pvn6HaR6AhBcJGw
	ctOH52OC91H4+lUpwth0vLa7n3Pl2jovlkLJ1bOMi2q0LFzxu/NdgcwWEgwPXy8V
	LC3/h489m3yqBddCGxKlJZADtqpWkQfaDE1mnTA4Fbf8ZzKbLitWBIbd5xCuVUM/
	MRMAitUrpaoW9c7IfTa22qrevnQEwcL67xFltzxU/d55XHf2+j2FH0iRRretUYeX
	+G9exw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tj47-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:34:14 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so9434848eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139253; x=1796744053; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
        b=Lgdx2Rzi9pKv0W48ZDpyyZcTvZmZygHq7wIlNpiypQD6p+GfdEHQwxpqHta7ilxUsu
         LKcry3loeP1KsohGIthXskDKCb8TqjwPUb8BzQL2lAt9pbTuLWc23fSsVnUrejeny9E+
         gYONTGtOV0/ebTzNCDpwzBDSPlXmeIXCAB52AyHc17ICN0IssX5ZSWMQuJrrWKKZ/xNj
         0wecqX08uS1sBdcb5ApWZg1PiAI56HQP2mLgnVO2qU9+bipXW6GjM/C15hQ82u+u2JOb
         e+HGRelGuoRHHeTfJ5hS4pOOqWBNDvk2mKLorfRTV6mYvfKftaj/+fskTF3zh7XXk5wu
         Nvqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139253; x=1796744053;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
        b=J8gUOAv1imGCHRkQx160bLtlDWnEHBkEPaR/5zV3tuGJLoIyuf/6+YgdANO6gWePl4
         /xAqmOgP/0yPdQfESIdsg4QAmO+Ke3QSUCRL6nhuEome4YLuxTSTn+VJocEfeXnp3e9C
         Qq4uDgQ3r745Teke+0EjJ1UOhCkbNHI29lGZFU6zMKzMwDAU5mNntP4nsFxFSVF9/RqD
         f08ovssDg1eBtIEGiHovPQJYBmt/zaJkllG2R/HwrfvqJTJ4jLRh98es4vYWHeO55sOb
         GP7Y33YAz2VTLPwNoQEGw4mVAeHciVJBu9LDofs6VEGOesSLTM1wuF3R0yH2yVDqdcMt
         hstA==
X-Forwarded-Encrypted: i=1; AL+hErEzv6MvHCN/evUsDpRX956D3hBA6H8puMtMoSTUUQ9Y4vQw3Xx9GFhiSJ4+Z+20YikAim81SGV7RUBWjm8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wAlIXEKS05m3X3yiujshmVfPb/b333mxLXBI/IfXvHjfhtss9
	qZrFjPU45NMCaJHFk4uXlCkUkFJCFhhtyDavPpDBj6XIKB9E3OWQJECSoBPhMPa4fz57tUAsZRA
	978js1oVpV/xE9iljoECXG1vE6SWFmwyBwhC5+vZI7H49GcNf+Ht7BKYO6FRpe7RisIA=
X-Gm-Gg: AZFdTZdsXAwkbgUHMR22HRieIkuy+04P4tWEQMa6DX0UYncLbFLvEdisbsaDbKSZGwr
	pQw3cr1Vepou3IErKxZRkO9wmIGyPJltCrc6b2KQFJeVuYD+1K0+0Nph4TmbRUSr1lfBYuV9PjI
	mDS9jX9AqXmqSK97wSpCtSAsBnc2DXg9hFMMg9FIMAnGOtaT5TAU+y/Qh/I/Ioywo+gu4F29pj8
	yPSheZCzNOjnXpslZqroHFAPGpYAlE0pG7/5sP39osPMI4Vp9eaoWHsjKLIwKtF19IaMeOcytD6
	o+UJwzWnatvzVCz0QsSb6svktjFXdqD+tsbjwHLhNcI0xU2okhKO9p2A27MtiykAGDLGuixTEsc
	CNDzoAXcm518q0ddox9sajRj50IZMFoNPyMyAOSvNdcF1t6rbmROuCSjj8vrVlHLZj0RUCgRFRr
	oT5D8W
X-Received: by 2002:a05:7301:4301:b0:386:548e:e533 with SMTP id 5a478bee46e88-386548ee6c3mr35606980eec.18.1796139252770;
        Tue, 01 Dec 2026 07:34:12 -0800 (PST)
X-Received: by 2002:a05:7301:4301:b0:386:548e:e533 with SMTP id 5a478bee46e88-386548ee6c3mr35606938eec.18.1796139252053;
        Tue, 01 Dec 2026 07:34:12 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:11 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:50 +0530
Subject: [PATCH v5 20/21] arm64: dts: qcom: sar2130p: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-20-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1172;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=l9tXhIqTJ4SJRM+WSSD6H6krfnTBmahV9r2gL0Ndhcw=;
 b=KNw3OUNSuQbasHcnf6ryrEaybGnFAJzssZCqLRHCXCu+vFhoQZ+9amJvkDb0CplAvQNw6fcYO
 e7QWNQhE51KAlXGDGUdW3umF1zs7GKQ4u00kfg7BayrS+VzOpMy1Y42
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX4Le3kEK5geQW
 LLtja3xynzZmfHZSs7FbZr3tNcvJwYfU1/YjqvI2wLM5//vigny8khhNxGyXbeumZC/fYXgDR7H
 bupDskkhtqXGuzPdld0pUNk8/n3NGRJTdflSXgXlxgQAe1xCNyEZlSn+VSHVrZe6/7BkEBAXuqd
 LuuYvGjJqdNU9mZH4CvqwQy/5xn1cNPBHA9U0JFjFJZG15B6RilCr0Q42Z8/7ZRs8lz1d192AZX
 /8SEPjNpG6p6Q22CKYVYqfrN78quSGCjnALnIitrlY4vmv6eZIDLA12qkWA1FzvfzH8KXDFhp8c
 j2Pz5H3stdxRYrbws/Nrk5Px3aTlb0pawSi+16+/CDYU5e05wI4G+iO5QbuC3eDbxGEI7XNvVRx
 tefOosMu9lh41S5Gi5Akfkjv63SvBPMh/QVv2TeKHtL0EIk2pWNB7WK7y7TcBK/axj/mwkOTzE/
 29u9Q17Qu99ynq2sXJw==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ee8f6 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=BzZyaU2VGnUrTJno3XcA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7rigM2BpGVo/
 sr91ZLN/Pvt7Co4jJhRQW7ZLLOfnToKtVivGnSd88Kp16M6yefSTAGNSgiNg5pf9bUxZ02q1ODV
 tXMV6KDRpXcJn3SfXuzmxw9oB/bHIv8=
X-Proofpoint-GUID: tadhNLnS1KkMw8x7ELnVOlvQ6k-udTGt
X-Proofpoint-ORIG-GUID: tadhNLnS1KkMw8x7ELnVOlvQ6k-udTGt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On SAR2130P the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sar2130p.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sar2130p.dtsi b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
index cc4077005e66..950fb83f26db 100644
--- a/arch/arm64/boot/dts/qcom/sar2130p.dtsi
+++ b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
@@ -1857,6 +1857,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		usb_1_hsphy: phy@88e3000 {

-- 
2.34.1

