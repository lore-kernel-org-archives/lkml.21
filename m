Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323504;
	b=Nq2iMrd8Vqr8SmDspXI9qaauJ1hkbI9UjM9AQZwxTZR+ZHSA5Y0siTy0kyvqs+KfUZ/b
	 ZrSWIt6H3XcIf7druDQwyZAnK/P/pGVLVY3xXCiVGEbV4xIFwCYdBFroh9Z2nLDyMdn4h
	 aVd3lcN2PUkrsiLkwuAOvNcTS5JgH9YLtNC0q2DaDwsJJ5lFYgzVgSNGGDGM0m3J45tLe
	 nfy+Z5S43MORfS7dyL0UQ9o7i4cx7oPwrBXrT02oD23Zgt8RfZ04t7BefA1R44Qklwg8Q
	 udK1TnVrsVhfLsYXapHF6idtLajgkf+ot4gc9TDSIw52M7STu1wNaJfZnbIz27LcXOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=;
	b=djyRYzrPq+UG5gSjhF47xPXuu4cutIB1zX1rKcGMxIN1HkxVrniFmEddkMzbt+VWoDnZ
	 bHciNjn1mHTEEgFmEdwco8uxJW+75bPX+HKQ+oEiMnb/am1QK0OshUs//QQbYlSzlMk4O
	 a4WVhPbEx8ynEShpH6xvc15UKuVoTBAXYmaHRDukvNqDyjpxn2X+hoONQJmHUjcq6zpSE
	 ody7UWL0b2s1RuBL1QybHil31B6J6zyc0ARVSAUUBS27dOMlRmYNWU87+YfS2oi1gsgZq
	 xd173v0Fuajq7A6wotrtM31lhb6Rj4j+tDWiFxsTmW4ebUNKY7aK+5VVVcFGCzucplA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jo6qhziu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dTY8yDEs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E04E606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E04E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jo6qhziu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dTY8yDEs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53Gu8144735
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:31:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=; b=Jo6qhziu79O50YqS
	ZE9vfqt5Gaf5zvcrZIez31cnXoeA3mCwOWEwjSsBNcNMQ4NdbmethzcySyHkW1EG
	P6U3qDnCatTNQuKhFUzVD0DJFHHv2OoMmsjRAEpko/mfvW3XF95UQGK1WD0zLnXB
	uLL4i9A+U0ao0vpYfDsewKSsTY+xlhjF3UR9mmjAiLq7SY/OZtQ4h0Y9K55boBkn
	dUBF6nFCcbYa4qUkGHwNgMrZB9Rl8LcC8bLsxlYlOXFnzhDQtRihlxF7MS9v0Ill
	n8K4cSvTbr13fiuQa/eE9fAASWjOZ3fQm//AmTK8RkqJ2NLVqxMHWwl34j9gKZlF
	er7vnQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgrr8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:31:43 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-73a1cf1638fso10000137.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323503; x=1797928303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=;
        b=dTY8yDEsgdC6J6l3mlB8PKGNNhPXNE1LHDeiIDB4nm9Q4FzitFl8q3to2Fe36rIkQ7
         6GrC6WuVi2XYRuGp0cpLMNMTRzfHwf2DfWD1rs86ziR28Xku1kwfxyC2cMPlW93vVAff
         1kGdSZNm98jSKkl8jxjVwc4d2TJMp00dQnaEoYjVOalTSAxm96qiuC+KVydO4f2lRsHD
         98xdAyQxO4HhZPKHGSBFSyVJFvEvrlOftLVhKBxU1BFiclFrAhaSSm7Tc961G8yDg8g7
         5OBwKdxSvuNctBxDUpBR3wQNbLfVbI+6Zxq6pXEehRchAY8wPj446CTxBoqfz0Eg/OJG
         FIsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323503; x=1797928303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=;
        b=mctkRnvxDdZWJNQFUfzTG6R4EHr4pmCFilpzIGqQdbvDWd9YIIvSGK7MPmL0sxrIAu
         qOOvjfHoKL4TdWMYvXJtMPs2sol8koRvdyGRSOsU1GOs0IZ+nZPUr+vC7ZoOBlYzB8Rz
         0VNCXA1IKDYO3SIy4Ez8Rq+2oOT4C5iSKoZj9mXrDNQUEVxCp3eRHhzsMTSWIfDaowrZ
         14j3fJcpJmJVvbSoxksWsiRtcaaxf20z6L+GO1H+0ycIHlWNCAyCGgP9czzY1tXTPulE
         7yz3G7lRqE21V4uDddKFnrOwh2AYt4lgX2pz5zPDkDyswZsA4bGyVWi0/Ih2bqNeJKAD
         CJbQ==
X-Forwarded-Encrypted: i=1; AL+hErEcmD7tToss1SEuw2XntCvDBoBCBUGaQ4oxPhzKeyTwp7CzkXmvEYCYYqo/k+ZXsyzKIqUgAl+XeXl+p4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVU9tgiA9zjtZkPgLrHG/rP745o7eG4r2ptMvKTvAqWuFZJPrm
	4X5Z1ppc1HmZGnNuxdPgejgnoLhacyAyOdLbn5E7lK6RumNJY+y/OKPhQkCyaXAQxTGl5ZEN2J1
	TrwFiydChCy/6tncTKTEXofFYaX71hyTd93uSwW548yqXddVhcX/4t2kV/iptMHZ9vc8=
X-Gm-Gg: AZFdTZfoV7wnmqxrx6ELBONjCEMz8APH1PLXnYzxnt41hOFlKu9YYaLAxw2lJUynRmf
	6wPTPkg19Mvb1KLtn+AKonmRRrc6YqqSR3q0ioNySptjRtzhcyGzNdJEdvMLdOlAoczm8YpDyLV
	0wVwOWQKPjA4DPWO5dm4NFKzPNTddb3LR6r8KR7ZrQ8S8XkRi6L4PM5N1QHikofUR/A9P8CG4Os
	N3Pl2WWBgi90YEQjudR2207oW+A8AI3enAcv9ACFHZMhh2VKdxaGT3miKgHecNwF97fNKtLMJ7K
	xkEhWDmMQ5xOiRNLzLWIRVBqOy2h9Q1jmTjHnuXrub+fcEg7vuJY0gnarpwMKPv7Ub2OSNJXv+n
	WAm+IOHmXNc2GXdHKDQ87R3DtNjf3i4KViEit73lAq1/2d4crh004QvRf/YpvghSfRWG4v18=
X-Received: by 2002:a05:6102:6389:20b0:7db:228f:226b with SMTP id ada2fe7eead31-7dbbf0dbc2cmr355800137.1.1797323502654;
        Tue, 15 Dec 2026 00:31:42 -0800 (PST)
X-Received: by 2002:a05:6102:6389:20b0:7db:228f:226b with SMTP id ada2fe7eead31-7dbbf0dbc2cmr355777137.1.1797323502220;
        Tue, 15 Dec 2026 00:31:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f282sm457590a12.23.2026.12.15.00.31.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:31:40 -0800 (PST)
Message-ID: <35060222-90ce-4c7b-bf48-5b939bd61ad7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:31:35 +0100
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
Subject: Re: [PATCH v5 4/4] arm64: dts: qcom: shikra-iqs: add M.2 Wi-Fi and
 Bluetooth overlay
To: Linghui Wu <linghui.wu@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Manivannan Sadhasivam
 <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
        Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
        Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112083355.3884737-1-linghui.wu@oss.qualcomm.com>
 <20261112083355.3884737-5-linghui.wu@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112083355.3884737-5-linghui.wu@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: M2XwaxYKHoKSY_ve4Af5wKDBwaNbG98P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX6Kg3Wms05aVR
 RF2AGOpgENVdxUlLGlNZfW18mahjVJKfRkRsi/wFIlg/ahZ5EUqPBrhpDPLboDCFQ6Q4ZB852Ub
 sR8PEIGELn0nTgyfrJH6ghjiWXaPYwB4zm5Luj0BNR5MkCDSY7dt0ijbRcXe5FLbYZ4yew2Pnul
 dYqy9mMePtdU1zDR4aAbR/+TUikIZgT687DEMaoSOkLpUxv+GM6NV12GMKxaLGMpju1kRmJBIQ/
 32oKUB4Feub0YZYgC+CpmaB2toyUdbxcvwh2k0UUVXWOlY7TQosv54Ul7tULL6l79Lspsi0qlwW
 AWVs9JpxO2E93FMd6B9w10bHHVo2d5t3LAhYRg7LUyylOH+KuLqT2Rha596mOH2uFRPwF4P6OlA
 qXrWhFcZagbCS/iJ7Ixk/s3XttfvADr57Vsi+YQ/2BDZiru53DmjShE0sBYU1JzPQVivuNQsE3E
 atLgNocS5ruyp0CT4eQ==
X-Proofpoint-ORIG-GUID: M2XwaxYKHoKSY_ve4Af5wKDBwaNbG98P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXxwmj99LCBxSj
 VDrRzKCtRjK7hSU8j2O3Wgldn9C1EL7eQh3ANjkuKKfRxRuYosRXCEKOn/OpQlmx7PBsp0Qtjy6
 XGCoVRfwGFzsBbHn4UuSZ/tMfQAcveY=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20faef cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=m0GooqhY6AUxzO5ot4wA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150033

On 11/12/26 9:33 AM, Linghui Wu wrote:
> Add an overlay for M.2 Key-E Wi-Fi and Bluetooth modules on the
> Qualcomm Shikra IQS EVK.
> 
> The Shikra product design supports either the onboard Apache WCN3988
> path or the M.2 HSP Cologne path at a time. The overlay describes the
> board after hardware rework selects the M.2 path. Disable the inherited
> onboard Wi-Fi and Bluetooth nodes when this overlay is selected.

You can keep resending patches all you want, but if you keep
ignoring comments, they simply won't be merged.

https://lore.kernel.org/linux-arm-msm/3v7ya2xot7tjklzw2docgzt3vq2d2lwqxnaiux3ehjqg424rne@ealrgump25o6/

Konrad
