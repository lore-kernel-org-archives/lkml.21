Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985118;
	b=A/QZfpSRwL5AZjvz7ckCtirXjB7n5kBhJpRcJGch/lbATjE0FqYIJeO50MfYbHbQq2nR
	 U0R+ZaX+wOcDup5ZK69enQj36LUrx+Gt8W/UzcArc+Jt47jtncjV8Sm21Um7L8YcM7zKU
	 RbK3sVKxD6xprfp2TWFdpT8VJbUfct07HKKoMqxdhBHYvnQ+599rAi4RafDI5yN289Xcq
	 2qqpUZyw2Q/4qvw+uzwSjwg2qVMX90ykr4MXDpGIL2MdQE4Vjl8u5o7BO2vim/V/H/YBs
	 hJ5hZ5l1ftBJEQl67zlv9GDG8aE/LBESpMB56H3w+qlMWyE4ikwjs2+wYCJGjagL5Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
	b=JypVXMHH9HRW4N1upbO1C7a2Wyq9/s7z2cCeO3JFB8V7aQn5g0eM1MooAKRWmIPXx4KK
	 k4IewiGVfphijDmeQa0/qXcGlxaJUp4eSvXqOY5qBGsRIiZMIHQODnElVgfvH8OCo/xiK
	 QvzLe6GL/Dt3jNTLrQi9uM5tZqTV7+PEfVIbOB745hIqlnV3Mkn5Te0yw52jHUsnRlgRX
	 flSgye25ouR7Q+0zIHJSBhkF3o5Pn7/g/pyNAzHBvG/gCVjzZi+CVUyf07K4AoDCZ30Qg
	 pLbCSIxepWqmuL+y3LhX9kGpa5bSrN2NcRMiOpAYAS5ZyHUw0+FcMNA+bj7yEM5Qx1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZpIkTqZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748BC606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 748BC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZpIkTqZ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAF7074114
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=; b=BE7r+ZSgfGQF/6gf
	nQ3XH0DdopR3KEDeG1BJQlh/OBuSE/ZIvhub/hCDU51+amBjsz5lSNwBBv8b/fCp
	vqlKAMYU0i/T20Ke3Q7OxHTpUVchJtv39oHr03N/Rsx/rF4QMq+lbDPWmbzE2esE
	7LRoNbdSAgfCrtmQlbXDkWLe6Qaf1xxtb27cSJIkZbAbNZknAVzKndOW+KijFok3
	NpjhwaanLjHiIv8nOp5stjLDubf8bzIT6B0bftrz8uV9OkZS6SRgL14LpV/NcNGs
	T44qC3kMnmENSET9l2i88jUEydBrUXjuxo7sP/ldbubA89VZrq+f5NlkwdJ7rhGL
	/QaS+w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90wmd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:31:56 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53630cded29so2594481cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985116; x=1797589916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=DZpIkTqZ1fZx19Js07W7Vrt8bWxMDS5pOAzX/0xz+f1gZKheZ/+QV6Gz1SBooSe2LA
         9DjiZ3TX4JURY2aDmF7Beg70vfOQzwoxCsUvJ32nwLYazP4xsov+MQrLc9ZY3jT+uDkJ
         HloEANXdJ4ua7I4SYLPyFDRD41J9J/GshKPHCh7O4hevMNuhrXMi9/1lJdW1bUECC2pA
         TwWNGFCC9KLRLEX7k1HoSc7XAmFbz2QhGra8cGCqoPHXDki7KKj9INpqndOIvMqj9/35
         LbKLCDaWb0CXtXgSrk+nYVsiNoCbGpCIyfIgLBIkEg2j4pvxR0C+5+J7CWNIzwSYq7aF
         onSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985116; x=1797589916;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=S8v1hsRYAJFWwnI67mKm1ynchKC7EZnVPw+q+AhrDVqnHe4q3yxPdQQBnittwyxcyX
         w1ys1d3iZF3vcla/9xmcmm1e8ZJQo9jq5XKoJcWhPvn0kJ8Pz4KTcbXqINhFXVjFYvTl
         Medm7VxAuXsypmMr/GjLsWuuaPKAPjYbX/cEPoBXT+F1Yn9wU71NjGj0ZLVGuGQ4KL/x
         Zn8UuoXgXv6A0ZbAIy0GNuKKLVV5zOQQEpAmVbnaNqFNQZGDvgFRGwpk7aFSauyeHwzE
         1TSPJtrBf5i2eg5sf0D/u7X0gxg4X8Z8WuB4ZiGNY6nWs+U3FonBDcgaz9IKknhzZTKl
         UWQg==
X-Forwarded-Encrypted: i=1; AL+hErG2jzj4b2lLAwKGm9YN6/ZCzKb/EOv7mhjFnyQJ0gqVSgpbIjGfLIvCWe5lC9Jvq9kRzxb8tWGE02KPKvk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TqILOxBzFbgvvhWX0A/k6carVMgMxAhbQ052h4LknLxTwFyaM
	WJtUTdt3xwJjPQ1prcuwFWDPwpPMoqSz/+ZdCPI+erwGbbBRGnaHlAbPXw4Nvol8GFS/Y1e59HW
	qV/lI2krV3eFypmdZuhc4t5IJ3d6GbUvbwtJFcyOPIs8p0EwX2CLZxtkapOCtLiTGEu0=
X-Gm-Gg: AZFdTZf+sZMIH2xJx7MEeBqyC5IkDnAIuUYgYtOxj2eU8U0PTDWJ9Hn6eIzTRWtTSK9
	nPPWK2Qxua4h0nBSm8XEqf3qjCriXE7bxxOjNjHBOQ9AAsylYB/nFzuLveLBDH/PYEL+JEsmEYH
	EkY1P1BUstF6M6pqkh4UlJNG4AOFIxWDZzsBLTG1QekIavQAB/akm1FMHtsTYAMlfqPytswOHam
	U2DpaNLC8YpCQNfOCuGKV0BI03AzSXsAoaq4Gz/82Vp7bXsHq0wA34zkDdxtaFzv8XmUZnrGQB6
	xxWAyW1k//yJ7ItXD0nbiJ+Jglq7DlY+oMbH/X+Ge6Uor1+8A7ZCw7vCyNP2rAkTbjLg3+VLs5z
	YqLa7wH2wKbgRGDFIQD3UVL9fh2pPKNlizvY4xUBEpw091ZlVQdo4v00Bv2zrwJWT48rOd3E=
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950611cf.3.1796985115684;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950101cf.3.1796985115204;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda1d28sm624404a12.13.2026.12.11.02.31.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:31:54 -0800 (PST)
Message-ID: <47579ba0-0048-4549-822d-688b9a8da106@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:31:48 +0100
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
Subject: Re: [PATCH RFC 2/7] bus: mhi: host: pci_generic: add a DT-selected
 flashless SDX55M profile
To: me@dawidwrobel.com, Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Abel Vesa <abelvesa@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Kishore Batta <kishore.batta@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Johan Hovold <johan@kernel.org>,
        Chris Lew <christopher.lew@oss.qualcomm.com>,
        Daniel J Blueman <daniel@quora.org>,
        Sergey Ryazanov
 <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com>
 <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX5r+zS3VQrZuK
 3JCfEpaxe8UQzmWFa9eiXeLvV30ssbYu2PXF97aZjEau0u4ID/5p9RpYJiGGdFNAnP4fhvDvoWH
 pTDe/rj4Q6Odsj9fKocQ1I3reKrUa88=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bd11c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=br21HGidAAAA:8 a=ALsuQThUxScZ7_nNM8IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=rq5_1Q1BYlbxkLLkNd_B:22
X-Proofpoint-GUID: g4ywJQI2zSXah3vqFhqNnal-wKGFRLy4
X-Proofpoint-ORIG-GUID: g4ywJQI2zSXah3vqFhqNnal-wKGFRLy4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX02dJ/toPoBsH
 nA76F0BzI+Nlk0bwoU9DxJPB8CR6FSWF1iGu3mHiRZkNTXSjccp5bud/0MmjWZAFRdSrGqTeOiF
 tMCDhdPsKM6t1cFrABZTXfoU0Q7tNL3F7H3y80tAzCZ2KPfWQAHTgaMuehR0Cv+UaVEmpo/jYID
 EM8PjL5tU1GoXLi/AwtsEi3iSl0QymQWi4kP3ZLVSypNfw4hQYlo5I2RZtM5xhSybZi0lf7tdn5
 ftB4pOj15vuSRpqHFK5NJ2X3eVF0QknWsSpOW8lq8si5sRvyLS5jf7fUzGjSL1Dt+FgmFvf7vBZ
 uxI8fm+c89xOcuB9OY2Sf3plUCEc+joN3n5UWGqNld/yLHwi6FRf0/QTzgcuJbYKHH4twtf0DfP
 tRoRMI9cP2YXpkU6iFUAqt7jsvdRIpSstCgv1x7HX6vBj9+dgZtHRjDPSfGBtBOjq7HQB32rKWc
 BLQYe/3vSn2XhiZPieQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

On 12/11/26 2:51 AM, Dawid Wróbel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> Embedded SDX55M modems without flash of their own boot from the host:
> MHI pushes sbl1 over BHI, and SBL then requests the rest of the boot
> chain from the host over Sahara on channels 2/3. These modems report
> the same PCI IDs, including the subsystem pair 17cb:0306/17cb:010c, as
> the on-board SDX55 of the SC8280XP CRD, which boots from its own flash,
> so the PCI ID table alone cannot tell them apart.

Can we not discern them by the fact that the flashless one requests
more images then? (i.e. runtime detection, no dt flag)

Konrad
