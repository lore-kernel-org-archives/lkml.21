Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052888;
	b=IFWLpvFNfEHh0swb1WGqhVQRv84pt/N+2HpNGU/BdzQPYvj6EqvS1vX/hP7rwV0e9Ve5
	 Neir5oxxTZ37N4G59yUoMvJKjP6kMPXmMFhvkYKPAD0CXJ9s1ldti+u3JneE/65stQVNF
	 1zEnFB4foH2kWr6szeBwsbrjWa7FnZfkf9DR42P2OKeF6njjEtIC/33twU44zdwTMt8ok
	 FUMK7T/82fSDfo2LkG8+GHfh6rKUZ3/ZVJNj+tZ+npxPqNo/BESGZEXmSR1n1hBoq/HtW
	 1U49tyyc0wl+jAl2fhO/AHijRQSIxHjk5AkbETamg3EspnLouSXLXPGw5tep53RgESg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=;
	b=QYF4cXR1tyxhUooeHRSplR3axQFUfNSxeaV85kxLjau63SDAgRIhTsZUlxQbQkp+8iL5
	 rjDKaePgpe9Lb5W1IMVq7w+UxUix1tSbht8XsxnZSxs5xZ5ytlPZkTQA7zPESohKweg+J
	 0+7Zaqxy/y0X+IG4G01YxwTsqX9s4NKGfwQifpPL1dhEe02FNQsxMCRMM5i9eDSO9I4v/
	 iDDSOZJ1dg0VSiupxOzxQkZaxATRZG3uZobsYVzqgKQ0DSwosRNr6DES0Jy0N/EGzhLXp
	 ixr5mnlnBGkSyuohUhNZsaw7FKOSWOJP7y/CM/6fpgjuHHTQSFDa9KJhy6yjijKiiTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a9i6JgyV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7sOj6f5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D58606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88D58606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a9i6JgyV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7sOj6f5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8HiT849087
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=; b=a9i6JgyVjX+/DCo2
	D0I4VtyB5TnEMrRLi2GuM7+PQw0gcDzeaOdRRYpvaoKAo+96kREVEaZALQBZIDRj
	EZaf/NkQnMKKitMEs00I20ySOKMtuMUQ7CiI/poqPViS4Zeel623S31xIgWFL0Iw
	MciI7QnMO3or1Mf66qM9O76awDf06qqHn8qPxAQZg4oSgkBNasIN7yj/dF8bSEFJ
	92d8q/d3dmTm4JEsHNNiCADdhJkITD0ItgpEwo0q4v7VbishPFOCHtTWJJKM7d4H
	VU2Xd1nXOo+gaUGvGNyclkBb3yqrsiVTESR8xwWpXz5xN3JtUHXAlsZrixmUkBTK
	Vf1ElQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1tvds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:34:46 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38531c1a566so9799653eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052885; x=1796657685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=;
        b=T7sOj6f5FsgaijUbAtnXBcn06m2JXACf8rLFECDrnXdPU+VJiozs8fAvq/ClH69QjY
         tWAC03HYcRKO9fpDb6KZwVv7ysAZ7HyWa3up7KOMSRiSfRBlnnNQA1CToTMxxD3+qXu/
         5kt0ftE7wNOXYWUcSQfw8b1GyLJRknrWoOUqCXTEyOZz5sokbP70RAgyJ8ZC9wOYiH70
         q5IDo68l7xpGafyKdQZ2lHGFWvJGB4ONE8slsl8hoa6i2slx6u5LzRlXPrG2urJcU/a6
         jUtkng4Twk5kAoB7f8X5vhz2jEKgubbZNe5pJI2wZkNCogy0XsGpsdXZi/4sDJ11TOMT
         E53A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052885; x=1796657685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=;
        b=HOqaaS1QnjxY7yD0ZKkVQCCSciVRr7Rf8g5z3xQYDqoOYGzN9ikW4XS9uDNm9R7M95
         XctbMSqXRJK20h3uG8SJmlOsRYVTYt1n6ga6naFftZzs28stc/P7wgFZC6A8CDWIlnm0
         NVfSTenBMNVk3iQvPwnt1VNE9M6dnxoBvJXoaQxvvl5b1G65SEYqe5ENMFbVuj9QCxwU
         xGV1JSqtegCy7RzlGxoR/flBP2sZik8nDE0KIrVyhqBBb/XFdmGl7174+jaNQBOTEKmY
         zb+9pPDa/9wVQrfaZac9IOp5u+2lGG74gmPkbZY8Oe9nE/CISzGqDJheW7fbBtHyzDRT
         pHjg==
X-Forwarded-Encrypted: i=1; AL+hErFqIFoDSg/v1yKyjJnsQrhVNGsqs+KHvjvcO1R9ifiBvtzqtNHx31nKjpajjPaEoeCLGcNjJoKDnRdwxZE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EBGu8L85AJhZvRKSpljIowWazk5TFB0iSGsYm1WIcrZM42JgQ
	hYsOuJ0NZ6s5Wdk8NmBZScNCk8LkAms0294shKrZbR0M4f73Q1jvBUYbdKEYdrMKtMs2E0KCMlD
	McytPE2IsNBwK5utTh6gsFgvBWhvcxoFGsZdb0AxFn/mBFOoP1RAgDYvB4DDS9b4e0S0=
X-Gm-Gg: AZFdTZeOlMUCOp+VrXrHJHpb8EyzPmSqLdf6R+c2TaV3rzI20uTFP9fJ/gPxzNExDpZ
	rXSfCXVLVsea9AEFQGMnVCGnbGfqxHvUP0ihiwzMboDt68jYHc1hNDVIFFI8eFZ5PILtYtdioPP
	bRFIpUXfSOLfe9jbxjfqOImzVLtP4yaGbNlj5h0ZHvXVntS5oJMLOw+SGCJzqOaNK8TgLBWc/du
	ycdPZEdxpLv11cWSYkCpErCl6zIdi+tKEqCvdaZ/gmajZ+kH0Z1JJjJExNevgKja+NbZhKM9TSl
	WAOhb4pvbo8l3Kyn3A4SSLaB+JkJtEjPoYeHPcMJOuZqtTFvMCj/LMvaM+X2HbY24blYAxKvRw/
	YHLALkLb8D/qAfe7Jd0dsp2yVZUb3XteRiqMinJNP4O4YKZjRQ73ZM0I6oWPHbNW3B48=
X-Received: by 2002:a05:693c:880f:20b0:386:a520:1029 with SMTP id 5a478bee46e88-386a5201077mr26815578eec.9.1796052885179;
        Mon, 30 Nov 2026 07:34:45 -0800 (PST)
X-Received: by 2002:a05:693c:880f:20b0:386:a520:1029 with SMTP id 5a478bee46e88-386a5201077mr26815542eec.9.1796052884415;
        Mon, 30 Nov 2026 07:34:44 -0800 (PST)
Received: from localhost ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm25240285eec.12.2026.11.30.07.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:34:44 -0800 (PST)
From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: andersson@kernel.org, abelvesa@kernel.org, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org,
        srinivas.kandagatla@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, prasad.kumpatla@oss.qualcomm.com
Subject: Re: [PATCH v14 1/2] dt-bindings: clock: qcom: Add LPASS VA CSR HeartBeat pulse clock
Date: Mon, 30 Nov 2026 21:04:40 +0530
Message-Id: <20261130153441.3162255-1-sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <b4c4f8a4-99f2-42c1-b844-3fa7ae19e16b@kernel.org>
References: <20261120-master-v14-0-112cfd63438d@oss.qualcomm.com> <20261120-master-v14-1-112cfd63438d@oss.qualcomm.com> <b4c4f8a4-99f2-42c1-b844-3fa7ae19e16b@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d9796 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=Ap6vfRVnvtqi_6b7jWsA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: AtQlpzMYTj6yXB4UfCavXVS17mmMMH3a
X-Proofpoint-GUID: AtQlpzMYTj6yXB4UfCavXVS17mmMMH3a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX7/zapK9haQhS
 iFQjSvGasMt/xUsboG8mEVRXjg7LdH+5bPbopUaIOba6l3f2VO4ea7B/lt1MxFuwL2FJ0z7bCyr
 9A+L+rWThJZBmNe65sXpj/Bs6oMxPnKXts7SV67jYTkZ0VERdsHuJ8wXHVwDoIwlpcsirRy1ge+
 N4IbAqy+teZpiFpWkeKFe//NTiazsYJfEimNPJRIWLxCq4tsqi5+brooe30mDJlp4a0GRatfpRG
 HfwYZyiv3BrccRkWxe2kwMDnlh2cqqPaQ3vU2NjfeJJka0krbmOne9aILZTPaKqsUrITuzAcN14
 8FSQ9sEqNmQdlro8cPen0XOItZ1Pqp4SXR4XMqmR2J43gM0LOlyRVa2Gytg+EFUjSdX8kYRe7lO
 Tj2bTOcQtYJLLedtRJr7Mk63//ZQUAdX7jQgC41JxQSPhMWQQE6Dihnu2iQMw5qr6nj2/GvsvFC
 sl0m9rJoFgAe+XAWOUg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX2pKiVxdS9Jpj
 Gq+ZG7BkygrGX+AJrqLASb7mL4l6PWii4vkBsfJ7R2sxVqsWJJcvdZGPnW1G0RZ8cVd0s5PaWq2
 mrSBepDqR8FjfIks73I4mNLGWhHMqMI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300061

On Fri, Nov 20, 2026 at 09:57:41AM +0100, Krzysztof Kozlowski wrote:
> Drop, did not happen. What is the problem in responding with testing to
> appropriate email, instead of to cover letter?

Agreed, I should not have applied cover-letter tags to the individual
patches. I will drop Prasad's Reviewed-by and Tested-by tags from the
next revision unless they are provided on the corresponding patch mail.

Thanks,
Sarath
