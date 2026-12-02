Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209896;
	b=uBJFbW0RC+TxziYfgzO4PcDCHRjcB5RZzt3Jqn37mhlFDpfH+i9IzkXWlOwgkD04U6na
	 Bu9pVBj1XKZOlqhsMgIZ2059ZULvbZTlCSsOWC0vA16Y8MG9Kcng1Nuz+M90MhTRCMX9d
	 XAqk4AqSnah6jYmzeONPiOKEbUQyfcUqfoS3U9npNqiwwOFJ/AHNseeHtOwTnQd8U9ExJ
	 Phh+wOGF8BFlsKhI5JpATi4+y+1F0vbw5Se3z2qs7FLsYuqa9ttEhqlqnfvAkq3fwxQyH
	 jc0pFhaglMzIIFbRA0+edhHk1niuJ9Mk7jp1TEWOitz228NWwTTpVejvrusbol8IRUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lhTmZz/UH2ud3Bqh+Yi31vE69bpeVF/vEFxWzINKm7k=;
	b=Zywd6rRmDbopDRjqiTXMmgS+ZOms3k9HTamQKVdMiPOcH7agkbzQkdIsElK54wAH569+
	 zDI8j5rjJFNUcM9RAFoOcarFMYsa7yk5tSnUdi+JXCu42dBFO6CPVmggcumx+DZUU9BCY
	 i9f5EJRgYO6MN4cx7zFO5Plkf7an6uEs2jggKyWJun0018r4RjBHzB6NslhhTS/Dqh6nh
	 66/21tsyBWfB52arjzKVgWt1f5K0SZ5FEdf7T8Muu0Zdc470ApzUt1AiRtuBo5ZUZXe93
	 nIDYB2bohTmJkWbLbsQEIk1w1XMEtf6BhYgLQGyMtSL3oLiUF0/Vnpuj4mcbXsm64sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HRjBktWs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e26lHr36;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8D1606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8D1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HRjBktWs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e26lHr36
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AmrS9459791
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:11:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lhTmZz/UH2ud3Bqh+Yi31vE69bpeVF/vEFxWzINKm7k=; b=HRjBktWsvpsfG0YC
	uOVeDIhAcH8gTP4S+2Ia01k2S39/MjMX6Jhlki3n/jumE7VyFePx6/7U3wWCisGN
	74pR1foroUwdOeHX+NrM6LPFsswzFObXPDKodpx4uN0L/Q0Uj9UqZT0kojE/KpNW
	8wF6N6taOQvZw/X0qV9oZXbhIOEEBeMggcUuWtd1jj4v+tGDin+yqhn8M6Z0Qqgb
	bV7wZ3czO0S+roAr6qEiLYru7y6nMV7DFWwKoxFXD8qVoqKOz185ygLE+E96sb4c
	9OUoKaV7ql8nIttgbhonvmruj2H9601SbI3OlYHrrPED8b5eoeGk7Rosm5kOkqeA
	V5ZZeQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjr32a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:11:35 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2d54356fso35795291cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209894; x=1796814694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lhTmZz/UH2ud3Bqh+Yi31vE69bpeVF/vEFxWzINKm7k=;
        b=e26lHr36Rr2rG63VhNUjXc1Zd7ChBNx0F2KYoQ7sIclPUX6Kv94II8OgP0mEoYWODo
         7+ormYnIXp4XYLSpfaMmYNIMpnsWEC49YSfuh+L35e4XTZpXlpcfuZkplJ/9qGcovKUI
         f4q4422ZgfyfpOj5Bf5ZWIbn2nItTQaCZt93W9SRc/A8usicZqxV9vB/kCD9jWke1DLl
         uo8aao1J4YgboMGGaahWD1mvMwRA/fiM3w9krmv/QNS9shhE/OsXwO+AbmeUZY/TeWbZ
         elTXKkfSHKlzGOrTFjbVH70X6NZi4nHmfwRdKUCrQ5ef590c9s7XdIF9j2PNFaixK6iu
         RpZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209894; x=1796814694;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lhTmZz/UH2ud3Bqh+Yi31vE69bpeVF/vEFxWzINKm7k=;
        b=HqGrdGI5ADbnbhW0sYxKTMCXTCDmWKDMqQ6Qve+gRgS72NZubVAvsX7ppJ2N8LU52H
         fy1ho8WkjB9uHB8XQTyMTIyIZEUrENUW5btyT2nCeFnccwFAFDi3Nk5CEADx9WRF0130
         IxBAa8wI/uqOKKylhFhmz+S11pRGYLXXGbveBSc7PQj1zkochgTEoMc1jvDtkulwtFRv
         svYj8uYaHchxJzWgPr6q38yigwbCf+kIiIp/aFER+rLuy9qzDBiCDUsml4AwUMiAf7Mu
         SQ3GviHibhHkzaimL7UVxA0S6AhPCrOuE0HNQmEh2ksnCXVr8+iBywjFSEgbdUa6FEWp
         fw9A==
X-Forwarded-Encrypted: i=1; AL+hErFnWtz/oicYQqC36PlSGrFJURzcqS4o6fdE+EiY7pYrItmax1qqFMynFa4IIqpm3Xxa+POtYRpNf8N7fus=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EUNleQON8xGmNnuyAGZv/6kZfKf+wn82Rvbs1JjfR88mR7m+F
	UCkam36aebSLttt7LqRwGq4Hap/CC6wzoYcd0TcXn4oX3N0js1mNs26zLBwcCGqKLnHzThVI1G7
	ad4Im0R0vIyVeoZ9Vqt9ggHUNFAWwKLZdWtxHUx/kuNMv016+FxTnycgEYEVCpUpipjwKGpMaLQ
	U=
X-Gm-Gg: AZFdTZdfYkJiuJ6fbqsSxEFICNTmCnFErznn89cYQvwsKE3RL7DMoR5UBWL6+JtyhHH
	TxEJgLBfoRM9P6mert4PVtbiTD6y/OUSvLm9YfVLdiuIhNi36Scof0T+arGJdkIVCbLe2wAZemi
	pngIiTISdXKy06qmnCtjTFsOOKckXzw8UHhhtpdT9nIe9l8sSWeZAqCn2NdW5OEYxpjLeZVQ1av
	1BNNAcVCpQ92yb3Dx+0HAl4VKaOtybeg/09RjOi/Y35qQNhyoq6MpdmbSmKfcZsxcrn/Tlgui7O
	g3HXnOqlUTSnR8RnhkCD9nE/tlqH79O5myuFs0dsY7SUphkzawIO/LYEWMNi8YcF0Xe+J9myMiR
	romDVZUarEY0DMZpA2CoYrIMs9cdBme+MoUZ0V+5bnCJrUsP9wUqKcNr9oxg9NFhoYk/N2A==
X-Received: by 2002:ac8:409a:0:b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55dbbaaff03mr466332981cf.1.1796209894163;
        Wed, 02 Dec 2026 03:11:34 -0800 (PST)
X-Received: by 2002:ac8:409a:0:b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55dbbaaff03mr466332311cf.1.1796209893526;
        Wed, 02 Dec 2026 03:11:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b030ed9sm1353930366b.86.2026.12.02.03.11.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:11:32 -0800 (PST)
Message-ID: <a559fcb8-481c-40e9-aad1-c99034a88a5b@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:11:30 +0100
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
Subject: Re: [PATCH v1] Bluetooth: hci_qca: Wait for baudrate change event on
 WCN6750/6855/7850/QCC2072
To: Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann
 <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, chejiang@qti.qualcomm.com,
        quic_chezhou@quicinc.com, wei.deng@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>
References: <20261202110933.2986272-1-shuai.zhang@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202110933.2986272-1-shuai.zhang@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: dtrDSIL92_jqIX1-2OexopOsVj23No1j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX4/vHxut8KroY
 KfUhKP9EB2sexTs0ra6mMk1Y8w4CxS1cx5DMTD5NKBN47H3hd3X7ee8gS5ednovJPipD7kA221M
 DT0cSAoqLfkgnIIUUMaBSY9/WUcrPi4=
X-Proofpoint-GUID: dtrDSIL92_jqIX1-2OexopOsVj23No1j
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b0ffce7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=kCpr30iF9jLdavwIBpMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfXwy4inu1Vm7PC
 7Ap6iN29JE3xzRGLE1qVfJjZO3LV7bDW1nBpcY/szvYOfO3P39mv5v1yJInXQkHqL+9oxQRLHpA
 cPl3MwC+Ry3M0Kq/FKi28zvVe9FOhV4X2T1Nf453mME/TF6a8+DkX6ragAbBOkC7PLa0bN/CjD0
 oZcorrI2PFios/obxZNGqYxAX93UPlUHE9ZO1j7xOCI1fyVaMXkb+GvEN9dqHImJZB114RCz4Mg
 UAPvh5uDm5c/EEm8yi58zwiSyZAweEG7dx0Bkc71YAE110ijs2EguPrWl7B/H5tv92IClupePYH
 2ksYHHjJMGMh1s6jhv4S8PL1RVIeESK+qXnZ1pQEwDNYD8Gsbtja5mCCFEUENR54BDyUelswoAu
 VkBSQe3eaGEyVHrSfIPb//rsxwnHx2C8tRlWwLkNmLM9bm2SbF5uI2sSFGDUjKp/8szoSLbjXB9
 Lt6lD8ARswR5kYjbBsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020044

On 12/2/26 12:09 PM, Shuai Zhang wrote:
> The baudrate change command (0xfc48) is written straight to the UART, so
> the HCI core does not track it. WCN6750, WCN6855, WCN7850 and QCC2072
> answer it with a Command Complete event. The event arrives while the
> first firmware download command is pending and ends up as:
> 
>   Bluetooth: hci0: unexpected event for opcode 0xfc48
> 
> Handle these SoCs like WCN3988/WCN3990: drop the event in
> qca_recv_event() and wait for it in qca_set_speed().
> 
> Getting the event also confirms that the controller really switched to
> the new baudrate. Without the wait, a mismatch between host and
> controller only shows up later as a firmware download timeout.
> 
> Signed-off-by: Cheng Jiang <cheng.jiang@oss.qualcomm.com>
> Signed-off-by: Shuai Zhang <shuai.zhang@oss.qualcomm.com>

The tags are suspicious - is Cheng the owner? Or is a
co-developed-by missing?

Konrad

