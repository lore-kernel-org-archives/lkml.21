Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199182;
	b=tZBU4IQoxnThjh+y38itwOTvSucsm54qZ/IGT8mtiTREkEGjwXFL/Klt9G6NB2Sw430J
	 0CemPpq+cf5tn16vAobZN5RqqKwFB095l/sC+jAwjsSw3n2YfL3bDV9S8D5EoedeHzYOe
	 2dek9xdv6PXaQ1VJ2PAuDWPVVEPkNKmQi/UUa8nZmxdWChSjtrIodZxehnhlckblWODiM
	 r3he5XiIspOeE0/CkkMEOPHNEEHp7arBn2XpuJtTnTBFTBwcm7H/vrujqhITCAmX/H/i+
	 wVl72gzP06LhChMrM0GPvvgUM4VtgTqOqGLzoF9eCLoA01+1vzfhsYy5IqR9PlgFWJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
	b=B2NcCjBfMJKZp3P6zrab1Hq52LeNzyGGJRgC+kmgJXgyVcXK7fc5f95uRxreuIFTT6qK
	 PeHD2JzhY0ws53jbp6CRXXcpTJsBxubq+SWamiWH1xW69xBSQ1xjvdYEwwquQq7ZtxzWL
	 820gMeuLltG4l0j2EXEONy5f17ZAK161HKvCv/OkQvuBdpu0TR1ATe0iip2VfC9jLgwY8
	 Erqzzcu8sAAXa0/yYYOHA21PIz55nkacCnEPvCEsROwsj9OVLip42UDuQebeWvmSxwrIO
	 E7U1UQmozyQrB0iOfmjMACvyPiaHf8FTF3QvJ8XfQ5G3f5SCQPvuyP5O+nCoLccjZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b019weUv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jc1M917E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77634606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77634606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b019weUv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jc1M917E
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26ouba267563
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 08:13:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=; b=b019weUvoirnqbyZ
	KArXCeykTWOLrv4XUnMG4YGY324NNqqpvCCoL8Xt4HZRI8u2eEazf3tDO0ikQnPB
	FENE2phpKVRGh7CClle/T0nqjIrEhuzoiNhcpHQWt2S5z9Rxa6zRm4ydV5Ccg6O6
	pDjouf523fRCkWyWcPtL9PR+5YzDNE1C4tOu3ZJtzMtGpRSu27TCzL4vO4vdlVEU
	6gQbDmnR4BTAbQBoNtdzJ7kADVEli6iXqa3Kbcc8kenALGMlACS7oQBKZ9bSCd1E
	OGshrmZMpEtfNiMKW43fLQYu32YoFAif945dyAqgoPuCiB1OhEnY0oGHicX19u6W
	bEsG0A==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax2we3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:13:01 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd3b9e70f88so7956802a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199181; x=1796803981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
        b=jc1M917ERB4O36Wr0s7BXuSKrxoMZBDB56NwsbmR3x/s+w1M2/+wFVcvq+j6G9Bctd
         uecPntTjt4Z7bbyYQBWnDfP+1NWBozj1G2J0r6sBAE3JDNTdBarq3JJWC3hRKbcUe+34
         dlSGe+XBkhYALqQcIod/KCaEV2QhwWTNSMqh6Q86Gd9NROntga57KznL1tCVICIjCwbg
         nj1wpKELLaazoaoo+cLo7sb0bFbfmriJwMJsqk/i2dOBdgnz3KIYKDofM7lvjC8wiD2u
         VnievZxgwIR3q55iqWm5wz9cscjerrWyY4vzIh9yHe8aRnX+FutIPVQsvuqVYtZMZ2nZ
         UTPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199181; x=1796803981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
        b=KdlB9JwKkh8zATsyNBX5nMH2UMJFmESmDY7CMe3tHzDLELbMMdLFjztl48PdVbVUUX
         OKGEN5UE1NTi6rYK2r2iR1ib3XGxg2cgRkKvNKMNR0BXrtfcRA0AOzxbUJmIYDW7FeRX
         PaBIyaM0vtHXw+Kt2pA9r2PsXF/UvU064xU4JHZx/AdFgDoFsRyOvtXWRThapAj8q5MF
         muEACuLzZCJMHkZZQx4s6VdO1fVPnzwq4iYZWql4eu7y5CS2FhDqBTqq2mkfmc5Jtc/y
         F8OMxHJtDehs0IrXv5lMdi8JImGROXihoNQ09P0meSCstL7+TuasO0accPXgditTkxrF
         laRw==
X-Forwarded-Encrypted: i=1; AL+hErETSslygVB9RPzFmAfMq8/f3ymOkd9nP1IQbWT56jJQrU1bRgGX+fd/bxiuEXi8RDtSq0c+COBHVkFHrxg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/78lkcPtVlHj+E8x3SJm1NhiMo3dZpW029MnDyXGel2uOFlFVS
	0wH3wMwU+vwCOYHM1tN3WwqfUbR+UFm9d9pNu6xsi5Bsq/AZZwBnAgVW7PQ7rNXsfDv4wfcT8Kh
	i47dcMpG0b/JG6OT2/EpeYL+anCezqEkffb3YO5syYsTO4u+2toyPT8cgdWejdaqqpy0=
X-Gm-Gg: AZFdTZe5cc/Pxv4mbiCg9mNETugo8dgBNBM1qPV9XB2HJm3DhfdH66T2JACH8XvTkN6
	WGR94k2yeKjZ6elNpRVXZ1w1XFo/vhNtMK37z00zB1QTnRtJ0ZYFKelJb7qB4SR3kHGFGRp9DY7
	9XlKFH7AlykqzBPXBWfCcDdHRQIPnBGLF6y5fTRJkxsF6frCE4C1i5Q8XXhKxjsoY1+5jZE8tBY
	gVbcsdBAZEGc3OHFsfCFfuzT1tUF3BFksMu3JFwoRCg4Ii6bNxsJjTpbLAj3LyrtdwmIarwvrAQ
	JnJSEibQZ9QIjqj26ojx685GOZqwRPJP+La/ZT4P4PO8cJlYTAjHu9D0nUjBh/lb5M9ZU7ac9rm
	sBW4NsD8xcKqZAZeRsmaNAWk2ZGwgNMYRX3Jn8/hbpigCrfElXb/8dPnCW9Mv9mBOoUyKVj0QNp
	Jm
X-Received: by 2002:a05:6300:614a:b0:3fb:5869:81f3 with SMTP id adf61e73a8af0-4014ca44550mr45151394637.25.1796199181028;
        Wed, 02 Dec 2026 00:13:01 -0800 (PST)
X-Received: by 2002:a05:6300:614a:b0:3fb:5869:81f3 with SMTP id adf61e73a8af0-4014ca44550mr45151368637.25.1796199180584;
        Wed, 02 Dec 2026 00:13:00 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm21135607b3a.14.2026.12.02.00.12.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:13:00 -0800 (PST)
Message-ID: <e9b28e74-660f-418a-a71c-0841cc096646@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:42:54 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/5] phy: qcom-mipi-csi2: Make OPP table optional
To: Bryan O'Donoghue <bod@kernel.org>,
        Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
 <CEfsiZFUiloKILrW63RgsDfwprRErwejn7pqfQvljSDMB2Gd7W_3-lwJciZwouH_pie9mj0TruYa-i_WuMw5Tw==@protonmail.internalid>
 <20261201210207.1049452-3-anusha.nandi@oss.qualcomm.com>
 <84c49f80-d7b2-40ba-bd39-ec209a1c431d@kernel.org>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <84c49f80-d7b2-40ba-bd39-ec209a1c431d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX2R1laIJmNQA3
 caqkdxOzyVZ+W6Xa0BIK2aqkdYtEqSgxByfY2XVuYnwx9C7o0hj89HH5ZQ6bA9STO3rMyvBSW7m
 6vvH3y9V+kUKkuh74OXH1jc2VZV58B4=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fd30d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=uMP0J9TOaaoaFXW3yGkA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: TPnYz6gi0nlV_pDCGI0CWRElTuN_ILY1
X-Proofpoint-ORIG-GUID: TPnYz6gi0nlV_pDCGI0CWRElTuN_ILY1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX8tXHE4t77N07
 OLIbZcxSVRWoXRfaOLgDy2UP0JDOsJkStwVHO7e2EJK9F0RkBZqIxq+1TwJVA/+fSWoQeBci8Yl
 kJCQ25DMA2NM2Tqti4kuC/X/Xwd+I2D8oqmPG44u0H+lu3jZXKnyEiOtz+QURakVhS01feXZs/k
 mhrr5ZXlFw0xRNmu127zoWaClJFs9n+K1NrSs2neJ1gQc4EbzvdPzZJcQMLJxIHqt+KQvLTXT5D
 Kg4UElShkCvhtHO+K91o3W5IFDnHz4OkqJsDcFXuein3ySy/Aaw9xsiYxqUgeJNbcqvpGBfzblY
 ugThHeu4h2CPrlPLiJlgSqDOMioU6ju11+VAUQ+7Wrxo0+xmQzAJJ0DoeXdD4agVhv6Fh/N6jtu
 qFfXjLY8NgFYA16JsJ8l6Cvn3jYur1m6NqMO7Dy/9FMgoRrpLaAhTdW7CxRo+ejKgSbX6yVYVvf
 G3NxwKI8YFKL5xiga+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032



On 02-12-2026 10:25, Bryan O'Donoghue wrote:
>> Not every SoC the generic MIPI CSI2 PHY driver supports needs an OPP
>> table: a CSIPHY with only a single, unscaled power-domain has no
>> performance state to vote on, so running its "core" clock through
>> the OPP framework buys nothing over a plain clk_set_rate(). Add a
>> no_opp flag to struct mipi_csi2phy_soc_cfg and skip
>> devm_pm_opp_set_clkname()/devm_pm_opp_of_add_table() in probe() and
>> the OPP/performance-state handling in
>> phy_qcom_mipi_csi2_set_clock_rates() when it's set, falling back to
>> clk_round_rate()/clk_set_rate() on the timer clock only.
> 
> There should definitely be a CX and MX rail for this hardware.

I checked: Lemans has both MXC and MMCX rails.
-- 
Regards,
Nihal Kumar Gupta

