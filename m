Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097550;
	b=XZG7VFE9B+XbbgOT3yo5Xfr32mgVmOSRK9Gf+zrv9TxkYjVDz+6A5qGSXqP+jnmAUbPI
	 vzLeZMktZguEenno9s7B+80Vd/KWmPu36+9IOn38k2t3GWFtRzcIW8FupuPvvqzYGkM31
	 wmTCYXIhMBwk/RVFgLnGfGwoB0/mtlXZA7Fcm6Dx8/IQIvu322Lu37g8i/IdpZCG4jACt
	 iSdDz0f/niArA1fWr0bo8kbcVGowpnHodZnINPVc4u8z+qxka8xPMGL70Qh39EEFG+YVR
	 sY6GhyhjjpksDtovv7gk2Ysbfx9armc2FlZks4WFKPMCX2KcWrAebA+U/f1XDwUwSPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
	b=mk2tFiO5TuijliDQXC4Mf5HO8X5bzIA1gwjjjabw1zEpSgjPVqNg2WNQ16pXLj66eRql
	 JrKRQkmkc9bc+Kjc5nDoqpY7gD+zsPAUWYOZKlvLXJNCnLk5YuEKLFiYX8pgWwQ//zZoF
	 88y+fteyusRoE7K8wV85sWQ6SxRcujkc/O2M3me6jaU3nt0F0HzoO3LixGSPk/D0iFOz3
	 WLdtGRmwUen4uTWgFB8NFhLeNWVVTcVNBJzDqo56cNzM/vyq8dIkudSgxGktpDRedu773
	 0TQUEfGxPfXb01XeXCpw4ij7owV9fpwXvluQfghzlZsof4jRkMCLdl6a/2PqVeu8SAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XL7Nzcrc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFFnsDvG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBB7606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DBB7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XL7Nzcrc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFFnsDvG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58aTU161314
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:45:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:references
	:subject:to; s=qcppdkim1; bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH
	9UUH9+CU=; b=XL7NzcrcGCsNY40ntzKgA87WnC7ZVGP35sBUiLVAV9L0oqIASfG
	NUFiXkn38/B4C0m0YHXIaTk1Cox411FdaeFUJ8VEe8wmtKxNJduUQuvDzYXCrXFw
	oQlJtmnSS1FHQ2zUlaijxpxaRhpGKJVghCyDo99/nPWSB6/EZ3wq+OcAgPTrXGOV
	QS3L2z14wGmWguT3kIiRHTyZNlWII0Vb1/6pGyE+cpJvPCFgq61Lvqto4lA/aLH+
	5qb1zgxzoqNraHSlwxqEkaDnG/SHKRktZWaWxvud2iLREYq2xSXKw0Vc6UAJcsnV
	vV1qB8zj8PRe8zvLHMH/wmZgO0GRhBsQWrg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq1645-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:45:48 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b2fb1f981fso28508917b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797097548; x=1797702348; darn=vger.kernel.org;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=HFFnsDvGM6DlX/9xHUeBp6GBwKYw8CgHRGyFoy2IvwiKpSOlZGaIyBPo9Z+jgZ1ud/
         DGW4rJpV6P7eoHEN4ChJGO3x8EfIrJRMLhmVivO5vVAHKa+fZqlra+wf7UYRn1Dr++cA
         n2OhL0UPNqTWoft4lH63CJeTl2LBRvnrBvzfCa3ImCYOij5m3vFVtfovAJZAb61KMJtD
         5Ap1jEign/3Cd61ClTmx1g+3kjqYArgXPIMYqviRwxDDCS5EBgKHHC4d55rjT47fNeNA
         4DpZiKr3nG+U+CFh1GXOex7/1Qf94UY8hAxhD3osSg/75wv70t+F5TJSGTflseJ7jxNu
         rn8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097548; x=1797702348;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=DNcCIEvHq82zq5e6Je36+W0apkTsGsa7nsDOvSlPak78tQpvQrEzIDlIFHQWbSAFRc
         wQ0ki3tOvXlDfaIO6NAiNs0XQH/UWi+eaiRiYOiQ1774KSXOp26CGjX3BjHssfMOAGmx
         gPk1WSKvns2K/nqnAebZL8uzQGSWkxe/LkGe1bQ+mD6gtj1j9lxTvw3rZ5JylwL158wI
         VzDKhDualAp0bvfPR9J4cJ4zIE3vObv54Tj9tssEOuDDh0i/crvr28VTBWv98ev+pDbO
         dFMz8eYf08AnBz6YopQuGnOZxeq4lle6ss8oiArw1ekZSid+r2BRdqkJlvJB604Vqt0P
         JeSw==
X-Forwarded-Encrypted: i=1; AL+hErFQEpTsQajyaoGzJxh8LkM2Q1cNeJ+zP5fQ+EIb9pG7mNPr591FRYfns7LG8sD+GYesjZXXJl5QVYrzSKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUWL/gwJUlj0j6SgCJBdeZj2o8L5RMqarpeH4rXR0ZkhH100DZ
	8XPjXJKHqxBJltN0UNJTqwNt2XYD1+4gnLqT423nXVNVDSlYzpmikNy5QRI4UvhL9RjWkmRneIR
	O2WUuOATJa3B94qL+VCcusF5RpkgSl2Iob8EQbiXSwKJnxCagKZuKfwJd3tYuTI7aB1s=
X-Gm-Gg: AZFdTZd8qrTnE9T+/9nT+mMCyLfF9u8jVpIqxDUcGkRIlrH6RsPcaxucPAnU+npWeJn
	1FWJZGS6P85kpaIkAiFhbU3gZEPf08afsohv2PZ/lBz/bej9R1IWY5gmPlsGwSSEKJa3K8VbBQL
	k7cYD4NE++EsdOfTJ45UX1gXDzDoY793uGSaFgOVPsz2pUMPiMUX8DcYlyke5Wi0FeQGnksEBKa
	78qD3t6BUzG/yTFoUShQ/AAfbN02ygAfcP7lSUWqQvKB4GBBwWF0L0wIeK5vz0EJuZfxZ9Aphco
	5jtnajcPq81uNRZfBLUtUFAzr3rqffEobIDNRl1nMRfATLtSMlAH80FGTOPMjzEQUhauqyNJ7SK
	sJi4Ip/BfTzzJBgYWonEwoZ7qtsVCqUVNpYWWaYze8xWud9ycs7UUUa2N57vNcdbYf2uq46T10o
	F3JnxXVoq0wVHdPMA/HL4+USgzhmZbnE6Hh5ZeMaRRMKOP
X-Received: by 2002:a05:690c:f15:b0:8b4:cba5:fd6c with SMTP id 00721157ae682-8b77746b8bdmr4994567b3.22.1797097547716;
        Sat, 12 Dec 2026 09:45:47 -0800 (PST)
X-Received: by 2002:a05:690c:f15:b0:8b4:cba5:fd6c with SMTP id 00721157ae682-8b77746b8bdmr4994447b3.22.1797097547084;
        Sat, 12 Dec 2026 09:45:47 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b7fac42sm3616127b3.7.2026.12.12.09.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:45:46 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 4/8] arm64: dts: qcom: hawi: add LPASS audio subsystem nodes
In-Reply-To: <20260923084627.748920-5-prasad.kumpatla@oss.qualcomm.com>
References: <20260923084627.748920-1-prasad.kumpatla@oss.qualcomm.com> <20260923084627.748920-5-prasad.kumpatla@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 17:45:45 -0000
Message-ID: <179709754593.1586321.7819471941943711324@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfXzjC4UHHss+la
 GGr3xWDi1ZkxE7BpaycMWa6GmUhCnQuKXMM6Dqs60tIhZJdncs49QOusk2++kmL/ZNK2BDv+0Dh
 b1Lx48qg5gx0N3VmEp4ZNkDeBbfPwj8enS8hXyLfKhSglxYnY+3eJeBpFZrPaOTFlZQv91Ho6je
 zaSty2TkEOREQ16b0NHvSeqBoAlgW/ZVaWa9AlcnLaUhI+dYMtmoe+Sx9byep/UjnH7mvbeMlRM
 JkcdvqAPWz4jt53jD4ZmzeppWzxkpImFkpprp+8vI1tUnONWh0/G302C3HvxPJDzjoTrijYMp4V
 NIw8xHV3pNv68ljoty09S6F6ajgAqXOMFWHuYZW6ZQHq7nkjLD8G6U2UO/Du3F1ak4QRqozbi1P
 5/eCJbNy5dLWkHbd7VIHWKqrZGL6724KJtrfY3lLZMCdZaO6bCAFHX0U+7dymYz3qjbaAT0hECr
 Ar/klOK4S1hhT2CgHTA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfX0GJLEBjOsUKs
 xiWYm/9H3EtXVOPVQdCzSrVLhF3rZpU0TFp2zrGFI25RYQ20ir8Pfe9fv/o231z3veBXgcFgCev
 oo/axOAn+7RSUPbxgbXxS3tX1DnCAEw=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1d884c cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=sOnDfXEmMANyBQqeG2kA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-ORIG-GUID: 4Uu5nCLWat8Px_6sHONWardtMeMPGKDW
X-Proofpoint-GUID: 4Uu5nCLWat8Px_6sHONWardtMeMPGKDW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120070
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
