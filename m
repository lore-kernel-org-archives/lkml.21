Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007039;
	b=RQzSE3FD0rsGWMYe4QhRXDxWtERIRIcL/3aEbFUxmiB2BIU3MXYTobomzwJoa8W0ZEHl
	 l/XSeJRNgcRmTg4eRZzEAHjo65qjHKc05kpgmB2zoBEMLmUzRMZj8pLxtAV/4e3cm1hrQ
	 exosE89lgDANIX4eo4rUBpcpyLge5XhzIJeg1sm3hnv+GsaMdpF40OGECgFAP6AmE8Now
	 qt2DdJ0XjKCuv556z10Hpca3mzGeTciXQBeltRslPOIqXGiu1Af16q4vb7L+wDvBJeWrK
	 BPx5FKAka4VaWo0AZyghkwAChRE38jk3txt67yhXkZNhDGThtxqEpQG7iG1i4rjXSvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007039;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q+8tT+/pWs39+5IiXvT07oxzM05o9oWYXj1luUwkWFI=;
	b=RPwELXxM01t65Yf6XZMuLrDwxFhM+M6Qu5QXddA3Upywr53NNNLjXWgY9XmVX+VWlD59
	 C7ShY+ZXLhf4PuCWfnNK13spj+BLCaiX6Aodwe+5RoIFtnaqDEcSzrv/q0KS24lzMkwWT
	 muvp5Ve+hMYoQO5aZqi3JvN8OOBAtIp0Umk+SLipUC3KZy/U2xHpwij+Rp1SZZPfIzeRd
	 g6InQR8/MSmRqwpA/JML+D7C1LBfK7o6zL+yxeeh9NUobrCuq/2dRApAbQeLgccH/PNgI
	 rFFMMGKSY0pB27amazbk5lkmBaoAcJ8EXyx1Rs7pvtNio83IuGFZ0+7/DHQBLi76mKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WmRmmgp1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b69S68qk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77073606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77073606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WmRmmgp1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b69S68qk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41KLK3597359
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:23:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q+8tT+/pWs39+5IiXvT07oxzM05o9oWYXj1luUwkWFI=; b=WmRmmgp14WswnxSM
	r6/SGc5bX8dXioOIHE8uPVvuhMsZhYhJIB2MXZWym3Nmed7sCg9ZWxkBou6ZKZpX
	puNs0SNl3/XbGB+y08JR9vc/N44rMFOO+Ifo+OWQ2rNGMuP7Eztu7DCDYgXNcgnD
	UldLVuJh3Uiyw6bowyneGx7AyijiReC2F1V7dJLWAHDk3PipwEm6ZRmLlt4ZH2yk
	oxoahvR2QKyjk2x7P8/7oGQp6qRz2KMlXH90wiYmV9JYp7+v/nOl+7KemGehm65l
	v8Cq0kif/Ztc4BqVB0ndpguFn14rVnA8HzH4WXxlPwNi1v1nAlW9WxklC33K1u3K
	1eB+kA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqu22v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:23:57 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so1223529b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798007037; x=1798611837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q+8tT+/pWs39+5IiXvT07oxzM05o9oWYXj1luUwkWFI=;
        b=b69S68qkHrtlGpp3r94twFfkZ5dxjarh5LC4siC2ZRBMSlFBc96N5AycxHGQdH3SUT
         9qmVkqAHW6v+6qfZLaIDubYgu7rwxvmy1p8yEzg7vH/Lm/YEwESibEVdbz8kc6QQ0RQf
         ArGIsJnYeKyReNdW3i6Aa1YhIR5IlgmuUbtntPX3XgIBMTMSOH3cCV0ZIzHwr5A0rQAM
         /ksI25fYDxAiqY5S+wDBPBoqhbMn4KM85BL20+V1iEi4UG9lC7KCNY5jsBQL1s/5bWLL
         Y5uceNTUEJIuB7UUFrFazlDAjqluAzSWRkSGd6Pw/ExfW5bHSOgy3maTeubQoL1YzWE6
         dhOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007037; x=1798611837;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q+8tT+/pWs39+5IiXvT07oxzM05o9oWYXj1luUwkWFI=;
        b=imqwsYAf5A+G9CUxDgKTDn83FRQQW22mLZodKs9XxmBTM/vrqW3gE9g9XvG846txYI
         cdZADSmDTP/rWMKHfInJfdHPArYwVMX3OVybaPlLs7D29CjJd88XmvHbUHS9aZe3QsCu
         C5f9gvoXa/Xfkolv9kkpLJicYRfsj2u3DokqhK03UQloetZclEEZJpOcK2GwgdciD5nn
         JU9og6J5SPDVXBrKPOdHEpVIa+s+mxFj5g9wKz5KF0Tr91a9RhXuCMgIqms75xrsE8Oq
         UbQy78JEwvgHtOQJBc0BBlNRl+WWN3yPEb+W460mkgVw5mxQ3WGtoMmvAiXBNofLKK/R
         Zn4Q==
X-Forwarded-Encrypted: i=1; AL+hErFPwnoarxamNzlck44jjg8ukA06ktOmAiUS9QC9bpWJKMgMYfAB9bG1ZckazxrPSd8BLpkKJg40/TaQmMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/F5ri/Cv7hdv0QGwCt7Jvy3Flhkc6kPOOzca2oOwetAyDsJgs
	iIVJeqCRmhop5i3+5eaaJOZ7YIWvHdEUTe0kPNXG8Nv0Yc2Kb7ggUiCUr4sXkJZlVmDUby0t71m
	nYvzQIUoInhlHATePWXats7Kh4RrRHZNLiUZSlXgoBsuK1BF+NiGaviNEtTMyz/kokx8=
X-Gm-Gg: AZFdTZfa7J5k65lfxJfqA7pzAX2Ia1ssL/L2oh1l7NeUflgrRFuLvdfKbXLHOoUiNxZ
	jqyIY8wZZgbusNWkOVmQEkOErCPy90mIoezn7tKx/BOfICISVdoCBgScSFZM3ZK8b1iTIsUYQGO
	grQD1wvfakTopyi/ONQiKNss4GTAyjej2XGKe+EgNmSQByrtng6kR8ZwMj/ob6itKW/yRqdRQym
	p83NrbpoXRwcNwz2Zf89/J2d13vpxjwEfm27UG3J+frMPG989RLqAMjuKI3iHenBBdCMZYit49J
	L5ygVOPSQxW9EuL/4/dNR9LKTePn59WSIqfbZAiDKTMXL6LpwiRUUrVjhVjVRIrwO3WsTxCtKCD
	7nwxgsH4WJ3CbolxmbJxi4cCyJL9iV5FlPEvuqy5JsE6wvSRV1XKR+baE1pzmnp7aw/hcvbvXBM
	8xIscYRr27KA==
X-Received: by 2002:a05:6a00:4214:b0:8e3:8263:7cd9 with SMTP id d2e1a72fcca58-8f274d9ea17mr3713608b3a.15.1798007036769;
        Tue, 22 Dec 2026 22:23:56 -0800 (PST)
X-Received: by 2002:a05:6a00:4214:b0:8e3:8263:7cd9 with SMTP id d2e1a72fcca58-8f274d9ea17mr3713578b3a.15.1798007036102;
        Tue, 22 Dec 2026 22:23:56 -0800 (PST)
Received: from [10.218.26.96] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529bbsm9961918b3a.23.2026.12.22.22.23.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 22:23:55 -0800 (PST)
Message-ID: <85ada4e3-e0b6-41a9-a851-3d1bf4e057c1@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:53:49 +0530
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
Subject: Re: [PATCH v3 0/3] Add support for a TEE agnostic Inline Crypto
 Engine service
To: Eric Biggers <ebiggers@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>,
        Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
        Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        op-tee@lists.trustedfirmware.org
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
 <20261222214640.GD1103432@google.com>
Content-Language: en-US
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Organization: Qualcomm
In-Reply-To: <20261222214640.GD1103432@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: AOeWlQEo-92KWkzcnJgLz3wS8wAQgzsd
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b68fd cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=_EMmJvYMAAAA:8 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=0JFt0dRqzOEzqAnLYVwA:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=emCv1hD2LFd8cNRmW21v:22
X-Proofpoint-ORIG-GUID: AOeWlQEo-92KWkzcnJgLz3wS8wAQgzsd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMyBTYWx0ZWRfX5Gzr58NrE/gc
 KJt2+kA4irgLlQXBa2y2a6/HQirtglKEcqfv85Pe2qolvp6zrP6EWxbrSLRP3AfqYR5FqZ05ir9
 AqouwYhSBfkI6Z8n1Zpv8CbomQ5skqU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMyBTYWx0ZWRfX7UTQGAqR7/0R
 hxH1l+CPjYALOJ7BwmIEGzRlDlNw6qBcaDUVkSPYn3Kqu21ukxkNklYuLkdKqEV1g/0U+ANI4px
 C1Iku8CUc8x4hXcLT4c6JCGC8U2491aV2DG1uefpFL1JePEV5JcvRwWViGGHe/ehQ7DmacSS8Rm
 sDWGDzA9AFyAi9hdWOLY+dTxgwn24Zdte9r47Px3hem8lI2zGWGS6mDZw+L1Y1B3cXt+TsDUXgV
 rul/YlHCg3nx+OjhlZCwDLwsonNWxQqEmV3edqamu3OgHDUkp3/BuxY7/91scwjtEHDxWvj7WBD
 /sqhLoqheNrLb4OKTwG7l6m+gp8eWKUdDQy4MQfTUP6iRjS8gfFxTbijJ/dAnoGOVdGHg71BbK2
 GcrFVugHae5VJkFbhZoIzLCcibaFpJMmNDewIYdAD+wdz7ZJqjw0SO9xi71uwfSg/nLomwzMi9Y
 x/RFjzygDgb/GSCLglA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230023

Hi Eric,

On 23-12-2026 03:16 am, Eric Biggers wrote:
> On Tue, Dec 22, 2026 at 12:07:42PM +0530, Harshal Dev wrote:
>> Qualcomm platforms such as the IQ-9075 EVK now boot with both Qualcomm Trusted
>> Execution Environment (QTEE) and OP-TEE [1]. However, the Qualcomm Inline
>> Crypto Engine (ICE) driver currently only makes SCM calls into QTEE. With the
>> arrival of ICE support on OPTEE [2,3] for Qualcomm platforms, there is a need
>> for TrustZone (TZ) agnostic APIs which re-direct the call to the correct TZ at
>> runtime to request programming of the secure interfaces on the ICE hardware
>> block.
>>     
>> This patch series adds such TZ agnostic APIs to the ICE driver for requesting
>> secure services from either QTEE or OP-TEE depending on whether an SCM driver
>> back-end or a TEE client driver back-end is available at runtime.
>>
>> The ICE driver is an independent platform driver which polls on the
>> availability of a TEE interface (SCM driver) before checking if the ICE secure
>> service is supported by QTEE by querying qcom_scm_is_available(). The TEE
>> subsystem currently does not provide any equivalent function for querying the
>> availability of a TEE interface, i.e. whether QCOMTEE or OPTEE have probed.
>> Thus, this series also adds support for a tee_find_device() function to the TEE
>> subsystem to enable drivers such as ICE to query the availability of a particular
>> TEE interface. Without the introduction of tee_find_device() the ICE driver
>> would indefinitely defer probe until the OPTEE ICE Pseudo TA becomes available
>> on the TEE bus implying that for OPTEE builds without the ICE PTA enabled, the
>> dependent UFS/SDHC storage driver will fail to come online.
>>
>> The TEE bus based client driver for ICE introduced in this series has an ABI
>> with OP-TEE that is 1-1 identical with the SCM driver's ICE ABI with QTEE.
>> This is because both TEEs implement logically similar drivers with the exception
>> that OP-TEE currently does not have Hardware Key Manager v2 support and so the
>> inline encryption functionality with OP-TEE is currently limited to Qualcomm
>> platforms with only Hardware Key Manager v1.
>>
>> Validation:
>> This series has been validated by attempting file system encryption via the
>> fscrypt tool on LeMans IQ-9075 EVK device which boots with OP-TEE and Kodiak
>> Rb3Gen2 device which boots with QTEE.
>>
>> Merge Strategy:
>> All patches in this series except one touch Qualcomm firmware and soc drivers.
>> Hence, it should go via the QCOM-SoC tree. Request the TEE subsystem maintainers
>> to provide an Acknowledgement for this.
>>
>> [1] https://ldts.github.io/qcom-buildroot/index.html
>> [2] https://github.com/OP-TEE/optee_os/pull/7906 (In review)
>> [3] https://github.com/OP-TEE/optee_os/pull/8137 (Draft, depends on PR#7906)
>>
>> Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
>> ---
>> Changes in v3:
>> - Removed circular dependency between ICE and ICE_TEE_SERVICE driver by
>>   directly exporting the required functions from ICE_TEE_SERVICE.
>> - Dropped patches 2 and 6 which introduced function pointer registration
>>   to qcom_scm and created circular dependency.
>> - Removed module_platform_driver() from qcom_ice_tee.c to avoid breaking
>>   modular builds.
>> - Fixed qcom_ice_tz_is_available() to use || instead of & which could have
>>   broken ICE on platforms with QTEE.
>> - Moved away from registering "optee" device on the platform bus via a
>>   tee_platform_device_register() API since it wasn't an acceptable
>>   abstraction and wasn't compatible with FF-A ABI.
>> - Introduced tee_find_device() function to the TEE subsystem to query the
>>   availability of a particular TEE back-end device.
>> - Updated qcom_ice_tee_wrapped_key_call() to avoid repeated tee_shm_va()
>>   calls and double clearing of out_buf.
>> - Link to v2: https://lore.kernel.org/r/20261111-ice-migrate-tee-svc-v2-0-29d19f6c92ab@oss.qualcomm.com
>>
>> Changes in v2:
>> - Merged the furnctionality of the middleware ICE service into the ICE
>>   driver as requested by Eric.
>> - Introduced tee_platform_device_register() to fix the issue of indefinite
>>   probe defer in the ICE driver when ICE PTA is not enabled in OPTEE as
>>   pointed out by Eric.
>> - Fixed type "Psuedo" in ICE TEE back-end commit.
>> - Fixed space based indentation with tab in ICE back-end Kconfig.
>> - Ensure tee_shm_get_va() failure is checked and ERR_PTR() returned.
>> - Validate out_shm size everywhere in qcom_ice_tee.c
>> - Zero the memory holding the key when TEE invoke call fails.
>> - Check failure from qcom_ice_tz_ops_register() during probe.
>> - Cross-check out_size and lt_key_size in qcom_ice_tee_generate_key().
>> - Always return 0 when qcom_ice_tee_probe() is success.
>> - Did not collect tags from Abel since significant rework undertaken.
>> - Link to v1: https://lore.kernel.org/r/20261021-ice-migrate-tee-svc-v1-0-b035be7aab0a@oss.qualcomm.com
>>
>> ---
>> Harshal Dev (3):
>>       drivers: tee: Add tee_find_device() to check for a TEE dev
>>       firmware: qcom: Add a TEE bus based ICE back-end
>>       soc: qcom: ice: Migrate to the TZ agnostic ICE APIs
>>
>>  MAINTAINERS                                |   8 +
>>  drivers/firmware/qcom/Kconfig              |  10 +
>>  drivers/firmware/qcom/Makefile             |   1 +
>>  drivers/firmware/qcom/qcom_ice_tee.c       | 396 +++++++++++++++++++++++++++++
>>  drivers/soc/qcom/Kconfig                   |   1 +
>>  drivers/soc/qcom/ice.c                     | 142 +++++++++--
>>  drivers/tee/tee_core.c                     |  18 ++
>>  include/linux/firmware/qcom/qcom_ice_tee.h |  32 +++
>>  include/linux/tee_drv.h                    |  17 ++
>>  9 files changed, 604 insertions(+), 21 deletions(-)
>> ---
>> base-commit: 8f7df005a7564bd7ffa75da9c3085d5b996f1e16
>> change-id: 20261021-ice-migrate-tee-svc-a5cd6959ae36
> 
> 
> I still don't understand why we need a separate TEE client driver here.
> 
> As I suggested on v2, why can't qcom_ice call tee_client_open_context()
> and tee_client_open_session() directly and keep the TEE context and
> session in struct qcom_ice?
> 
> The OP-TEE code can live in a separate source file compiled into
> qcom_ice, similar to how drivers/nvmem/stm32-romem.c handles its OP-TEE
> backend.

Answered last.

> 
> That avoids adding tee_find_device(), avoids 'select QCOM_ICE_TEE'
> ignoring CONFIG_TEE dependencies, removes the global __ice_tee pointer,
> and eliminates synchronizing probe and removal between two separate
> drivers.
> 
> In particular, tee_find_device() does not actually solve the probe
> ordering problem.  OP-TEE calls tee_device_register() before
> optee_enumerate_devices(), so tee_find_device() can succeed before
> qcom_ice_tee has probed. 
> 
> Opening the ICE PTA session directly from qcom_ice avoids depending on
> enumeration altogether.
>

Even though the way stm32-romem.c is doing it seems to work, it has exactly
the same problem that you and Sashiko pointed out here with the current
implementation of tee_find_device(). A race condition bug.

stm32_bsec_optee_ta_open() defers probe until the tee_client_open_context()
is able to find the OPTEE device via the same class_find_device() that
tee_find_device() uses. And so it's possible that even though
tee_client_open_context() succeeds, the STM32MP BSEC PTA has not yet been
enumerated on the TEE bus (equivalent to qcom_ice_tee being probed), and so
stm32_bsec_ta_open_session() could fail even though the PTA is available
in the OPTEE build flashed on the device, just not yet enumerated.
So the same race exists.

The correct solution here I believe is to change the implementation of
tee_find_device() to return a device (or true) only after both the OPTEE
driver and all the PTAs for it have been enumerated. This ensures that
tee_client_open_session() reliably fails only when the PTA is not present
and that it doesn't race with tee_client_open_context().
 
> Jens and Sumit, would that direct approach be acceptable from the TEE
> side?
> 
> If so, the remaining question is how to distinguish OP-TEE not having
> probed yet from OP-TEE not being present at all, so we neither disable
> ICE prematurely nor defer storage probing forever. 
> 
> For DT-based OP-TEE, stm32-romem.c checks for an enabled
> "linaro,optee-tz" DT node and defers only when it is present.
> 
> Would checking DT for "linaro,optee-tz" and "qcom,scm" be sufficient for
> the platforms this series targets, or do we also need to handle FF-A
> OP-TEE without a DT node?

I was not aware that a driver like stm32-romem.c existed. But based on this
discussion it is clear that it has a race condition bug. If we re-implement
tee_find_device() the way I suggested, we can fix the race condition in this
driver as well. :)

On the point of merging the qcom_ice_tee.c code into qcom_ice, it can be
done as you suggested. We can directly call tee_find_device() first and then
tee_client_open_*() APIs like stm32-romem.c, and move away from the
independent TEE client driver model if Sumit and Jens are on-board as well.

Regards,
Harshal

> 
> - Eric

