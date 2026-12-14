Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248127;
	b=OyMgLxvAgRvrb+1lc15ohpfqY5V1SgzYFCW+pvtv0cvX2TBvTiOXqr6PfZf8dNq2+Shj
	 ngl7NjypvMYPj/yfrWsqpuJH7xnJNfoawa1GWPohMzZVwYFG9XloukKzQeeC5rNarycmO
	 dAziy4AazmhMe2arNAHWeYA8+1JSkK2VNmOsknuQI8oodYVpy5FXyU9jSjNCMqWLBwW0c
	 RQuzmP+onaFd4pPL6ykRbTKYjLzJO3HKr4ZiOB7v0R5wKsr6jqCCDi+jET9VtAeQdY7cz
	 MXIxzZly82izNViL4B8IC82vXH7FYYTXZpENhkfI8axfbwFlzVLqsH76tar9W6jJ3Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ouooEk3Tdo8nZFy/g13zhB7OlU8tPG9f02NR+WimMa4=;
	b=wkksvMC0EvFhw+CGa4o2BMb+yuc2V6OUANekiWQeL8/+LTso38InKM+ip/+yQNaI4soI
	 Gw864T43vcvsrhgYCCYQGv8NfmekbuDgGDs4tXgpG3j09MmRfIZjrdMi6xOITgsFeRSCN
	 TNLL6JLsi4NfFl859RSuaoFuUJ7Wh/+CsQOSGWsqiVPhsIX2dMo0YcVNcn6xeysmOuWBH
	 qHjBQAhe+DB0I1YoLFhaLzmC+GoTco+Kbk/uu+ig5dw4YREcB8wIf3RQMNDvhkGjrYkdi
	 FcPzBB/xgM8R/SsmXL5f1hDeC/0O5xMg99MJtVfRCkd7ABbUa3X7AGRenDjj4oROvlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kvcFOOcj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NirYMlTZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA20606A695
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA20606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kvcFOOcj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NirYMlTZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHTnm633807
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:35:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ouooEk3Tdo8nZFy/g13zhB7OlU8tPG9f02NR+WimMa4=; b=kvcFOOcjQOXihgdg
	vYvD2Ktn4qAIK9NZMDtcAOjBu6DKmtEgSt2MtE8QOf2VLNYHH0x2m3hsLeBerkOD
	r/8+mI2CTsgyyHTQuVpC2oXrmiQL4BmgxRdLaa6hRRBZHyQTWN44QrEbFxK/YaHo
	PTGmSejoTeQmPqzlPKinMLmt3lW/36+PngmjAo7fJmSVAm7kx244vY0riq3PiORx
	p5uAFSRqw2vyiW406oXY4yGmoSs3Vs9Xkv0vqIy+Hv2jbvbc2YsDZKAcymY6Y9YK
	8QWbyC55YU5WXBsvu6k1NJZBIyFdFWm61qkEQbu8RbcHT0kBitxJBGgCDm38aQ6i
	u1xRdA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsj04u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:35:24 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so5668731cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797248124; x=1797852924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ouooEk3Tdo8nZFy/g13zhB7OlU8tPG9f02NR+WimMa4=;
        b=NirYMlTZcc8e9Spt6B3s1MKphK6EhJSVdcUA3NK8OxcVzESdPWsITFZSyPL3a+coQ6
         2MqxKnBaVrqZQgk9jHPDfqdZmq9jJQNZn/fOaliYEMu+l43ok45/9s3DkDk94CDtIONj
         Kn1XXc4MPpkVQurSO9gLKRYbGA8hZShlmmrblyPgrI4WXVhYCKgzdf+Q59fyNkcnMYIm
         BmfikiEWU/k8ecfjnIjNsoXVDfJVNEh++nQpyv/WKNKzqvwP1JPNq2t8RCNbsjwexEuP
         joisjp2EM2jx2A1Sdf1+K08xjPYw6PjbXb1bYTMCHAFiOBRG05LewekGfiITWotJBxSf
         l3DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248124; x=1797852924;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouooEk3Tdo8nZFy/g13zhB7OlU8tPG9f02NR+WimMa4=;
        b=xop5nWE34c0ZRlc0OJgABtR6siP/VKkKO8hfZe3lIhU6/BiVBlR9SzAdAMGZiYXzWn
         X3lsH/DLXDk4Ny71QtyrzPSHUe0XSoS+qQUhYErzY6H9tWXMvM8Bl9iB7Vok6WqUK8eG
         4QAN0u6k7aZkBSkN2Gz913MRmUtzMrOnKkmTvIOwE5jPep4wIPyyLP4OIqAzkvaFe3jI
         SKNnXIZl7ZtaJUSd9x/4zZjQkybaXSELs63pFQUB2yg/sgfGckP/Z+ddCrfXaq+w5gU5
         ZQdKjrRKzAa2FgMEPM3+ZS//Gs9mn2C1ot6UKQRL7dkUyPq9EgImBjmI3nNfEB+UdySo
         hByw==
X-Forwarded-Encrypted: i=1; AL+hErGGf3VDsZ3fqcXW5rMR1X3+0r3U7pNszCv4kZa/frW8l4aNgvHqL/ZZxsKdAHJ1RU1IQq7hRxFrv5egsAo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HfmecX1gcjRfQNHJDnJmo6wIcXkebflyE5j4mWDgWCLOrMHi0
	+5B06EoeRZZ89160xickApv6yM+JrqWGAINe4EOoRn7HZxeYPfvpdmlzQvwo6VkmT9AdkHON21J
	6fAa3NcLfHLoUQ0peEYx0alHOjenTV2Bns0XAEHU8BrGoMHinovobuxx91XMm68YS8Ek=
X-Gm-Gg: AZFdTZfpOXG6Aq1aA6AOLUFW2to5gBauOdPnR4XNjuSOZMAFn2wiue7VLdx792c8cYQ
	JFa5DOxWdntd6qs3iOlXG6SsYsXCJJmmWHgrHLBb9Q4XPEHGotbwvxDxXWnuTpi+9VMJ9veBTFd
	+KCjuIkoI34FiRmdlSu5aHjldillJIsXTYmw/75yKRKoDLNffVgJB7JshYiwj1J1/ErQ2R4rtFJ
	8HlvTawkDiNDQPgsXUXX7i55GT39qg5WRbJzOQnKoHuz9JpHWeMNs8eWMasZZvzeyRkrW9lot23
	NrB2UVTgQgbMhHlgO8jB2M2PMuL9yubBo2PtnjfvOjSX4METr5ruxlJAHNdSCSz9FHaVoscePhs
	Ir0nwMcJLmmjIit9k5XKaR2LFc/lkhSkP7fa8a3B7e5iRNbL84ySagwZtZCzM4jzqFoPB8kM=
X-Received: by 2002:a05:622a:a8c3:20b0:55e:d23e:834f with SMTP id d75a77b69052e-560279ec443mr18404071cf.4.1797248123748;
        Mon, 14 Dec 2026 03:35:23 -0800 (PST)
X-Received: by 2002:a05:622a:a8c3:20b0:55e:d23e:834f with SMTP id d75a77b69052e-560279ec443mr18403601cf.4.1797248123128;
        Mon, 14 Dec 2026 03:35:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm172065266b.52.2026.12.14.03.35.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:35:22 -0800 (PST)
Message-ID: <f6f805e0-26b8-4cac-8d43-073100a8e59c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:35:20 +0100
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
Subject: Re: [PATCH v2 1/2] i2c: qcom-geni: Add shutdown callback to quiesce
 hardware on reboot
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-0-d3011344fee8@oss.qualcomm.com>
 <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-1-d3011344fee8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-1-d3011344fee8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX6Utb/ubcB6O4
 8dDV1O4KPn8yPDdb7lkAQmZEJGjrs3R9fhNeyjWt20H5kO8U2oG+NYsbHAvuz6nASWO/dvlOBD9
 U6oMKTUL783h/PDvfIKwBi0DcDHqY9Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX6i9+enOu4d5q
 3dnX8OKGdc+WBv+ib5UM4rT4vCT1aluS1rssF0KArdKe7mpJdaVNtxEyEfngyM+MeMPB8QorgaX
 RmqukCx8LekecNFZVHjB1QW974KxcafJwZkR+N93pcSrXxiDN9SYHrS1OEgaCsRc7vAE7hpiYne
 ax621mtGrkZIwvaqiyTuNyQoyCXUyiyFnYVM2HdBYgB4wh0H7AbSx1pd1rsMLTc17RhSe6r1lzu
 743dX6r8iJ5DCP5nL23CKyzc1knSh+cCuEQiUlqSEmfVMFMonUFqEIaUdowl4ObwbJt3xcLZfda
 WF+iM4yD1Yh7eZnw3ogbf2kXjeSSKQ82kKFqbYMhJbXLt2gyqO8tOBLkNhIYxt5fEr4gjSOMXN9
 Y/5zFvuygm4CUXKgYyBfC4bfi8LkfB/eyK/XYth704dIbxeZlaL0KCJOCYEzUTo9sAjRQltHKW5
 BDW+mUrVj0Tvfs1ou1A==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fd47c cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=KmKRiZ1fNQjtqsdnpMcA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: KbpweXelLaHuir83wxUA72BycKO7Mi_3
X-Proofpoint-GUID: KbpweXelLaHuir83wxUA72BycKO7Mi_3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140045

On 11/6/26 3:29 PM, Praveen Talari wrote:
> During system reboot, an active I2C transfer can leave the GENI Serial
> Engine in an indeterminate state. On VM-based platforms, if a DMA
> transfer is in progress when the VM is shut down, the SMMU can raise
> context faults as the DMA engine continues to access IOVAs that have
> already been invalidated during VM teardown.

[...]



> +	if (!(readl_relaxed(base + SE_GENI_STATUS) & M_GENI_CMD_ACTIVE))
> +		return;
> +
> +	geni_se_cancel_m_cmd(&gi2c->se);
> +
> +	if (!readl_poll_timeout_atomic(base + SE_GENI_M_IRQ_STATUS, val,
> +				       val & M_CMD_CANCEL_EN, 10, 200000)) {
> +		writel_relaxed(M_CMD_CANCEL_EN, base + SE_GENI_M_IRQ_CLEAR);
> +		return;
> +	}
> +
> +	geni_se_abort_m_cmd(&gi2c->se);
> +
> +	if (!readl_poll_timeout_atomic(base + SE_GENI_M_IRQ_STATUS, val,
> +				       val & M_CMD_ABORT_EN, 10, 200000))
> +		writel_relaxed(M_CMD_ABORT_EN, base + SE_GENI_M_IRQ_CLEAR);
> +
> +	if (readl_relaxed(base + SE_GENI_DMA_MODE_EN)) {
> +		writel_relaxed(1, base + SE_DMA_TX_FSM_RST);
> +		ret = readl_poll_timeout_atomic(base + SE_DMA_TX_IRQ_STAT, val,
> +						val & TX_RESET_DONE, 10, 50000);
> +		if (ret)
> +			dev_err(gi2c->se.dev, "Timeout resetting TX DMA FSM\n");
> +		writel_relaxed(val, base + SE_DMA_TX_IRQ_CLR);
> +
> +		writel_relaxed(1, base + SE_DMA_RX_FSM_RST);
> +		ret = readl_poll_timeout_atomic(base + SE_DMA_RX_IRQ_STAT, val,
> +						val & RX_RESET_DONE, 10, 50000);
> +		if (ret)
> +			dev_err(gi2c->se.dev, "Timeout resetting RX DMA FSM\n");
> +		writel_relaxed(val, base + SE_DMA_RX_IRQ_CLR);
> +	}

We already have some helpers like geni_i2c_rx_fsm_rst(),
geni_i2c_tx_fsm_rst() and geni_i2c_cancel_xfer() that do this.
Interrupts should still be on at this point so their
completions should fire normally

Konrad
