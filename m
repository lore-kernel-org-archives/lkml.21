Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632895;
	b=wEANLQByS2SimCvnes6zeD1afFb5SXyBuFRbSVGgGVaTrYvAnjBF3sl+pMNNgcJvsAMB
	 F3Mba5+/Kdt9wfBXMZyd6gDupjLLf6UeyITWo4zKLZZmuA8wEZloDgNGrEAQuvL5y/Tte
	 MbbLrQoBF5xHtczpFTjsTVQCSl+pPt2NuH2scZYbJ60be7m7jaxfmEDJU9epxmp9REnud
	 PFiTardrqxI8ExEHpniMnBYatTp7R2nFncLHih/4Uym6lDZ7obyYshv0dcWVbUWepwtNA
	 Z206un+MwWF38/ikGdFxQBlDkE/NKYomHkfNvp78QKpqLf+haAZqBrx8LttgZJ0dhqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4xEXclT9EDaFLg8CL+YN/2+FrtTIjDE3Z9QRHwOF47Q=;
	b=nUx9TLsb91bQwk4x/BsFy+AkVv3q3Z27I8rDKiI8o3fYD5JmbkJBp+Z9sSt4UqYz6D2F
	 HsNyhVrYtDE2krkSvRg8hSSuCj1KF2/dGJoJfe+mRDAuW81vu/xHmRrvujxiy6q0+Hqlk
	 /D3rydW2wTyISehdLGUZdl/99gHhQZhKr9Nr9COey/0KzdiKbB75WKEmUWU1YFIvZtqQt
	 /1n2eV1S/7Cte4RbHS3yOLaKZRHm7xGpaXEmNCn/I3mXujz0+RT8JbBIy4ibyv/YUhzx9
	 U+OEoMzPPoIjyEvXlo9Z3N710gHSIEizRFdrAw5SGq3bwqTuS//aBiNqQYPFLqkYneA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RumYYlfg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WeFZ5jOD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D73606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RumYYlfg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WeFZ5jOD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jxO41026204
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 08:41:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4xEXclT9EDaFLg8CL+YN/2+FrtTIjDE3Z9QRHwOF47Q=; b=RumYYlfg97NIJc10
	dkCgUm+Eg+WCUT0DpAgBqKpSeX8a9oof3HFBLnzjCjw/pkN8D3VBXdlYK3HRI6LY
	YJ9222DOm8JEY52CgZuMp2Fhfl04OH7aqLjDAiXFJ5FdUThswHWoM0cRqi4fxi7m
	rRSCg4C7X6sY0FByLlpSXYWqlKOnrNKC09MumV4TN/FhVJpelN8bWVG/eM1w5+2u
	8Sgtvcwp0EJfW0ug3WZQmpcYBpDdRWGOIEWcGFhQyunSIoxicK3tddiUmT4l6vOu
	LSOYJ2zQSr0VZFG1RvVeQm1LMoLlHJpKYVe0GTxBDg9xuTwdDyqhDwGUmBg6xp66
	onjaxg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshpfq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:41:33 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so4628215a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796632893; x=1797237693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xEXclT9EDaFLg8CL+YN/2+FrtTIjDE3Z9QRHwOF47Q=;
        b=WeFZ5jODzEQz6K/ESIF4N0+xFTh7DV0RAYTgxqxSWVSKAXthuI4rrMyWwMc9RoiCcG
         sNEqu8qtnQFhx8b8vorywi4cu+88Wy6bjAx8cFAzDabIvzBGltQOnmzYwUAIRDbeug73
         kwgTBiMG9Ste7jFjg+cfXaFMvu021oD0Q1Lrw4ANqbTVQAPNoLIyQ771I0urOxj3sK/O
         lcMd04u58HukBpYWM0b4n6W3DuRWBybv4NDJ9e3wesUz02M4NfJwWwcY+Ng2n4AhYJSb
         V2g8zwodCgKazQxS2Pzyzdop2Q8O6tiWEnmPQWPrgrZbh4RTLMVeaFMD3O8AxV5ktCqG
         LQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632893; x=1797237693;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xEXclT9EDaFLg8CL+YN/2+FrtTIjDE3Z9QRHwOF47Q=;
        b=Jwc3rA3xtZ84GBiw8EvohgLJ056fkCxoATAK/zbJLnCiANkgML11Uq/nQTAJL5kiC+
         A1cRjMLuxQWHdsNHVFjFl62FIf4TAw27nN336EYsxlnjZGzgjrBRY/f/DaadQf0PWLNG
         WW2YjENdxDYlEYqtzEyTrI+BfB09AigPD7BStdYvCxKdYKWWSrXzuBYrW5WyeRcj0/+t
         90C6uNnw9WOEvbxJ8QKqGYgrHD2ERyxOI/vTXFEgdZ9qwWMTmJlH+S4ECLgJNpqctz34
         jGjesKNxr5NzNqA+bBgc+K6pPiKs4kgJG1aGGBancBKrLAG4lX7jGjsg9V0c1E4zxYmu
         KVNA==
X-Forwarded-Encrypted: i=1; AL+hErFNt7Ac9QO057Lq7xxcdQnPBIrnQ/qXSH8yOmFjrugcxUTa+tqW1F1QGurRSnCqRdte79vU/7PtThBC8/I=@vger.kernel.org
X-Gm-Message-State: AB4q+uExLA730q+WYL2gItSpXQhUPdMd244WEBGN/UkKkG5OKllAeRAV
	oi4cDf5SJQCbRfPgh8B6bc0MOdcKP6jSeSeIusC24ZcS+eB6n2gWKp8c6PtZ3tfHjkqcTliG48w
	S3X5ly/xSPRgTo3/eaAp1/S8kXtHjjfl9dEqPr8oM/KqbQxF5rsvN7v/A0wl45NqcRqs=
X-Gm-Gg: AZFdTZeGXTKpfQpizdv4DWwqVl6hkRwyV6foD9LElVUq7ULF0XwTD2I85Z6RNeN197h
	aeoJfUKts0svWFINT8APVY9gelnQUy9jE3og0Z3/VLgdFbcMSz5A/48n80yRP/ocajbK2q2DQig
	lPCcsXLUKsNy94pnpWWA4p3vTr2Gfr2yfTgqwit8jQwe2juwuvMdQyzxepe13ma/rfbnJLzLZbZ
	fqLPDN6mrICzTvHdPMjorb6ocAnI+DMJVwZF7ibZXQ+HrNHi1T7nRdhgWxiEwHWk/5ZZPpQdxRL
	ITNjFq2hTMTTTWprHoLVDC5EZVsVHWxtxWYSMgSfGHU187sFECx9Lj0Vet7H/hMFb4Sx78GoeCG
	C9b1t8dSe24XMmBhrnSPlWFggxBQ9zQ6EhRu0ASUHTR1alSheeJS/c2i84FyLqs7eOhT17Jm5/n
	1nnLuc
X-Received: by 2002:a17:90b:394c:b0:3ab:36c4:b502 with SMTP id 98e67ed59e1d1-3b5e06629a1mr9163164a91.30.1796632893141;
        Mon, 07 Dec 2026 00:41:33 -0800 (PST)
X-Received: by 2002:a17:90b:394c:b0:3ab:36c4:b502 with SMTP id 98e67ed59e1d1-3b5e06629a1mr9163145a91.30.1796632892676;
        Mon, 07 Dec 2026 00:41:32 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15bc2sm15763858a91.3.2026.12.07.00.41.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:41:32 -0800 (PST)
Message-ID: <535866a8-b5a6-4f89-ae68-125ed49e707c@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:11:26 +0530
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
Subject: Re: [PATCH net-next 2/3] net: wwan: qcom_bam_dmux: use DMA transfer
 size for RX packets
To: Stephan Gerhold <stephan.gerhold@linaro.org>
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
 <20261203-qcom-bam-dmux-qmap-v1-2-abc2e80a03af@oss.qualcomm.com>
 <axKSgIkcbRwliRni@linaro.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <axKSgIkcbRwliRni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX2KIH/SjJpCqA
 MlI7BBtoIk30gXjFglY0VZ+8lpTMu6KGcRRTQMzrnzPPMdNxUZUEgBwd/dX8BRVQKgDBXMFx6KD
 C8P8qOEpROX334z9BTKjLzjCIJCtXyI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX36sVy598FRyh
 ce1zxt7tYwbAIafirQCdBGld5SCaV/zWgFTUARCYIf9ydXAiVhwWnmd+IzkP2Zs5DbRICtvhztX
 R39u3keQcRHNuF3bQjDURxjr9aitw61+VYNj/pf3HRge7tpoV4cy08h7SxdlB9KQyfh2GAvAB9f
 vApcl2r62uVJFYOTXivIGBxuQYg4r3wMZ6gIMg5Oxpw3030QXKzYrpWvdyVhZHBY1Qp07++rnVB
 rLHaUowVxUOsfLdiTrFm3C9CGOt8bHtb0N5o+AK9np6EYTIZgO9GSdX3ZSsrif0RIwwBOY5Gdls
 YE2yc3Irp9rsoDXQTDJGJpuEt18Rg3B2RLgU8ZOVlZJqP/XX4i7K8y4j0eRRP0AguK9y16RIqDq
 di5WPbS4fhMYflSSa++Ir/IWE9ddYibwvfPfGFzFyBJHvXQBrB/WHe20/3MOUpshGmMRwe6Yd5B
 xt1LW2dlhj77eOJ2GCw==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b16713d cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=OI7HdsJukkwcRUpTfaoA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: IOh8z41k0uEZhqDEJIpRMgy1KFgcb3vg
X-Proofpoint-GUID: IOh8z41k0uEZhqDEJIpRMgy1KFgcb3vg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070024


On 04-12-2026 03:44 pm, Stephan Gerhold wrote:
> On Thu, Dec 03, 2026 at 09:40:53PM +0530, Vishnu Santhosh wrote:
>> With QMAP, the multiplexing protocol handled by the rmnet driver, the
>> modem sets the length in the header of DATA packets to 0xffff. This
>> means that the payload fills the rest of the DMA transfer, which can
>> hold several QMAP packets. The driver treats 0xffff as a real length
>> and drops every such packet:
>>
>>    Data larger than buffer? (65535 > 2040)
>>
>> Get the number of received bytes from the DMA result, and:
>>
>>   - drop the buffer if the transfer failed or is shorter than a header
>>   - take the payload length from the received size if the header says
>>     0xffff
>>   - drop packets that claim more data than was received, replacing the
>>     check against the buffer size, since a transfer cannot be larger
>>     than the buffer
>>
>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> ---
>>   drivers/net/wwan/qcom_bam_dmux.c | 38 ++++++++++++++++++++++++++++++--------
>>   1 file changed, 30 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
>> index e1cc3038a724ee2a3eba4a9d97715f1f5966452d..a7d05b1b8b1230d1d54e9a7abcbc16a16681797e 100644
>> --- a/drivers/net/wwan/qcom_bam_dmux.c
>> +++ b/drivers/net/wwan/qcom_bam_dmux.c
>> [...]
>> @@ -593,9 +611,13 @@ static void bam_dmux_rx_callback(void *data)
>>   		goto out;
>>   	}
>>   
>> +	/* The remote side may leave it to us to use the DMA transfer size */
>> +	if (hdr->cmd == BAM_DMUX_CMD_DATA && hdr->len == BAM_DMUX_LEN_FROM_DMA)
>> +		hdr->len = rx_len - sizeof(*hdr);
>> +
>>   	switch (hdr->cmd) {
>>   	case BAM_DMUX_CMD_DATA:
>> -		bam_dmux_cmd_data(skb_dma);
>> +		bam_dmux_cmd_data(skb_dma, rx_len);
>>   		break;
> We already check for if (hdr->cmd == BAM_DMUX_CMD_DATA ...) in the
> switch statement here, so I think the code would be easier to read if
> you move the if statement above directly into bam_dmux_cmd_data().
>
> I'm also not sure if we need to modify the hdr->len at all, since this
> is kind of a header/struct owned" by BAM-DMUX and not us.
> bam_dmux_cmd_data() could just read it into a variable and override it
> with your calculation from the BAM if it's BAM_DMUX_LEN_FROM_DMA.
>
> Thanks,
> Stephan

Agreed, moving this into bam_dmux_cmd_data() with a local length variable
is cleaner. I will update this in v2.

Thanks,
Vishnu

