Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921488;
	b=yIQbej2UPyaQU8+HoS4ncG3Eq6kuhd9YzSiRXKLQ6KxxuoED6ACA40vJ+YL6wemP6+w6
	 RQ0r+ppHey0FegPYs2RRVQjPhdSKOqajTfMl2nmHpkvlfk4Y9ysLV3F8WogMF2gEm+Swg
	 k7UVmNCy8JKcH7mDlwPWwoyncBuHrZhoV+dkhJlbO4REQtqeHMTaLBJtWzgIOEwcAYCPn
	 9FnzN7Afw+NrQ5vJ1BXgWIpyCAL+AFXSJHZYyEKKtqFWLQ7huO3FJlqAsC9svY4zqsWR3
	 9/NtsJ/NOouk8qRn2RtygHwUEu98V6GbwEz+J/chuaT54pgiadp4t+qQcjUnFQh4itQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QYv4VgIxpxY77XUsm8RZ6xXc7WEughMjZItKxuGNSn0=;
	b=Ssa0klha/iMnie5nE1TEcCO6qVGSLGr5RqjGAL9Vuwrma8g2VXaH1GMgEv2q4ZqAT4tz
	 zZ+4/RpONHeir2Ki89/Rz6h9CsVo/9CyV7ooQPLl8g0T3ncYyvfE8UetfnWrWRNZK54L4
	 6Vldd2x4Nv7dj5F5hwqgfLaFUcA6iDkG62SXnd2fdCUOpENc0y3A7R8K7KIySQClEUrq6
	 mRNZIBBEoko1S7cHb/cIbYbi45slYmDyQsv/7Um3zH21eI/sLH6SJk6UfHQdh160D4zLV
	 GaxOUu4y9QbQMzP4IBzb4EikVpu/rnN9DxIYhgfuTGonYUjrO31LSyYSk//fI+ZMlTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSgKpf8m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i5U1Qp4H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4556606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4556606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSgKpf8m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i5U1Qp4H
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VAdS1464644
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:38:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QYv4VgIxpxY77XUsm8RZ6x
	Xc7WEughMjZItKxuGNSn0=; b=cSgKpf8mjIWBeaErwXMxpRKsBGEC9roBAuW0tb
	0NE2sC+oT7YJ3uJgrbX3Kyndpe/GovLwpoDBSVnjVn8vaRTA+I4tBXT/TweSgvcT
	tHLEC22KbMykS9l8YvJoPDppjb4IEFTusbi4lDr1dZ7/blSiCZMxuBifIYr/hhS/
	eZ6/fIWQFDQ5Apj5h9G7O2lz+uuVPXIrwhAPJiyZGQgbvDa6Z3gxDxXA7LFuC4qx
	lcRj6fi9WWlKcas8Vu60KjGCNYdk2zVRfFcXhXkcXjnul2gpzAYsNSpMiurYnWEc
	C0yCcD24lIA6TIwe+Yxx6fvjBQuuNX4nZbxBmpFHQPX+KyqQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s33ak-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:38:06 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0a5868265so5914475ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921486; x=1798526286; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QYv4VgIxpxY77XUsm8RZ6xXc7WEughMjZItKxuGNSn0=;
        b=i5U1Qp4HZlt/hMaz/8V1cr6h80kZTS1p9SKSw8ZDAB6VTdABsa27Ma8AMwacj8xkK1
         thtc+a8z9B54nMTB3j2d3jZX/VX96xMI3hN9GjGtC6eWojV/5ubQPONeusY5k6u/zroi
         LJV+6ElPUXTOOCor8mt/cMgTH5phSJ70X5s4yYrY1iLVkbsY6Ob2C8KBDOBaqLxe4JRE
         6H6W7itVr0zQxuKXU8IthC28rgFBNeDbjsjeLGc2g4aNqOWccJBcXZN/uGSnBTLpPBCG
         SkG/hQjKf9Ix/fPp61jvDIsN5MjLF13t1IqakoAHjj18vYBmDuctolUtkjuSe52WSH8S
         FgCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921486; x=1798526286;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QYv4VgIxpxY77XUsm8RZ6xXc7WEughMjZItKxuGNSn0=;
        b=IVaOXnKZ0/HqBHBqROsPBBB/fo5dZCvm4TsZ4HuZeIHl+IYhH69Rqmf0wpZ57gVCzk
         7PlZVZdA2RDi2OTUd1Mb0ihpmfO08kvEWLewQTPwqk6mmMwdflWyv8h+FmvMytKy1T9s
         aASDqQnVg227CQTXPMq9rCBlkOBLTC8gx14OS4CHlp2oOXEXCzL+UZfMyTy9AiqQos/k
         y/PJKYjq98XvasQCuq0Qa78+xFwKhBm49L7xTIk6D7t9Con/7rmOK6eMR0ZITh32JzFG
         wbJLKkTawunMpo02Fo+rpk+DfMmDIw1DEbyCbxhx0CXiPkiE363cZGx0L/0XYLyDxSNC
         V5Cw==
X-Forwarded-Encrypted: i=1; AL+hErGJKU2+PeXXyuhE55jhXF6g4iihn5Jrec9S9QXpIqpzHG3wR2W0Vo3l+d2dAO/0P3xyltfUsH4rGu5hPhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfqmz/X1DWwLDApweYR+6RVRSdIYuvlbr8XAMV12dhNU23u/3r
	8f+S/3H4Ncnq60Hs82S89AsEAxBLesw6MBobMvp5HdizfjdmFzAFgPYneDiXfc2/tn+lQszinKq
	b1zi+MZ3gWFpU12pbbaMezhOyCODwqd+1uvaMtexcyo/BHV95OFT9ZretcgaGmiXEkmE=
X-Gm-Gg: AZFdTZcx0TSP6bSFJ8CtvheZsrv4op0D8mOFahDWRSKWdJ0P1OEM5UhT1/eFt4fiH5n
	ILRePCpO2tgJ7ldSpB7lP0xSpUMfvQtKZDuAgHDraVZYxqgO/GiwNu/yJeFbR/S0pJmOjdYT9Zi
	l11NQKXdOX8PZ0OxUo5hCaCs4ANvZMQm0/gwQ3B2rX7lYsRFf3HjIdVT6ykcIz1PQkrFitJnnDz
	GGiwYvGZ0KOelw4IZEQkaG2ZATHQwJ83CJwgSuFlY8ptSSw3KX+ggptcNFNJ+PebpIz6x6bn65Q
	guZSsQk/RB1RBwmUh4mfG+mkzp3If17znp2EQYSyNhxcgarX8NKdJyn5ORhxMzVMaAI54tfRIxo
	llavajikVhrpNpD03L+ZsmPGvRzMO0UR0Ew16LUAZpS7KMZ91CRTurRpjKlkJ2TDJgnN3J5d5uq
	kirT0WzoLLlA==
X-Received: by 2002:a17:903:94b:b0:2f7:672d:bc79 with SMTP id d9443c01a7336-2f77210e773mr8678785ad.15.1797921485812;
        Mon, 21 Dec 2026 22:38:05 -0800 (PST)
X-Received: by 2002:a17:903:94b:b0:2f7:672d:bc79 with SMTP id d9443c01a7336-2f77210e773mr8678585ad.15.1797921484936;
        Mon, 21 Dec 2026 22:38:04 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm60286555ad.67.2026.12.21.22.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:38:04 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Subject: [PATCH v3 0/3] Add support for a TEE agnostic Inline Crypto Engine
 service
Date: Tue, 22 Dec 2026 12:07:42 +0530
Message-Id: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALYaKmsC/33NwQ6CMAwG4FcxO1uyjTAzT76H8dCNAk0EdMNFQ
 3h3BxcvxB6a/H/Sr7OIFJiiOB9mEShx5HHIoTwehO9waAm4zlloqY2SWgF7gp7bgBPBRAQxecD
 K18ZWFqk0Il8+AjX83tTrLeeO4zSGz/YkqbX97yUFEpwsK0cnRCfxMsZYPF9492PfF3mJlU36R
 +XZp3SmtK2VbYy3Gt0OtSzLFy7qvA8IAQAA
X-Change-ID: 20261021-ice-migrate-tee-svc-a5cd6959ae36
To: Eric Biggers <ebiggers@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>,
        Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        op-tee@lists.trustedfirmware.org,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797921479; l=5642;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=N2jm/jGSeEYBuo/bhBh/Gv8qAHp9jXiV6mpXKRTrw6A=;
 b=bGtW+AQmg/Hr9x6x+UKFlBYqs7F9pw6lqyUuXIqbP8YaVHEqMHVqurbT0+/Vr5hvVX/nEORc5
 Ubxme8BmT5WDohZfWx9nLSVStlcrohjTf039efkJy72NqWGiQz4sFfy
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX4+hIAAXBqSnE
 BrKB9b0fH7RbZmMLlU8oOOgiHRNVPcYvoly44evSco6LkvdeyEpTG79/7WU1DAVNPz9QPiscJAi
 ZUs9z1GgCV27g/eqABgQhXAHpAkyMfcV9+/H/xrXdPevkaVdxWb5EkqJpmyR+jKlbUYPIO2a2z0
 OeHipEWWGxn4YhcpyuCCR6OxNCczO/Oquht33ESbNO/qrtRYHjv468YE6CUsyrQpurYgcJg1e7K
 w3KJ3bZnwN8jUnTKRU0QkFeSCxeVXmgyKZAUnSPSYNUhQB1NX2GYBgT8/pS+MtDTlAyYgX6pH8i
 N/8IgC0xL416oePLcaPiDLZQ5LCEOhpmb49uNNBc2/caBCMU52ImltViN2u/cvUwESrhgzHStpk
 As6ZTJe7IxovrO9IR3eG/phPQotYpimQ49pMYxjGug3wOVyrpwSf4JChHuW0TvaYEjme9gBPNiw
 PWr9YbGnzw44u8EU6ZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXy8bPT+E1oXTT
 4XPvQ4N85VEnbXS+WLClpwlcHUfKzyaOpC202gPr0r3cBKWgWwbIv5BJhTlDqkDDCtiYdXFsyvK
 5whlLF5kZqZLKQLo+kPYdHoD0mAX1Ao=
X-Proofpoint-ORIG-GUID: 59G_lOS7civq-FINaadzhVNXtIky2_cC
X-Proofpoint-GUID: 59G_lOS7civq-FINaadzhVNXtIky2_cC
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2a1ace cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=_EMmJvYMAAAA:8 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=MJGvSnhcwvcWZwP2DPsA:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=emCv1hD2LFd8cNRmW21v:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

Qualcomm platforms such as the IQ-9075 EVK now boot with both Qualcomm Trusted
Execution Environment (QTEE) and OP-TEE [1]. However, the Qualcomm Inline
Crypto Engine (ICE) driver currently only makes SCM calls into QTEE. With the
arrival of ICE support on OPTEE [2,3] for Qualcomm platforms, there is a need
for TrustZone (TZ) agnostic APIs which re-direct the call to the correct TZ at
runtime to request programming of the secure interfaces on the ICE hardware
block.
    
This patch series adds such TZ agnostic APIs to the ICE driver for requesting
secure services from either QTEE or OP-TEE depending on whether an SCM driver
back-end or a TEE client driver back-end is available at runtime.

The ICE driver is an independent platform driver which polls on the
availability of a TEE interface (SCM driver) before checking if the ICE secure
service is supported by QTEE by querying qcom_scm_is_available(). The TEE
subsystem currently does not provide any equivalent function for querying the
availability of a TEE interface, i.e. whether QCOMTEE or OPTEE have probed.
Thus, this series also adds support for a tee_find_device() function to the TEE
subsystem to enable drivers such as ICE to query the availability of a particular
TEE interface. Without the introduction of tee_find_device() the ICE driver
would indefinitely defer probe until the OPTEE ICE Pseudo TA becomes available
on the TEE bus implying that for OPTEE builds without the ICE PTA enabled, the
dependent UFS/SDHC storage driver will fail to come online.

The TEE bus based client driver for ICE introduced in this series has an ABI
with OP-TEE that is 1-1 identical with the SCM driver's ICE ABI with QTEE.
This is because both TEEs implement logically similar drivers with the exception
that OP-TEE currently does not have Hardware Key Manager v2 support and so the
inline encryption functionality with OP-TEE is currently limited to Qualcomm
platforms with only Hardware Key Manager v1.

Validation:
This series has been validated by attempting file system encryption via the
fscrypt tool on LeMans IQ-9075 EVK device which boots with OP-TEE and Kodiak
Rb3Gen2 device which boots with QTEE.

Merge Strategy:
All patches in this series except one touch Qualcomm firmware and soc drivers.
Hence, it should go via the QCOM-SoC tree. Request the TEE subsystem maintainers
to provide an Acknowledgement for this.

[1] https://ldts.github.io/qcom-buildroot/index.html
[2] https://github.com/OP-TEE/optee_os/pull/7906 (In review)
[3] https://github.com/OP-TEE/optee_os/pull/8137 (Draft, depends on PR#7906)

Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
Changes in v3:
- Removed circular dependency between ICE and ICE_TEE_SERVICE driver by
  directly exporting the required functions from ICE_TEE_SERVICE.
- Dropped patches 2 and 6 which introduced function pointer registration
  to qcom_scm and created circular dependency.
- Removed module_platform_driver() from qcom_ice_tee.c to avoid breaking
  modular builds.
- Fixed qcom_ice_tz_is_available() to use || instead of & which could have
  broken ICE on platforms with QTEE.
- Moved away from registering "optee" device on the platform bus via a
  tee_platform_device_register() API since it wasn't an acceptable
  abstraction and wasn't compatible with FF-A ABI.
- Introduced tee_find_device() function to the TEE subsystem to query the
  availability of a particular TEE back-end device.
- Updated qcom_ice_tee_wrapped_key_call() to avoid repeated tee_shm_va()
  calls and double clearing of out_buf.
- Link to v2: https://lore.kernel.org/r/20261111-ice-migrate-tee-svc-v2-0-29d19f6c92ab@oss.qualcomm.com

Changes in v2:
- Merged the furnctionality of the middleware ICE service into the ICE
  driver as requested by Eric.
- Introduced tee_platform_device_register() to fix the issue of indefinite
  probe defer in the ICE driver when ICE PTA is not enabled in OPTEE as
  pointed out by Eric.
- Fixed type "Psuedo" in ICE TEE back-end commit.
- Fixed space based indentation with tab in ICE back-end Kconfig.
- Ensure tee_shm_get_va() failure is checked and ERR_PTR() returned.
- Validate out_shm size everywhere in qcom_ice_tee.c
- Zero the memory holding the key when TEE invoke call fails.
- Check failure from qcom_ice_tz_ops_register() during probe.
- Cross-check out_size and lt_key_size in qcom_ice_tee_generate_key().
- Always return 0 when qcom_ice_tee_probe() is success.
- Did not collect tags from Abel since significant rework undertaken.
- Link to v1: https://lore.kernel.org/r/20261021-ice-migrate-tee-svc-v1-0-b035be7aab0a@oss.qualcomm.com

---
Harshal Dev (3):
      drivers: tee: Add tee_find_device() to check for a TEE dev
      firmware: qcom: Add a TEE bus based ICE back-end
      soc: qcom: ice: Migrate to the TZ agnostic ICE APIs

 MAINTAINERS                                |   8 +
 drivers/firmware/qcom/Kconfig              |  10 +
 drivers/firmware/qcom/Makefile             |   1 +
 drivers/firmware/qcom/qcom_ice_tee.c       | 396 +++++++++++++++++++++++++++++
 drivers/soc/qcom/Kconfig                   |   1 +
 drivers/soc/qcom/ice.c                     | 142 +++++++++--
 drivers/tee/tee_core.c                     |  18 ++
 include/linux/firmware/qcom/qcom_ice_tee.h |  32 +++
 include/linux/tee_drv.h                    |  17 ++
 9 files changed, 604 insertions(+), 21 deletions(-)
---
base-commit: 8f7df005a7564bd7ffa75da9c3085d5b996f1e16
change-id: 20261021-ice-migrate-tee-svc-a5cd6959ae36

Best regards,
-- 
Harshal Dev <harshal.dev@oss.qualcomm.com>

