Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321024;
	b=3r+cyHjHsTnV6g6861XqL0cx42JSaUPTSakIPGeXGZmrDPU1wY729YCry30QL622zDd0
	 zIbjX2Fe0Wthwyx+WWGqjapiSw5K6IXindiZ6Uqy4P8XYgqu7rxKLDRj22U3jbLAWQwPm
	 DthmH3S4Z4aWd2ZtLCD8hX0esjtMUPfhT4wpjidmrKlLovMCcj3Gn+1XcylC1oxYsAP0c
	 SwNgnV6vPO9BuX5ZZEJkyxnKyHxWpIO0V5M/GfXU2oB40h5vJXcaToC6bTBEUgZl+IiMq
	 TQsvnZmeSsW5s4gFbwn8z8SNMsWDYssHp0UuM6QXaDufV+66A1eejwGdGCmO14cE0uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321024;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GmshpvXfCgyleDTi1DW2uaeMMfWA4/npIXKtDnmdN4Y=;
	b=ameKWGXrzBXkGyPZ0/rnp0fSjvJk6X8QjRKAtB0invYmdH2j3BcgAmRZdNeeyoWz5U0w
	 8u4p0ku8h9ZC5YNsGRy4QLwCYIZSjZiionDEG/5eOShxnfjwvpvRB4yjPCB+punBfSM4t
	 5/k2ESMTAJzGJ5uW/DCc717VhRJXkcubqWnpIQZ+hn3AHVrTdUaajlYOGA81HM7mTmJjq
	 DpIWeeQf7W5it09R+S7MLyK8JkuefH4ODxrn+6FXeuMdz38ksWMbVTzrbtZiZbGRDOL2Z
	 w1MMq5bNjcEGvilnZUehxkBJds/KnBhrzlKRZqF1bh8olop74zErgRMosikUT7XbSiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a7zi4cQN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAXqLg6T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16AB606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D16AB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a7zi4cQN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAXqLg6T
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U7K62434273
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GmshpvXfCgyleDTi1DW2uaeMMfWA4/npIXKtDnmdN4Y=; b=a7zi4cQNsExDKN3Y
	yBhVK5hLAoj1YAXy1cyC9uK5IH/ojy+VDvNGAKa3RS7zkBXCoaJDV3lZrFzMZjrn
	nrN0o8P8SW9NYX6av7jTwUWIPgfC37OsT6eWfPqL8246/B6ahdB3XSETzKfeoCND
	XSO90uFquzPqhhmOEYVoloO9H11Nn9PEzEQpscW4LX9ad2ziFBdBIzvvoeTjvxny
	QRhJL89qkXD+PIP9lgOd4WPxwoATon3qfaCSMk7zx7Cc0lsoDgrsVuwAiNCK/noT
	64yJQo53rpxRKelVqmiamsE26sNTC8SHVKCgn4z/CDbaOGeYC7S2xYakER1caIj/
	otI1PA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e02h3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:50:23 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so401307a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321022; x=1797925822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GmshpvXfCgyleDTi1DW2uaeMMfWA4/npIXKtDnmdN4Y=;
        b=gAXqLg6TFd4ZHwuBqhyM3uIWGadJ/UngEM1878SHkvseASzHu15wYMdvduDdnqvjrM
         dqL4T5QheLpQUsIu+BPkxA8auyrVNR+gh009aIgEhEXV/gCD7u+t3nfa33PV06L9vXk+
         QnQba2WzUbEdYSPNX8dcFxyEtimLzpPu9BISuNtwrGcVwFA4GK2yGLXTQoUc9PSaZ6n3
         P6l5PIcZLdEQ02l9eYeCgN0ELTm0cmZUBxKIa3uFnm/m+wRVnSTb76z47ccCDBEVGGau
         N5tABVvBaSoYuCumQEl2vSFED8wQXQheaqkwj8fsAK8IiRZyhrkc24O0xd4kOBIhr69q
         ExZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321022; x=1797925822;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GmshpvXfCgyleDTi1DW2uaeMMfWA4/npIXKtDnmdN4Y=;
        b=Sedp9RNIGdtXUs/CUlrsHd2dCUp/GdO2aQNNjhzfvpvHsJqsI6KRIAH4GucDoIXREd
         rZtev4ts4TcoDfooEWyFeH9K4z9lwv8j3ySyYEiUFSJoPtxC1VbOiu+sfjoPKakYsf5L
         SspEREXOljkMFAiUAaBNiTe1zmIFUvpgJ5QnhV+BFUdc1xNqYRIziw9bEIBBqhakM95w
         TWROtHwXtc6xT9RQWevy7r7uY1ioG5xxh2Hqs6dBehkPixH0R9igN9I2v0Mw431stI2c
         bEoOo+x/LToUSoGlaXX4BdZ809bfFRJO8B6cV68tDzH6Z0k40RUR5C70GgR2cgrByYo9
         Fj6Q==
X-Forwarded-Encrypted: i=1; AL+hErH9aSnWM9sWlFKuJAeUrLmHpVinL4LXsLdHQe9UXYv4saBvsEEEQBsGnvMjzDhqn+4OMtltQN0hIZF9JBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7Ee45K7W4dz9J7erP+Xw0tjJpxC+TeGhY+LDcRvLDXkZg0esM
	Uj5n5Ot9sTlAaGUtJA+eO7bZkRWSvHZ6LTPtSSdb64lIBYeVD6ZhvyGdI11DG0+2MWDXyVLYKw0
	5jq8BQo/KlQOpRcKwacZexVRlTGWgrYqGpPqVl7d6KLUWvIdHh89QNb5sUtkSd6sPtbkSoP4Zfb
	U=
X-Gm-Gg: AZFdTZfC9VQCBBwvvZvqlNBJUs3/PcKxCTAy99qYlvM6dpa2fV4SF8JneBBqsrq4kMB
	W0DvJoPLUebP3rHxMfwLI5KNNLFyyugbg0bPV4YdePsSasFUJ8bNRCN6/5AllcwRwfZUvnlZdKH
	8uvdLhyF8Ya4LbmWZSi+oKIQ1YVC3g/CZ8pgU9rJRPnFJgEDb1BVAy4AnQwFQ6+RODm3PHkKedj
	VxbsGEFkrex101voB0PeN80d95zgf63Tnv31aV2PsYW6Mt6osJNzMy64iJep0wrpo0ZOz1wNk9b
	DNxzjNASIuHdec5srTPzK3FgLSnqcTnhs6Xqgc48sGBgJ6VawDCz+uKE9rlnlZxdPG/fxrmnuyj
	5uOsyuO18SvY7pbJKapPUvB9QezzsBkUspo+/egNI7sRSjsLYc3ue8XdLXisJd+ZYoYTYZHnJC9
	BNCaTk7MXRVMFv
X-Received: by 2002:a17:90a:e70e:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b9314d8de9mr1353440a91.53.1797321022149;
        Mon, 14 Dec 2026 23:50:22 -0800 (PST)
X-Received: by 2002:a17:90a:e70e:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b9314d8de9mr1353426a91.53.1797321021673;
        Mon, 14 Dec 2026 23:50:21 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93074d5e0sm1743849a91.2.2026.12.14.23.50.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:50:20 -0800 (PST)
Message-ID: <a159bb7c-736a-4860-9635-3e7f5a773288@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:16 +0530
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
Subject: Re: [PATCH 10/14] arm64: dts: qcom: nord: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX22vDJwd5fz0K
 criWRdtx5amSI96fulQj+nJjxc+9sn46BsgTwZw9Pww1sousA2xPn5L58BfUNsC3JnJm/fm04uT
 37YzPPZbIyEuQlX0mWX++iXkue2vJXo=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b20f13f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: yZv5Yo5Q-cnGmWgB0gemN_-QUKKvb3U_
X-Proofpoint-GUID: yZv5Yo5Q-cnGmWgB0gemN_-QUKKvb3U_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX5LF3Vg2dWzq+
 eSC1eNjfqQ6O1hBIKNXFtVULwnRkIS8zfaIOHpf8EkboJDwrdAydM06ViltnHvEJA/fVyd9yRGX
 XsKlBEiOypwN/Ff0rZnCgYClXk3OFCJJjrD6V2UV0EFTsyjvQMvJtwTG0I6ZgMR60HA0mLy6HfQ
 lZW08Pe4eIG3wztY3IWqCFX8ko1PxCt5x+XCAHrSVnALrRFIoYddvFznUnDTRyxrVW8/yL29V5d
 bxb9MLOcOeS++6LOK77TB13ZFE8w7Ftl5IwwqFzyZ4wRpGcMhVnpa4GNAxHB2ayCxFi9hcHhj28
 7d8tn20Boc/2n8qMLVq0EgS6PXxha/TANtg8ixBt96Hz0NEUWyH5t+xbBhL6UDvl+iSCJgBS8fJ
 dIZKsXW5Z3HMlzBHIa1yj4+fXL3qEUTNrq+mBedgo0xhk1OEmm/Kali2i7bTktPiCI/0oKraedV
 7XPkkS0og9TJF//UZaw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: dca3e74978c4 ("arm64: dts: qcom: nord: Add support for ADSP and CDSPs")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
