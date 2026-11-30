Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015961;
	b=qIHeO0afktgHEOsqBvGNwxvfJ3A818OYf5FNJt3rC4OH6w3MTNRpfMgtlWtaFNJVJNiJ
	 JgEc9IpZ9Bziddrq71bEktYeP5chHWFnCp1NQptWnNzh5twF/R5jnuABafpickEUycQt8
	 8Dn2WyYIBRVUZE2Kj2oWaDS9+nzl8x1/3db28DLQCmJv9yOd9iR9GpmIxoc6agUPExxZb
	 MUGw5VhZTd7f82kGWjOu7SbVH2LYgzd11FbcRIGRy7ZKYMmbugF4K/lZQQCXDjmz5c/rX
	 1eF1nvF5pCedw8Dc01Clgq5hOssMrRoxPviRI3zn8Dx8gGR7ifVDpNO8YFCdt/0RK8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015961;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q/r+7v5K6N5iplEPL+XXHcvK/Nysea8fLqG4OLhxHUo=;
	b=rN81t+LH3RvYdjXpGg+wPyC+Dv6p/Hx043bjSql/9B0KaFeGLb1jylEtd0RzSuM5xaXb
	 A9/6A9VR7aqXuAlEQ+Jtqp/owjMF0bEsXqBOi9pLicsCXHC/BsMIZKvVGjSiH8OCSX1JL
	 F9guw+ClNM6q9ELQV5gUi9Fj7zCeNvzK3iW3vMNkNxAYXv72+iXWh6/91Fw+5HTg36Yhs
	 2x44E7oVMX6+zwY06eB6GzbyQLqzShvtHldctCGZtVRxrN6Pjaq6ovBABREs1Z5CNxMZU
	 obj9wbNnAtwRYkTdteu8ZhOYCTobGwc0+TkpETOqz6d8z9PBEYNwnMoIQyMyoW9P3iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WZESqb5/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNg6LhHY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365CA606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365CA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WZESqb5/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNg6LhHY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GTeo1298854
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:19:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q/r+7v5K6N5iplEPL+XXHcvK/Nysea8fLqG4OLhxHUo=; b=WZESqb5/mhXatzZV
	3fXMNw6igXIpyVUBBMzTT3H2cMRI2wGxX0pz6NBUm4W7oQlowIirQoqG8PggCFs6
	v9Ymqp1+Rx1okfY9IJORBVUW1FFfRI+6Rc/KGFh8GeZI5M7nj0lSWJ/950rxyDS3
	GR50CEz8JFsE36VNFbaYxHrKinGis9bF1FllKHsQZ46h8A5GGf2JlxrackKJrFuR
	eGSzAqbzXhR75+1MbSOK54ZMEFieBE5OAb7N09sRai+IqZwmR37TxMjYlD+Xv2Bs
	eHiyGIokQIdEGvNLpmA7xS7hSXdms3iHPegUy1C7MG3dcyYhtUXPUvmZDwNzmGdG
	Sh5M+g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7cpvg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:19:20 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso15422417eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796015959; x=1796620759; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q/r+7v5K6N5iplEPL+XXHcvK/Nysea8fLqG4OLhxHUo=;
        b=bNg6LhHYFOvLqtq9JGilZtZMjTG1gTFSTnvfcoSQXD22ZNzYi7mS34oDtOOv+1IlCl
         WmNoTw+AAoCjUNmErZmNq05loPQM/7i/ZciRNPzVdotrMTp0qtNYbSM4QoJ47Jss6TUv
         17DZPC37wpXHqxBfHy3mE/BJW4o4EETIZr3GE2JujBK9suQ7HM5oIRzETlfLFLPnwSL+
         XNaKITeY9MGcHnGfijcCZJzU1C4kvSyec26eDIWODgLAV01hPlEnNsD5R64jvZj+3eJC
         kT+qf0V6meUZJBs+/w1TYMRUlpHoMDMVgbb486TF3ESz8eTKKbqtknxJsbDjf4CB8lUL
         ER6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015959; x=1796620759;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/r+7v5K6N5iplEPL+XXHcvK/Nysea8fLqG4OLhxHUo=;
        b=EfD6rjGkeiTUZjvMtlCNe+DmoflGnkcEa8virkwGMUL/QXIakdIo/2NzMwMiVLUY15
         p6dszayvnC8OsVITktlwcHi2G5XtwTSrfHc+VIsKNbkld5wJYnA+LpMf4bmDouJxgCtl
         xt9QvbDqZeC1DtVGTAamMfkxpzIDi3bWez5ColQ8AO9qmyzH7D1nUp9V198CuxE5xWtZ
         M43atdiqvtwbNXPtAoVy2w6mB2KkNMOfMItv8JCChdCEPWSQETd5iX0j0jxHduyhaS8F
         qkXM8hFZ1lzbJJ3BB28oXwvHLJ4cVWtCV+8oa21cjBQ9Inx0Cxy4YsqgQmNcDf1MXEBz
         IZbA==
X-Forwarded-Encrypted: i=1; AL+hErEbJlH7PBQ8V//v8L0XoYyVI7QovHS/mdrZTjLiwETgpxGp/MwbjS1RcBlTyIZ53pH7erWS4faHTgnkk9M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xKL/SrN1BHPtffPLRyFhxBGrfwwknG6sVmH9II8Za90F6/L0j
	UBMYbCQOTWTetLniObsAi8uQuDfZlKTi9Lqblnfa9wG8L1U+UWxwbDBPnkaImMq3Ys0acgrZGqe
	lbzju58c6D2hGNcD3To9FHlArdAI8WOp0u0bKibojJ6Fpugrmk6AC8YvZt4/X8QNFGQk=
X-Gm-Gg: AZFdTZdDO7XsMc+/0CQ8ecGeDPnAp01K5dnBvw6NQfjfbVq9kL1La3fABGqXCf+WPVk
	Vw+y1uQJCm7fXG8pQJ2N2XLLTEJcW26PZWon8jngRPKKZE+BkfXG5CvwlnraHpxC2SWxEI59+c5
	7PnWfQMQUEUGnYmDHlQfs4GNYlVEATPNxCH8+OnVSz1LS9v/i2qL7Y8hgxEjOxskY4Sm0om7d0b
	LsX/YF/+KNqMOcU2UDO2mrV+c7SAjyXojiTn0fQpL3L5dFoiSTShbUAZb1rwsfujK1Ev/GJrY7c
	rqE3tqfUVk+ngFUCGEyzn4iKtH1Mk1aovELY54xZOw8vv6hgcEaf9bO2IwfJiSEyHT+U6kkY2Z1
	PEqtaDzB+EbM80v/w0UrCn3jNW9eNHHa/EuD3OYEcVRoShY5qUPZecKhqJWd8XACuC7/LurLHy/
	/xG7c=
X-Received: by 2002:a05:7301:fc18:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-38570f27031mr31021209eec.28.1796015958918;
        Sun, 29 Nov 2026 21:19:18 -0800 (PST)
X-Received: by 2002:a05:7301:fc18:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-38570f27031mr31021197eec.28.1796015958413;
        Sun, 29 Nov 2026 21:19:18 -0800 (PST)
Received: from [10.217.198.242] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm16882269eec.4.2026.11.29.21.19.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:19:18 -0800 (PST)
Message-ID: <ee89da6e-7705-488e-b3c3-edd114bc0eed@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:13 +0530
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
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
Subject: Re: [PATCH] soc: qcom: rpmh-rsc: Write the sleep and wake sets again
 after hibernation
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261120-soc-qcom-rpmh-rsc-restore-hibernation-v1-1-3ffd45c9c55a@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261120-soc-qcom-rpmh-rsc-restore-hibernation-v1-1-3ffd45c9c55a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: -lFwzO6rOMlHkVdR4Rg9zIbkGJXT_IZY
X-Proofpoint-GUID: -lFwzO6rOMlHkVdR4Rg9zIbkGJXT_IZY
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d0758 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=m31sZWLJtHgB2Na1slkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfX2X3c1MqfXCAT
 IU/SgD4MZYO9cfa1BjJSccYZ+sTRL/uFUHyl51DiH35mTfAt+njKb6QjIHaoPBIVW+A7JC/CzVz
 GPPikbcEo1yol35jQplQdkbZYY//ftM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfX+x52su7awP8A
 IiJ+AzSG5WFm9/Knr+9fO/UU+FUjIzgCDXUAbFG3Ai3+lWn7h3ftAicmjRDeBQRtGP7taYrgvPr
 rH1J3Up0xsL3lqqgN9pr4MsmGWZPQ0wjo0s6A8jnPTzz35eHD6f/9xKUZW41tOmXuJ16NZgElx6
 ScD37a0NNIrhUjCJLJxEkcejxBYSpwkC9cIJrbaznSkALSmVwKJIfdP8mP21IDOoIVRJMKynUjO
 X/wspykfdDTcIH2wb84T24vhTf4dmw5HvUHOB29WrhBppDytk72Wf0KyxVi72bom3kd66Cb4+BV
 wlxlo8hMXR5BQBqRTRpRLKE/dsiX+eFguaMilXjfANF9Y93Pj+qkzIIxQGy30CsWwYqHMQaOJqR
 b3pCQAD3tFiEdH1WKANv6jFkNgL0vQAL0Y9eEpTnthTepwAXwHjpp5Ml8ca7ZTU/ZjU3eTYIwkX
 oHAUhVTGdlsbQb0WASw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300020



On 20-11-2026 20:38, Abel Vesa wrote:
> +/*
> + * A hibernation image is restored by another kernel, which filled the sleep
> + * and wake TCSes with its own votes. Our cache still says they hold ours, so
> + * rpmh_flush() would never write them again and the next power collapse would
> + * use what the other kernel left behind. Write them again before that.
> + */
> +static int rpmh_rsc_restore_early(struct device *dev)
> +{
> +	struct rsc_drv *drv = dev_get_drvdata(dev);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&drv->client.cache_lock, flags);
> +	drv->client.dirty = true;
> +	spin_unlock_irqrestore(&drv->client.cache_lock, flags);
> +
> +	return 0;
> +}
> +
> +static const struct dev_pm_ops rpmh_rsc_pm_ops = {
> +	.restore_early = pm_sleep_ptr(rpmh_rsc_restore_early),
> +};

Its very likely that client would have already send a new/updated vote before the restore_early phase,
for example, PCIe maps its .restore_noirq same as .resume_noirq,

qcom_pcie_resume_noirq()   → icc_enable()    → qcom_icc_set()    → qcom_icc_bcm_voter_commit()    → rpmh_invalidate()
would have updated dirty cache flag. So this callback be needed to be moved to .restore_noirq stage or even before actual voting re-starts
or the idle low power mode happens.

For the RSCs using the CPU PM notifier fallback (not using power-domains property), When the saved image resumes
cpuidle gets enabled in syscore stage.

syscore_resume() => pm_sleep_enable_secondary_cpus() => cpuidle_resume(),

If all CPUs enter idle while device restoration is pending, the last CPU can therefore reach rpmh_rsc_cpu_pm_callback()
and rpmh_flush() while the restored dirty flag is still false.

so need to re-set this dirty flag in the syscore ops, resume callback.

Thanks,
Maulik
