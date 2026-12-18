Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587899;
	b=Msw54EKL5pf3bNzN7FMvDU3l7vtz0NV7miOqOi90GdC2I875HgsMnyuAf0jCsO2yfqlL
	 S68KRatmLmUbhJkVOC8zNXzFQiY4KlCyGjQEDZEM2zU7hWIavMSN33/aHcOGSnPUT4cI+
	 6Y9fbo9BhcJV59I1bBXkTQxhUMQnTZxKaz7Cju6Y9xK8DyGGYDQzl3cBwv5PGTwaqAzrv
	 eHAVTTyqIhng4alrBx3ds8gB34GZcsCNYUAuHkFMbrkEJeKIuQNevaZ9rK0hrAl9fTEhk
	 bRZcPdABjp1sDXQm4WPiLLy5/QCdjguF5HpBYDuUHDlGL6oLA6SoYfOtyCop6Q1xvHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
	b=yIWK7+OlVXU0KLrfKda8fD7s8gLGY7TtN+Jq9KAjDQaLZXD7bHLYhOWRj4jBXMWhdqZl
	 I5QNvnqgxYbVvvaD2xN4Xsu06jbrB+qGtT8Xs6Ex/x6ZkmjE+VIMaETmrf6xUkGxNKJiZ
	 SLTARsRaAvITCStIToozC52Ji1lABJ+EGyzb9t2W4RIV/ZzFWFXxu5upHgpAMgEeQsWC8
	 iWtxr0fkffWIvxuYlWpc58Km5cUW1f9CTaABlR5iOYy9DLS017sFW0o+C7ZbjvVvhNLah
	 Z5tkmO/lRMYz98KPAeSIBtuuYuJflCFxCyRFq20Ak5zZFt0kZgZl6cnvZ/LAo36Jg6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3JdlklZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JKlHFSmb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B16F606A6A3
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B16F606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3JdlklZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JKlHFSmb
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q72w479544
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:58:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=; b=L3JdlklZx8/0aLb1
	H2qgebgoZyP65b6yenspKJBXCu7Z+c8UvWl2wWRTtgpNGIv566f+JaTt5+vQD05m
	Ttl7bXhhXMr86wf+Ayvtidr5rMpuhf85mW3LgzdQRCOBoCrTycrvFPFSJmTHxnwn
	CQhwU4skQ+/ay9pV3uQqn3toSAQfvqVhvpmxl0cdaU1/ik2HGa2D8O6V45EO9GJ5
	HJsI1kNuwo9Ezl4Kj2lRSzSv/JDuX0aMXOzrx6IZn8Ic+ajK4PZL8DdsMZaFcS5B
	vTX4FtS6TPKo3EDGKYcdJ9O5OkRmPa+tXXdfuvFrCmPwtBRyXfto99VDbPp21yPz
	LQeFrw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb35d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:58:18 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92438876ce2so3768566d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587897; x=1798192697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
        b=JKlHFSmbbVSox3E/yPXeFxFVGvg0Ykk5qQegC5jLYYWZIdP7UhKAekWyugPS6n/IXb
         jONxzleoEK410LPNLzTg7oGH335kvOtZalg2TZeWm014Tga1hOFwGHZl1m8j+uvjLYZE
         q39JkSQOQDAkwZwfJB32tFi89zRixYsEUskHc8qLm2UMggzP/fxKhYi+0dL3ntvd1Yji
         PUKAlmTJfcgLZFblft7571gcLvPE8kKB+dRJkwdlJKeGE3UMXOsL9u0a+8O8o4Pcs3Xn
         sVU+nUF5And02uO5kvTVZeK9IgkfJnz5JN8kUUPnW5NwnAYKmtQsvJ9JC3aWS9VvJh8W
         JbOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587897; x=1798192697;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
        b=B8n37hJQV8pl3fawuv4apThq4RB8EKtusdMDEI3zNMPXldxFxhPGMLax5nIdsw9Ixw
         Bh17v4Lm4pcej8IuXXW9d21VPQjBFXxYqxHqnHvHoZ0f9lVAzTVUXwZRH4OXiphPbbGn
         3q7G/21Qq5YFPIjC2T7KiDR78Pkaz8p/GGS7ryinEqwO6+RseECGRP6X+UKxChMJDbL5
         Uty+ImTlu9QT16Bl/FwYg6le3oCw020SCuccNEfhNpwhMBaUaT74CLrODdnZdZnq52Cg
         kdnzuillOXa902PZ8QbVyCHYx1bSdva52JvnSGKXstBpbvzoPS0OvnnVv9E1dtoTFvmE
         qVtg==
X-Forwarded-Encrypted: i=1; AL+hErET8A0VjByrqHxLPCtnFUWBH/r8SAkycq4GjdMaVH5Kuv7hwlHJwfvDwZtojWXb5jj8GY79+eiM0EEs5f8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC5bHLwwoNqgpugJh68StBCqCwAGOeAPxGjg8E1Qu66fs+Gj7g
	P8mkBcM/pJXlj63hoKRtE1gvK+X/ZM0edXONKSAg+hzTRRx+DFzW+2Mwwl3ESBaUNaZ96UhDJ8s
	nWvlcOmCeputdrtRTgeWlBOVPDbokBstjiDEzH/ymnu/yUEbNCJjDeSePxGOYHB15fAg=
X-Gm-Gg: AZFdTZcOU+JI5LN1lu+UIEnqJQ7Ka1k8Cw7WewT/5Od0qHcMLAxqW9O5dJv9Z1D6PLG
	GPWjj7ZSqrBFLhaRxEDRyjutT354LcHhuhXOlCXlh3RbUUkulh6hxL0nXk+CXvhxcgisFzr3gw4
	oC5lwAOJatGYXFqNro5ZaDlhwIaSvR8Ed499rjSYsErXCZ9/Nnr+o5cxNoTQzP+ZTQMgCCmCYFq
	set7/IZld++0/WfW1QpADUh2WRicbgnp9fnxgbYtKmo5uo/7TyhkuVBtcL5OZdw1MnUEVYnkgxx
	XH+Jvz/acyhNajA8osok8z/UAl4p/9/6c7XFtf6ijl1uFDL8qL7rET13jCDBKz3RYIdc/d9rdmm
	EN1F+sHzHUEHq55IUP+rQhijQvX1Wbn8JIbPCBfwFq0eheQPWMQf0qEVmMQfDbiQLSOmvjj31g3
	p1MZFC5g==
X-Received: by 2002:a05:620a:2cc5:b0:94c:9c7d:3e3a with SMTP id af79cd13be357-94f129b15c5mr710886785a.4.1797587897049;
        Fri, 18 Dec 2026 01:58:17 -0800 (PST)
X-Received: by 2002:a05:620a:2cc5:b0:94c:9c7d:3e3a with SMTP id af79cd13be357-94f129b15c5mr710882385a.4.1797587896398;
        Fri, 18 Dec 2026 01:58:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3789796a12.31.2026.12.18.01.58.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:58:14 -0800 (PST)
Message-ID: <b2225d02-e976-4584-93ee-cc30ea2efb41@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:58:12 +0100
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: shikra: Trigger the uart2 wakeup
 IRQ on a falling edge
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX3atY7nP2GGT3
 cr8lSflBPMd7rZSJJTB/Nbb5+a+q5ar02lqP8xr73c8bz56/pxTDw1KpMS2rUYgLNmfo8V6MCZ1
 FFygjXAem6in6AMqw3r3oQzy5I+1SiixQ0N/bvqNVrw3ary8F68YNkt/T3P56FX7Ucx/nlS4GiK
 dzjUfpM89howneBTK8nCCX/Oi0G6Y63Yi0I/Nnx4x5HcBu84VwfYIQrlGI9/KCEDSO+Qp/c6JXQ
 BvSmj2KasLu7X44Xkg3EzNEQdgTNnxjKYOUQn7mjEbZai0AejBy4f5S52yT2H/C1Z7QB8x7NV2l
 KS8mBUfAkswnq3RDg+tKS+v8t3C/ebayeGCl70TxZzNMK17CG7KeipGE9x/bq4+zKJn5Jf0O+y8
 usLzSaphdChOGKokV2kVQYM+hO2EgXKsJNWlKbXC5iyFpZSnfFzHfWlZ6STrZ4GqsKYRhxOoeJ/
 iTNUFbWzNXoD4Hlb9iw==
X-Proofpoint-ORIG-GUID: uTKOR66MxzGKM0sMAjQgQfvY9uJy7FPd
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2503ba cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=oDBlyXLoEaYTYYZA4G0A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXwKwyuqOP2Bgf
 bOTh/I9gWa/fKXJwE88esdnQKO1s/4VpEU242E5nEE5UJbw7KO8coPvuCYDf0ljET6kEbh6aM70
 2ndXVzM3MkKCfVeLDZ8Y9reJKDbXx9o=
X-Proofpoint-GUID: uTKOR66MxzGKM0sMAjQgQfvY9uJy7FPd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On 12/17/26 6:30 PM, Dmitry Baryshkov wrote:
> The uart2 wakeup IRQ is level high, but RX idles high, so the IRQ would
> fire continuously whenever it is enabled, waking the port as soon as it
> is runtime suspended.
> 
> Trigger it on the falling edge of the start bit, like all other Qualcomm
> platforms using the GENI UART wakeup IRQ.
> 
> Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
