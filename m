Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155107;
	b=Pt0RVzkT5I76yClfgnXoHqY5+4bI5Cul+fFqLLEwElQSGQbYax3FEa/F+h/wWVbLtSez
	 6Mey2ZCBa0l/SqP88V43njpktDGuhmFLOzSPC8cBOjCjdSMha29JFju1j4lwVePqLOCL5
	 buNYLndt2E9gnnU/RxQNDH55T3mkTbSq/NypYWQslsj8JXd7zzziqFnOl5j7W7K/rffkd
	 za6c3i3JagbzdTtPf7hV1pIHp+Nb3J4T4SqYnQePH6XcIzoRBBUsAJdHeTrDXWw6zDZQl
	 HySyarDOVnNw48ZePZNZpUvgk+59HeciFXszb6nsjqdlNf2h3fnCaIWUX+XWr+fZ++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155107;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=;
	b=WbXoqiqxCZypiENJWYlASOPxGmok3hVTBWeggxniQ4r/6gEhe44zj3bJH724zyI6qHiz
	 44jAMGl086zwLSGDw4EIwnqg3vV5MM6IdoHvlEzsvYai6Ylx8komlglcEkx4jqEO/neNV
	 0N6nccYYJ4nlBdeYasqWF4AJ0beZKoEKIMjF0KWp592tLwNkPQsbWCDnKRV/IhpawzB5P
	 E+o/b+n+RfQkDVcD6L2MUoeaqK0NzHkOOqnVl0CwDHTPl+5Rac5fm1v1K58UcJ6ICWVww
	 CIjznpuQO+ZhxKcR64Sabyn0aRDHBFLPKPy7ltr+qUpD3cEbjbHiKETPBDZjYX8JnzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lgT6ulGI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EnhLZwpu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3E8606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B3E8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lgT6ulGI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EnhLZwpu
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKl6rW2276573
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:31:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=; b=lgT6ulGI0N9m/VMz
	7S2R3Gp2IqwZtBCY/XDnZ+3Op2w1ZOm6SGYQawsryFN7X1RFpwSHGeqYwXVKWlAs
	cZMlw6Zc8uCEXeKqka6iScNyNkT4ubsBArnbORPctGFG4F7nIxL3ZVCGMBf6Oeen
	yC9dWB/fCdrXG4jE0z4tjC9i+yK17c2X8RIw5xwA5DJQ/MT8wwF9N9+QQQLPjYfN
	7xbdqQeRjFRRQlCuAaWboWZtAoK0MT4ok0kDakWjxoNQW7CnQDP7FuBWQQWUY0Ij
	UqlMtoluS4Tr8ZnDfpXTIcWkLGkIatLAXSQUhPCrxC249yWlvk4/eTvn7y9cxOaE
	wQkCmw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26w9pyx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:31:45 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9538d0fc59aso651748785a.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155105; x=1798759905; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=;
        b=EnhLZwpuDi43xrQMPY80jLRiflcQEUYR3jxUH+MEZn0zzIkZY94Go981SiAajQ3b7f
         8nEeouvkeAnMRSvyFNaaD2sUmehAJy9bKrUftCG1RwbVMgV0n9hzVUaHpIHJCTDee1hg
         iGykMnQxlMkIqESOWeyQ5r4FR87DhfSboO0TH81DtUP6fC2S5GWg5CAZUUaR89nh8tli
         OBbfNTNu7tnkOmAqCvYdBjTeyODhBNkwcJyIGj4lteV0GK6fJBG5UUFqn7i13dn/vZ+V
         qYTcjwQ9qv+cHgLOqpQo/jMeUUb4zb6lamiHZtrha8Gz5cxjt4S3U51kND9/2QpAj63J
         BUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155105; x=1798759905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=;
        b=pAkCpYDKx3WFWv8+vT9IgJD/Yb/R0CyKnH3EdA4q5271WYjRIovrYBrsLLdIi7oOru
         0h5r6jYIBhaYLa3FnITDHFZAjT4247Ud1SkcVRICqYv33MyN0ujrk/4TJmjHsL9mbo5g
         r865X+NsFes5F4f2jjphL67S2uWsf8XzeVpMIouF3AkFHBcE0OgeENdnvnwoDPWWgJ+8
         1OhhiQ4TFtpRUQLjh2aCvndmsxPkeqnTeITW4iAhmyssaGjAaSDpYjV9ekRvNO1ColiQ
         fhPJrkBfZMkKSssh1PJAc3CsRpXJiKZAz1AZ/vHbh7BddEyvcamZXe/uNSNsrcHLn6y8
         uaXQ==
X-Forwarded-Encrypted: i=1; AL+hErFhWjcM2y0rAvgPPUuueUdVDpZSQGoPSKA5Mv3o6/S2nkUbgDSltEy67GdEkb3SCdf8BwAJH6EqLfFmrEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uErfsYK4vkeWDWo21EjJnQifqRiYmAzlFtPsD2RV1SGWmvtWZFX
	DArTey68SOdDYkT0/OJsrycuIfztONIyRiruWN4WpDJwGzJ12npn9McuDUxUSwhHXbJMmc0nQre
	LN2BG4lnWbWhzYm7iEhJRJvqyFa+08EfY0iikixzcOGFAO2L+HA+YYUfDe64UzrIBbv8=
X-Gm-Gg: AZFdTZen+KMsGDbHr2MaaOd/CrUrHWgMod5tJ2WzGV4+gJWCHXcPjU9/nDlZTXq2pC/
	ogJQlnckIbtY/1ZeIbg2vPWJeQLwP2xAwr+WgkR9Ht1K8lzfMpb4LjQHuQETSU63WGQXrAEi3A9
	1ZM+hrPXq2ew3SB63+IIm6ITxFKKHRYryWmDgpgzH2F3jI3GDln5IzCuKTP8+1Z8jzkWYdKrHen
	sz11jhH0l3JH3ejlB7O25e+dI0N0IRkNMx4b5afDzxjO3BT8juzmtQ2OEqMvXXxXWMj4VoYAoh1
	Psn6NVEnSH/7Q5csTzWa3JtMUJWosNDLxNFCk5PdZGhlUVgp2cultJhrtipnQSh/dZZSYoTCyfn
	KiIfwZa9LT5BTMWZIglV7CDJmBFFsXlmJRFRN+ZVVhFqCD1VuJH7GrCuCuUjHxdSN4ZDVHbGJLC
	pVsCNlF12uaZOm+PTHbB3zy4zx35mN7OCcXjf9lgZkC2SV0l5xDejvVRBR04nayLLsyWpgcW2s
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr1881223485a.18.1798155105209;
        Thu, 24 Dec 2026 15:31:45 -0800 (PST)
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr1881220285a.18.1798155104671;
        Thu, 24 Dec 2026 15:31:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:09 +0200
Subject: [PATCH v3 6/6] iommu/msm: enable the clocks while probe programs
 the IOMMU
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
Message-Id: <20261225-fix-qcom-smmu-v3-6-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Joerg Roedel <jroedel@suse.de>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1619;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bbzb92wze6mkfru6hJk4IZtpzWGmX/Qt7eAU1Okq6N0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatFSddqBgd83dqfsT2iqdaPmCwkFmxdPfVQs
 OSb0+FQyieJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRQAKCRCLPIo+Aiko
 1ahGCACMlfiHWrjZ42LLMv/75IkSl+tXwY1XUIrJUIrPonzpq5qV1wo7B9f/UVU5tJxlXH+q95R
 kjL5L07jV6O7MiNAQRoHcEFb5rxjFmPyuR9MNJ7WmHccc6Y6HDWVpSQsbINF45uAmNAA5kGjRMX
 sgsdPgPgSkEgniCQRcdYXPmIfE9PsR7STSC0yurZckdyxKHsFNdGq+DVoyrBnURmevWZ0UABJdO
 o8Kgq7dxAiwwRhEaPpPyLPa72tKdKPvpq1MMOpc2sv5rrYOVMT5kRZu9bKqzHbYw7WiwR+yPkrz
 jNcuFQZnj+nGhInX8By7UmlF+3bKVSwKqRWvVwcNgKuwZjzZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: -JO1auLP9yJPiaCWlnJJw7_SixzgIfHZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX7fPwRqqFOXiw
 eYhEFSz5YY7mcqsfrLP4MPlmwLyz3gBskMTNau2ZTw204ArBAo5EoJVl4iKoE181RvYiyR0GyhU
 POUgby8fYcnvNCOHlLFhin9UK6mLXk8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX0ys7OyMa6LU3
 aP4Hi9Wb9V6W/N2OL+D13Rpxql0rOT1+Gn/k6DLuhc7pxXLrRM0TSafTNnACGwVL29SNU3fkVzi
 PeW6qatBd2AqkJBTsmpS3LsOm3XJDbOWZ6SmcxdAxRqdmZVkRI3CNRLDvRvR4j1u3rRl9zTtJ6B
 KEipON9ZSu23kW0k0L6tHLFw1NFsiKj7l6YcKv8k+0Af+iZ7kkNnjHxZjvvqOFTx7G7vdGdTEjP
 fSV4hNj/cGoFGy3d0PbVQIpNXHb5STj6SWv9lWrrdNMLbit+whfZXp7MZTX7ChTUv6ZAb84lxNu
 duC0k5dFBlQruGZFLs9BwDVMnjH5kmSZlrtCj791VTEFb2uNtG1FrbR6g1N+pK+PCMjvBo6PH+e
 8rfMCOaCyXreu0YfDdNKNJboPEruNire0rTW3HnKLOj5dW8ANeWDQArPuo8EP8fhTFO5n0GriOI
 GigFZs1wmnr5iFRkjww==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2dab62 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=cNpOhEZtgC5T2ox3zB0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: -JO1auLP9yJPiaCWlnJJw7_SixzgIfHZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093

msm_iommu_probe() resets every context bank and runs a test translation
through context 0 to read back the PAR register, but by then it has only
prepared the IOMMU clocks, never enabled them. The register accesses
work only as long as the bootloader or another consumer happens to have
left the clocks running; with them gated the accesses fault or read back
garbage, and the bogus PAR value fails the probe.

The clocks used to be enabled around this sequence until the switch to
DT probing dropped the clk_prepare_enable() calls. Enable them for the
duration of the register setup, the same way the attach and map paths
do.

Fixes: 109bd48ea2e1 ("iommu/msm: Add DT adaptation")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index dce9aa5475a6..1c7c0c3ac70e 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -824,6 +824,10 @@ static int msm_iommu_probe(struct platform_device *pdev)
 	}
 	iommu->ncb = val;
 
+	ret = __enable_clocks(iommu);
+	if (ret)
+		return dev_err_probe(iommu->dev, ret, "could not enable clocks\n");
+
 	msm_iommu_reset(iommu->base, iommu->ncb);
 	SET_M(iommu->base, 0, 1);
 	SET_PAR(iommu->base, 0, 0);
@@ -833,6 +837,8 @@ static int msm_iommu_probe(struct platform_device *pdev)
 	SET_V2PCFG(iommu->base, 0, 0);
 	SET_M(iommu->base, 0, 0);
 
+	__disable_clocks(iommu);
+
 	if (!par) {
 		pr_err("Invalid PAR value detected\n");
 		return -ENODEV;

-- 
2.47.3

