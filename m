Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876134;
	b=lsB0J/vCGya7ulmXLr86FuLXJSJQXL3MnhtRlaV67THWsOrTgQQobDKI0v3UyVHuwyTK
	 lAqXXFDsScHUektW+70fVJ7Kpev20KplYuWEB4HqFzbxfOVyJKZEiPL/tNTxl4hkFoH/k
	 Og0UIKEFOW7FX827ftMbtZs04kPdjULkZwb8Pbo36PmUshWbv4IL48faAM88th7UNXTPy
	 Ftzzuq/yaZ4MaYlrUV9AA1jZXcRs13Cc1JDrCb62o+dIuxTpD7YToDVoxG30acZ19iFur
	 SK8Ms1QgoYIG4FLnDgO8Vm5vhdPs5xyKn7YSSr0nRsqE18O9Q6pg90PuKcAoLgip7eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p/Fd8TeR1zYCoixhUnkZsilYFHq+vItGQj7nw3rkeoQ=;
	b=tFpyNh6lgp92Dv/k7Jnzg2Yyu0ygkPrLpePDxAmwV3myF3vn2N+Pt5nnhk/w6h0+G1YG
	 XpfEYbDls/54OCIagReRgzWdKj7jtiBMfKx5kxN1KckyDyQ0VN6XBiWN7V04BBNs9qq+4
	 OgbPvPGT+vx6mhgSLuKbNiFKgB+GTCodAtxzt6M3RGQFROnfYgP2QYuQiI/ovfnq3UFK3
	 AMopk5zm1j1OxxDe98U3yhxMySZuj6IZ8cwj4tGAM5A5NCyojrh3XmS63xVhBP6PwqF4S
	 yKs2x22+ApULlujlnvsCJYhRpDDD9MHUFjxQ+sDNbMRM43o88D00XRcCQI3HlAawhjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7ttXr3m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/EHD8yx";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342FD606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 342FD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7ttXr3m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/EHD8yx
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3swtx3562842
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:15:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=p/Fd8TeR1zYCoixhUnkZsilY
	FHq+vItGQj7nw3rkeoQ=; b=m7ttXr3muYFJXMq4+Ht2kzg3z7GKc5+iFx6Q2FaZ
	XNAj140NsbW2byDgWC7dHsnFKrfpARlGC4eMVrsJV1wmE9xfLVCrQqrmYhfwNgr/
	tzvdfWoNav4in0IY7C1HTBC8RWU/JY4CQ1PekB1a+2JXPHHpuO0jQ/tBcJkad3pP
	VqRqz6dSryHpS9ADP4Vg+uRqYfXTfVsSV3K/dWXcTKTWd6TpXfTTvkrVKM7LAFCM
	8RMeUg2OJbw3+BunopEoTliX+DWVe9FqXIS/ZGpRjKOaFiozknygmmLTY3zjrdrj
	XwxNUXm/KE9JE8sIiFE/VRJ2kZ5g8p0qtMpESl4Ys2WqNA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpsjcr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:15:33 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869accaac2so446469eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796876133; x=1797480933; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p/Fd8TeR1zYCoixhUnkZsilYFHq+vItGQj7nw3rkeoQ=;
        b=V/EHD8yxcC3YaxFhwpGp+fsY48iQWAJhvA/ZU7svy4dE3H07F7FE+ny6/tymdB1sP7
         X1hGpZj2eeBjdxU7G1lZ897CL6ILGKgnpmaPBKXNAgRVdkRXAlLaFyWfMSd/Hwvdas/y
         9ipZsybY9FmC9eKLPC5yYfMnLYoeKe2ChMiJvPjPzt4ceiSZS3a7q/qO4qBZo1pnthCW
         FGj4hxOf66+XRbcNrZCNeuP1uMBWftqovsG1dvTHs+QMqwgm6Hr7pF/vI1AxqX1xfP7Q
         2jWoS2MLteMMFfAuC2Ya74hxO+sOq02WXLXR4hQX0/3lTHtHQhbxB7uq88kKSg8ybCn9
         z/0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876133; x=1797480933;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p/Fd8TeR1zYCoixhUnkZsilYFHq+vItGQj7nw3rkeoQ=;
        b=o6pDeCTXmQa923OGpFz9O3EB1BDXXAWXpYkWpZFLRtEb5R4+IrzeyzPitXo1Fev9o7
         oy+mqACR6VHqhPmx+3t/CCjVBXVAbugUmg8M3Lnh+m/exg06cFc45dc8K4otmTQbW6z6
         R/beEvtuGcFEoFl3oQHxyYBb4we8bnT6DkwRwrMWRHpufvWfCW3ym4nO4VqcMjnByQab
         lPA59pf9klDHeuQmL717vD5MJm0FKdxr6m8ARPPnI4PcpNmTLT87Hz6h2uKKlDd+XCKu
         CGmgeAuvXKwPBeM9exnez1Sg1BldMrh347tvhbHv7xxJtpv6Gzcje5bC39kfqRMVaaSK
         KLoA==
X-Forwarded-Encrypted: i=1; AL+hErGS1pkYUa4Yxb3VWc6FHRB4WWjEQ+AMlsemmNWqfI5LqfYJvQI5SiRqdMFxXrQssnOkGklyvUhyAGTKaLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqXNt/8o+d/K807YabG+QZoZx1JXBwXP9OhloSXTRSFdbgKyIA
	mrJ662Y0lCbdtYwb78ir2G3tuNubmKplpzddZQ0V4Phm+eatdfHUpMbK4ucJvrlXqMqJJ8uKswU
	G/ctwqYCdAk7w9stDZpVJJ9x4AHNBEg3dEZMOTq9PpyTJMe3NIJUhMgaAC342uBE8SNE=
X-Gm-Gg: AZFdTZdFMFXKdCIJxsRvTG1/Y7d52Q4I+rH9iQqhKlDGmc+0KfLxatSBCSJAENkGBwF
	G4vUVjh+mhMxOw4TP/HhxkJy1+2vnbuhTRFzS7H+NShRdzLSGcGZNqWErUeEyMpO5i75ezb9p06
	EdV/wCraDAF4wYRztwo80gu8+GQc0OR4yEppxKxNwszANwm8zjYUzdEm/Xnu2k8RRKHzKXkg6la
	b6WrTQAZnYuItYFou7xxsWudwzc+tw713rdJgUtMcPRS6PbvBWtPtEVFcuGeoTxNgxouhQwUegn
	qLl9vujMhIE8BF54EF3ieWnOt8w4ymNlWOi5vKw3xdYeEmo7lClyemo892c/RvBuufUa7wqABDJ
	4UQRlRFjIpXwHxAp5FE9/nPbGm+7G3MEgzjvePiyFOtiexrSb/FzhmAWND1/yi9DQ/CXmflKCkG
	dleA88T93dy+CQ7GQ=
X-Received: by 2002:a05:7300:2156:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-389ccaae262mr2194808eec.1.1796876132589;
        Wed, 09 Dec 2026 20:15:32 -0800 (PST)
X-Received: by 2002:a05:7300:2156:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-389ccaae262mr2194778eec.1.1796876132157;
        Wed, 09 Dec 2026 20:15:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98e94sm12931727eec.20.2026.12.09.20.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:15:31 -0800 (PST)
Date: Thu, 10 Dec 2026 12:15:26 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Message-ID: <axonXupKl0RJrZD6@QCOM-aGQu4IUr3Y>
References: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfXxLKYh8twaE5+
 35CWj9phEDigZMMOFbe6VUXti4pJ2mfCSjtxqLzO3/cBO8Wz7HNgnIUglbfPTN2MN5gB8Gn4dKC
 oyTwcMmlJoYfPKhI1r5TqCAVbO6DTfQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfXwt/BP7WcNuNj
 3xnolQcPM41x98VeHH2EFXWAhj55/Bi51aWPocGGEoQTnm6mgFXe7K37CUy5KyW0pTOlPTE7Gq4
 cG6tRSSjeL1ueCRPaIcdn+pPPhisztdFkm/9VnV9tpWxQPKZ4P/L/UFWXafijomwxM9gMBOWBvI
 i3LbpgL+NVEi7uOGbe1acWLIaRLut31UlOFF/fULIiGzXCybU6I1PQ9qgF8CKuygg0/EmVdFPu8
 ke/ScFw2C8Mkfn6NxAdGre94e5EP6x8gS2z4mJn6kbmnzijWzYs17/kJKzI1J7FS22AyKyrfKuN
 XqcXMcENVGabV+6TRde05702c4bCVl6gWcikNW0UTCtsmMmIrNl+4cwMvYLUWDlykLwDIKC5FQl
 r1XHjXcAtJhMab5SKLdOIiRz4axEiiLsQcTZME0c+NvRK5iYcIpGLet6UYyeykUgW8uZRH7v/YK
 ffcD9fcQ/cqcyw/9Juw==
X-Proofpoint-ORIG-GUID: XhbSEmMPk5wdGI1rxroZ5BSFBCsmly-2
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a2765 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=shW6mbnPEG-w9RCEA2UA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: XhbSEmMPk5wdGI1rxroZ5BSFBCsmly-2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100016

On Thu, Dec 10, 2026 at 11:54:37AM +0800, Shawn Guo wrote:
> This series adds the CoreSight trace topology for the Qualcomm Nord SoC.
> 
> Changes in v6:
> - Drop stray blank lines at the end of the DDR0-3 TN in-ports nodes.
> - Add nsp2_tpda, nsp2_funnel, nsp3_tpda and nsp3_funnel labels, so that
>   board DTS files can disable the NSP2/3 trace path on boards where
>   NSP2/3 are not available.
> - Link to v5: https://lore.kernel.org/all/20261209084023.534529-1-shengchao.guo@oss.qualcomm.com/

Damn! Disregard it as there is still something missing. Sorry!

Shawn
