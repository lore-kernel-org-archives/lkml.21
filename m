Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808501;
	b=1oECJx4q9/3sMbx4HYIHg0vlPa+siLYq4YETQCK3cfs3lwXlmnSr9oB1ksGwe5/i61at
	 +3xiU6mD8iVa9Aj2vNgMKYD1VKv34Zk/1rQZo28JBVxvEIyqtz132BtlukNe+G9MC5VjP
	 hAHaAUzBCwaj9jDXDhYolfvA+yQzA/JGjYwCk9YwbT1Jvs5bYWAMWVKakBOVqRzaqNgs0
	 71/KxQja532weF+r/gH0dqQI5O5zHvKtpAIBL3P6PRA4JFVKVKcEXs3J+odsw1YJgeAoT
	 +e5WDE2A2lAp2VgWqkjyC/IATCaEHsVEhLQ0kZw/IY0TtTfsFcR3uOonitDOYpkTiiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=;
	b=Cwj/RarIxoGaR625AfCQ7Jlda6GQJShCjLCjC+2hyZXphAaoeXJf8pZm+rp/g1SRuXUM
	 vIBIMYu05QwBSqe200e8ZeExznO/6hHMzIeGYz7qAy1ccJC7xrSwNPITGm97aEuCSdMm2
	 +lyNIEK3DclaQhV1W5284ArnqG7jqozIen0W0FFoSX27vUqEka2KVrzRvTUwvCR5hDDHp
	 A9W4GSrGH6MyUwpzQ4i8z2EF6/BbrKD/rdtS6xJ5z74tyoyj4+5Jeh2Na+STQKBE/6t8S
	 nY35cmoZmpbtKYQAF8VJE1eZw36jIGWcWiT8nLXwfL/hgjoM68GffrPf1xJ7jbXaX+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9bOdkTy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEUQZXn6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAA6606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AAA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9bOdkTy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEUQZXn6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aGAp1467410
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:28:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=; b=j9bOdkTysXcD8jyb
	+x7K0z9TvXnCePLXZdD1XoWoUCnrGDyYcRJCARRDjLPbxYLs4mDIaSOJsqtBxko0
	YYpYtWKfNfxklkuAz5B0/FnE7+ODyzqONxstrDOST7+txCduMVWmYp/0tqQl8yW1
	YfWJlKTpoaXvvc1C+nr0uZ4Y22aettX1NHyXBPx0/NKbJl63lRx+v9X8Bobd/AGC
	cdkijH+0APNwYuj1tGO74mh1hkLkMVEwMN0Kifqfb4XA6Jsmk6tuNK8VQTPmOXVt
	YGMBVvzk0oqXeweHsbE7yOrXg25CI4kBDnCEGc8hmeDRtRq5t79irr54fLeTn0+K
	bjHSTQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererap4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:28:20 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c4997063aso1690421cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808500; x=1797413300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=;
        b=dEUQZXn64Vg2a+tzSSrGSKdqnqWS0kc4otTJwX2NEwn8v3x0TXcE0madZs1JykywN9
         tTAPcK0e8U6t6vl7hg8neqWo6PCYw+PY4vroF06J+pbIwy1bVF8o6c9rta9LR0vhVaYL
         9z6gbh3ZtULwKyETZmLFLEMTXg72MKQU9poVenQoQXnJD5c9x/U18JFCFM1TnPuX6hBv
         4FxVqP9ItdLf/kCkqG16vaVxy52ifRMK26Ar9Oap6OJ+8LkbIuEqUqNgs3EK3SciSaks
         zNfnn/rlqcMr04BEosITaQ0JHkOzQe+zQr6Tb9Xvd6kd+boJO2GCjbaSLXxXOPXmQLdJ
         ElRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808500; x=1797413300;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=;
        b=yF6aEUDA8xT04N/LHcsF+yx1FZ9KRyqLLuFkI1FmVuLUUVPg7g20IF8xbcVP9fYQx1
         9az4xqr1CJM5/iXJcCtw1WJrJwjNWOdrUVL7xRYiJKdpdNlqZ5YVKhDCt+7UHHrS7G+y
         cB4kbjLbsAtjQMdcUi97DcHx/xkuobEQXMXX44HPFrZelxlZNSmnzzaz6+0e/DKBns90
         aewlUmBtrbVDK7A0zfLXSGww/gjOnG0IWT8IRWO9OJPWtCVRbloMnh5bdG7H2LfgaSJJ
         nzLT40yz+2n6Y958TY1PwhE+liZFJP5Gkc64BXDA52t4WEpaihm63VKBQz8qBWe31DbW
         kSyg==
X-Forwarded-Encrypted: i=1; AL+hErHvhFK70+YiQzkHmhEAELkbiH7ol+iFK4RqnQ+JILmC8OL7cuGhEEpZpcBwTK204GpWJze3uQ4TohrAq4g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8L/vamlard/MaCfEhn1OII+1UTK/Dy/m7MbgVUBGpAkQsyY04S
	aWLOzND536rtX1CRnsrAOgVMgdJFo+I8MAr/50aM3ORIsXfZii7dmhwZOoN14QnJzgYLDFkW2bl
	B1bQX6nV/BP9pvgxZ5eNIsMrTqlA0RB11HszonaCYjzZB0imI1v0Y7+o3qw1p4NfP6Uc=
X-Gm-Gg: AZFdTZcjp4aExK2VcOGou54HwPkB08sUrAifXjr1HMJazQ2qNKFU4RUfgqnbpJCPO20
	segnmPqfUOnjK1IdPoFDJxe7eJnNlftTSwozeQnEmPVXGvsMK5jm7nU+NOaJgNKzFwpggw+CSoz
	gjbCwgoZx2W3P/7lgUz70iMKCrE16HWKjHDeaBDaPQfKGX2acn5DYP1AmTeNFJnVRKxy5P/8952
	mfrJc4fEYfa0mu/UWykIkJpg83b736p6jDZaARbKnCLFf848Ty/L2dNDZdkMLWB1QLeEWnG83j7
	tq/CL+6b/mzkJ6N5rkiq+mvSaaTWuxNNmHOBFp3Gipi7kGM0BZdTZO5o7K6339jcZ5/k9/zOVc8
	WgbLUK3WOU5lZlAZTnHRDyJ0gl5iGQ7iRe7c7pmMJRNQG76nvxhDxb/jxEw857G9+PgRfnA==
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7875181cf.3.1796808499800;
        Wed, 09 Dec 2026 01:28:19 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7874971cf.3.1796808499180;
        Wed, 09 Dec 2026 01:28:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9984fsm59131866b.83.2026.12.09.01.28.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:28:18 -0800 (PST)
Message-ID: <613809af-317d-461d-98b7-4fa4cdd2b388@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:28:16 +0100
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
Subject: Re: [PATCH v4 07/14] thunderbolt: Move ICM mailbox functions to icm.c
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-8-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-8-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX7vpJJm1Eyuwb
 x1P611X7SIy8sJgD9YlpRALzQWu7ojb1pwbAdQiKFDAPFCw4YU9+SLyh9HBef4ZPXoGQyOUZoKY
 GzqDvmA7NXWpx+mfTxkJ7vNkztASC0OmCF9cGHwn9fVvO1ASG/pcUYbMK27QrwUxvN8bejJicsW
 PnETeymKwbPtQbeIOG9y/xsZn3D+zaVPDpHFYpcjaly13CR0+u4srhx0ev54CcusP0WMUHXe+3s
 I/GJRrNp5Z1iQ7LXMgUxODTRfTmfN1VMH/Y9QVPAnu/p922I9VvoUxkP2rwqu8etIF76hk5cMa/
 fofRZvwcpaJRoKj4CN+z1GedexMCZ9j0CYBAa3NRLiECVGFt15B5/WPHMTWP6u9lKvQph8Apxe9
 sQeLzqqxA7EvfomdXHQL8+CdAfqdv9qFHheNAP9D1OFZNp4LsClIwJvThYFWeRwEod+xIUrP7he
 9+FVakliW6VG+0YSDlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXwDpH8bHXkEF6
 vIIBg1VzBGLa5gDBPob1vJLdN0K1+EYSkEqZu1SBX+F90AWRklsfy4/BgvoxRV7dGWrDvs9exUN
 dOkIzf7Z8+GPUfaC83SHl+AK6qGDNpM=
X-Proofpoint-ORIG-GUID: Zeva9PbTofkKp4rsah0J_L_YaAOQv3sJ
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b191f34 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=zt-FeQYFpbEuUI51LcEA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: Zeva9PbTofkKp4rsah0J_L_YaAOQv3sJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> In preparation for modularizing PCIe NHI and ICM support as a separate
> driver, clean up internal helper functions so that they do not need to
> be exported:

[...]

> +/**
> + * nhi_mailbox_cmd() - Send a command through NHI mailbox
> + * @nhi: Pointer to the NHI structure
> + * @cmd: Command to send
> + * @data: Data to be send with the command

Might as well fix the typo: send->sent while at it


> + *
> + * Sends mailbox command to the firmware running on NHI.
> + *
> + * Return: %0 on success, negative errno otherwise.
> + */
> +static int nhi_mailbox_cmd(struct tb_nhi *nhi, enum nhi_mailbox_cmd cmd, u32 data)

These functions are static to icm.c, but perhaps it would still be
good to swap out the prefix for icm_

otherwise lgtm

Konrad
