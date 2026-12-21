Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867681;
	b=Lc0Yzg4PFqxDRK/v55GGYAG6fSYrIBm6xEzcfcOW9hXYfHjZBKkupsbLeFSqBQqPMB5E
	 qFdO0lFaq+4dOW1J0gOGWdji/J8t3csCJ98+t0MycObTt0j1xqpUAXv2bHyw4EO7FWX5C
	 O3HIq5xLTn8ixpQzJ29fZH44956fiRBhKTXbMtZdu/2vP987IIPdRd69Pfc7/Sv/XI0GU
	 7HnRkJ4ysB4+6TL617Uq3GxezuL9wzW+T+oI1CrLfDCsLp9eBSilmbDg42764gspkI5T+
	 qU2MPgfgGhbHBoI2z4ugss6Zzp0UPi3GWwmPO1af+PMl9COYVnnY+y93eyMrO/6Z9fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867681;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CDFzWz8jimS0KQ+zKLdZyJvSUbzYMA/shmWBbSDkj5g=;
	b=a1X+XXlJw5TqlyzmbuzHhr/NsliZTk7PAFH+sKJmu/GJ/WiWYr40cNuQuvoUdpjl3R6F
	 +O6Fv/I5oVOF+7zOIME+QHwuSTgcP869P7LXHHRTAMCtT5wSJpiEZyPkMip60tM5eNJET
	 MjjxXeMeRrPbvQSkd35zzZtH4ItFmPrTOyhTOYI9/pOIMELeWNMywxCbgznwe3dxotXwl
	 zU8MqT8k+NY7QgfjLuIUZVLQpxGTmOIPS73bepZksurUrKMOGhmeJqr6dabyKlhbxNiQv
	 jaXAVnZ0ZSPPqRWMFed5rFzKGP7gDRNmD1qDJO9Nao5N9Qb2V0VqQAEiH6ml5hd+mEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HCVaCXvS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=St30JzuK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD731606A688
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD731606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HCVaCXvS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=St30JzuK
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQDkJ1816491
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:41:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=CDFzWz8jimS0KQ+zKLdZyJvS
	UbzYMA/shmWBbSDkj5g=; b=HCVaCXvSKv6HiWrtzGc0BoSjoxRqK72XsbtiUw53
	3W63TUFpEf7DqUYuxncmSGidQBbLwD8OTE7844M+Pw9eiL7rWpaVXEXjxZta58Xn
	hWCHGrCVL0Y3dXpZf/sVgdY3QrwcKBT5+Dk+EPJA51dD8O9ZQ1D4MRBrk61cBMgK
	yTGyYp2fbPnNW11RTX+51aO+JWBaER60XtfVCDJCsw6pRQkcV5XMLXExzvzRgm+D
	XX4GyrW9/wqixKjxtIboAdROZVFUsqrNjtjFL/c5NR2DvIIPzwwC5LGsgVWM7jdA
	6Akr7Bc1nH47wliwG9RIFDaf4m99OFS8aJGByqRMVs1GKg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pg6y9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:41:19 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95370f75f10so249501385a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797867678; x=1798472478; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CDFzWz8jimS0KQ+zKLdZyJvSUbzYMA/shmWBbSDkj5g=;
        b=St30JzuKDWGbTTeLd2ATrxJ+71ptrzD77alZ9ipvxR99nSNMHnBiao1f+y2+CxknYb
         81zH2IeGFPXsZ7q7fc/ugGkJECcgwS/M9PDn5GVOxnmZKi7sJkwtezt++MA2OhouGPAl
         4eIa6Mq3C4Yy7yhOYE6ZefBRWkCDtSHRzBqQkWggvawBeaWhxIotrgugVmNn+Kf8FQa1
         6RXLlpnTbFkfuQs+HargINHcILklgz8nzssBA7bMz3+fjXy4PRSifC92TnCnpdWpWUEp
         m9wSiccmEJ21gXmrw5KLZ9bCTj/1nEAS7HHbYLTm/OaeuCnLFdpkH21cqhUGw3xm5QYH
         gPPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867678; x=1798472478;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CDFzWz8jimS0KQ+zKLdZyJvSUbzYMA/shmWBbSDkj5g=;
        b=WTBk9w6ShLE6lZS0mpBdfanHNMaNSy29r7ijP2EfjuZiKqpZlHnAPI1Jy9JSMcMk7w
         ii9diPljuVl6s9S357XiuYrwoS65tTgwDuwW1cBBJxbGcCAqJhtVYPd0zxLMoIqm7FQ0
         KS2tk01ryaGzTFKldtt+zx4Ai55/d8rrBHhysl1e8vtn+96toShWCtLMu0NY8DSARqBS
         z4702SSrS4VndHCRq/n2sw2wHVD5NgZ+MKoIkk4pIuV4v5/XAr1bgqgaxcgNm/k0nmB1
         oYAVnMiHntJbfbgg2n8co3+zsfsztcHRjke2MfxEqUMEYVig0Bah4paWSOIWu1ttQxKX
         Dk8A==
X-Forwarded-Encrypted: i=1; AL+hErFWQMVfJwi1mYBR6vBM/O6vbTp4RHR4loAmuS4Cc2CHSnT42viMFy0uS5IuDuvyaqlJzEwUKQmvLAiDM9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa80UU9YBsgs23zYZ3wLBrEkX/KyiBu5LvPFbVvAL+K5EweQjD
	guGg0QEeIYySV4aY9dghUEEcQqwFjvS55PVPGZSnsQ52tfu20+a8JYUpn2tgDeNRJZBBih3ziEK
	794KCgFu8BCFzbOrdAmaWb4Kq24MMxe1ZVtUk5jTaWoJxX8GX4ChjdOD2g4TFly1FKQ8=
X-Gm-Gg: AZFdTZeAUuHTwCyQE4CntDp6nWjElbKNjWfHBV2ka+6wNfnyRd3gdhwkh98+W/mrG4b
	OfHQljh6ZzZITFkdsAhYkjuUug5p38iXcfo++9vH+Np9U/fVDJlF2awhpiamls51DrC7GRnMdsY
	nnELZZGzP3TkTQ5wOS9FtNnBBpUuLZZk50rVZuHjd1KOUY9a7X7GUdw7Qta1Ln+xrmE/ew/KiMA
	NrTESUgcAaZAWEfuyokBfcctNBjSfBbky0toQbTuFA4FS0LDAG13jc7slJVFR5BHc+id0KP2Ycj
	0fnf1NsBPgllJg+SLclkSrM8ovHOvCficDoEhzZNB3zhzh69az+uY6bZIvfKJiWmgf+q8s+1NPg
	Yq7pOXlRklUt2Dhi/TH/Irsl0FpltOQGacju5E6rFD2d6gp7+qabVYqRFagffz1up8R/C/f9DCs
	Qcs2DHNVdmvlwArjw3rznjzlpVJdVkJWMQdDs2riU0mVxX6VqRGn48Rev1LfZ0djRLR4FDN0Oo
X-Received: by 2002:a05:620a:28ce:b0:94c:9193:af3d with SMTP id af79cd13be357-951dd0dc35amr1452421785a.36.1797867677950;
        Mon, 21 Dec 2026 07:41:17 -0800 (PST)
X-Received: by 2002:a05:620a:28ce:b0:94c:9193:af3d with SMTP id af79cd13be357-951dd0dc35amr1452413585a.36.1797867677335;
        Mon, 21 Dec 2026 07:41:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a85bsm1489520e87.72.2026.12.21.07.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:41:16 -0800 (PST)
Date: Mon, 21 Dec 2026 17:41:13 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>, linux-arm-msm@vger.kernel.org,
        op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
        linux-integrity@vger.kernel.org,
        Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/3] Add TPM support via Qualcomm TEE TPM TA
Message-ID: <hf4dtpauttlxyeilhn462nwe3k5mkefuztzgqkkwd4z3auyzae@7e7xbvsjk5ah>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b29489f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=QTb_0JKWY7oM6lVZCfEA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfX8vp90vVRhEq9
 5ep8+5oTyK2wTJ5ePFtlFxVEjYqxzzoKF+lO9Xu8XL6ggabOTB/TRlpegGmNywMW/HLfgES8Cif
 R8mxxr6bE5wq7WpMfKrzdoJ9ykzBtEk=
X-Proofpoint-GUID: gVz62hYmuB--K0uEmi5-8Yk8Zo7MT8bo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfXxGve7Z8fZEH2
 zjCjk1Uuk9M8jeVd+x1m4j7UYJC3+cToBesBMnBXqLHw122VV9SE9y9MuiS1TQ2lTKCxeQRsEW7
 19bIr662CsgKyLQ33dUFXlUHHGm4JyuPbIdYSIF3718W4eYrNIZWN7wiPbPhZrEJcW3N+x3j59e
 E/rFTbUZKKEG0UQnpTmVRbAHnlNuA75c2+aCYN613+uK8n4y3Ml2zyoVQovcx1tOSy6c+OOYmOQ
 QBWGSxAJdOWMZXl7BI++X4tAu/yJAuL1F3Py7hJvJKm1RUyenZFMrcI+3/B+d+91Kt/Cti3kNfp
 bsuopv5ns2bDWYs+GSAUuxZupOPkpswPl6NxCDuSFRq0/A/jirMICf6GqPbkDq3R0Gs69d/p1R5
 i+az9LqJKxuJEjFuRjiK6YMx1q0kDfm7SUQOErzeZkjG94aN2xIngxhYxGEDysZhAeahWAfWkWK
 hxQSKvM7nUlYPeIQDeA==
X-Proofpoint-ORIG-GUID: gVz62hYmuB--K0uEmi5-8Yk8Zo7MT8bo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210038

On Mon, Dec 21, 2026 at 08:50:34PM +0530, Kuldeep Singh wrote:
> Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
> a non-secure SPI channel from the kernel. Arm's Base Boot Security
> Requirements (BBSR) v1.4 require that access to go through TrustZone
> instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
> fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
> Execution Environment (QTEE), which talks to the dTPM (or implements an
> fTPM) on the kernel's behalf.
> 
> This series adds a kernel driver for that TA, built on the QCOMTEE
> object-IPC transport (drivers/tee/qcomtee/) already used to reach other
> QTEE services.
> 
> This patch series functionally depends on below(first 5 changes specially)
> for qtee service discovery.
> - https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
> 
> Tested on Glymur-crd target with tpm2-tools utility.

Please mention, does it work with the standard WP firmware? Would it
work on the COTS Glymur laptops?

> 
> Validations:
> - Get capabilities
> - Random number generator
> - RSA key creation, encryption and decryption.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

-- 
With best wishes
Dmitry
