Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885614;
	b=xEX2plMXBFKSzjMVxBqx7BOvO5UVqVI/TCkbXNI0VFjeyVx+1LOicFtag4bU3cigY8Dp
	 olYJ7d1kF0IjXfsZ2eP2Fz3gNPReH7zR2dzL+4wE9l1mcwaUSZJsEz0yY5O+Irg9Q9cfK
	 Nkg0GmWkd2GOVAQLFIKZfE9ZxJTYKtj2OT/X/ppPEAQjGtvVuYCQ6wpZ6aCo1eeE+PMOa
	 RYyLmS/Y8s76Lz81rF3PlIJY+jqAR0JR9TcdbS+lFh4htFDlTMVeBDjFbXg9jeZzh6kIe
	 zJZhhirsoimyUt5YFhuYLLFA4FpDssBola1waCPAip8Y9DrUTLrdpn2XbQogGoC4ZyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885614;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=;
	b=e0lRf7nlliz0lVr/1UKPzr2o/VsdNMErtCz39o5Ij3gzZJn5Zxe7FMjbA5SPtEqDyREH
	 irIOGpUEYYwcEOP0xuAge58PsRflaRWNa5HVSP6E7R61SnRJ/SSTVOEkE2sLN8/l8qvKN
	 RjeuYoxe/1AJVvSIoEMHjQlmgaG3hdzIqYczXVCv3/9K9USVdsEvxDNp8ZdmfSLILzJ4d
	 ZFm5V9H2FE7lQeuslV/bfNSAoYtq3sSQvYXkRv75MDMvB51DmjJuLl5JvS5oZqVKyU3py
	 g5MeXzSKfrRQ99ZWgKc6/YFNCcqOcCcFBwDF5oisHgL81Fi/ybr3oQo9VHL3K8Jdc6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LLoJUViU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZbzJOOpv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F19606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F19606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LLoJUViU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZbzJOOpv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2mWab008294
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:53:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=; b=LLoJUViUsdeTADAX
	vUrFB2B+HPQCIVWsdPtyYRw4AARBRlo/KLInvNau3Q6jH0Z9f82VHWXaDRS0DxjO
	UZl2hx0TFSN+Ukp3qzCtdG3iWYhGoTRIjjo69ZOXtD9wzqIwhd9Z/ur1Gstdydtt
	auNhaNQXF4QiYaPW3f7iRwvjdPSq7IZYX8XY5poQX2KjO9NDeEepIEYELef/3EAd
	mjI8cUHrR+OIEwV+fquh3wapAHaLWU7QHgwdlCX3KoyGRGmhzblp7oP5pvrgIcMr
	K97kn8ts+8PNLburs5JtUyKZ59dKLBQjgfVw8UdKrqcLjQconOu1jfKD3pI2n7oY
	5U5V9w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg029fa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:53:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so22716135ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796885612; x=1797490412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=;
        b=ZbzJOOpvPH2LhtH/aqVmBMOY1s0BeRQTEXiA/yRI8WZzT5ydyL8qrR2v76O7ab+jJY
         ExE+U7f5jUBf60//rVLrt3XEz0+fIpphC3M2D0BB+5+XPQWAQY61sjpgx730nJT7noqN
         ypnoKCMZ/NjIZqJMWB3j2aXgi/tsS8dm0+rknoMbwV4w+Q4wIebuy7LVw1qM5ahlaNiC
         sZ2A5yNGKr3dq0NgRmKGlKXu6QZSRR6jdKCn5TyfInD8uyIstFi8lliu1NUHgMfA7GUE
         4etAO06OYGxmsWkKA5x//bA878/TVXkMGAS+TScp2kBFDYEEOCwDUrvj+TjK2XtsSCSx
         hxnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885612; x=1797490412;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=;
        b=ilP7fcjQUR6MXHYpecWrYQDc4QL0ArEuNoAHHbLYLJfW2GqF2QQb1PInkMx+8DINv3
         zDE0hUkxBksSKWMJR5lCSp/ek4DeeElUxWePCYfp/h61xrhWsml0zMHYKDD8OfWM06SC
         9c/+8wdO0oJ/9czvvRpunW5HL+MTUjP9Mf5+AAjkSLG5OoH6838pCampsPtG7b/EBsG3
         2V8oFjqpQ34wZCTLE8wYc18XSwmXbsJTexy/8084ViitGE+k6PT1jqpsNBbZz6OUsRZ+
         RxuBcp0hK+vJkM/i9vWq319XJ6O7o7Ly5Cl5fjogf8tG7Dk2mfadir4Yi20DU+M2/n8J
         5+Ig==
X-Forwarded-Encrypted: i=1; AL+hErHFEkZ1u0tVGJ5HqtklqxymqLY+t2wdGd6taUIIQ39qYVB2gAQYddKzr8RVWGmLe1KlowlREFQuVZj5GME=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrlYsFfJXhzl/wBkEgFHkQhOzb7zJtFlPc3AqJkBUFyB8WX/mk
	3YvHry8/6zt1AzJ4NYWjLTkv//OpPzbmbwhbae0Lp0VI13NKXm2APze+aOaKcrXPWBpD+/SlMGq
	G9Aqqz3LTOfgecxK+MJPfo6YLbPVPtLleHP4tFvpa4KOiSuu3eaupYoTvK2zIikxZew==
X-Gm-Gg: AZFdTZeqAoAB1YOua3d1np6gK17F5bsSu6mrvaggyqfDuYjkiYL39hn3/NUWaeSjV+B
	2RjZoMUPOrT94G1nw3fEBf/WChKfkpKAvMBEyW6vnrMtzQtUD+fhB2xpo4ptaza6Iow6ILt2toL
	NfgWdlny3bCS/Yiw2qLqTXL5gx1q/rkFUJfshBMEHjz4xXJqylbhoAj7vyxIv3Ln251H+6At08p
	w/DBkBCMDpaRXdDs/ENSeC/6Q/ZqgnIaFVnKRn86+s3t5JEMYcTqGdlJC/kCmYfPCbnE7gN+1FN
	KulzqXASfdzGkDg7igGAxyOwG9O0asmWn8vWMu1vM+JrsZh5P/ohP2BA0mfs5rIjiy/CoOgIUSk
	gtIfaVRjngR+EICE0a1/U7fp9ky8OMLv746jb+glxYlh/FHuvf7ZAwgS4wmyXhCmBlHcv4mVaCl
	suV9Q=
X-Received: by 2002:a17:902:f642:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f42c3ebba4mr49159425ad.18.1796885611552;
        Wed, 09 Dec 2026 22:53:31 -0800 (PST)
X-Received: by 2002:a17:902:f642:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f42c3ebba4mr49159075ad.18.1796885611054;
        Wed, 09 Dec 2026 22:53:31 -0800 (PST)
Received: from [10.218.24.172] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c33199esm32610165ad.7.2026.12.09.22.53.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:53:30 -0800 (PST)
Message-ID: <3e69ddec-b96f-4c3d-b299-c92bfc1bb645@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:23:23 +0530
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: add Monaco Draco AC SoM
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
 <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
Content-Language: en-US
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
In-Reply-To: <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 3FEChtUXnSKw7AkcmsnPeBoK4Xz8by8Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX9RfUD3LelNzN
 uIq1oH9PP9YvSM4i7cV182ZxIGSDIXXqNzD5gMmzpUPx1yYWfHmDmWcLi/iKgbbNVcU/T3YMGpd
 LGxhimMM1uT0e83JLCfZqdbNGp+iIUymtAo0zHMod2G2df9I+DsWCeYEl+AtvctLVAL3+uKQ1rL
 7/Q5avQU7G3VTn+9Hvr5JZwRzFsrSea8TNOkrBp8qRaeQBfpqYL65teCBrC4YtpecFxJPnhkX6s
 YIG7Lt/2y2o2tCCF+PPl/c0QIlWGXPQMinEBX4L93veBVWI5a+QB5AR6bUzkDH+qge0MlBUIfRJ
 z7swRhSW1OQJGdC8jwaZNAHHagGlZWLr5VUKaAesMRPo8xr4TVIIzJsDvbophKMy86+3P6s1D5r
 4zPCTe560mwYai3wli8Nz7z8l6o5nruRAvB0yvOo/X0RSJtUIkaXuGEr++MTeKU+kq5AcUHgeVb
 ZtMFkThZOfRrS5oWGXQ==
X-Proofpoint-ORIG-GUID: 3FEChtUXnSKw7AkcmsnPeBoK4Xz8by8Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX9Elxzv6q+shm
 LfTK1QcnqR/66wnJbg1Uj0hCvgEhHMKirE8/J+XucNini+VqTEEgkLE84fTqOq4JRk70piNqWJs
 kx8gRwGSB59KwxYHXxmBz6dJAQ0VZd0=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a4c6d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=u3qdr05LTWe_eKFuegAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100027

Hi Konrad,

On 03-12-2026 05:55 pm, Konrad Dybcio wrote:
> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>> Introduce the device tree for the QCS8300-based Monaco Draco AC
>> SoM. The Monaco Draco AC SoM is a compact compute module integrating
>> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
>> 623 GPU, USB and UART interfaces, designed to mount on carrier
>> boards.
>>
>> The initial SoM device tree includes basic support for:
>>
>>   - RPMH regulators for two PMM8654AU PMICs
>>   - QUP firmware paths (qupv3_id_0/1)
>>   - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>>   - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>>   - eMMC storage
>>   - UFS storage
>>   - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>>     with HS PHY
> 
> Why does the SoM DTSI limit the mode to peripheral? And what happened
> to USB0?

Thanks for the review.

There's no usb_0 on this SoC. QCS8300 instantiates only two DWC3
controllers — usb_1 (usb@a600000, SuperSpeed-capable) and usb_2
(usb@a400000, high-speed only) — both defined in the SoC dtsi
(monaco.dtsi), with the numbering starting at 1 as on the existing
qcs8300 SoC DTSI. "USB1 and USB2" therefore covers both
controllers the SoC exposes, nothing was dropped.


Thanks
Faruque Asnari


