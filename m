Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587352;
	b=nEMzxwFAns3lIQ8WaJy0V4fEeN7s6o9ybTTE5rfIH4JYwg1uZjz+WjNBxMNi0KkfQ2CU
	 3xDH4CwCkilWOtRol1deDiYoJrEu+SmzElWSh+z9qUb+tAnc4sxNik/I1CIXTNX18jec0
	 GLXAD3L79rLoEq3b3Bi/oSxjzhB/L6QZtfQAShcxdo/MXkDC5qWo4V1mwEj1UbWVOdBYo
	 cGAXZ49oLXx5Jzpy8SAjjjeb0r9tPXjN7iufxhygTLIJIsNHbtwqggmdm/KglnQv/qhXY
	 UOgn4+TcDLQhTbwZet6b6Ch02qKxilirixmJOgOYbu3nOK5nWiWuaoLl5T32RgqYYrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UpxxAMWAd/jovIuGHz7qL5bz3ErhG7Ewq7+ugM3FajQ=;
	b=ayygcrkSmL1gh/8UCozH0b22qnA2GIWQZxcS+uavuAPdhk04lI03jNCDZeB0e2kGDZgo
	 Ka6vQb5hQ/1FY0pb6men+Hlc+L/M/Hb43nIpkcmFUW3CA9recREN/A+4OU1whoBq7B1JK
	 UCaLS3JstbwYICeRLTTWlku7B3zj6cLN2x8MzhfmJJNQ8LkA3zqkgnaH+3Gykuo3+w2Cs
	 +xZXb+RXJRbB4xDYRqKnYVZpSo2vrjyFIbE72dgMex2qoV5PiBpdNV6N9pP3ppn6ZHp/x
	 W4jOjFN1fHczn/dIyKv0yy3fY69EvIVGmTVD5AmlHXuUZgrVTaaSTHYAE5a0POGGScw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuV3AoQT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG8JRaOu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F49606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F49606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuV3AoQT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG8JRaOu
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsCY3125017
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:49:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UpxxAMWAd/jovIuGHz7qL5bz3ErhG7Ewq7+ugM3FajQ=; b=fuV3AoQTNj6uj8sL
	tV/sJTspgTl/+R62BARcShwC8CNY33NwJy/SVpMJd0V0GHTPB4cTlcnpOkMP4iYQ
	BqRvqRf+zP+w9o6zdyfy3aq7x4Gs2cWYMmHl9+tzNGTFj4CLoKGmvzK6i6SRnFw2
	lZEagbTeu0Ps21Se/dsdeiaObeT3m32uhwy2oil6dRmJyF2Hm1KjhowoCznVB/j7
	L3rpqwh2bYPgedRf70K3CWZz1PjSHdSPgBusqar/ZIAheTbYMebLfX+0gEw2ubC5
	1hceS64TtlWJC/7+ilhlr9pVLEwtONsa6XfdEr4/cVRoyOfwKIEZn0u32+xbQpx/
	W1H33Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8t19-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:49:11 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94fb7740639so21867985a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587351; x=1798192151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UpxxAMWAd/jovIuGHz7qL5bz3ErhG7Ewq7+ugM3FajQ=;
        b=MG8JRaOuit3fDcUMEDKLJ1wA9EuanV6r2BAnnoUxCZCnf/aQsQwTSEcAN6TMYHzNNf
         5/zhHDTfrFTdb8SBh2QsLEd+Y3BG5Rv8VJe2FfYwSVW7nHNW4gksy/lsyO88NszBKBP+
         7eYf8+/TB34rRpXaYVRq8rwJJ2J2Tt1ejqufVGO+wNTARMRF/R7iXEd+O9AVV/wo+Khk
         eBrsf6cC6zSboEEw/HZKaaG5m4WaXhPsVMVIknhc75TiVtL8+dD5IUNfSsnxb4eKnuzF
         khebDnGieoFcIXb4chPx434mHasGF1ViVgXYUYww+MiWGF0c0IYY5qw+6mDCPPiFWMHG
         uaeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587351; x=1798192151;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpxxAMWAd/jovIuGHz7qL5bz3ErhG7Ewq7+ugM3FajQ=;
        b=BxcH9JfAZL80jByD0kGDx6FKoV0sRJT82GhkOxmOgFloLFV/2Qf6SlMHefcLPpIc0i
         J+ChN5SD+LaGBypfKxDd02s7DQ0qz/PMS2ScensXENdnq/WJNoLw5g3wGSo1kAAPqCK8
         +5/zgvDZrzTN5zqn/QFcpqooXO6b4do6t9UnYocjYPRJ6Ij2Y6oHC1nORTCBKwp+Lacq
         0aCMi0rSOlh8KnxvDu8z/acyJfx0U58VhFkZoieYfNkKZE37h9vFwgI8YpkdAtW4iL/N
         eoxgDF0XkqIfKBkFbptYeZ58jZ/T1aRR1xckEwPdaHOQBbCeF5UEYkoWrnWUr/WDu5Fx
         QaLA==
X-Forwarded-Encrypted: i=1; AL+hErFTMBM5uJ+HO7plN/gXd/IfhUs+qeNWuYOwQnEc+QyjKts4TbOeUyFK/2dnYAT2uiJKXKGHBOipNpKAAtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOISs28ZlG0YXY2+7frXWuHKTnQUUzmzDyle9L6JrQpoj+90KG
	k97yf4IJ1EnQCpAU2kGtNlZcJPLcYyB4j/ljShXncmai3ATQEMXD2jzf55VkFR8SA/Ptt8+9H0b
	MOViBg4zLxUsfSnN7a5bACOLpxFovP7SK4L1TIHUyuHR9XLLTxDg18KRymKub8OAgatI=
X-Gm-Gg: AZFdTZeacHzFJXITLF04JfUHY3Bn0qM5ikTTIJgmU+krFFNMBGwm7jHdDL7lNxcjTMm
	O9fWxNIircESasGg6LcB9DSgQmSEYObN7W+exd47tps+4MbIsaV287nadSNUDvVls1/S6pEKmWR
	O1jiBUqIsygikAl3nszFjoeejvP0VKyZ/nhKR28B6+p6zHFi+mUzbEkW4v+BjjAr9xWdO+P4PGC
	VtEDzk0WvrpqetX6bqzFrjYvsG1CI6QFNTfBtDozwOOqTrRB66siGHNx7xMDZ7UdPT/RygoWf8D
	8p8ISuCE8d6qzdy8NMrvufIIOvuWOoh4igyf3D/G/pDeAVdTGDapKqPeF4Do4qpMMBC1+84v71x
	842QEwxHpwLXuTihekAbqIO0YAafOx5FiQ0gdggaD2YnwbMtuDyCENlNBtNld0AS/4+W2c1PqjA
	zpMJVrkg==
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr944932985a.5.1797587350504;
        Fri, 18 Dec 2026 01:49:10 -0800 (PST)
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr944929885a.5.1797587350039;
        Fri, 18 Dec 2026 01:49:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b2868esm3764717a12.16.2026.12.18.01.49.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:49:08 -0800 (PST)
Message-ID: <83ec447c-245c-4363-9e6b-7e7aa10fad44@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:05 +0100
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
Subject: Re: [PATCH v3] arm64: dts: qcom: Add hamoa-10core dtsi with fused-off
 cores removed
To: Dale Whinham <daleyo@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Jizhou Tong <fqwqf@fqwqf.xyz>,
        Haipeng Lin <jimmie.lin@gmail.com>
References: <20261218-sp11-x1p-10core-v3-1-35f3aa6214db@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sp11-x1p-10core-v3-1-35f3aa6214db@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX/8iBu8hxzl5p
 hSnUq7cc/czXom32Vmh8e919sJbIub2AQ+QCRy+hUPJVF/M6/2dv4XPKIyyZJ5g3frd+6cCgpAW
 tjaaSd2Fa2eyvAD5w/rf85/fJ2Ky8ATsZOU6irhZ+yqubiqRPEKLRHYSPMq4lTDJD0If+Oo2/mZ
 lPUWOP6NjTCSdssZfTGNL6qGdBTKffsdJKvfR9CNJHb+V0QOT7sM3HHFx7ML/oTH//z1XGPJWFp
 1EXBuFPWtTG2CmRJq78Anf2g9z92L3EEIG2HN/kJ4/Su1vf0okGJpAanSAViA/DbgNOJII38j94
 KVN6YdIRZaAcRD0iK6z5Zv6gA2gExHOkQ7pw+mL7PJPmE7wjhJPZcpfvL7vi/smR81d7UA/hJ36
 DLCW1DSkdFy/y/raagKdaZkYSNJvpa1MarkoHbjlNP9rZBtQQnPSGc/FEoCsSyo2iuVxQwKIM4p
 PXw4uN2tTceUjxEsKGQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b250197 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=zfNuECduAAAA:8 a=EUspDBNiAAAA:8 a=gb-UoNAcxnwCWigwZT8A:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=EUuLU4E-60pLtsqvbPQD:22
X-Proofpoint-ORIG-GUID: TPZ4IcENhJiIhRrJqpgysjimAmr6nQdn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfXxdr3VPYtLGRI
 mmWOUjVAcAy9g0PMJ+moGCRUtgUG8l9olrxaTxwR3aG9Mo/oYIfbaUNmJPPZ7SknYTVEXJmTMsN
 GeqtewOxireUdieRCppe2EDveLCPn9c=
X-Proofpoint-GUID: TPZ4IcENhJiIhRrJqpgysjimAmr6nQdn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180038

On 12/18/26 1:54 AM, Dale Whinham wrote:
> The 10-core hamoa binnings (e.g. X1P64100) have the last core of
> clusters 1 and 2 (MPIDR 0x10300 and 0x20300) fused off. The Surface
> Pro 11 LCD MADT marks these two GICC entries as disabled, and booting
> them via PSCI fails:
> 
>   psci: failed to boot CPU7 (-22)
>   psci: failed to boot CPU11 (-22)
> 
> They also show up in the cpufreq policies' related_cpus.
> 
> Add a hamoa-10core.dtsi on top of hamoa.dtsi that drops cpu7, cpu11,
> their idle power domains and their cpu-map entries, and use it for the
> Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
> can be deleted by reference.
> 
> Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Surface Pro 11 (LCD, X1P-64-100)
> Tested-by: Jizhou Tong <fqwqf@fqwqf.xyz> # Romulus13 X Plus, EL2
> Signed-off-by: Dale Whinham <daleyo@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
