Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504274;
	b=FRUymgxwIbhP9IOPIoDBqpiUb6R+qWgFScPrHInZQM4kSzHAh+942siopydUR7qeg5TV
	 31Pk7AizDp8Xu4JHVhUmkmAd1zieczt5HblCj6feIYBSYICcggejfufD1A16Y+Et6lkys
	 qHcIwRJoUgZfP+U3EQK5R/2Sh3gNyOMeoK3F69rKblmvbl5tjhGefpan+/fq7XNly6qsV
	 00e2sKE8Y4VGNbZEiaMcqbWfsfKY6cWN3VetRUuLgBlR+PUxvYQChgloRUDOfdyBsfeY5
	 7rh5uKsozK1qkU5Pmk9UPSTPtjPkULCwEIhZ+tHeGVHP9f0MV89ZfDjyFTk962X7YNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hd5DmV8dDQoHTH0HsoM9BlLo6NbPKHg0aj8L5JkqEpg=;
	b=KhP+YiZSHiFXF1i41d5Im4u5xiR6Uf7tUsvgOPGX0xHTz/pPE0UZkWrCNToFQfm/MPFx
	 gUtwsoALH2eTVthhzb8u+7q502ZASWcjatHfhanDCsmjNp+7ij5bxN42nQJF21754G77k
	 EzMSN1iOWpW9eXgD/NPnG5qAgSHHq0P+3znO1nDB0XBIOOQoN2vzmKnckgvKoVr1anPjo
	 AUeyu/GEWhr7I4LKtH3gR/tBp0TEuY+Y9W8nO1ox2iO3d7sVuY9DlSjK1foY/sQEj0dEy
	 5gGenynR2zi/Zzd7umtQFaphlcRJK4K4Y63mos+pWkUWZCewHXo3VXaV/A3R4fzryvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZU3fjiD5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hd869Upv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD49606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD49606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZU3fjiD5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hd869Upv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3ho2772848
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:44:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hd5DmV8dDQoHTH0HsoM9BlLo6NbPKHg0aj8L5JkqEpg=; b=ZU3fjiD5xW+BrGWs
	vfeNwCBqiEvqXVfdaNsMESUQW+A0bGSCvJquEuCQVoAJkY4ovcFti0wYNmze+iji
	D6vVxN/BYLiVLuZ7WlVJeK7FBbyOLKEr8SjcBuK6wTHnafBUpgsGjhN8UI44olGp
	whNV+fijKCTJ6EUcZOoguWoepRtltlGPPfo5ZVmlef5KSr6WTTy5u/3oc1ijfBLk
	/MOC1A6Ku6dGeCoqGJCYu2I+cftJ0zzgwwRPNcqPRKrV7gT72Vd6/R2zgOWzp3zF
	X3MlKVFKNewRQB0sR/WNwtGtGkxwTUfqx8i8xq0lJsmOuI5v3bq9zu5dStwAxwUK
	Ro7iGw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3hgk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:44:33 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56033a7dc23so968071cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504273; x=1798109073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hd5DmV8dDQoHTH0HsoM9BlLo6NbPKHg0aj8L5JkqEpg=;
        b=Hd869UpvmZAgpWT2TeTR0VNGP2VnASLYRYV9Vd/+GSu+c39u+MEqxK4crJByCEgkWN
         QzuMHDdlsnW2CTUApUTCDYMVzgXcvlkvKar0Ol4gZPj4c3g1jtnDknTjZxT9qK4r5swD
         R8umhMYX9l6K9tE1beE8Y3QIU5rN29sFV2oBbGiPYSxfs+JekBVe56iT3lJvR8lCPfqi
         Nd+55tEIX55rnCx9MWME9ZDSMaN2sm2wqzaVDNk08yJ7A0MrDrC9OXHo01KJlrWOlGPs
         bvdiRbYM6SQowZjk50jDQSOlTP12r0aSex3hK0gBvxByGFJ+bvaIeOIe7IJ07vf81J5Y
         Fz8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504273; x=1798109073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hd5DmV8dDQoHTH0HsoM9BlLo6NbPKHg0aj8L5JkqEpg=;
        b=TYfXYv6+sTS+M20KOMk129Cpqk7EBqXFqugxfy3N94xd6OF1vpmL6ReFZZhyTfzbSH
         UdzUsuZg7NYmKmjy3ojCrYEOS8A3NetAdUAuNUoyQEbDEaZsLH6Jyq0Swf0+5zZ7I4U0
         Lyj7DzPE+6DpBw6+4ilFDNDbiczWNJ0trvuNdiJ3M6BIxK8kEzRI0qs/HOMIRUSmtPjk
         bLoWhQEZdmMOQr/b6+KdHQX4CwKbini7KvBL0WkhusYo8OhepEXeSR9TcQ2mbfTE3eIF
         JyMcyR6Q101rH1dvPb3N8la09oi5clAg3GCyXXFLoRTizPN4f8FZN4eCgn37hbdgaNek
         Znkw==
X-Forwarded-Encrypted: i=1; AL+hErGWQU5ZmgLyVTD8Fj1mExarDFh2yFCY1PI/atRcYwN7+PqliGi7qThDHf6zw0cRv2Rphlyq9DcHK/BCOdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLERDR/J3I2y2UwpKUMcuuhroq7FwqBWrSP5IKbKRnT4JdykYK
	r9tcrwyG/xAAwTa4PFYAe0DFpE/nAI6mKgGWl3UIsh4219fv1kbqsNnMOScfQypKb1E+RaaZP6L
	v1oRSz6IwoOEJkAEI8znfaU4jKPGhhifsjHvoxRRmoDubyt3kc6Sye3JPh/eWHDlqUJs=
X-Gm-Gg: AZFdTZeABWr2TRLNYDqlW/r5TLxp9nq8vCxOx41hoGIW4jabqMU6C3Z4XAjsB6h1k9I
	EJxe0VQ77WgUTWBEE/6KTxg6hx+X3c5qtzX46GttvjklWvJ2wtgeuhKAURksN9+afQYN4zjndiZ
	0rdmIqKb5+nR79I+vMYAcVXhL7cyeoI7Nx6IxPZzvM2DiBURJydT3A2Wgvor318wDCZ7reIDvIx
	LYVVXDRRmoZJAUqUijlCj7w/6z5KFkHf14SRLJH1qpLampidCcIwQvGTIqN2IGeWw0Q4Gnb/mpu
	tqBzFmIp/kuwOdCdcbWuYDkPjmZ/ruNBJsDmVat8sbTRvHSNBOZsGZa79U/nR5qNOlALTopnGSC
	qzFHXgbvZVO9EGcARRI8OLLD7B/SQBhBSml2ImxiCP2QOrCrYRLOhzjZbkoFj/JQo7ED9p0x1Gb
	5q3QVQNw==
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr19139871cf.1.1797504272999;
        Thu, 17 Dec 2026 02:44:32 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr19139601cf.1.1797504272496;
        Thu, 17 Dec 2026 02:44:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a3bsm156603366b.38.2026.12.17.02.44.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:44:31 -0800 (PST)
Message-ID: <2f6bdc5d-1392-46b2-9652-90045edaa3f9@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:44:29 +0100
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
Subject: Re: [PATCH v4 03/10] arm64: dts: qcom: x1e80100: Add camera MCLK
 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23bd11 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=ZdMCpvQQgU_NcFpz1zUA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: _nGXnqKFx_s4rRhqbgVFbFCRshzItY5y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX7CXze+cg30VF
 HA3e8iCZSGI6hVPssPMx66JfO4QYBLGxUtcjbXFHeTJeIHjQ/8LvI4faMDePZ8bh/Cl8Almz7DT
 RTT0wRLD8yzAdfTAzl8jqQSkq5cKWfs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX8SMZXjUCc4O8
 6b7agi1Bdw0gYx7oxLSo6sF6BwOfD90D4yRxv3w8EPjBIKEYNanp2fOnA9PIf6bcl46wNqfBa0M
 g6mvtXEc50yo7lf61U5SbX4HxZu0vYT1xGn7JaelrD2y22UPHVf5UcGWwfqb4XsN83YwIGLW4LJ
 Os9Ik747rT+XzODux+RK7JlyLSJtmg8I8M6SGc0jnclXvKRwSBF9+x8YS4xbg5qnkIRJMpdFYtx
 BisWl8/CIqU3AaBql9f3WwexGdbcj+gonwHZrb4actk4Q+P56E0n73R3PoUOF98h/Tc/zNh8M6W
 nksv+UEhVUDXIDlrhJ0DM5/VVXVEWPlpo9asubg2JeShy7PxEo63G69OguSopWAzDVGg0B3bL4g
 HcNrWCUzWG3H+FXwTgJEFDmWQgsaY1AHBKEK+LlIIg3veKVXgJ2xI2GRwo8X2DFa8kZa8dEfph+
 MEfkJ5Y8su0WI1DYr8w==
X-Proofpoint-ORIG-GUID: _nGXnqKFx_s4rRhqbgVFbFCRshzItY5y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clock GPIOs so camera
> sensor nodes can select the proper MCLK pin functions.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
