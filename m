Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632339;
	b=VEAHRmoyZ+3zKXxX7OTe80+8i6yU70Z0JiIKGIXWAIhJi8Y/cxCYLWMSeCIbMd3Rh18M
	 KzXPkO+11jJGZ24pFJAV4oAsjOwwBpuZgrolKd0Vbtyt5BauwYFAbeXFa317HCFM6PYYp
	 WG63YzQVgYWnl/IB5Gc0WVpgODmcLPM7x5wAqTeUJOXxeTqGOP3Ak8LiO5qWx4D+OFOuK
	 A+lyAjy9V4Q7pXosahe7D+ECaZ9E/UMYjzVqLkb1AeW0F/sc+bCTQcrUfNQkgwHJGxwED
	 giDBJQKFOunTJ8z0ZriC7pAJwb/hL2RCROyInnX6647SfUNquU/5DFCNmDcL9fbNp8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H1uhKXbPHQvb607e9nL3WqGUTgpQvmhWxPVNaKkjUHg=;
	b=h2DoKQsvKS8BIzsktxTWoAE3kyWiIvH//t2BWAuLXodfDHtVWXabpZkLu6g/quuhPJYH
	 /H7TwTw3dZDfhVQlPZQuOfflueixHzFmOubj9EILXAIyZrdTAR1jR4+h5wC0BXdk3ozUk
	 HOKKL3ra8kZl5vJcVukVj9fR7TFWn30CCFWQxLL02slBCFVtUdp1bIxFwE8c7/QTYiYI+
	 cvxoCdrE9UTYglCFzzb2k7t0VwyRoIvzg29SlgCEZKfUxrxKxvlgtj83JOfBr71yk4MRB
	 e9r5TbwS5X1R89EiifO7vXKWTG6SP9ffz8HG2Yy2/ZPYT4TCg0q04iDqKexFoO/M3Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gW8Gb3Bc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dJfDQ4Gh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1BA606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gW8Gb3Bc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dJfDQ4Gh
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jsx13756896
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 08:32:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H1uhKXbPHQvb607e9nL3WqGUTgpQvmhWxPVNaKkjUHg=; b=gW8Gb3Bc9G8N1qmS
	b919OJwpOc9rguDtkt7QhvrQ/I6X0QqW9xT3A9x1Pzxodpsf5QWiVNabUHkLUL7w
	DvaDF5+oeIX0CjracRmzpBb+2JB4g/L5cYWbY9M5EuxdWmhSMCNCDK4GJjTQ0FB2
	X4QawT0koRtkM/+uPsh25HQ+SB8ofwYXf4CBMC59JrcxgOn7c/a60zM3Y/Hkgxuq
	RRZmwoAejuC2ubGRE2JPpsHXRiuAPxy2KblkBqoeMs4J8EG8SzuaKKwgiXPI/qLm
	P/3C4QiTV/2nJOss9oH/Ukmd6605SkCy2lt2iZ6truHi4k+PdBa1sGebLYt5+gS1
	Mb3uew==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh6gwf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:32:17 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so4618123a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796632337; x=1797237137; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H1uhKXbPHQvb607e9nL3WqGUTgpQvmhWxPVNaKkjUHg=;
        b=dJfDQ4GhE2ROQM8+bbq50IfbiXORnQmsRKiFBH8RYP76JnoX9R76ocSXt638iHPMYo
         zlgHdaQ3/K6ZRW+wmw4D/7VkRvO59GNSmXXtY5qwO2hibUqtBXjFGL6q1a4bpIlMMhWu
         M4QPEhNd4RwmtAOooLzC2FFQPJ9QuqmBtLXzGF53S2Mf/mfwL1Q0WYJwJKSWEJAxSySE
         +CkZqoqFss+7gDiT5WfLVjaWUP+jFfY8WjNwjiIEE6ETkfrI/FziAUDmTSrTC/JPQ4Sp
         gWF+HjVdJE6/kXvDw1OyjK48ZyGcBvWqnYfdaWSqNBfiMI8ndpzIQEDJHh6vfgQObVQO
         byLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632337; x=1797237137;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H1uhKXbPHQvb607e9nL3WqGUTgpQvmhWxPVNaKkjUHg=;
        b=lGYD2VNuQWtFd3etJAwganhJ3USw/PHRb/ITmt2U+soSX6I2C6CP8lA+tdqGFTw1Gn
         /NaSyO1SkSBAOZUVkCqwyAfUMh4GQXTT1WqZGxd9lAEgx/gin58wGbswuaptvjzQF8qj
         PTYOaFRUpX7bCtBLJmGLBwtZoC6lnbUz1EnjmHc4mmTO3MBxbyJAQI1CauotEvJbC8vW
         LFfAJy1HQCMRQ5LtgpokvQ0+/r5MreAsAePkysVTeZv+SSVS6dCyd/a42Zzr7HvWkpWw
         uTCXB7kAPXqy0JL3bNphyPjGuPNp4oKykeGNbUHqzu3wfGj5uqY7R3TUrP8pEHpX3FuJ
         2qxw==
X-Forwarded-Encrypted: i=1; AL+hErEVZwyCZdWZER74pnr1HWcgChzh3KQEq3InGfj2y3b7mcIcGlV+7h3JuTqsZWssZnn+QrnPvIF5ycVeiO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuVLNNJoVyskWQLJgalT1L5MRj2MYbqOeh6FNZc2zA1dPrbuao
	y3CrBniseBW60Q5uOFYe5lucN++oKBspSWMwfcN7i92PA20L1xb3XjPD/lU1gnhMzBuc9LXR6v0
	TaVDWOZlfOqx2x5gcBdZwtQrPU/AbN4+r1cM6S3LLfRNYkPuyuzgs+tGvpQgHjSabjho=
X-Gm-Gg: AZFdTZeRuHZNcnTvHz9Fn9HJP+CJGpIw/PXYXQRwGHlWTKANt9UrG9gZKJ24CCqefw2
	YRFiQvd7OKgDaVdLLLPLq/TKLuME/7FVczUg9YkzxZV3caYA4K7QXxN9JNFrgbvczmin43OTkG3
	g5T9Cly8q/NWbta9AGUPFKy7Kbv+bM6/ChBX0dwjh+r8aKAywQ+wzPj65hgmvhkMF1wgX7nUnfM
	uEBx7FL0btdxJxbvDhUANPQDNIXyKEupUClCmX8t06GvXOeaKTtfWOhHamC0FRbFyh4F5jikknU
	m8jKQtOeF84YxWhGg8b8IzKCqR9/kjy1FRkArTkA3VnvFezdBA6BDCiGHq6SbUW0Z5q3KAXxTQy
	ZE7ZjSrKYTDupGZYA7X9bYy8avIjpwKX+fMbI5zVpjsul1bi+ymfUaCJ/Zgtkfaz91FoywFAEbN
	XYD3bE
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr9257339a91.10.1796632336904;
        Mon, 07 Dec 2026 00:32:16 -0800 (PST)
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr9257315a91.10.1796632336392;
        Mon, 07 Dec 2026 00:32:16 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm7082008a91.3.2026.12.07.00.32.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:32:15 -0800 (PST)
Message-ID: <8ad0a412-125b-4079-a46e-b5fafd107cfe@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:02:09 +0530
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
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-1-abc2e80a03af@oss.qualcomm.com>
 <axGWdAF-wBmvywQW@SMW015318>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <axGWdAF-wBmvywQW@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfX5Eb9bRKmKIvB
 wCGAw3MOo5DpB9vSU5sR0bKjlp19tScfoCXDv8KOrqLdOfww8gl6OKRxLCvRMW2GdHk5zTLT0yD
 QklriFw7Ot1GNxBMjtnD1thFiHNdlGSQKTfmkhCQ4RQDGo6srcRR/P6fY615ptZCOvlelI/VLyO
 ZlgmaT19afD1msl3RVsGNCYocpE4ZJjRFzb4HnTk1CdGp27stFBtSLsTPozbEhwHO9X9CIsWpdY
 523HlhVxn6cPFiqz0kJAK1rkvPEWPIPqWh/UGpwNtgXWvhqCj9A6QujwTQJxN3J1BuFhNYAOD1k
 WJqrNTWi/pio2zL/hQNdGmLk8qY3QoHVWUCW9F9xar+U1Mmq2VRtmrSfgHep32CX0oFFsSfm2iy
 YwJItnzsQpW8BYJwWgqIUzXuNJgu7+n/YBKlr5aAKJPG5mmrj4yT6AIdHmIdi1NgKGugFsye/cB
 iCMNJhdpODMAY0i1NAQ==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b166f11 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Ufkd7TeN4SElXZdTO5sA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 4tp26Pr8nBYm9TVN8975yKpgLa3M4oTs
X-Proofpoint-GUID: 4tp26Pr8nBYm9TVN8975yKpgLa3M4oTs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfX2jx7d+N25QBi
 gYi/W8Zss6z9VsKxx8jkciL1RTpDstmHjLnYwHIzhYixbGs7RYBKN8gX406YCoXwr2h3kmFVchP
 eduTG9Daq9m2V70lZpunldrX5nt/3ks=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070023


On 03-12-2026 09:49 pm, Frank Li wrote:
> On Thu, Dec 03, 2026 at 09:40:52PM +0530, Vishnu Santhosh wrote:
>> For device-to-memory transfers, the BAM writes the number of bytes it
>> transferred back into the size field of each completed descriptor in the
>> FIFO. The driver ignores this and always reports a residue of zero, so
>> clients cannot tell how much data was received.
>>
>> BAM-DMUX needs this, because the modem can send packets whose length is
>> only given by the size of the transfer.
>>
>> Read the written-back sizes when a transfer completes, and report the
>> unused part of the buffers as residue through callback_result. If the
>> BAM reports more bytes than were queued, mark the transfer as
>> DMA_TRANS_WRITE_FAILED. If a descriptor other than the last one is
>> short, the received data is not contiguous and cannot be described by a
>> residue, so mark the transfer as DMA_TRANS_ABORTED.
>>
>> All existing users set the plain callback, which does not receive the
>> result, so they are not affected.
>>
>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> ---
>>   drivers/dma/qcom/bam_dma.c | 53 ++++++++++++++++++++++++++++++++++++++++++++++
>>   1 file changed, 53 insertions(+)
>>
>> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
>> index e62e411dc8f8b24ecb9443b0c7eafb73ecfe8f01..b5d661b9af3df05ebd1ef909dea66a98ba938915 100644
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
> Suppose need break loop here. Need check following desc.
>
> Frank

Agreed. Since the residue is undefined when the transfer fails or is aborted,
I will break out of the loop in both error cases in v2.

Vishnu

>
>> +
>> +		async_desc->vd.tx_result.residue += expected - received;
>> +	}
>> +}
>> +
>>   /**
>>    * process_channel_irqs - processes the channel interrupts
>>    * @bdev: bam controller
>> @@ -881,6 +932,8 @@ static u32 process_channel_irqs(struct bam_device *bdev)
>>   			if (avail < async_desc->xfer_len)
>>   				break;
>>
>> +			bam_update_rx_result(bchan, async_desc);
>> +
>>   			/* manage FIFO */
>>   			bchan->head += async_desc->xfer_len;
>>   			bchan->head %= MAX_DESCRIPTORS;
>>
>> --
>> 2.34.1
>>
