Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117940;
	b=qvGIJM4BvWLpLsK0ZYvDYF6s9UkQArExAaBjPw1bD/bDmUn4wFCZmCmGE9ZEn93hDpap
	 aFI2bVpagE+e3pyYxR4KeCe42rwfiRZU52M8Mcl53jYFo0akizjDL8E3HATtuUNDjRQvw
	 8eWOHUtvjXE6oa4eAkpTZPX6aVjRamoR9q9K/SzkjJ62ZGTvw8D+kG6JnyAKU1NjfqbXT
	 YcOCxOE1bhWp9U1BDlD34HwnhT2uggvk6GqDQHr5QjGl3DFiQVvYOXgghebnCqQoV4w0x
	 6iw9XYSzTWrn8HXA6A7VIOP2/aPEcQla21rzHie6402fXdwhkTD97r65p6ov8BQ+Dtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=;
	b=X9zO1LIp8Aq/mHEE0YEkDJ2FtWpWY9CkPgjOV4T5Jo1VNJQPs8nHlv6rB9uK9zR31okv
	 LA8z8VRSrqdOqeF9MSEoESnegvkGir4SNP4UCBVR8vDkLM7J+vduzD39yXiQrKZ0hqqPX
	 QMI/0ppWQd7J5wt+YzLr1awt+Zp+urEBaRAoDIyIFSbGPndAsV8gN0i3U3lVgOBawEIWg
	 FupRQsKk7VMMCtAuqbIIJXOCXq71RORRWmKuSDrwbkynDSKxP40JZgYL5ZWIfx9VEL+35
	 nVoa4pstV196YLBA1duu0en1nUJ9liAFUcSeAZPpMQf8mPY8IYVFpPB5zHRzjSE3x+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IFCNNNtG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=de18n4RP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE642606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE642606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IFCNNNtG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=de18n4RP
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14u5FZ742691
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 09:38:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=; b=IFCNNNtG3jbm462Y
	94lLX9ttJ6T2Qh6hP1ZZAEomJKDq02DNUdks1a02YFZ1YfDINnyC91343zdro3I/
	ZHJAnskkT2WaSQS0fLEmcDC2d+CfhC0D4gEawNSgnu8IzEXQG6zSpmiwad9cT4vl
	9lVkxAOsIwRLAuw/PN3mL1Q9BZ4SG32bK8/6IvKAH2AW9L3x2JWy+DpMncBbD0C6
	4SQ2IW+U6g5nh5XjXEhFHtbynlNJVSbmIqkLafp+TdC+mK19A2fjzpzCC2brRQH1
	5DBs6mQF0awqoYcdAFLIxE2fdKb8TXQ/QPn/P4ghT1Gp9ubkfTd83qoJiyvZ5JMq
	Io1GjA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4s4p7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:38:58 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so37244231cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117938; x=1796722738; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=;
        b=de18n4RPXdqvahomR5c50ans23xTkD2+8QmFEFuGzxIZsul3eNSN7I6QSCAjFlHOH7
         NYiwHAwTo9/LVxhUbKj89kIngM1ikCk2B67vfjHuwpnHNeWRPtPvsrAPphQYpzDjfJ8l
         OZo6b9tGiRZIxG9nNmZgSQkuQM7b+tGi0bhzUE0Z9w/cUrbs0Jcqy56DglgLraW0W35n
         NJPjH/RR9ryoE40m+Hp1kWJJ0XdwIb6XLBCk5wlhf+4rO92rAZ511wrl6Sddpjtfaw7I
         Qvz6errSyTK0OEOU9JuABhOfssX0ok405DtSuOtlvfVI99jopodbllUoRmluCC48vtim
         Sntg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117938; x=1796722738;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=;
        b=NHB8FwgSHFm9cCqrtPhESdi1K/norQq8TDypyYvW8EvCI1l0N4BffjJH3AK/tgzvGQ
         xzAb9voXuxdhc7/xPS5nIdAS4FAMWJvZjJqXAGHz+VgJYcOiX60p2AR+VdXOFiyL9yJZ
         9tNYSr9HaXtXUizdcVXGITb9ll8G1jyUobN7csHMairMsjqkBori742uUj/FPA5XenZp
         T8HeTvklQvCseinbX0T01NySeSAXBHbaW22BST+cVkgrJn3d+59qeE+EX9Gz363Nj02E
         Mpj+BT7fetqdPf3M5JroK1Da6b/CS2/IowYwcE66LOQ3Zwj1Lk/TJbjGbvT4xUjTzZ/i
         dNVQ==
X-Forwarded-Encrypted: i=1; AL+hErFx/6bpjdjbhWTb88TPSosnhGaYPHfb/yg9K+8tXXZP+8pfNq/ThGJawjUdXFdt/50i6AWE9GlAsdrGA5Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8guDRmXOchps+1rCcEEqH81KRaUvVboeuEzSP3cqUBow0qJk9h
	nudKJeILxPoLqb+QFB0Cp2Zuk5Oj0BlgbsxzPnWlHqysDmT0I66GyUdR+jUqTUQ2aO704ijKDmL
	8nuM0ooDDe08R4s1CFx3XYKHuLMZKvUNMUGZTGETv9BjXO3vZEElarkiF7nF9b8vFaaQ=
X-Gm-Gg: AZFdTZfzm0gquFBxlsQMldt5R4OSMk+mwSPNK7sTJXAzs9T93X2utfTxBQ/ymjLzOyn
	vrBmsLl11CZnW0yu5bpoxQj6FdnjG02a+qc1xOpBZerzNLbori2wOtjztw2+zgjDzC8JS2rgVBE
	NfKFr2/KT6TxUGYeUJpn6uJkYeyRmQ0ctz9CUidHWu40A+uCIzcSLRwBOj80blnxWTZPVbfYtm2
	dzqjzuG7iVMPFE6lIerKSWzLJ/sZqFg4CNGXBiAz13MILxbsjq9F6/WqwwCkD4P5y0dUKhYiVB3
	owsecivLz2ARfZUznlo+Kh4XRpkP37wtGqQ2ZpXHMGTaq5yv4COTxkTX5Ux+7KSsZgMBhYn3Ki/
	VosD4WCZF3ksZjojufd7Oio7IjRcwCMkznErDMvmiJewhuIJImxapsDH4wLh6WG2bCjWNnA==
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr530157206d6.1.1796117937861;
        Tue, 01 Dec 2026 01:38:57 -0800 (PST)
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr530156756d6.1.1796117937340;
        Tue, 01 Dec 2026 01:38:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6663esm1248381966b.21.2026.12.01.01.38.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:38:56 -0800 (PST)
Message-ID: <f25c1024-8076-4254-ab52-52bc44fc5572@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:38:54 +0100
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
Subject: Re: [PATCH 06/10] phy: qcom: ipq4019-usb: Set .owner = THIS_MODULE
To: Ian Rogers <irogers@google.com>, Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org,
        llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
        Robert Marko <robert.marko@sartura.hr>,
        Luka Perkov
 <luka.perkov@sartura.hr>, John Crispin <john@phrozen.org>,
        linux-arm-msm@vger.kernel.org
References: <20261130225428.99361-1-irogers@google.com>
 <20261130225428.99361-7-irogers@google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130225428.99361-7-irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX1TmqxqsBpjXr
 N/q5BRFXkTV3R+ZjyjvzgEALp+cCAC2yzNtf/A/A3pd1UvxPlmZznzqIgaS/MN+AhjnRZAWZwzt
 Fu4ELzoGh68FBz/v923klhLNVEmP6QYwQKqpTW86QsGDBIJBK9efg25f6iDI9jcs/42WbysvX54
 +jJjYLutFXjH++mFyQeOlXFMciRpB+rOzJQ0bLGZ4X6TmEOe9n2pTXTpNPhmIb/A2do56tVM+FF
 XnNShkDYIYM/qoTfOSbUqHnMCgg0aiBmYnZmr3mjxzSVq3gPxLkVVLyDO/LJ6RxIX3kiAcG6uPR
 tWHFMQkp5adV1UiZePuNJqW9zrIJoLYx9DdW0Cis49m4obj7MTFZRKGKjtHOf+o/AKLph5N0qMK
 JkPuVgBmvkFR3xNGl7wifqhDFGOQaPm0fF86Z5ylr7DPyzWLcZ8MznNF72/lfr8NwknfJolz056
 ncdLJG5eulrQwpRxyVw==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e95b2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=DnhyaORGNxVxiDeDvUIA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX6QNtloKWWfJm
 zbDWB7oBvYMrmfBRPUnp1bSwEzhUP6XBYaCHdYadtGC3MRfHjocFSYUxrIVJAEvXb9H2FPH0YC6
 uz9INP1yVrRqhtkilsbzhSRcsLDIBck=
X-Proofpoint-GUID: IJK-Qwt3lhcO71yZYGvUL5oQHrqGoWS9
X-Proofpoint-ORIG-GUID: IJK-Qwt3lhcO71yZYGvUL5oQHrqGoWS9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010038

On 11/30/26 11:54 PM, Ian Rogers wrote:
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
> 
> Set .owner = THIS_MODULE in ipq4019_usb_ss_phy_ops and
> ipq4019_usb_hs_phy_ops, found with Clang's
> require_explicit_initialization attribute.
> 
> Fixes: 3c9d8f6c03a2 ("phy: add driver for Qualcomm IPQ40xx USB PHY")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
