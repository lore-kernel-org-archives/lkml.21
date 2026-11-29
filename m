Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996076;
	b=ftHpWXGU3vKynN2LTJnDApXZE4LxunQGWP6eWibZGDoLpVy4xyD6uFEEWh4plLXOaOFX
	 y2Jng5a0o0J+lKRimelZCikrx0FI9AzS0/zhcH4MMZZFAPkq6Mr1YbSKYPq2UQgU2xmOQ
	 vie8muQoTP19iVbKzU9oZ4FCUFiMb3c9TQr6MO/FhwHD6wqXSXswlO/gwFmStDGo47crf
	 eUEdmWYoY1T2InOgYTEa9qAnhHyfwmP/0rK0LYJXkOPxXIFukCvC/vmvN/iovFNikzoy6
	 QzX6rCIL2xC1DbKsN5exfGB3JuBIwAhiY2aQAR78pNtO/M04PPAtEfa2Jn9xxeZ9u9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1bViZ/Hn4AsBFFbQAXzQdUegsu1XB3fxMgzilIQd7Q8=;
	b=RFWnBEResmnlraHE/WMLBy4kUrScQ56/DaEWINVWyotEbPeLVQRLz1QUyUE6dsci3RRh
	 9Ifug+eMq3hJ4EsSX4g/xD5IXPCGu8UpvOcdV7iOnGlWr9CsKgH1/Uduj+yftpP8sh8ZQ
	 NE8nOMEvhMw8k5wbA4e/3l1bPdOYld1Eu0+nTcSsBf0la2elnRtNFTBrZLoz43dp8MdAN
	 wHxudsWwDDgDl4nBIjoq1ClBtzcYSPk4R+DyqVNNn+uYdUhYEq/rwRjiZurthNkS3gwiy
	 r0hi8oef5odqmEHeQAdkCdCBiVd+hnkJ9vYuI/r3Kq55EEilioPrl/a+NMmdV6h9DuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QuIfPs2R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fTwsqbvN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688EE606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 688EE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QuIfPs2R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fTwsqbvN
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATKLdRQ708298
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:47:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1bViZ/Hn4AsBFFbQAXzQdUegsu1XB3fxMgzilIQd7Q8=; b=QuIfPs2RiarRZkUv
	wa3POAuRWOamv04TWlmShMR8hpYQQOJijFWL6c0g6SzVlUepBQirsCdfirSkjphI
	TiD4+tzwbZUQBONNfAvYC+970x5cjMyAB4yllBrcBLio5L5O9RQSc1DiugeYbJiO
	04AonyZ5/HFaki/t7KNler27nKBglPazupBUzHBC6dvM/YWdmgnuBqhgHhekRHxx
	nOJOEZQExpJTMZe+qLD+o7VTBM2zC3bGVdMsCG71gGj1nwZWsZTRM92CbOoOFXDQ
	cEEdRTk+Yi2d4B06erYE6KNNETolJziyRngJeLYzJzzxuV+hgdsGkEZk/ppqFss0
	toW23g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u3yf5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:47:54 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0f5721453so28182015ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795996073; x=1796600873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1bViZ/Hn4AsBFFbQAXzQdUegsu1XB3fxMgzilIQd7Q8=;
        b=fTwsqbvNWzHrX7ryfAAgqExiZ/aIthp1vHeAUzrsLeZLZ7zd55UhdE8mBZEo9FnAB5
         vhGp1wbjHA0tFGaZDuhOt+UoUDieDZmZwsFnSUoTg5L/eerhUB6C2L39sVFw+wfVaCGH
         y0I9T5JZL/qKlgeMWHRHmkat8WjuCeomF9dsO1QoGqY/DuxpffpGSO7Yp9zSKV3+U/me
         eGaWfRxCdKn6WOVL7kFrs5+PpWpZ2cMKATqFd9baZnqFZ44uqSkZZ0zWdTnWmWVFCvJ/
         A/fhrj7tMYb11bt65PkDUkZ+096x39ANLuzUKWdRUXswUEnSGJL+38VPnhdt/j9D55/0
         cm6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996073; x=1796600873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1bViZ/Hn4AsBFFbQAXzQdUegsu1XB3fxMgzilIQd7Q8=;
        b=SDiLTOsgZXC/+iwtGm/7ZZ8ImoPfRSLcxqohDsZ1uYCfDSLDLNihSxcEwLrdYkxkno
         y8sBaiQkQY6VcoEliZzVdAejV7JZXUl+uiSd6zzqIRGeuDKuzDlIR9WSjEtIKq96uASJ
         aBrejXvIiPSeTZFd1EyhYhmL8/I/lrJSvgmtS/yLFEH2szHetDImL+Q2ikkm5ixtSmh4
         ZWUI7V0WUEbYm0p8KkJ95gSFL+LM3gB0WheHG8QLzPMTnab9hxdxApGT8Rqg0RGZxTW/
         SXE8c3YXSdsY39/hXQ4Y/mSVYhcex1P/caNVrJIXmj2O8my/38r9vwPh+fQGXZ3Lkzw+
         paRw==
X-Forwarded-Encrypted: i=1; AL+hErFtIOtbf5QAxt90h8KcStG6BgsJLY+NRXFVKtpxUiqn6a59FYBihgsBLjJuol8VxrZvlZHQNae8jyWbnaI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Qbb8qmVPDhiLq+ezb+zyibig3/kiAbSqsojyG+eyn/m8IJ1Hv
	rB2XAhyz2JlvdfLZLL/DKB1jSsCQ11Dz+hTKoFNxvJwUvz5Ir1ey3Eo4F+i0i5d3VT0NI17eAio
	fN93BVPXJNy7M5MquIX8++Stjm1a5CyaKQk8lLksARRXlv58Zat2por6VAzBwhgN0Iw==
X-Gm-Gg: AZFdTZenOKpqVBBBf2dsqi6Ur+qkEMYo20qOIpuYmYAskhRQcTD5bOKJd2D21qIqQ/b
	Z85FiC2nvvaSA1Le6NuD2gbBGg4aSRcrX6JSwBGNme09iq0WzotL1CCTnfbOspOlSImWIZTtx7D
	AvgIcref1opWEwJdN/5HbAfW4RdEZWPA9LEtwRypr+pbxy8HvMfAGLoLBNMdkYQ20dontyjeoMT
	bbe31boMd924Xc4CmitB6rGaiJ4BZEiZgQWNJ2pWwDipi8x9T0+pTpumCTLEgpSGlumJti3jDLI
	lqpoq6lzCy3AfcHXhoHnleCtZ82NOG4YVEd//30nQih8wkug0lJZWknN/7CHGw0CyftMMAnNsAy
	0u1pTAKU9BGC5/qhfw73BYUA0TlTKUJ/t8RQSz57cE87joPpDfEv9y2byzg0NKCF+fOkpeeFiHR
	L7Ra1p
X-Received: by 2002:a17:903:2450:b0:2ef:f312:b848 with SMTP id d9443c01a7336-2f03f16ca8emr334758615ad.48.1795996073182;
        Sun, 29 Nov 2026 15:47:53 -0800 (PST)
X-Received: by 2002:a17:903:2450:b0:2ef:f312:b848 with SMTP id d9443c01a7336-2f03f16ca8emr334758515ad.48.1795996072740;
        Sun, 29 Nov 2026 15:47:52 -0800 (PST)
Received: from [192.168.1.86] ([65.181.12.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f102fc4sm155233675ad.43.2026.11.29.15.47.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 15:47:52 -0800 (PST)
Message-ID: <a6ed6fbe-8248-4e91-a321-2ef629aa11db@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:47:44 +1100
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
Subject: Re: [PATCH v2 1/5] RISC-V: Move common MPXY helper routines to
 arch/riscv
To: Anup Patel <anup.patel@oss.qualcomm.com>,
        Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>
Cc: Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com>
 <20261116040049.1795610-2-anup.patel@oss.qualcomm.com>
Content-Language: en-US
From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-2-anup.patel@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA5NCBTYWx0ZWRfX1W8HWQRA1Moc
 WhxEDZmJM6GyFX1rwlwyuPuDYsBw/2JIp/SIez5/IR0xCg3QW3WhrJKysQXDnTs8NY07XXgaHUh
 VEObDn7/wuAbOSIV17p8x7Dt9nbtqbh8L8awPrt8HXELY+wDGASnLvClNGQni2uuSFxNX6xtRED
 6B3CbGxcVmHmRf3t4KjxOFOtG2VVT0+puIXfmKvGYEzjxaeDi/Qm7gS0uGPDnEp8JBmKn8hDatJ
 Fja5Arhqks/7/CBMeNlu6jR0XcV6vqX62eIo4P8qit5XPMqGZnDvnomhc3ENMb90VRd9US9NGI3
 01mE7xjSC9xGC4smonjq3Cb8ceOgmxujc/ktcCaftoiVHrHRSLHCER+CR+flAJBHMgUR6mvEtuB
 YnqD/Uzf2WhSMLpmVwPaQgUozzB3nJcbFUjl/DP10ql22aEEhE8j+O7KcdENlnduPUTohMidjMn
 HV+cEsIO3nJc+m5oMiw==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0cb9aa cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Vx9KrvaR4AhdpYmLtaB/Kw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=mc6QGLX8JdStxm3ip0gA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA5NCBTYWx0ZWRfXz8bbMQtMV6eF
 UzIAczhtvJcCtUbxB5EABBhADtUcGTTo+gVJx4UCp1kCOiUPUNws8eL+aLpXXbpjqEKW46brXYC
 EQXiVSQpN/TQCLDdQ/q/+j6ICZv27SQ=
X-Proofpoint-GUID: QjUmZKJi-1U_2qOdhb4dUItQla3Q4-Qt
X-Proofpoint-ORIG-GUID: QjUmZKJi-1U_2qOdhb4dUItQla3Q4-Qt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290094

Hi Anup,

On 11/16/2026 3:00 PM, Anup Patel wrote:
> +int sbi_mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
> +				    void *tx, unsigned long tx_len,
> +				    void *rx, unsigned long max_rx_len,
> +				    unsigned long *rx_len)
> +{
> +	struct mpxy_local *mpxy = this_cpu_ptr(&mpxy_local);
> +	unsigned long rx_bytes;
> +	struct sbiret sret;
> +
> +	if (!mpxy->shmem_active)
> +		return -ENODEV;
> +	if (!tx && tx_len)
> +		return -EINVAL;
> +
> +	get_cpu();
> +
> +	/* Message protocols allowed to have no data in messages */
> +	if (tx_len)
> +		memcpy(mpxy->shmem, tx, tx_len);

Before this patch, both send helpers were private to the mailbox driver.
Their caller, mpxy_mbox_send_rpmi_data(), checks request_len against
mchan->max_xfer_len. That limit is the smaller of the MPXY shared-memory
size and the channel's maximum message length.

Now that callers can use these helpers directly, should not both helpers
check tx_len against mpxy_shmem_size before the memcpy()?


Regards,
Amir

> +
> +	sret = sbi_ecall(SBI_EXT_MPXY, SBI_EXT_MPXY_SEND_MSG_WITH_RESP,
> +			 channel_id, msg_id, tx_len, 0, 0, 0);
> +	if (rx && !sret.error) {
> +		rx_bytes = sret.value;
> +		if (rx_bytes > max_rx_len) {
> +			put_cpu();
> +			return -ENOSPC;
> +		}
> +
> +		memcpy(rx, mpxy->shmem, rx_bytes);
> +		if (rx_len)
> +			*rx_len = rx_bytes;
> +	}
> +
> +	put_cpu();
> +	return sbi_err_map_linux_errno(sret.error);
> +}
> +EXPORT_SYMBOL_GPL(sbi_mpxy_send_message_with_resp);

