Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131297;
	b=VjRXY7Ejz/OfuenmQOhzhZuYkv6vq0bCimqK3L9kh54tgtqMjqEZacXDHkETCCqwYnJo
	 J8J7qyVoJsr96aq9H/BQo5j/5oCqYQtgXSzIJlCpg0i/7+O3ah46q/bIGOT0mLS/7GhS0
	 K4yLusuLetwsUKxN3YNTjq+uOzhqQGlN099jcFVvT6mX+iQPbvMFG5Zj4U0VjFaPPiQdW
	 sLqfohVSqqap4c1oh9bVcGPJMmwkQD4ER1vmpKUfWfTSYaey38q0QcobsvgTl0JDwMNDV
	 NWy+ErLq2Fq4HFG9sS3p3YFnIntKk12ib1d8JclI+X/3u4bFKy4isnzfa89Mb4fYHXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
	b=SSZ/XYyCleOKWCLVOdR3kiaXdqtIxfWzc7TuYMb1SVITlqE6/pyjePdW7GOZs8zuhlVJ
	 nCU1kc3J8PqivLEoHecd1PDW2cxUS+Gxfc446LX7VF9+FdRVFYTDFoNPqW5dg/ARA0DCd
	 ogg52CYyqPLfNlbs/vA09cQnhi0l5TF/NaStPLZcBktgoQdvzBFR/4xrH+fp9Wv6K/lYS
	 uZPwiWcQFbf9AY+V+32EV37Zu8rXocb78M0/tnyvq1JhDCC9ogy2VuLHYCK2Xflza+P6K
	 GgiY1C6xL0Q5NKHGX2gjfftlpiiCEDWNFHj5Plnkiv975ECNBeE8yYe91mQv70NBYiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YxKr/csq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud5OqP+J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAAF606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAAF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YxKr/csq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud5OqP+J
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1a1v006798
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 13:21:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=; b=YxKr/csq1ZpmjMRg
	8DZ18sGCb91+jKzGNftqOGaE/gwhI8sL23ESS23FrXshocBQlQPfzm9vHyZqKwtJ
	d8TIIOqe+uJaRnQRhb1cR+/5ezMMMbONMMbDXGuxYLUv+OWTJz/fG6xBIbJd443b
	rcB/JwAZmv3OhiECt6DQncL40yVn7new5EklTO+fmRZZbDA5Y+qhmGo53gY9ZiyC
	0XkAj9oI7KeFjbRxVILhzRM10P6PaCWSQJYTLhyvN/CfLELOKQbNO/A/YIrcwlV3
	1A/5PiZW+DNVdESVKXiAegq7sF8stLoJEYbOjkiVKF4KjQRbHyPVJVzkuByHsT4M
	rKBlHA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng18yu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:21:36 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ecba171914so599405e0c.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131295; x=1796736095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
        b=Ud5OqP+JqvPvNa93X0gDb4qnW9TvuDiEc4grZGhls9Gxycfci6H1qdPgIpBP7HDQSv
         BOPHhUnI/nqMtZP2a5Rg+58PkeEk1V0WQgvBcnSWg+T4PNjj9hfy2BAwsA0xiPiJ8yzi
         AOaujaS+hczO/DQDnepZWVCH6BfREUSxiL+r+ULzWU8Rz6onVUbQqlVreNDBx/q9Rrb2
         m6B8QlgBQvK8tN4BcFBjogUxdpV/nOwskzC/VYaKgn3I3HH3lclybDXdtMicRgvwmXdX
         v1mtPqKFAdhWfugeIGDn1C4P6R46Gj1aawihltJ35gFXOVOhzGTZJi0TMj8zTXdnRzsW
         Dndw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131295; x=1796736095;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
        b=GgQehD3m9mzxnukyHdWNN6YGwHuqfYXNK6g/35fojyL8KVkpqGRLrvhEUljA/g4p19
         gyjMNTHHvIQIucFKV43PJNEYadDbEiMscvul3V15MgxMjfF/lyn2BNgyDOaPpkDKEyUJ
         Tai0JUsrRymsp6q2h+Yg7TGv5objxG+8F8Ap7gD6QUjjUpK5NkksSLWzttrrC3KuEigS
         JJsJhfiNiwVvb5AdYKnB+AY7A9ZH1echAhObg2e9r160TGle9sOM4hoJToML64sc+4Ui
         aLMl8oV76y7amorAaIfpEPSO63l4pAY6aX7edo1a77cnwZ5iCsPqiLLyQh+yeEhKcOs2
         O4kg==
X-Forwarded-Encrypted: i=1; AL+hErGbrJDj7KSUIx/1O2qnJ6CiAICOG61skvx59y6q43iLqTHtEJiSoSTE1QThatx33VmZveTCT0leXBNqTFM=@vger.kernel.org
X-Gm-Message-State: APuU4Z85WFX/QWWJkMg4IRjf2L0Ok5UQCWlLHHgAl4NvJjE9g82ULUUT
	ejW4bZB+/NKcvIof0ppqvzHW4wRrdzdpJohZToSVonaKBvY7hdgkimfkR7MmdGC3PV7evIYy9/M
	DlxNO9kSfNkRfukBY9BtpYqGZZgB24FTgmJ2srdN3NYqOXEVwE/dbAUwsK+LSQFfO/cs=
X-Gm-Gg: AZFdTZe05T+t29i4l8sj8ewGKzKtZHpGKA9ZS9ADLIYKn9Sed0IhLu/DQsj5dlDiD8U
	zvZ5ce8eVqgbTdbk9yWsOH+DxO/SgJv0X7YaIatnLGAmKTjMOlUwk7/awKklqMy4Pkv77dV80xN
	m55iUGIm4SyZqoSddYYCS9rcmKf22VMU3GyCkADqTYYGbtFmMebJX+ZXHuK9XfdnoVF6oxFf7MP
	rUCVXllaX/0i0ujygna6hQOPRPF2iaH1ci/8U7UAZUaHHlrRqpSqeoTpmOf7rUw5R3y5CgdU1OL
	T+FdXyRwxk5+RZSxqqQwdSb3/KWBo7EdFDULpjWbZibpVGvkcxrpuK5AH1vNZvXWsdudXJGR+pZ
	8euo+81ghZhDyJCsgaoljbPLDyN1RlVyWj9vKPs2hJopyudrpVvtkm+fK5QWGN3vO6AQD3g==
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32975015e0c.1.1796131295230;
        Tue, 01 Dec 2026 05:21:35 -0800 (PST)
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32974963e0c.1.1796131294772;
        Tue, 01 Dec 2026 05:21:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0776edsm9409918e87.73.2026.12.01.05.21.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:21:33 -0800 (PST)
Message-ID: <d6ce195a-b384-418e-b1ac-df6f5d96ab26@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:21:30 +0100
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
Subject: Re: [PATCH v16 3/8] thermal/qcom/lmh: Switch to match data for SoC
 CPU-to-node mappings
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
 <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _nUcYjXPzlLASphnXjNSxtfGBMqMDhi4
X-Proofpoint-GUID: _nUcYjXPzlLASphnXjNSxtfGBMqMDhi4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX7PjMVBTeSWGc
 hKrscyYt+tN131c/YFAhrLNd+7cSqDZXOc4Qlt16bls8TnhGIdLNk3fMtOvLhvJ+RYroHtB57VR
 6p8NDVmqwfL7V4YatzcwjEZTcWJBlnq7xWaxsroDrT0MJBiyoFyyhDorJY8CK3HncdEOv+7QrMr
 +ZIZOwPeAB63THbZfcoKkCm2plpCc5tFIzKA2QkxOZrgWVa6968tnHsFw4lITVbCXg3KlQQpTN9
 muVnB/oAjZ/WbFM3s92IO8YO+ltgefC2afR9nC1dXAXrSTo1Y2IWmEPkcHdHabnbPA4oKHhGfR+
 wPn37yRm3yDdRxpuGC6tIRUgQAwesUpByjZFVLQC3r8nmMDc6Zrb93vbm4hn3LOpcyLp35sTvVB
 VM6gWEZQMaJhbxzB1oldJV3U0nHPDB/IGTVUOSUNcRUYYJj4PQq8eSJPaav6FvLV2MAVf5ys/4Q
 KbVrn5uvLeuE4FaIo+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX1+bk9RmqF60k
 jxCWJzLwfY6HVDhbnhubvpz+IQRi16JSwSdUpejDFukFBMcV+k64F7KNGGELVDHgxqEkyZ+a2ai
 Mx/iNiw/uGN13Jysm0+CpNOv6rFT58Y=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec9e0 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-0unf_D2tE5ZuV_aO3wA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 12/1/26 1:37 PM, Sreeshankar K wrote:
> lmh_probe() hardcodes the mapping of logical CPU IDs to LMh hardware
> cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4 maps to
> LMH_CLUSTER1_NODE_ID.
> 
> This assumption only holds true for 4+4 big.LITTLE architectures like
> SDM845 and SM8150. On platforms with asymmetric cluster layouts, such
> as the 6+2 topology on SM7250 where the big cluster starts at CPU 6,
> lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
> not register its interrupt domain, which in turn causes dependent
> drivers like qcom-cpufreq-hw to fail or indefinitely defer probing via
> fw_devlink.
> 
> Address this by introducing an SoC descriptor structure (struct
> lmh_soc_data) and an explicit mapping table (struct lmh_soc_map)
> associated with of_device_id match data. This encapsulates both the
> algorithm enable flags and the CPU-to-node mappings per compatible
> string.
> 
> Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
