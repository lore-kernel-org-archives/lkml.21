Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030272;
	b=mHCb+TaTEJPX9Kzryb89ZqZBLA7ob4qAWacyxUTFCWp7o3KY3OSbfwV0dt/lWaqlfdIK
	 SThO4ypxj794H6Ty1+LtgdMgpLlV4mCdcAitD5vjfNOkITZzf/r228eO5GNAPUnMfoyO6
	 OkAWFmHR9DfxPW8eJA5pI2x1ruqAVzLd9+vU8EV+6g/IHBexBfLxIri4hFndpsweH9Sz/
	 AQnn6fmFJGBPE6YlNLu5lBa0I+ASnxKWSTcyH7HWdBPEU0ZYBhfxxH/QHFpSJftN4wGDT
	 M1G+uX+78SyOkk4WI2I9m75a9hpt+WIdb8b40XpPw6JQgFsn6GxCcrlfgPHciOk9gzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030272;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wHfPa7lJwBFGj9/m5h+OUuv1zXXhk6zD8jt9WgCWj8Y=;
	b=y0DSVK9gTSNZUdk92smvCrS9lG83JYiPPo9CKEnAwhJmDf7KSJCH/k8eI6FGgs/oHtRG
	 OLkabiqEtuzMHfhFUBdJ2l42/m8HdetW93DLiY8mURbj6plG4hX9fFukN6awusakX5qkV
	 nQDRbUMlnA+xiW2hqTOckE37rFwVi6/sqRDObO/+klIraTH6ExgBoLtSfKM2EeFnZOyuq
	 3U94+MpFyqFtxf5OlpeAbtEwa0uuCrmCcERWJGGsTs+jDTKx6G6G3psOnth2ruZwabpnn
	 18LGY//r2+vi3je/8IFDA8mZZrmcBewC2f5pipq7vUkGJk4jN6VB9J7HWrpG7W4KLDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pj9diSkt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SP2gr94r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688D3606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 688D3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pj9diSkt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SP2gr94r
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GUvl2039725
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:17:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wHfPa7lJwBFGj9/m5h+OUuv1zXXhk6zD8jt9WgCWj8Y=; b=Pj9diSktLKFn7fZB
	CascL2vgKRXEHYDFxIKt5AfF89Ho247XV35QOgP/uYz4B4tlMrMsRAOimeVrXMXw
	xHNpqPynNtkFIONN34lNq5AXyz0y3CAJ0+WMKPgXUOQjMmjeJtVB+v+e3oT22BW1
	0py0prm7lurMUp4+ViLW94PuQ+AeesG6yMGv3oNw2phpbP96Gn2CaC0kJuL27cdz
	g7X0Hiz8p3+cxQWgqlc5aw5BGwgdlJbN/Ukgw6UlRXSAINGLeE0VqPcbWVERJsCT
	yeSGYdFOHJUDTStkQeXBAM7pAhwtJPgJP3YL4kEFl8MxcFOEN+yjV7eKWyDNadal
	X4GJ4Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurx33-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:17:51 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso8801347a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796030271; x=1796635071; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wHfPa7lJwBFGj9/m5h+OUuv1zXXhk6zD8jt9WgCWj8Y=;
        b=SP2gr94rtnH0zVU2ES4EfWqTiZCABKTbU/5+NlnRcCV5jVSEhot807Wpi8Kjzubp/n
         HKrZz5VPtBs3qJTPVBcECRUNT3Ex+6FxLaH5i1Dj3jVHGh00DpWrKv6ZRHlL7TceMVgM
         znBSIOFUpwj8N0GqaT+9JHnq/+Fs2FieCDT5ELvBbfj7q0H/GNEFXOjBIUOwmxL4oSXz
         q+oIHAQeMxAXFBgwxBfXGfgYzkzunyJROSpYQIcgHkS7bHsEYllOhFmC9BbFPypaFZAM
         jAsH7pIw2gZHNxEozxi33vfDQ5lth80S2d+uODxIhzHzhGCG5ULX3FY8Lj/wZofCkOpP
         6otA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030271; x=1796635071;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wHfPa7lJwBFGj9/m5h+OUuv1zXXhk6zD8jt9WgCWj8Y=;
        b=J71d8IFXLlJqtiyZ1iv4XD8qzuetprE1DvP6M1NZ1DVcXZQbM5xtZJlto2foFq9QNO
         SlSaB9aFA9g3wsf7Ri+iKeWstFD9QkZwiDIV0wReRtQCpkR4IIMa3pp/jrriWWQlC62Z
         CipuKXRTd7P/iUPavVq7ImwRbixR/T+oYb3XaoxbCnMBOj+aOCtkywB2WByLDZx4+niZ
         YyOfngU1X53T9YolAj9V8fKuJDTcUlz8F/M5AIjHBOJPlIfyeZvokhCO/5jJO4UV0Vm1
         VwFJXdADuKJ+U6Ec4L6I+YeEB1QQi3WHPJOc+m3Jj2ppSQ8qZ0WVAUp0kjL1oNC2hg0E
         EPMQ==
X-Forwarded-Encrypted: i=1; AL+hErFhiuVvgWVyM2/qrDw1YRP5bplpVYQvqAs+zto5R+PwbdI4ovTNXfZYOo6+0/m7jsl14/8jep6P4eOfOg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HLCPNKwzewM24EFkZGtUIyqKg7cpKW8xUduOWjT6EN2lo4ZO+
	h0AojLjsb7sP24aLG+ebZmCE6KQJE7BpSlFLtoOe639v52kC6vvLHhD1Tqbmr3SBx/aZNxeKGir
	sJIrdkjdGmILPcecHD5742rQ4SzegIMtyeNTcAO5RFy8uiTf4NQX5NbQY/NYx1cn8vrY=
X-Gm-Gg: AZFdTZfgAhEQZSCqDsuLVB4pOZxpjJ4FWjJjHSy+wLFkispzLZEXCfwSBt5gnkrC8bR
	uHRanxwGXl4F825DcLqtKJSu5x+ohCcLo/NrOWbDM0BgWaOZxqIdKN51E+ILNOXBWSR7iK4uLdR
	jKskI6iQlmpfiwXarvlMIwkAKC8slPAAaTQI2c3tEYMrfhuGZCsPenIpYk6YgOvDf9gGa/HsEQo
	KB9wcfaK5mkj1dJsvF4KdbOpJyK4n7w16NVPcnaVF+1vz4w91erlvsX733gMvaYzyEVZxY9oPYH
	700jWF1NSRq8TzL0AxLE1jyLwj/GAdtl8xNHRwPIJtAfix/USbqbbU12XX4ZxuGRtWU1RlgmbhT
	5YAChUYX76O4t/8aS5zfuM3jYdNf+GWsL6ZbGsi5NwGg9bKznsDIA7E/5BH4eT/5VosCcr0Z/sr
	VN
X-Received: by 2002:a17:90b:4a48:b0:3b4:1884:984c with SMTP id 98e67ed59e1d1-3b41c7b573amr32266900a91.6.1796030270572;
        Mon, 30 Nov 2026 01:17:50 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3b4:1884:984c with SMTP id 98e67ed59e1d1-3b41c7b573amr32266866a91.6.1796030270097;
        Mon, 30 Nov 2026 01:17:50 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b82e624sm23391073a91.4.2026.11.30.01.17.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:17:49 -0800 (PST)
Message-ID: <50b71f96-a8a8-4d49-935f-2ca66205878a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:47:38 +0530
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
Subject: Re: [PATCH v4 00/25] accel/qda: Qualcomm DSP Accelerator driver
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
 <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, krzk@kernel.org, rob.clark@oss.qualcomm.com,
        jgg@ziepe.ca, lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com, Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>,
        Ekansh Gupta <ekangupt@qti.qualcomm.com>
References: <20261102-v4-v4-0-88f2f24a5f0b@qti.qualcomm.com>
 <20261106091121.3958523-1-tomeu@tomeuvizoso.net>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261106091121.3958523-1-tomeu@tomeuvizoso.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: SxycSu9QrvKqaF2jZMgpc0exsPyX7ZfW
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d3f3f cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=CBu-naLjRPz7VT7zxqUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfXy4+x1ba2RNGo
 DQosL5TA67m5UiNlmciJKARXS59mQ4f95AokKVG9IHL2qeIJZgb4aXpGBQXLsTNC7tTXDb/DWG4
 8A40R6lbYjQh5f17kbnWMP5hfUGTXgN0R/fnNAwuvN2kCQjEIymhVHHPQt/SaibOKz4P29wAiU2
 ruPVzyTYTPFFFu0CqqmJKXxH+Ilu/WS4hoZlr1NV0qJOyeQAUT2b29K5FNkdA/T+dgJ/Ati/Csk
 9BkObiq5Xo9/ahbzum3B0QzDH86OUGNF2R4U73SPsPA3NeYyLzW3B55yDb6KSGd3LbZXU8YhajP
 KbLEhvBMmJvXvqSVZlURtw2AsPE4nVQof6+n8czWwlKJw+lP4Wu7FztzVApPOJotSgg7Y3TmVoF
 I11l70xEzTwLBpLpvnvMRxWVmF15syqp1G3HBoPGbDkEC5xHGsy78eoJVveGCZ8N1Mt5Qm2MYbj
 bXLdpJO8S8itPdxoy2A==
X-Proofpoint-ORIG-GUID: SxycSu9QrvKqaF2jZMgpc0exsPyX7ZfW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX7Nh8SQceFrGE
 uXDfdyRu3NXBMk+YMMamjuQukDTxzuDpwYzMawCAZV7UDZt9EP5rGaxeMDubVeENfsTL0tkZO0B
 8EC9j3hjAYdNcS4C1oDK/bQvYFikAPg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300036

On 06-11-2026 14:41, Tomeu Vizoso wrote:
> On Mon, Nov 02, 2026 at 03:51 AM, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com> wrote:
>> User space
>> ==========
>>
>> - FastRPC library: https://github.com/qualcomm/fastrpc
>>   (accel support: https://github.com/qualcomm/fastrpc/tree/accel/staging)
>> - QAIC compiler:   https://github.com/qualcomm/QAIC
> 
> Hi Ekansh,
> 
> I'm still confused on how userspace gets to execute its compute kernels
> with this uAPI. Let's say I have a compiler and have compiled a function
> that reads some values from a buffer and writes to another buffer. Could
> you explain to me how should I use the uAPI so this kernel executes and
> I get the expected results in the buffers?
> 
> Regards,
> 
> Tomeu

The driver doesn't take machine code directly. It carries FastRPC calls
to a Hexagon process on the DSP.

1. Open the accel node (find the right one with the DSP-name query).
2. Create a DSP process with
3. THe signed or unsigned Hexagon shared object/ELF is loaded(a "skel"
containing your function).
4. Allocate input/output buffers with GEM_CREATE (mmap them via
GEM_MMAP_OFFSET) or import DMA-BUFs with PRIME.
5. Run the function with REMOTE_INVOKE: the remote handle of the loaded
module, sc encoding the method and argument counts, and one (GEM handle,
offset, length) entry per buffer argument. The DSP reads and writes the
buffers in place, and the call returns when the DSP replies.

So your compiled function runs on the DSP via the module-loading flow
and the QAIC-generated stubs.

Srini is working on opening up a minimal example that can be built with
complete open-source tools.
