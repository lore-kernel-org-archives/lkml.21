Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139180;
	b=15iZ9WOqYioLuDQc0EiP4YSRTyS1jGYcrR0jZZFCOZIaizIbpTdfC07mSquHDb+EC/uK
	 0+9/sufrzRL/D7rs7AET3J6gBR9n/C7jemHi931JgJmiZge5sQRyZkYm4MiFoHyr2yY+E
	 p9+U3vt+aeU5TIJqrrAsrssmCjaBbVQn7AYaKfCMGQcUFf8EOgE3gENt30S85L7NbAZLd
	 LIODPestcm0i7cfM9SU/v7TZi6tTeKfsuBxLifW0y/jd+9TM8Kk/a+NcmWZwobnXbeAPP
	 n0j4ThxmcIlaWU0SLgu/etY5Q7X4ZZzBzPN3xsIERLg5ifI8iC1NLsdlo6856nNDRBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
	b=XsKNy7oqtTcgwewetOC92U8YOnbYpMAo0zbaS9mpx7ojK75A0Bdr8JkRYisZB1qUNHTV
	 45D4W7bVs6sYt+IcDdL9UmNJg1lzqKVNeQl81sLByLmbMIblAVMVOX89UAbkU8cNl+rOG
	 E1WTrDvOlYfKK0o1CGYtATioOkOJsFyfdDsWc6XFokOY3B7dw2+r6+FDDeHgei4/ljbfG
	 UtBtBfjtZYKc6hylgpCmTCMWgTJ+/KF5fhyraqzsFKYFkZmbXHgoCUReESrv531MpLfjk
	 41qhcvuudCIyMwxo21d6cv4gzXXZN9YyRgS4bN5wPwazSGs87YOA4YiVsjLEDNVJMog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKNM1dPl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WLn0fHOd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE434606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE434606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKNM1dPl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WLn0fHOd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7WEo283864
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:32:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=; b=YKNM1dPlTtyxHj/F
	bJ4IAPlkaNWjkP4UAcW4q+KeDAFwnY5bgmhzz3mAtVX8d9NNZMVjYCTY7/UGDV7B
	m0ObREG90ArFrOjUd8AkKy9VNNUpGeYBO+MuFxmRNpZgOh+Xz1WV37sTBziG7WNf
	cd29GKROgRpXHyqgYEbCCu81AIPmWv7hs6OFE3UieRW9iR3LDdSlfEDmQ5aXZ+Od
	rdGl9frayyyBqrjCWQyB3jS7uRXBi0fjE+lSqMQFp3Y7KGoRbe7BBpchWZByckhT
	6ZTzWpaMR49yT6r9+BLitLJV6RKRPqzjx6XRMhpB5Pyi3dYr+VnZuCtJTkwljCY8
	IMSqbA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1tdu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:32:59 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386177b0516so4262762eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139178; x=1796743978; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
        b=WLn0fHOd3xpOBtApoRrqF3Vy+i+uZ7lVqKkmRt51BAFZg2C2U6Fo0Nk17Cz4qNUaeD
         yn9JMQsbCJt1oWuYxTJNStLRfO8J2TvEF025fP3VfqHl0I3zPbPSyhDdbZcXytfchnyD
         dSZh3Gyv/sB6kWzs45BXOzGwqRLiLJItlcWQTcMeQFYMa8s3pLsMsbdBPQGCN04e7Ev6
         6rBffyY5mHARuDIKr4E899Zjr10jZSi8PpT71F3uFQXaDfq58yMR2i6dgepP24Obd741
         6ksSE14PIqO6JgKXiVsd5EAzR9ixvn6fDXdQJGn+HTWaWRJbVfbA5xj6RhsgVhcTInGT
         Wlww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139178; x=1796743978;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
        b=T3kSbhb/qrMBkE7+EHXM3m/cbXKkovO/SfolJATm6HYfwg8qTJbPz8x3TzWkb7P5og
         nW/i0lcSo3loY3GfZiidRmXns4pZ1NJivgO+0vJsILoChjWzHvy0ZC64t10hb2JTiLiW
         nEaWYbqJVKGJIvrvsDYIJRTPhMRCJ6JVPQeIbKYI9H/Wf8UZ74GYsTZOrcshBgjUGvqL
         dZnEAJmfQNbVIDzNNT1VyVZ/ESgLf3uxyZxA2OVBzBmeceqREO1O8gb7jZx7LRIx0h0b
         PaDAf40LtVBDqO8EEDnOXysy4YweMuSWFEVP14VZfHs7OWJzXPdqfsWGd88wJLtjQF7b
         wSbg==
X-Forwarded-Encrypted: i=1; AL+hErGHrC2Txge0oCz5XY66Ga4YjVhjodZ+5qG2zzNgQjJZQcgmUdNX9i0YnE5U4sTH8b8DJAKqO8seQ/KE4X0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q7K7iUZbHhPhh8W7CgToXHz6d4pbZc/Zcgtuq6wzF/vDUFhk8
	6lYwGIuXENUC54O2L5Q/kNnnGjh1kcOHt0NBcjCImIFj1Jntwfh4i9Kaaz8e2QmP0JjdE0OOxM5
	FJOM8rAiI5Or14NsblhtzJf+EMojDTgxpNPdI8KkGu8XJ/WzBqsqgXBBHJI7kmDiFvDI=
X-Gm-Gg: AZFdTZcSstB11OIHHZUrRml2EanBfB2BMD5CthV8RYYIQrZ023XRlsCWqrULNgfrM6A
	QObCMXYu+j/7kkGgEyPoP9XgdlT0hfblTb38R1yjzPR2UYeoHy9iE+sJEGGbaJzw1ml2M1rQ//K
	U4ve25g9jPS7J/KYQbD6wAK649uPnqSUxMBeINXsQHb7yZyXsCsqNgOxCoXpiGL+O9qvs5aoqbK
	D1uq98xlqA4tBwgZSZlpwZq3nB7traGw31dDTNBVKB5z2JJirY6QIJlz3SzsxSBwtmszjtNn9m8
	svSXIx2+4euwjfeKIUIkn9uYBGqr7r0HdOjhYtjO8UiBQ3zEJszZWa+4hn7XykmUv6z9eJKx9wt
	y4V4GfYKpZIOZ1jGidKjUC0a/h5CCYiJq2YyR+7+eaWv5xTW5FlsqHfgl99iEVCX8IpHWsTv5Q4
	Rw235M
X-Received: by 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr38520832eec.6.1796139178205;
        Tue, 01 Dec 2026 07:32:58 -0800 (PST)
X-Received: by 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr38520788eec.6.1796139177556;
        Tue, 01 Dec 2026 07:32:57 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:57 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:39 +0530
Subject: [PATCH v5 09/21] arm64: dts: qcom: sm8350: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-9-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1154;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=NiURCZ8454KXc2nKDjvK6T3N9nTd/a9jlqXXlGdIBb4=;
 b=ZjhTU+e6gYUxktf2fF/tSzfmsLMesdVvFiwh66GC6qkOyauHS4KlWdg5JZwtBXEctNgsbgPCO
 HPcFPS+ZZTEAYuv+QKJrlLO7cEqmkhH8XWlgTKc9677X1xMD3ogFC+4
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: ozLSWuazaLjYiJam6OtUULFYB-EgjeRV
X-Proofpoint-GUID: ozLSWuazaLjYiJam6OtUULFYB-EgjeRV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX4rzvJmiog2UO
 xpBJtIX1AwyqsfCCT3zfhIG/1HU/SB+EnYfNf9FAQrwBlnHb/UsStJEuR81/QkkmkU3YLS82XzV
 YkpwPUc71Nllu/bluy+im4peYTK8E5OHFS4UOuU2JvXi6Db5w+oXdgvAUlsD9JDr5mO+T4yZRse
 4yvwRgSIJ7iBSSZEFK0lN1KXdN0qzmgsQEB7FHNxbM6LIHe5lKuDyRKmqofupGGMgz8Dnj6fkNL
 cHtTofKfYVupXXRFnZwIvUP1dzFZrivjMFCUhgG9Z1cFA+2nN5KoLYpUo/xIXJ/OCgHV326I7cY
 hQWxFg4datei/+PPbD/eT7LJTZ9Z7U9CvObePTXgqN4ydUlPxEyDkiDMw6ay3AEO8Zbjoq7hZ/F
 WVXYwdRoloiHOhn22HozHjb1JMs19AwowCI8Yn8t0PzHcWXiWFQC+nYYrzK5T/n4KT9ji1ouUeT
 nwhNLTxECn1IyoRhLgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6wuioYeEvW7e
 K0gVkuFNvxVAdiqklRNVpUTYBV2hZyXLXieyQfbxIKf+p/mLaaA7sO3EYIAB7cNb65PDi/aZfbS
 q6qmXcqE69tutW70x6V+JrP3X+n1mhk=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ee8ab cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=tc1TWAvYerzeY2VvnAsA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SM8350 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index 7b9966e8fd4d..4edcb06dbae8 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -2566,6 +2566,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		lpass_ag_noc: interconnect@3c40000 {

-- 
2.34.1

