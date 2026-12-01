Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139240;
	b=gXKkRdzsg7tmwJKEsqQDgOkQlGXaK6E70096tkRjRPSUAwhXxh46LXoqpRu55SqFLm5L
	 15iINOtOxvhXI6viURSlWmz8IVG9piAuPi8sN1lGERw87X1up/m+fgiFge7mb60rD0jKJ
	 lVqY6BUe6FaUpCXXthSHaEWlsOGcfgJ5VhFpDQJASIGWBuRslAFB6w97FWaIrprl0qU2I
	 Cc7Skt3D77MpG0Qx5wl/T1jNs1qSnVJhagpAJq3Gul2+cDN7BmZKxexaoHqdNxcohIE3Q
	 5BUnSE3sD5mf9xQxR4S0xbCG6nkvME0gGY66GMIxkVthLKdj6Qqjd1qK0UcKcwHKssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
	b=snhlmGKc1V1/7hl3sLbkr5P7PVRtHIpZBOC/6xMEQdmyqBTwPw9aMBk+ez2MjG93MSs0
	 zrs9r/PF0BtTutvJpNM8KqO/QSywONzunoQaXzDfCSpwu3zcq70g3YQ5j5bN2MYrxHKny
	 I7FOqV2dGr4HEan1bV4piTAZ/o8lEfUwbZfc/cITVoAfTI6IevjHzWidNmh8YQjCOGbbB
	 vyV5rzvmdnafABnGc+5ybl7Oq3FY+/tVWHL0bQAoyaoVHrnt8rY3+fwoFFvDCQMtqbdvw
	 6/JS/s3WX50aaaar4mFx3yq1qV/ALhABEmcWpVYpG/Xve8/qf5dA77bD2wcBxlxLD/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU0r9RA+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU9v1Y8V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F805606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F805606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU0r9RA+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU9v1Y8V
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7U0w1719922
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:33:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=; b=NU0r9RA+KS8MuYVc
	LVvx9ffRNpd2ii/aF32NZX35QvC11tLhbJY4jpHrQ5m9XwgyUkAhhlLofDx6/s2x
	PydRGzW7qf4ozMLt4aPz+C8QWnqf6+yZXd+QTL9M8PQCQB+08LZGdV6NWiOTEbNT
	/lGZRBUdr6fNHSeJ/kKfx5QtCT6WfsNA2bNDDLKUPns1zQcbkN3QMFUY6CLe80G5
	S8TFZnL9tqDCDuzhajPgeeVfdd9LtaHqWV8xcF20zWWb/TaiWW70ViKe0frS9eLH
	J7jEKJxbz3Skbl+Wu7Eix3p+f9zsDrQ5aCUqTGYaWaNypgBkD4qmh5XEddu5Vm5Q
	ogXjhQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg9ns8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:33:54 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386b8624cf7so7284359eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139227; x=1796744027; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
        b=RU9v1Y8VZmLmGINDewQxeSqMgcvNmRu+A194oSOZtTEWGMJPglw0VwLF9Iv+Z5XSXS
         is8byH8kxuR6WEyoX3O4KpDNEEsErpmRF2nZFGMg4Bo70WzI1OT6qaGbSFL5Hur/127/
         IIzbZB8D9jySvq5QQDY4ZOn33obUGdlpMPmKaCTXsWeufaHcJfw9H48YddFIF4SzcZKh
         qjdn3nJUpdfZB83vPVH/OvOBtCVituEeDEh0L5jLXujkwPjzM+sHNSXC6yECsWfHNQvJ
         zfVFY2+Ftr+J6oSUdr82/utG0xvnuBJzuM/+FzlZkD8Q7D0l+n9KPJjS4TZy6uCEaoKN
         WSgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139227; x=1796744027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
        b=z5C7ZqYQ1spzF5gopJwY+7ovQy6Qz3o0MBYYMz3zjcYzl5vMyAP3USZz5TSiOkDdQ7
         aRB2znMYn5xAoX9jhSHtFCawZi9bSmp6LPGL3lVOcWCruVuQg3x5Ab1xI6ZvbbySyQ+u
         0nbZiNsMOweIwaa7z0AKY5sqrKVvB6zbEAQeHAblF4oG5e4XNIA9NX1dkb0msWOBhx9h
         6B4OfXZd9G4Idv6x3UhLsYneyM3Mv0xefG6YM64FoCIP5cwhv+q9s33wZlEvwiQQR+rA
         x1Yg8tDIrsgNt/dKPF7eMzYtqPoGj0dgxSNCxrQaEBS2+TUUEzkhBXb5MOmWwGLklzdX
         6KWg==
X-Forwarded-Encrypted: i=1; AL+hErGp9wj3T2gD3mJ71btgm7FWtcXOCvN4nvZlZ1jA6f318jVp+Fzm7Z5HRY+xqCEh0HJFfN/fT87/y3gZzwU=@vger.kernel.org
X-Gm-Message-State: APuU4Z++jeoIvYp+hTr7HClePLi0+ym1OsO2hr/46Zu/PeOEBuQUIWrJ
	cpaQmHoNs4WkniyCvwP/RI7yyjnVI84xCSn3JoPcwhh6U/6xDMTDTC88gYlL0CRuxJH0vLauoLV
	Wt6dFO5keFF0Ef6wE4qmJ2ms+sM/GkczbrT/KWSZNizx15HTVbbRpsX6Ghe8ZRG6AshZG5z4L5W
	M=
X-Gm-Gg: AZFdTZdXGIe7cMwBeLmccJH8atRqdJByuWAG6g+NpDSwUp4lYBLdVgqE188+e/RxCf0
	9U4HWXCea8xRpPAjyjetVaT77sv06VAbb5wIVHe+acnXs0jzUN29355h7uHrsr7kiLmZgIGhKBh
	OMdzk7/qYypLvi/GMu+U1+BlEf6a1a7hQfTPvCLY33MfZC/uOIpIpdCxLoK0Ha2FHz4IYSaLQDg
	qlMnjh7DAM+tvj9wMkbr0tsjiL6vK166powm4sbKK0/bFXGc0lsV+/bLCr9Zk3ATK2lU9N/sK4J
	BJHEpK2A/d7ZmoTE4+mJFn8FC0iTfUDhoKnlSq73IdYc47D01dEPeG9kOpawiitZk4mdFHvC+Cp
	CVOveBy2ojxUO4yJ0k1TRQ+WMTT1xnRYtoeKFxoHRqxpgAfhmGOr68BzTxQ9/jpRNZfcgKjpQe/
	2LCAIB
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr29862622eec.37.1796139226706;
        Tue, 01 Dec 2026 07:33:46 -0800 (PST)
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr29862590eec.37.1796139226171;
        Tue, 01 Dec 2026 07:33:46 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:45 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:46 +0530
Subject: [PATCH v5 16/21] arm64: dts: qcom: kaanapali: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-16-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1200;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=jNVcJkR2usr8FPA9I+RxLzPLOvphenty9BLbgp1mGVA=;
 b=xP+AtDtJsHoeD9yAM95+L0hsEk4iTT+Vvy87pweocMiV+6iVJBorAnx6CYSq48r8+5jaYVqTS
 3+vnKWa7G4+AUh/eNLWS1D/1T/kvSiYo7j/qkPzhBAzhXtKtVD9U08J
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: XvbDWLdBRjIyKfkexmWatGCVE25yYrEb
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ee8e3 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=iVAGZxyPhfMzDMBdamgA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX4F+8zlV7vksM
 au0GXvJp7+JXMbmsl2x37r0uPHXYU8t5UmOwuAniIiEbwFwplRWknSiyZg2Oxa8A+ed5LSm774L
 +tOIFmpnwIilVIV5x4UgVZ06WmwCLAtqqgAIizviMRve5ktgOKk5MqO3LWJvliIFP9gdQfDKUOT
 hfn8YGuWNyzV8R0aAMAx7YR2fzgEZUsCMBXngQmKMjjmtwZfhUipK4lAu0hvnDqGd0Md5l7jucF
 9DJ/Nfj7r1//92DQGshXo9VLCaw/NPOF3sKv8EFhshk5+LLJSmWKsnD3NAZvyUTK8eiPxrJcqRv
 g5fTeDGvZXBSHH5eSsJDTRFVsYyiFI8FPzyRo7ZA1DP4rxHVohEIezbviUzxrDwyfunkeniFOP3
 gjtgi7ahZa6s3S4fu2S74U1DB5LFBZLjfaPdrIxLNCkBmQS2vVZVArt4W2oRpYZpjwwHs65Sa7g
 BQ1aIESEa37jCj9VWjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX+LUkxL6yak0J
 4GShA8zRViB00DLJjMHMjsNM5q6UOAVAhhpD7bdwIMZuQfg7W0t4y4D5sxrwRvHU9FdKLWgtI1R
 qATCLd9sVyUwUrxJ40zyoP0Ju05ydmc=
X-Proofpoint-GUID: XvbDWLdBRjIyKfkexmWatGCVE25yYrEb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Kaanapali the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bf..994be9006c13 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -2997,6 +2997,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		remoteproc_adsp: remoteproc@6800000 {

-- 
2.34.1

