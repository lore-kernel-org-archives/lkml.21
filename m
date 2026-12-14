Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245135;
	b=DjZDS6nz4ylTFaLgpRhNi8pKQvrcjsvrqByViHAY9GeGNHzDK0rVNVNHSidEdjN/eol7
	 1oq3mRUhB+bqA8q8mGZvFFngUizaeod3xMdF6JGcyV4UsG8vIc0+zl//SczwluhEpO1y4
	 MiGkTis9ShqMLXTREDAvrdCPuIIMDH8/RmMSoc0bM81/bDL1vEPUW520il+fb7WtGGp+u
	 PG4lq6/hIyzaVpCURyWVflkImXu4fz1iWcTPwiMfRanwqnPz+8txmhsknR5f2cvqOuEzi
	 swFyVzRrYSqD7ALqX9ZF56CM2jzWdVyGA+VuXhFCWXqEJ3RlsRdRAPCv3ohbpKf/d2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245135;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9baOmR+hj5poiVxYqIlwutRh1fDJ+GzhIcOPwtyRvmw=;
	b=bZzAgLv9fXImO7hGoij5O56qbxc/KwcleBEfLsZ9sYlKi4q5ZQIfqdshxHGtETObasQj
	 yMhApVIxwCp+HrR17JD3/brk685zjiWQxfNjjKhF5ZR50dH5SNr0+Pwu7izu28CTTfkmZ
	 sShsS79wYb6sUqWlJU4DVUtho6Yar2J2osW1OX9kJb/guCiiVFi6CeEyofGFJK7Ml8Snl
	 TsHPeQXwP2wXxD27VE2RNwfo1smuXrva2k7WzYMDgh1FsU2237pMnWOiNQxgvzMx5f+4O
	 mKodN0tM7vNq68SS9DyarrhgTN29qZVLOhXtu8LIQL+tD6TQHTa69OPD2lcxRaaDUhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TjAr444C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KN6deTBO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5551606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5551606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TjAr444C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KN6deTBO
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh5gQ3268372
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:45:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9baOmR+hj5poiVxYqIlwutRh1fDJ+GzhIcOPwtyRvmw=; b=TjAr444CsU7H++NB
	tNX3I5Z9ecM4NJQE17gYhuBkFx7Kh60c3etBXTa0mf/190DhogsdxxGEeAW/8K3G
	3ZLumcKU+Z2ZkvD1Q6AXZ1+a+AqEmh/30jtsACGN1HMj5IFF19wG9EsEn3WQDrzN
	E9sJu+z+zb9x6PuK/F2JyaQBdnR8ZnH1gEQxbqG1XPNL8rqdqjyoBeNdjo3OUrll
	H9vwaAJRjyK9RKOoFLdt+CDzCNxtRd5qbFR59ySBuWlHipR3JykX4J9tihme9Jbz
	yDbHhnlrMpH0wYpug7CTGQR0Bgo0bWwR9m8z0w1gQOzww6qJq+XNaau7W+0Pf7TM
	zqx/VA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrnjxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:45:29 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so2133993b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245128; x=1797849928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9baOmR+hj5poiVxYqIlwutRh1fDJ+GzhIcOPwtyRvmw=;
        b=KN6deTBOUSGvKDXW1P3hK59vJwhi87dSsm3zdgMEoQda121lIQjRKXX+lXUHd1HU3J
         e2zZUn2cO1plj76SCD9nZWubXzEZ1mmK4ffSSJcEV8OVDncuaKacYOQFnpSfoLz44oQX
         MoksMajsR3h8eE7nq4HjqaDW0K1CTs+v3bob/v+ffeBpHx3C7Ub/shc+zNKnLyGVjfv+
         WNmamYpKV++2OyyQdTRBzOosVw/6e5Egv7Yr8D47iQ5RFvqRa+ppLVwBFrY4JisNAsQv
         3Si6e/IUP4i0hYiOgIBphLjOhdqufnSfoPSgaUS2gB4ptIXcQy2WATsu/Bb/J0tkj/xy
         ZaFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245128; x=1797849928;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9baOmR+hj5poiVxYqIlwutRh1fDJ+GzhIcOPwtyRvmw=;
        b=NQkw50YJpv+Oo+AzkxWmv+sm2/L8L8/K8vgUcglpUWBmtegMXjsluR2+DrjxXqZXiz
         DTaYGyZRFwCPLeUyCIsC146vdd6NvBI7MrzByMIIto7F1r/DNPLCxZbu1mJpbmys1V7l
         oIyTuiwOg0z05hOtb+QNppGYxcK7/AmO4Y8ozmmsnxtDXTewY+2q29Jjq/DbuxoApRhS
         LPOTYcVZlclCxteZZRdTU5DTII3Vcc/bKgZ0KyKtBdsBsGXZ64ZOKsTYJ762yyxcYvEm
         iIII6nE4AbRrWAf6E5Kv/8urziKroX8sFg4hyXRri3cYPgyYBEO1hLUutpkU6X5J7wKV
         xIRA==
X-Forwarded-Encrypted: i=1; AL+hErHUpecCl2THgT683be594qt8nnyVC7UeoPcyRomAw3ia32lhtVQIpdhZfDDfr5uwSBTeAKIQssPBcNmA+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJRwShhDzCceanfnFcbxZo4W0rZKM1sDXadOqJEso9IcApKZRI
	67CaoaI0qcP2hbU/gFKIG7ES2CiduVMf5NZevF0WengDPbdMlg9e1uWdRXRpY5n6/tHZ5dyo5CB
	Zm0uVTrH3Rx18vR6jogbLfLjjT0+ytbRsX0BdPASExOxMqx2IgQJNZI+DZ4Loj75TP7I=
X-Gm-Gg: AZFdTZdZWbqmk9azdUdnJe8/V9hsnCCIx2JAvxZgtQghv0MAHRr9joC/Zyjer+t5Smz
	rPNnCvzMtnLpbgHb+wBruX7w4n4d7kpYSJFebqna+T+hQbYnyfJ0S9wP/bYXB7e9975hoSrR4fI
	n+kAO3IjLTyu8QNPXyzUjPCRDw9p7T4Jc71eKq5jOHbzHhZX7hamu1bm8l8bp+OC4skVaWCwFNf
	mn48Xg3t9jWex1ZnJdx1ug6uBo9gIQ4x5lmpQ/M8Dbx20Bap0y7bNPUp/C/Pq5HYOwR+wgkn8Bb
	dd4n1ugnKo9d+fIkzWlppaVmv2f+2k/vgYcOK1SwNrItKJyKcBbeGcEKrl4SWCB1VfOQFzEb4+j
	e89DcL+32iDINouoO4MYlo3+974V7YFjNVlTMnwa3ag7E0ae76XoP4fHAfxZ/Qz0R4xSJvZi75r
	+YOHl4Pg==
X-Received: by 2002:a05:6a00:278d:b0:8c0:7517:b9de with SMTP id d2e1a72fcca58-8e9ea7c256fmr3795201b3a.32.1797245128422;
        Mon, 14 Dec 2026 02:45:28 -0800 (PST)
X-Received: by 2002:a05:6a00:278d:b0:8c0:7517:b9de with SMTP id d2e1a72fcca58-8e9ea7c256fmr3795176b3a.32.1797245127861;
        Mon, 14 Dec 2026 02:45:27 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535e033sm3317074b3a.39.2026.12.14.02.45.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:45:27 -0800 (PST)
Message-ID: <c8ad80c6-e1c6-400c-b75a-20090d60aa4d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:15:21 +0530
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
Subject: Re: [PATCH net-next 3/3] net: wwan: qcom_bam_dmux: enable QMAP if
 supported by the modem
To: netdev-bot+sashiko@kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org, stephan@gerhold.net,
        loic.poulain@oss.qualcomm.com, ryazanov.s.a@gmail.com,
        johannes@sipsolutions.net, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        deepak.singh@oss.qualcomm.com
References: <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
 <179640397025.3146.150033065893799132@kernel.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <179640397025.3146.150033065893799132@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX9v8M+ajrExVO
 1ir8MYsnetTk0W2couhoJlvoJL9ZCjNCdoylZFUrt8iwA+PHryyesAl0dkOJI0QKbzEhc9UBjgg
 tFY/RH0WIRF2YucWjCARMHRpPyBkRB4Onnows/6H498PyzihTnz8k8evGj1/QVmUXM55JwN+0eN
 u9fqcch6KH+lz0e1pgUedtjI7NprSkiY05ISqazB9Wxsj2CYPUnAgMvkvBc7EIuLJoptZwXshuk
 7SXsk2lYwA/9E2lOWk+/sD/gEu9zPxAYcaGCL9jKgKJTkFcwyoPGQb3dQz3KaY5c0/by90NnLj9
 a6brHYePUWRAGX1E94XgXmJ4zSRraxH972dxBzJ/7gx5zCcZyI5PZbllD/FBX/Y4fbkV/i4yS6z
 M/oQ2SXNUoK17sYoCw9oHBhhNbk/F/IdbZtkMarT+yo5nbKme/buWrvVHERX4DSYMv38X93ebmC
 jYWngJs5i1RSKqcst5g==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1fc8c9 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=yuXVkNpv1A1MB4xvHWkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: agxAsa0ZpnarQe9E58piMzk4gLXzbZ4q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX7VhTnHwPSIzf
 TRQ97FooZVCC696/IgOGyClLYTIOZM2AuF6Ow6GidMV/oAOhji3tvv6MQB5EDItgE102UlzU/q2
 Xs34NYE1/P5hUZtTikixMXwiigooCOs=
X-Proofpoint-ORIG-GUID: agxAsa0ZpnarQe9E58piMzk4gLXzbZ4q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140042


On 04-12-2026 10:36 pm, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 · High: 0 · Medium: 2 · Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] In drivers/net/wwan/qcom_bam_dmux.c, the patch turns on QMAP
>    for every channel whose remote OPEN has signal bit 1 set.
> - [Medium] The QMAP enable bit only reaches the modem in the host OPEN
>    sent by bam_dmux_netdev_open(), the only caller of…
> - [Low] The patch tracks QMAP per channel (dmux->remote_qmap), but
>    bam_dmux_cmd_data() (drivers/net/wwan/qcom_bam_dmux.c:537-548) never…
>
> --
>
> net: wwan: qcom_bam_dmux: enable QMAP if supported by the modem
>
> The commit stores, per channel, the QMAP bit (bit 1 of the signal byte)
> from the modem's OPEN command. It sets the same bit in the OPEN command
> the host sends from ndo_open(), which asks the modem to enable QMAP on
> that channel so rmnet can run on top of the BAM-DMUX netdev.
>
>> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
>> index a7d05b1b8b123..9e82a30b16a68 100644
>> --- a/drivers/net/wwan/qcom_bam_dmux.c
>> +++ b/drivers/net/wwan/qcom_bam_dmux.c
> [ ... ]
>
>> @@ -90,6 +93,7 @@ struct bam_dmux {
>>   	struct work_struct tx_wakeup_work;
>>   
>>   	DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
>> +	DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
> [Severity: Low]
> Should bam_dmux_cmd_data() look at remote_qmap when it sets
> skb->protocol? The RX path still guesses the protocol from the first
> nibble of the payload:
>
> 	switch (skb->data[0] & 0xf0) {
> 	case 0x40:
> 		skb->protocol = htons(ETH_P_IP);
> 		break;
> 	case 0x60:
> 		skb->protocol = htons(ETH_P_IPV6);
> 		break;
> 	default:
> 		skb->protocol = htons(ETH_P_MAP);
>
> include/linux/if_rmnet.h defines the first QMAP byte as MAP_CMD_FLAG
> (BIT(7)), MAP_NEXT_HEADER_FLAG (BIT(6)) and MAP_PAD_LEN_MASK
> (GENMASK(5, 0)). Take a QMAP data frame with the next-header flag set:
>
>    - With pad length 0-15 it starts with 0x40-0x4f and is tagged
>      ETH_P_IP.
>    - With pad length 32-47 it starts with 0x60-0x6f and is tagged
>      ETH_P_IPV6.
>
> Before this patch QMAP was never requested, so these frames could not
> arrive. rmnet_rx_handler() doesn't check skb->protocol. Other consumers
> would see the wrong value: ptype_all taps, tc/BPF ingress, and the IP
> input path when no rmnet link is attached.
>
> On a channel with remote_qmap set, could skb->protocol just be set to
> ETH_P_MAP?
>
>>   	struct work_struct register_netdev_work;
>>   	struct net_device *netdevs[BAM_DMUX_NUM_CH];
>>   };
>> @@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netdev *bndev, u8 cmd)
>>   	hdr->magic = BAM_DMUX_HDR_MAGIC;
>>   	hdr->cmd = cmd;
>>   	hdr->ch = bndev->ch;
>> +	if (cmd == BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->remote_qmap))
>> +		hdr->signal = BAM_DMUX_OPEN_QMAP;
> [Severity: Medium]
> Could this break existing raw-IP users on firmware that already
> advertises QMAP?
>
> The original driver commit 21a0ffd9b38c said that "some newer firmware
> versions support QMAP ... but this is not currently supported by this
> driver". Users of that firmware have been running raw IP directly on
> wwanN.
>
> After this patch, a kernel upgrade alone makes the host request QMAP
> whenever the modem advertises it. There is no module parameter, netlink
> attribute or other opt-in, and nothing reports which mode is active.
>
> bam_dmux_netdev_setup() still sets the netdev up as a raw-IP
> point-to-point device:
>
> 	dev->type = ARPHRD_RAWIP;
> 	SET_NETDEV_DEVTYPE(dev, &wwan_type);
> 	dev->flags = IFF_POINTOPOINT | IFF_NOARP;
>
> bam_dmux_tx_prepare_skb() also forwards any skb, including plain
> IPv4/IPv6 from the stack, without checking for ETH_P_MAP. By contrast,
> ipa_modem_start_xmit() drops such traffic when QMAP is configured:
>
> 	if (endpoint->config.qmap && skb->protocol != htons(ETH_P_MAP))
> 		goto err_drop_skb;
>
> Suppose the modem switches the channel's framing to QMAP once this bit
> is set. Would uplink IP packets then be parsed as MAP headers? Would
> downlink QMAP frames be dropped when no rmnet link is attached?
>
> The code doesn't show whether the bit alone switches the framing or
> only allows QMAP to be selected later through QMI WDA. The commit
> message says "Firmware that does not set the bit is not affected", but
> it doesn't say what happens with firmware that does set it. Could that
> be clarified?

Echoing bit 1 in the BAM-DMUX OPEN command does not switch the channel
framing on its own. The channel continues to carry Raw-IP unless
userspace configures QMAP via QMI WDA. I will clarify this in the
commit message in v2.

Thanks,
Vishnu

>
> [ ... ]
>
>> @@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *dmux, struct bam_dmux_hdr *hdr)
>>   {
>>   	struct net_device *netdev = dmux->netdevs[hdr->ch];
>>   
>> -	dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
>> +	dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
>> +		hdr->signal);
>>   
>>   	if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
>>   		dev_warn(dmux->dev, "Channel already open: %u\n", hdr->ch);
>>   		return;
>>   	}
>>   
>> +	/* Use QMAP on our side of the channel only if the remote supports it */
>> +	assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_OPEN_QMAP);
> [Severity: Medium]
> Is the QMAP request ever sent again if the modem closes and re-opens
> the channel while wwanN stays up?
>
> The only host OPEN comes from bam_dmux_netdev_open(), and
> bam_dmux_cmd_close() only detaches the netdev:
>
> 	if (netdev)
> 		netif_device_detach(netdev);
>
> The interface stays IFF_UP, so ndo_open() does not run again. The next
> remote OPEN updates remote_qmap and calls netif_device_attach(), but no
> host OPEN with BAM_DMUX_OPEN_QMAP is sent.
>
> A modem restart without a CLOSE has a similar problem.
> remote_channels is cleared only in bam_dmux_cmd_close(), not in
> bam_dmux_power_off() or bam_dmux_pc_irq(). The restarted modem's OPEN
> would take the "Channel already open" early return above, before the
> assign_bit().
>
> In both cases, if the modem resets its per-channel QMAP state, would
> rmnet keep sending QMAP frames on a channel the modem no longer treats
> as QMAP, until userspace takes the link down and up again?
>
> The commit message says "The modem always opens a channel before its
> network interface is created, so the bit is known by the time
> ndo_open() sends the OPEN command". That only covers the first
> bring-up.
>
> The host OPEN not being sent again after a remote re-open predates
> this patch. This patch is what makes the QMAP state depend on that
> one-time handshake.

As noted, not re-sending a host OPEN command when the remote side
closes and re-opens a channel is pre-existing driver behavior. When the
modem resets or closes the channel, userspace (ModemManager) tears down
and re-opens the network interface, which sends a new OPEN command.

Thanks,
Vishnu

pw-bot: cr

>
> [ ... ]
>
