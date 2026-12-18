Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593550;
	b=y21OaoO66eNINpezmsT98GyVE4Nb1emt56qeodGlCypkCwnwKOhh01ZXjpr5G+TM4VZo
	 VYEtSrhM7LUTK8eNqoaiZEs3vFRulpb9gZ0zQRNNCdK+ee9pDxrOwvV1AICBKvRdX+E/f
	 R+mopAVfgbYWhXNh1KAUqw+y6wzrApFM4M7aSsAY2rGcdWZOYTpStfNb9hatnVMDAgOKq
	 EUqCyDaAYgx6TgL0WyXwhh4yhplMNS7NW8NQ6ousbr9G+1cJGSmZz+kzHPzX3vbVE4Q+u
	 Wk0O+73VuT3UhYhdCwUxKTRQCwO6XFD8eXBMAIKeded4dU2qMy8GKUiHqlsTT2iyAlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rZwllBvab/FOZx3EpPOwzEz2Nl0DaywErPmWJDpt9FA=;
	b=4gYR8aZaci4BRw8rsOEDmejWnTyvaOV67U2uIFVC2+5CzJ0z2mlR9POUEfcCJzMRGIrS
	 vQxjkC2P4TtPPSnVS0/0N7zcPHkzn+Vf0Gtue9O4HHW17mulCKWEpAwOvqie4Pj0DhPxn
	 qL8V8KOPP5c4FGQhBi0bgaOngbYRMcK7PIaUcBtTcYDuK01e23QouyX/lZa9w6G4ihkRa
	 LdXlGzLURUNvj2IAPcgzDNGCxLaqrCDp7ma+G57JAM3FVblXcQn5JZZ06ZplHh9t5MTHX
	 gYO41YSK6xtjfQg0ESEU+ldjATKo0n/xYyXYl+NgRvXi0YKae7suFYy4w9WtO5HPmMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnocxHDx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKtYcTxK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6A0606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6A0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnocxHDx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKtYcTxK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QDMM3126115
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:32:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rZwllBvab/FOZx3EpPOwzEz2Nl0DaywErPmWJDpt9FA=; b=RnocxHDxfJtXdEPZ
	eS0eORAQv4YOjclv4pyqB3ayqtkjbYUuDNR/eQyNdzRsbjSjLzkrLoOXGCIWMNQd
	5yKtmZrYJu6YVrrl3nLwPbxEORkvy5BMFQOVjJNbFTImrnaz4rkIFkWTIGYKv98o
	WDe7odlQUV7Ax6HR+itNJDXgHPsRIGoCrjPguROe5RRezh+SM7Zpb2I7xe5tzCRO
	tws8qoZL5m2GoT4fQfbR5AiCQj+HijoiR2d/7hQf7z732jUfwm7DVhGaEl4jthrB
	bQlpVWtmSVM7q0GaxDv70zVEoT2wtLqM7lwGI4cncCU5dJNFNTnytx0oCGoBa4jo
	ZpmSAA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea961c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:32:28 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f1f2ecfso52755485a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593547; x=1798198347; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZwllBvab/FOZx3EpPOwzEz2Nl0DaywErPmWJDpt9FA=;
        b=bKtYcTxKq4KSJjDskQI2My/ih14SB+607n6atPBJUdBkH9lxSYY01GBFsywa33c76u
         v9GeGBoO5bd/2nUKPoACDXyQ0iwmmqb2AKtN1sOsHHK/h2wtDxUZ/ofzXRCWqS7mzytV
         P/0BG/UVDeeu4G0G1adh5h06e+3009GJJMBlYwjEEZs5Ky8dcepR5sZTnRuRBlqE9LBZ
         m6EKJKoFaY7C+47hcuwbn0c5gwQJ41dVmXZOKmzKunD32svIkHrK2eawhjHXjwY2/7f5
         WKWWey/c+N4jWrD5LgLElq1WAmqWz1SqGrmMqRIaTOvSmO9AFUT7Wjvabv3nZhUAYJdS
         C1PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593547; x=1798198347;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZwllBvab/FOZx3EpPOwzEz2Nl0DaywErPmWJDpt9FA=;
        b=THDtLjh+gpwaba4dK0+8GFGA/S5gPfCN2IJoVNHbAR+f1SDEobTAK7bmHrgcdMFjkZ
         cw09B+uE8nhTxAZc8u06OKkIOLYzsufNWfFxUPQ7XpYZI9hYrykpxJ7zm74pCoKxd1qj
         aqEzlddkrPuqY7Sahp2WfAMtyHRm2/4YfvO5HuZZwGDO/IIr6AH4cyciouo9C22+lBen
         7MHzEzSFYEiinF85pIMJkUqdjhcDAJPWsLPvy+iZvn1UzOOmYg5jqsRVYtJO0cABYW+V
         0Qcag2dB50yPS/AeuG+X5r+XaViZC6Tw3+sQvzXhl58j5y0qyEKgnCzed8dm03WHic0Q
         6dLA==
X-Forwarded-Encrypted: i=1; AL+hErEYHsFarpNH1WuLIJYvwcHEo8Mexf0tLd2YX6wn4EgtU9CaPkSSnCv704r1kw1kGkFarpZqriXrGbLWvKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQVxsokmB0xf/+4QN1Bn8h5wwzm2x0q/ROJKqJZr7h2HVDINaC
	XwPYxcHi7UyXtytVChh0rchSYgwUZ7L0UtZ+csSPYqP7DMRT0xQKEeyBg4XmBqg85iD+IEkQJSo
	//3eTezdyzXVZpR2CioF7fq8jepUHvjxpTXk6gBVmXvjEsAjEkl344IUpzeo2wUf8IeA1g8i0jJ
	Q=
X-Gm-Gg: AZFdTZdjII0zIa7TqKMBayVtserN+iBoESi0uVKE1jxvnUH9PZYvvVNl3l+u9EHeqVd
	onw4J1QBng8wFkQNe0QRUUd5pwNOfBrIOjo7hBYWeNuwhvqdsBn5POqp2GfHBQtiQ0XTGF5xmvl
	jQVBxQJ84FbzUo1Ufg2tGMM1JsKC2zcmsNB2VK5MNkGMytcTcGularvZ/ivIknXZLDjQd/rE21o
	y9N4J1KagNCsDbf/SZZHg1SOmz+tDFphYO34NjwdjSCGaUC4YqxhNGoxrpUCimIuZfgCRdP+PsR
	h3mWphT4KGDhp/SIyulk554JEq+l0yKD0RnI5OFEhpg8viu3S22OIO45cpbnccRSHjyVL+j7f8i
	0Uqo9SyQ/GimFeq99JMeobgmd+af9AFlGOhjGB4Cwg6LBfRq717GWli70pPYXdTpEQvdXjTXGsp
	JWPD1Tag==
X-Received: by 2002:a05:620a:14b7:b0:950:bde6:a399 with SMTP id af79cd13be357-950bde6a64cmr140578985a.2.1797593547146;
        Fri, 18 Dec 2026 03:32:27 -0800 (PST)
X-Received: by 2002:a05:620a:14b7:b0:950:bde6:a399 with SMTP id af79cd13be357-950bde6a64cmr140574485a.2.1797593546657;
        Fri, 18 Dec 2026 03:32:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567bbf9dbbsm222180766b.3.2026.12.18.03.32.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:32:25 -0800 (PST)
Message-ID: <6d902d8b-5213-4710-9f78-8a600116cd20@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:32:23 +0100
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
Subject: Re: [PATCH 01/11] media: iris: let the VPU ops override firmware boot
 and interrupt handling
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
 <20261218-iris-sc7180-v1-1-2600d5dd35b2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-1-2600d5dd35b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX4StTBlM7x+/I
 ItPY4AkRFI8QAEzP/ka+pYodfoMd6v64M2kv/ODNn3Hz6wKYIADOFvEeavjHVQwxN7NDLZyhC4+
 qS4D+IvOTVpkIGe7jjaO2940IySJTo/mi9xnvxKShOmxxlGgFV/Z72qFFfkNL7IYZMtK5FIreql
 WshJIKgZyFwqkuFBOIhspiuHBp9sUl0U+rnQD0MOzeR9wdBtSlTEHrLL7RB0sWKzgsqcsvuv8Jw
 MGiiItnjePhyUOjVk3XlxNgNBk+dyP9nXFjNqg1fHv9tXNM4aXcvWmNmg7Sn2zwWkNWEEzygSGv
 amVVI++NIEhO2m/b7Ngqy47ItiA0o6kOId7C3k/JHKvWo4wNd7pGY2Lz0OG3yGU5G7zfUI7w2tj
 k+4C4+t9EYdF+VlXRRYnZr7IIvAqIhWxBcdJs6gOVhHOn0o3Wg1yTKoxsXej5vqg8GqjKzXYQXw
 gu18HV0eT0fqzv0nV0Q==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b2519cc cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=JweEDGBKoEBFEl3ya7oA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: UFnx5ZJaJfGT0mpegD0Or-6IpQvpqVEt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX/u7CJZ02odc6
 KjuBfvosTdeKuTqeXgEoDUrPPYo4uTeMt/B0wuX2DCsNp3rpKF5fX837HkK8hv3w9ADbFX9BYwq
 TLCzqN7jFK5iSgfWmaQBnPy9QQnoaFQ=
X-Proofpoint-GUID: UFnx5ZJaJfGT0mpegD0Or-6IpQvpqVEt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> The firmware boot, the interrupt raise/clear and the power collapse check
> are open-coded with the register layout of the VPU2 and later cores. The
> AR50 and Iris 1 cores have the CPU_CS, CPU_IC and wrapper blocks at
> different offsets and need slightly different sequences, so they can not
> use these helpers.
> 
> Add optional vpu_ops callbacks for these steps, keeping the existing code
> as the default implementation.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_vpu_common.c | 21 +++++++++++++++++++++
>  drivers/media/platform/qcom/iris/iris_vpu_common.h |  4 ++++
>  2 files changed, 25 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> index f277120e80ab..f151c6dc04ab 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> @@ -73,8 +73,12 @@ static void iris_vpu_setup_ucregion_memory_map(struct iris_core *core)
>  
>  int iris_vpu_boot_firmware(struct iris_core *core)
>  {
> +	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
>  	u32 ctrl_init = BIT(0), ctrl_status = 0, count = 0, max_tries = 1000;
>  
> +	if (vpu_ops->boot_firmware)
> +		return vpu_ops->boot_firmware(core);

Shouldn't the function pointer live a level higher, before
iris_vpu_boot_firwmare is called?

Konrad
