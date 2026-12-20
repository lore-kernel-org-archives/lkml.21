Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738355;
	b=BtmOewB5JGT5fsVu+2mslZKTvvxUc7o0wBNyO9LpaCPU4Buzb9+54R2yLABu2jf59ct2
	 z7KDyVWrKaZKV6zWMIqWIuaj68IssTWK3WwltbGQls9P65Z6iaW5PgWTolbF4RijNrgeA
	 Wv0WcDNFTV+DIY89QOJCBqO22JcDSpdroBEn+tX69Hf8QPmsKSIcoRNLImgoWIKOetetX
	 aIxruUNzrqP5JAmw48EwfgSk3ZSJIP0usRLvek1VVS0fbMT/jkYl2YN9oR9liaah73bFv
	 5Jizsk0yw/+JPRJ4437Z42x9KyXkeuFGYZ0LcZO/bCSP6ct6gfrVo+PsKNXDd+q6FnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mO+8R7zNwA1i5Jbxzo4hlG3ecP/fM2Qu9W4lIPzmqdo=;
	b=FlpygOavUBuGwtkw/iXN6qIaIz/Uxzuhj2Gh4ordMOtzGUWlEeRohltpUKfSUlZF6rBi
	 gHuZbQPVK7cnjt1B8qY7aMXeHKc7fL9mC0aOjxOtOBauqgyDnPtfdPjwDZVM2owM90kO9
	 o4xOiMnbIaeg3ZoWNZBr4HZ5pJ2RVJi6rS7I704SDEWJNXnvGf3vPASvIcSHwg3BPj8s3
	 nkS62IGKEbqDgDkzbTLo3YgveVBLRh4WSKAt6UkNLBWELEJJU57w6fooam/jIphARiKV0
	 zxHlkOt4ujP0Ffuk3B5A2EDbhGYMOj1b48CqQghRY5zcQqcyKQ6vv5KSZIQLXKT7S3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mUFGhrY1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9uPHB6O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A23F606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A23F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mUFGhrY1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9uPHB6O
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK2kcg53261693
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:45:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mO+8R7zNwA1i5Jbxzo4hlG3ecP/fM2Qu9W4lIPzmqdo=; b=mUFGhrY1EHC/4wVd
	IX+aX38ur7pyrlwE/pOhZdgeoutYRdliJmm2HG++ZDg90cxteucEb2I0VjynhhJ5
	tKEBUoDUnZODw9TUeWfOhnUHrXp1dolOHeZY/9N+rIeLf+DIkBCY7fKy8320oSqo
	3Gkasw41SRRze0dmWMKAofBObsSqvuSMQ+xKagVZeHHfsQY0gOKVn/aTMLW1RqGZ
	7TBtLfIPOdNv0BpI2Kc9LwOy5VhW3vA9BQELacSBlJKpE6YVXipqWW9aYRohrl26
	XSc4WV7pJno9qM4JQwML7tk/nc7rxYNOMFd0tvuJxxtJYotAibsfgb1KlrFZm/f6
	Ua7DQA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmetrun-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:45:54 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b8f15a023fso4885327b3.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797738354; x=1798343154; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mO+8R7zNwA1i5Jbxzo4hlG3ecP/fM2Qu9W4lIPzmqdo=;
        b=G9uPHB6O4FaqUv1BdwmULStaK6O959rEiErpBK/HRSN1gpYQjm0VX43i6W7+wqssfu
         iKFv9pAjCqhGq1klBmZI5i4MQREqM3efCVjqxVQctFd9GTeYkC1nYQ71A/rAv7fNAN6k
         tszhTepL8i0WTtuDM6AgdzZ3Jmrf3CpZDPo0hcQKAAWNMDKZQCL4L5Fq7Ul15aeIcaPr
         8LA85TlBSEpJWmgEe9GiN2Rp5Sefrj7Ct8bgYKNhDntlSrQZtkLY56OhR2D9Dfumk+yS
         JiHDBKizL1dCAemhdBROLLtF99l3BUqA1Ia5qHtQmdujXd5QEPxaQAC7AHby/CxxCRoY
         zkqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797738354; x=1798343154;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mO+8R7zNwA1i5Jbxzo4hlG3ecP/fM2Qu9W4lIPzmqdo=;
        b=JpNa1Jqx1oBV7apjRrdwyPSMHTBIrkRUdiXKT/9xhsDfDMMRI3bQ2ldYE7mF+mknPp
         DmA03IcOeMQTBQ/G3teL+1zbhR5mRMoXooCe1h+BQmppRvEXxdZzHlafpDGPPvrvcef5
         MZU7kSY4x804+2RnabNhxX6ClBd04RbJUhvgMwXg/5hw6MRBE/rv5H7mMCyrgKbcITvU
         6E9MCCx5O44Zk4fH5spipHZWH2b+YQVzBimy4zZ2oC9FOpIKRQmlyl0B44mTyMZEDOWX
         o/0rsKEOLCUs4uXyZGspCSInrEpVJUTCUYB3AIqZpWRziisd+dO5s2stxOaib/rwoAA/
         0yqA==
X-Forwarded-Encrypted: i=1; AL+hErHjPwpBMUdBJHk0BbbOcJ3yBx9reuIzjoVdK7KWRNo7ZROTNEvpYLe3tre6hJLjsWtVOypvh2JISy51DVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uErIjoAjXQSyFGzXTLryolrbZRqCHy8GHa6rlL+t/GrrASPZlAf
	xGpKyv5xw9PZ4q9VJcXOGu6XpVLB9CqQezE4XqRD1IplHvETgsY+441P/DOReJPxRF2BBODePb9
	XgGmbXA2K8+Bzq8AGmcAefjRBOMoHY6osaKKcpNvKiDedZler0Db8jER8h+KANsz0z/g=
X-Gm-Gg: AZFdTZeEpAmyXgbEY2xOufMc9eQkgEZZifaoCjh9yLcZth3f/9VU2nlDUsJ35A5JhT0
	4i8nnBISGnOdv+bMugzA7Rjk1jTfE31I9a7JaVV7QshnH9JKgX1PrWW9ivsVSORcx4hoW7NyoFG
	Ug498knhrLRzbLiDaBZoT4ptDNeY8kSAlTNtNzDhlEX/U8iDafKuBHsGkvb0P28pkqLkrsrkGF3
	7SzbUiYgTOKSPVtPEBXnF797/R0+BIFsosQORkJZjriQYkb7uSNTQYtCDMc01wzosd2ASG3DZqN
	3OUwhcUmJ2731aV6bk0R9oUyLsxJXtk4eS5hnLmAQqg3XlCnTX1A6mKM/lMCwXn4XMFRSx6TODC
	ebVYdSA35b4FvO0XDhJTf+NsqEvhfnWGOiVkoWPnlhh7MCJTReSxOaRDYLkqD/vpGvl0djwTrnZ
	pfy+y11zv6pWRGtJ0Z3+cPkf0bn5mQ4CVFZTnXQd1qxh3WgS97o1Ho/Do=
X-Received: by 2002:a05:690e:4854:10b0:67d:b898:4b38 with SMTP id 956f58d0204a3-681d97264c2mr752062d50.9.1797738353253;
        Sat, 19 Dec 2026 19:45:53 -0800 (PST)
X-Received: by 2002:a05:690e:4854:10b0:67d:b898:4b38 with SMTP id 956f58d0204a3-681d97264c2mr752060d50.9.1797738352697;
        Sat, 19 Dec 2026 19:45:52 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e24219a8sm848905d50.21.2026.12.19.19.45.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 19:45:52 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Mostafa Saleh <smostafa@google.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        dmaengine@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] dmaengine: qcom: bam_dma: Fixes for unbind
In-Reply-To: <20261209125839.203681-1-smostafa@google.com>
References: <20261209125839.203681-1-smostafa@google.com>
Date: Sun, 20 Dec 2026 03:45:50 -0000
Message-ID: <179773835029.71086.3911224708996969881@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-GUID: N8JyZYSZvwOuuRlwW0KhUk_T68H39sQs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAxMyBTYWx0ZWRfXyUab9vRaIdt2
 WC9AgOSA9dehIwk2Zt19LIuocgwCYrZBdsTrKkLMUOveZxw9iZovVtBeJJa1oWj4bS1umcnOP6s
 Vo7iw1f1/5vQ+9cxleVraOImGM0OVR67g90h4MtIzbjR/JBR+UA/2j1RduolyDphE5g6u5F+e69
 ZDobZ1biKv4ppQdJtSoMV68mZIQpespMIPA21Pt5BZtNbZPMpExb4eTd5XYUxjztG0gzVBdbgAN
 Vj0NJtqXkDnVFDDf+QBD3I9zFzqFTq0Du3mECijoIggqa7fHrBLplSSaPBkKzrB3qbclAjuxFS+
 oDV1qBOh2zZvgERNxrhi9iq1UDiXyxcp896pA7NyqGol4eMjG5OYHsWDqoMobAV4gd5RjN2KLiw
 GuOAqKJOOSArkzY4pKaFoh/wkuTZjvZWfRxdOVatgj0e4sdh71beeHe6HHqdBihoJ3Merul+l0J
 MVA1ykx1YcmjVuBXU5A==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b274f72 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=FM8VKX9Q38XzqTfzZ1cA:9 a=iEaoyaKV8zrWfXJKMxShqVELOMo=:19
 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-ORIG-GUID: N8JyZYSZvwOuuRlwW0KhUk_T68H39sQs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAxMyBTYWx0ZWRfX4bkqj6JX4/vL
 Bc3PiM0Sq1EvmewEHG37J8a4zQ4T5alnfDnMDSBJ2t+ptLZpnq+bx/zWdw2qESWUciOU+cZdbM0
 aAXUYpHVWuhUtzYYzTH3wE97xLmnb0c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200013

On Wed, Dec 09, 2026 at 12:58:37PM +0000, Mostafa Saleh wrote:
> On Lenovo Mini-x Gen 10 (X1P42100 based) I am using VFIO-platform [1]
> to assign the QCE/BAM to VMs.

Tested on a Qualcomm Nord Ride board with next-20261218. Without this
series, unbinding the CRYPTO0 BAM after removing qce resets the SoC.
With it the unbind completes, and rebinding the BAM and reloading qce
brings the engine back.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Nord Ride Embedded
