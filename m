Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429476;
	b=asMUfjrmbB2yfynbLP8MdxIgIsL9YRVV+21jZqBpGroKKBAlIAoM8kk4Fxi4atLTdssg
	 uHLoATX0yWaXgy0JY3D6VWEjbuo65lWTOTOX+4unjAK5w0Li4jM5YkkqxMOZjZ6FEaqVe
	 LpiIqI3z+Ru/HwmZP8hIeh3ryfPechSvT8mcB/9lsDKtZ0v2kiz1Qjh/oV5pS/o7/R4/P
	 22zVnlnfJ4uvrq8nD4qrtZSCck1SeralHPGbVDpvJdt3fzK1mB0qH7Ta+YnE/M+nn0Xzj
	 afVLI/eCkvP0IrDWdpRzGGnKQtNM0L0c5/Up3bvqX5Wi3FAfCjld0F1mgXym0mvJf8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HeezdJnwXzET59dpI7q7eYzlaSRicGBRDjiZdsp5ZMQ=;
	b=uqVz1mO0wTWLgjbRJd78o/dKgPxNX4+W9q9Ylu8ID91XJ/NMqfJk7EIQ4UQB8BhWr2lW
	 qwX3GBtzoXliDuhv11IzAITamjG9pGpcl4PudNxTWoi7pu+OtU3E1FX1aoYMeJ0d6eqiy
	 mzGNd6/O2q0md6gah8uD/2sddaJkoGXsFJxREeE3DL1K9Of4nGzzboJ7fItsDgJIS0Vvm
	 phRfpyJrhs+H3hxupC1+5dzyN7uO002DuzcTlpRcEMWW429TanxVu7lL+ffe/wVD2gp4x
	 BxsXvYXBFW+i/HrYZXljMlX2WaHIU8Lqq4ImLG7m9zJNc5fr9JhPWDMHa9KInyFBdjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fRIq24Jk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDSv5R3T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274D5606A333
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274D5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fRIq24Jk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDSv5R3T
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbD1o088712
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:57:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HeezdJnwXzET59dpI7q7eYzlaSRicGBRDjiZdsp5ZMQ=; b=fRIq24JkBpCvjWFm
	YYSAjp9LdKUEJl6/Sz5BmqMJAobSmW+vvrp8VqwIdDrHNHQagj81hfpiP0LTNAw2
	66eah2MN/HeHtZ9GCQXnytj9w84g3HME1xtA0pzbxcFVsNxClFA0HIRLVphyGAXo
	PPu/avSdfpQukn1g97HSrwrLNa22IbMDWR6wD5wlgIxnJfBsBmHZPamu8yI7LxKi
	cD2ly2NXU9sJPXEBmPgqnOlUfJobUWaRk39/2Leaj16p/XIw3H2z4U5FKqFm7CsZ
	ceGYCGGWGWsC6xuZ+EVqLaB7l2nFliHZ0N5kekBwkXvPnDpR7ol1IhAhzaUu2pqy
	acSqBg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2xuy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:57:53 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eac84f7b7so3642051cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429473; x=1798034273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HeezdJnwXzET59dpI7q7eYzlaSRicGBRDjiZdsp5ZMQ=;
        b=bDSv5R3T8ILdQX4NHziUeIcKkVSyc0DgUm88JKvhmKmDnt5+Lz0od97lB+H//PL+Sl
         OUeZnZCJtkM8dalYnf3jlWHnZkVPwzxsrUvNBSmJLegfvEqbR75DRP91EVvoSokIx4yp
         KgixFi3qqNBkUjBdSA6by0bqvjsxzXQpYi21I6VgmKTTPTOIC+jtAo4n9/7FNMW49hpE
         oR5bKTm3X0ZvP9OiEFh/8waF1QnQaZvbVv6uEJmc2t+wpwU/NZYndwj50i1kUrceU179
         jxjLQW8Q8DXwNSPGES3YReviionOq67FUGeUU4k/stR9lWNEy+omfeXQY4WL3LKQdMy8
         xQWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429473; x=1798034273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HeezdJnwXzET59dpI7q7eYzlaSRicGBRDjiZdsp5ZMQ=;
        b=BodLzPJlVT/pdLONZHiRYmm+2OnUbDDN5nM6ouD1XGksbKicyZm3VWkWkCo5NkK1/H
         M3PyVHPz5t7ET3rjnB/x0mw+EbLHF4bLMDhB8lYGrL0aBgWDCatysGaIKxf89yogJPIH
         1McO0Q8wIiZ2iwp8xPQInp26zR+c8tyzgwcDroYAwzQ5prv9VmPpT4bwKmLIWJPQMYRh
         irv1KinSTZZ3REpGCQNtwaqr9digZggU9w9F34qWNBOZX4mN4q8FVQCtlt17qymRZ2Ec
         QWLqeJsbZ8EwJiGgKvlQO2V5aIm3ckcERxIy5tSHy+7PFPrc+eNKSBDk5t22YZK05L7G
         wKHA==
X-Forwarded-Encrypted: i=1; AL+hErHFIS5e8ytkyMlxg2s7zmK2tsKcEC6o0LdOTW2k/ThMFldqjkO94rvEf+MwMM1oXJxVKQG6szbBj4oZyfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkGliStIANKtKEaNGrc/ljXPWPV7i9i+FkDRivTsbyiupeBkNT
	Rz107iCfbUR89OoYSHP7wYiQ6xc3HNI56wGtDeQjP7DeMGdSdm85iNh3uFt4k9h/bDS1IsK7ocZ
	SvfgXzMYZ6OJhQZjS2zNHJvw4kMRlfdRFSCidYuiiVBSxozN9CqrPZzcQXyi96DgG6o4=
X-Gm-Gg: AZFdTZdZIw28FYCczX5yzwERgIlccFmRZdjsEKkb6YqnchZ2mrCSFxMaPj/QZqr3Z7/
	NVq0j7HrE2BfMeP8QLHdARW0EvXILX+hFdpWvaQ0UkgoQIZH0uvm0RHBMUQuAgNNbljeunKHy2q
	Nz7/rL8qT2OoZ/f4a6fLJHVErLrQpLsgUehYTumS1xhS0IcGe5i9NZPdpSzKhALNGLF/XEQ/Z8+
	3OgMahpt6+KcuyXPNwfmWRAF4i7zH/0ElJeJXwrHrcUn0Cf1G/ahWjbZyc25sRVoDCG7zdDdIwu
	XNMXjgOBsoJSghZt1vOYOzbFx13O/tmTZG4vltZ1xjY1HE7JO/D+wci04SszzvEb2GFRMAPZZ03
	8K0RBzPVuSvPLbBAf33SLSpb7nKk+wMnsUNjST2ovc0xVGOu34KIxjl9sYPh4GFi7HXoSPu5fos
	ejcDYg3w==
X-Received: by 2002:a05:622a:a70c:b0:560:4026:fa88 with SMTP id d75a77b69052e-5604026fc5fmr40975361cf.2.1797429473318;
        Wed, 16 Dec 2026 05:57:53 -0800 (PST)
X-Received: by 2002:a05:622a:a70c:b0:560:4026:fa88 with SMTP id d75a77b69052e-5604026fc5fmr40974851cf.2.1797429472668;
        Wed, 16 Dec 2026 05:57:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbdecdsm6637771fa.13.2026.12.16.05.57.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:57:51 -0800 (PST)
Message-ID: <3841e10c-1b35-49e0-be4b-68434cc89388@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:57:48 +0100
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
Subject: Re: [PATCH v4 2/3] arm64: dts: qcom: talos: Add Talos Lyra EVK SoM
 platform
To: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>,
        Monish Chunara <quic_mchunara@quicinc.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
        Sayali Lokhande <sayalil@qti.qualcomm.com>,
        Nirmesh Kumar Singh <nirmesh.singh@oss.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com>
 <20261125-talos-lyra-evk-v2-v4-2-73d768714a5a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-talos-lyra-evk-v2-v4-2-73d768714a5a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2298e1 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=HWVk1jCwTgMCda712zMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: SE9u8KD5Cej9Iap063TF8Wqq_iVKOfSW
X-Proofpoint-GUID: SE9u8KD5Cej9Iap063TF8Wqq_iVKOfSW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX5Db8sEBOZb5h
 ovvzYh4Y3DhqzJ9L+Ea3wZTcs49RE3xCI3VTXipmG6y2AOxJvYTnl6UR1e26AHaHx+JBZk2gKDS
 vmkkAlZHMYxq4CniAUd7cjE0gZNo9pI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX4YxzNp17MM7f
 ZE8ETaMliSRPjcb7zQVBh5T2agNBWvX3Rabs16F9xBkavnbX4gZyJCrj9emr700zPf9qMgy3igg
 4K9JA45lqf6ALL2nsWC7kFLkjYyZsCGSZVHlbJCki72sxMnUFgSR+ZgW2BCVzWzeDHcg/zxBc4k
 fnt3V1ICl7cbmajIKFze1N4TdsrSOFeh1ubEQdowteZ76r+dKL7QlIitwuKWYiQy5h7RlC8D5ST
 +2xbMlaf1QYf3Kxveg5NvXozd3g8/78WqwuTzvL/l+XsrjSMON+aMNPdYnRyK39/cYvFqCPBS4V
 pxNpaSi3T0uuzERJE29g2n0LXRijToh/0AmAGhFI0mANVO4hfEb7oWkkQpieqB+Pqjo40R8c/Gu
 KyAx0Ah/GMvLtzxFIB8iJoS9/BDApI+mtw1OduV8RFHhxC6e001+lb24jOQkjPbBtyJTjqyZfyM
 kiRrTAFLH3ae8C7wdWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

On 11/25/26 8:12 AM, Ruchira Revdekar wrote:
> From: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
> 
> Introduce the device tree for the QCS615-based Talos Lyra EVK SoM.
> Lyra EVK SoM is a compact compute module integrating the QCS615 SoC,
> PMIC, and essential connectivity, designed to mount on carrier boards.
> 
> The initial SoM device tree includes basic support for:
> 
> - CPU and memory
> - PMIC and board-level regulators
> - UFS and SD card storage
> - QUPv3 (I2C/SPI/UART) instances
> - ADSP/CDSP remoteprocs
> - GPU
> - QSPI SPI-NOR flash
> - EEPROM (atmel,24c256) with nvmem-layout on i2c5
> 
> Co-developed-by: Monish Chunara <quic_mchunara@quicinc.com>
> Signed-off-by: Monish Chunara <quic_mchunara@quicinc.com>
> Co-developed-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> Co-developed-by: Sayali Lokhande <sayalil@qti.qualcomm.com>
> Signed-off-by: Sayali Lokhande <sayalil@qti.qualcomm.com>
> Tested-by: Nirmesh Kumar Singh <nirmesh.singh@oss.qualcomm.com>
> Signed-off-by: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
> Signed-off-by: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
