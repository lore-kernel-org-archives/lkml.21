Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242258;
	b=wVRYdqamvcxkyvhqBAgn2eVoD9v4Mqgzu08C45USu2ekM9NUA/W8iRn6tKi7U4eaPsiR
	 lusgqI8VDVjjwsi+vXGitJ+jKc7TjdR1S5pI1Lm4uv00jUASQgQh8RwXr8uBpkGhnTpIJ
	 F4NmqrKB+gMyBM66/6xyJuFgvxGm+orwQ7Dh/qt30O+YnmPg9fGX8ov94Rnd0DVN4LInA
	 KYt9LJabwq4QGLM53pSxD55MAFNlluJNbJEZwJjZTVjs4w+4r/12NeF9gHyJKwwRJO/3f
	 6UaT53kq5xVkcmFcym2fNgDszO/VpcPUJqN9mP0qQyhnhfcJUBJAzNMhLKl0Y2Tmc5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Mo/8gpMHuGskLqDVTMhLdatonfSbzjm0sOGJmLak5v8=;
	b=1cM66WKJDOsuclzNYImVhx/1zdjVyctm4Nqag6WmZOfxLN6F43J5EMyDkIKJsDYCRHyZ
	 yMCAPp83G/ellh/ekP+NKIYUUjq2d0e+jVdvw52gh/AnBdFpOs4Drcy6ALpzU3ZxMmST+
	 45cknPOIjsGh1PGSgEz+5OscC1gkQTCK/ASt6njvTKfdhT0yMV+wnaOM0hkbrTdhCJ4cr
	 +GImquplogoZEG/gInvxPg42OOJP9ilfzVzRUVZ9kBx4o/JEZSglDRXTsaZOwP4OVadha
	 oWZma60JoOBR0YtvgaMYi0fWGYA2PRzsTfLnTEAA0aHhdGybqirt/vKx6rlDhjG3r1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SYrBq2ad;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SLsy4h4R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69EF606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69EF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SYrBq2ad;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SLsy4h4R
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9uqMC1404614
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:57:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mo/8gpMHuGskLqDVTMhLdatonfSbzjm0sOGJmLak5v8=; b=SYrBq2adN/iEFdMM
	fhrZBamulwMqZ9rF4Nq/cdIFZyqJu3VNqyq7m60L/EbR3AUcI3LfTcL595jNmxmC
	0hZMXapJgXOzWzasrCY0U+rJipcGL1uYBkj/wt7ymSk8GaEPqdx5kjipwlesQE/O
	ZK5T/QfGEQVNJeQ4iskaOOzMe6IP4Tj3e1cNB2kV29HxItR9cuVQIMO5+6iLezTE
	6MOXpYJeDvf1tyJzCyes9AwKqRTVCE5MBs3UW8SijBHWy5iyCPHbUhpziSFN9rcg
	Rje/2JBQ9jvNUS9Rz6qZbIfm3IfSMX0+8FFWn17s9fR3sosL86LpbZwh/4FUM2/x
	T9tnHQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98803t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:57:36 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17b9759d2so18385985ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242256; x=1797847056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mo/8gpMHuGskLqDVTMhLdatonfSbzjm0sOGJmLak5v8=;
        b=SLsy4h4R456NPAZSg2+LUU8mvbuG0OO35tmwA8ngReBR+9SYjcsL169X2NhTLuM0AL
         G0Vsv7Ykg7AvhMvt5I1CD6afpI0T9RfNGG+Is9OqzJDt4fcwGHDCBcBLgqC7kufnwpQ6
         k27Usl3Wccz+w/OtI3ThNqAUJYGFFrYomqqNigbTupwAH30WkBIoSBiNQ3a9Rnn/hB/G
         5tatHzzVznqB0E8VVf5cEqntXZHP4k4BrSXuRLl230/smk5xPvosvwOBfNdzWsgT2MOj
         WZ/YtM9WYnHV67il/mRsNHr+q/Cp4qbzTMBRMM6H9sI/iJ5XQb+MJRXV6Bw7fJCJ5k89
         XdOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242256; x=1797847056;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mo/8gpMHuGskLqDVTMhLdatonfSbzjm0sOGJmLak5v8=;
        b=kEQgXvZP8U8U8fX+SecMPL2zgAIYdJUT9/4Wg81+hM9t3DjLg5T9DZQmVw/3exxqi/
         qzP8DMUJZFJvdhIMnl4JEkqhSE0E4dXggisgIbN98+9nCO7bJoMRV/dlTUP3mbyIolBA
         LGC66yHKFTDIBHX5D/tCoM/M3lKwgcru1gUge9YK0H0zAtf75KcQ8DBAvnBgqjjsH4Qn
         e0uzeMDRNgP+nr+5gpnHI8TVvXbg9+A4cu11tW0Xc3Y7zEGyBx5u58NiiJLEWpWIWcR6
         RAjCLdwI1VjeGEwAiv8oPhxEbXlPyyNaKIbgLeMTkngWLO3zBcqrg7RGTUDzykdAaWVO
         FaFw==
X-Forwarded-Encrypted: i=1; AL+hErGKPELF0MjOJFBY/rF+fn09eJ0c7gdf2j8AvZ/7KpuvUJHakfqQKjqKWNCqVglnl8beHGuJw217A9psyYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiQ8I/pcloGe6nDQeyf5P9GmhSNFNMa5hiLLKfLMG2SZmNhAq5
	bdKaYXCvvC2enH20M0+MGm+IBMt2Vc4+o4tzvQ6eJKy9rF3rc+jMH4tyChQm56BgwTi13RBq9fo
	SVDFNk1gUoTzwqrAcB0/2W9eFNH5Ts/kZTaMUvQxIXELXbMIeyIIDBC+IQxgege1Y508=
X-Gm-Gg: AZFdTZeIjPgkBCD8kSGuHy25OyUjCmWAHd+y6Vo58eZ7GeW5htwEmq3Akq0f1Nc46oi
	YjIlCkxUjwz7ahWDB6Gt65dbVa+/DaogyR809T3U3tGmU4MobsjJSU/Hrel3mwN57gYDZSvOLQv
	b6Qck/ub0qjS1sqQeeIFcKvOT6xbO408zEAQhcV0MOzml2JhFNYpncJslfYZve7xr8CQpAiRQ0F
	tMAbkw2dz9nZwj+WXqlA3eQYrNrJxOhYp0jHpw0owMiB+Cww4FhJPJb07Fa/jEiniJs9GVHT2m9
	5Xs0eQMi++6BxgXr3LOpgyqnvQNCNrtTTbbWWaOO8KVCohOBdhKp1b77J2rmmiu/63Hid+/UU9Z
	QqfRgeUmI/6rnWxt3DhCXq3lOKaKdj9ndMAoEP6tsE9LhOcSMVuSMjTZ8LU1a5A0iYY40BzoZZJ
	CfsCXcVg==
X-Received: by 2002:a17:902:e84a:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f49f52981bmr55520605ad.19.1797242256097;
        Mon, 14 Dec 2026 01:57:36 -0800 (PST)
X-Received: by 2002:a17:902:e84a:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f49f52981bmr55520325ad.19.1797242255592;
        Mon, 14 Dec 2026 01:57:35 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c75esm37924225ad.61.2026.12.14.01.57.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:57:35 -0800 (PST)
Message-ID: <ebb5dda3-2101-49fc-bd6e-7eec8d97d5e3@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:27:28 +0530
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
Subject: Re: [PATCH net-next 1/3] dmaengine: qcom: bam_dma: report residue for
 completed RX transfers
To: netdev-bot+sashiko@kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org, stephan@gerhold.net,
        loic.poulain@oss.qualcomm.com, ryazanov.s.a@gmail.com,
        johannes@sipsolutions.net, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        deepak.singh@oss.qualcomm.com
References: <20261203-qcom-bam-dmux-qmap-v1-1-abc2e80a03af@oss.qualcomm.com>
 <179640396727.3146.6895938404656144166@kernel.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <179640396727.3146.6895938404656144166@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fbd90 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EW3ooy659_MBgHNYVo8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: SxAnhebOl7URtZrdfw8sW7LCfA8VCzje
X-Proofpoint-ORIG-GUID: SxAnhebOl7URtZrdfw8sW7LCfA8VCzje
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX9n0TPYoqg7xI
 M10WxUxWQFNu6PtkoSExEi/EmoDZlPmGIeo3MOc6nxcjBqMhbRaMZkQg4TYXIP8USzAoIMSlrrV
 xiOxbyPdpD9YIHMf8ddNDryFZcpqOuqIQsYDADDvEjGPWl6U4THs0op4An2VTjTrxkCTMxxBI4M
 0/NzwB9Y0fzymm0iFu1a4RqVukWdOB19ls9MIQaD3WmOAkO9X0oB960ZGMF93niP1JQ20ZTsP+y
 aoARcgSQr9ZO80eov9HTyIOBQY/5weSBGAcXav6oqDuccER5bWLxGSNS57SUDEPjZ7S8MzdFQ54
 MEJDpv9dElgLtwzRTLJ4D1FrQjuiEjncM0jXm1PXcRaeKPlHLXQAAbyRUORXPuvQibCbqWRXj4z
 hqqrd91rKRLpHCyqlfYv/wEOiza+7gDr2XvTxCTg3Sf3ZqIeE60uW9aoTOjDwahVjMQ/nWyD5IM
 RSVZxh0vqUcloywDhyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX44jmqgVtUP2V
 k+J4i7Z0quuorSLWlzJGNzN/UNzzK6cLw3X/M4FPnM/8vz4DaR+TFyb7n83BFUVFrgcj1NVaYWp
 5kdeGUCEFcZReLAR8rISX5dWGjikPFQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140039


On 04-12-2026 10:36 pm, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] dmaengine: qcom: bam_dma: dma_rmb() does not order MMIO
>    readl_relaxed()
>
> --
>
>> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
>> --- a/drivers/dma/qcom/bam_dma.c
>> +++ b/drivers/dma/qcom/bam_dma.c
>> @@ -834,6 +834,57 @@ static int bam_resume(struct dma_chan *chan)
>>   	return 0;
>>   }
>>   
>> +/**
>> + * bam_update_rx_result - account for bytes received by completed descriptors
>> + * @bchan: bam channel
>> + * @async_desc: descriptor whose hardware descriptors have completed
>> + *
>> + * On a producer pipe the BAM writes the number of bytes it transferred back
>> + * into the size field of each completed descriptor in the FIFO. Report the
>> + * unused part of the buffers as residue, so that clients using
>> + * callback_result know how much data was received. Only the last descriptor
>> + * of a transfer may be short, otherwise the transfer is marked as aborted.
>> + * Clients that rely on the residue should therefore use a single buffer of
>> + * at most BAM_FIFO_SIZE bytes per transfer. The residue is undefined if the
>> + * result is not DMA_TRANS_NOERROR.
>> + */
>> +static void bam_update_rx_result(struct bam_chan *bchan,
>> +				 struct bam_async_desc *async_desc)
>> +{
>> +	struct bam_desc_hw *fifo = PTR_ALIGN(bchan->fifo_virt,
>> +					    sizeof(struct bam_desc_hw));
>> +	u32 i;
>> +
>> +	if (async_desc->dir != DMA_DEV_TO_MEM)
>> +		return;
>> +
>> +	/* Read the written back sizes only after reading BAM_P_SW_OFSTS */
>> +	dma_rmb();
>> +
>> +	for (i = 0; i < async_desc->xfer_len; i++) {
>> +		u16 expected = le16_to_cpu(async_desc->curr_desc[i].size);
>> +		u16 received = le16_to_cpu(fifo[(bchan->head + i) %
>> +						 MAX_DESCRIPTORS].size);
>> +
>> +		if (received > expected) {
>> +			async_desc->vd.tx_result.result = DMA_TRANS_WRITE_FAILED;
>> +			async_desc->vd.tx_result.residue += expected;
>> +			continue;
>> +		}
>> +
>> +		/*
>> +		 * The next descriptor writes from its own address, so a short
>> +		 * write before the last one leaves a hole in the buffer that
>> +		 * cannot be described by the residue.
>> +		 */
>> +		if (received < expected && i != async_desc->num_desc - 1 &&
>> +		    async_desc->vd.tx_result.result == DMA_TRANS_NOERROR)
>> +			async_desc->vd.tx_result.result = DMA_TRANS_ABORTED;
>> +
>> +		async_desc->vd.tx_result.residue += expected - received;
>> +	}
>> +}
>> +
>>   /**
>>    * process_channel_irqs - processes the channel interrupts
>>    * @bdev: bam controller
> [Severity: Medium]
> The comment says the FIFO size fields must be read only after the
> BAM_P_SW_OFSTS read. That read in process_channel_irqs() is a
> readl_relaxed(), and dma_rmb() is not specified to order MMIO accesses
> against normal memory.
>
> Documentation/memory-barriers.txt says the dma_*() barriers give no
> ordering guarantees for MMIO. It also says readX() is what you need
> when a device status read must complete before you look at a buffer
> the device has written.
>
> This matters on the platforms that use bam-dmux. On 32-bit ARMv7
> (msm8974, msm8226 and friends) readl() ends in rmb(), which is a dsb.
> dma_rmb() is only dmb(osh). So nothing guarantees the CPU won't see a
> stale pre-transfer size in fifo_virt. It would then compute a wrong
> residue, which for qcom_bam_dmux means a wrong packet length. arm64
> happens to be fine because its __io_ar() is dma_rmb() anyway.
>
> As a side effect, placing the barrier in bam_update_rx_result() issues
> it once per completed async_desc rather than once per interrupt.
>
> Would it be simpler to switch the BAM_P_SW_OFSTS read in
> process_channel_irqs() to readl() and drop the dma_rmb() here? That
> gives the right ordering on both arm and arm64 and costs only one
> barrier per channel per IRQ. An rmb() right after the readl_relaxed()
> would also work, if you prefer to keep the relaxed accessor.

Agreed. I will switch the BAM_P_SW_OFSTS read in process_channel_irqs()
to readl() and drop dma_rmb() in v2.

Thanks,
Vishnu

