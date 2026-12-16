Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420451;
	b=LT6L3Ilb5aDCPbUaLXhErwPjW3qr9t+QAyf97D5t9ktmPlMKcE27GYrxOeQpW3W9H+nD
	 WBJa1TPmRnZZbZMhY0+SxGPs7zdSjKD/IY+nCguoTx/TIsTFk8jPsU1mngXJkw5pWFUd4
	 2RLohpu0HGQ0dUh1PyW0phtwOeb4GdP6zoOLCGsg7uB8AY5+5rqRXrj1MpV06TmVIgXLp
	 PO3Ij38eU/DGw6Et5ZumkRko4NymTZa36oOI7+7TpzgkyzYEtXTgn2jIcJC0gcwpD0/aQ
	 FDpruQvSWZqehl/YZeBQBCxubYuEz9THAsmz4aH6qnjFgvwcSvjIsTGxYPPWB0tpYwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VOMtFNkGDqFKkFeNdTpeZ+LU2uDUeZwdTIVI8/ILkTU=;
	b=tK6eft8iEE2TIhv4pTJYh+GVX2SMJc6cCvmmZuNJF3qXOiBuqYmhC/i/yaHH6n/qSEr8
	 q8+8f8H8WzyGKTLo/aYK0j9trKAxEmVV67g4n8psl4wx7Nef/eTKbIVXcupS3OuocFAJh
	 PsQPV3lXYv9QdLf+kBjZBhFke5DnFGcPnkh8m1DngEJuwWaPxkxKp26YMVD9iZPEp0KQM
	 4A2LI1XYg2C6mSs7sLlFOmtm/45Cs/gHwTuq5RBdz4tUuPHsVxxxhk/jgUqy9G/bBWVIS
	 F9wY/YP12EM6HKna7UeQd0OuR9G66U9RhwuAsuy7gF/F0qcE1/ff3H5fDsOKy1IJ/1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b4S5F3UI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UWgg/17h";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878B1606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878B1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b4S5F3UI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UWgg/17h
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGB2tSs1372689
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:27:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VOMtFNkGDqFKkFeNdTpeZ+LU2uDUeZwdTIVI8/ILkTU=; b=b4S5F3UICSnmi9Hg
	hRGtG4N8zJz8mDLkGlJgTgZYh9w5zzepzIGcvm4Ve9k+QLSk9bKBPS1fHfrluObo
	CbDK7LjoBP2ru2XwZPeEu8G9WzzVG5DQgTX4cGyIxO7URhszUyMcA8n1UmBBxoKX
	T7f3RJGYefRVPAHDjCKwYVZChXaO6hr12ZIGsFPH/0eRelDnPHScY8V/T7ihZ1qW
	BocEQmwN5LGha5EEOd1b+CRy9C5bFSAKJQpRyzeGvKbRMURPi/IqJrQCKRKKunMj
	mMIsjEpp8mybMeeDb028OuXyxN2B/LqvLYJ++rFGjCqeTI4q+TJrMx5ru79t1mVy
	8Gk7Tg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse703gu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:27:29 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso2548591cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420449; x=1798025249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VOMtFNkGDqFKkFeNdTpeZ+LU2uDUeZwdTIVI8/ILkTU=;
        b=UWgg/17hu1KcTA/XyTYwx3J/RgKh9MScXUdmpl6Zvjcsy9bc7pxZsrrVMi3a3EHQ0l
         5X3yGBPg034D7T7M1bna0YkLKEtH46u+ISR1u5AAjfdDgYsPgE60duG0GUOG13WRNcAS
         RrB3vUQo2O6SNdk25sR7WLmznjYaXbOm/0SRo8IbO/eUMg4HWQjFLoCRj6vv9SJy7yOr
         7NHz2OvDGz2nGajSiDO7vNV5Kc2rp49HHh9SkB7xRR+9EDkMlro323JEQ8Yj2OqFlv5K
         RkqaAN31ZkaYeIyzepYzL9RmCpjwKZpeNjSNWh2E/cr1OhlT4zt4armyNyy2WZ7i2X5P
         U0LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420449; x=1798025249;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VOMtFNkGDqFKkFeNdTpeZ+LU2uDUeZwdTIVI8/ILkTU=;
        b=iHlTb988fcELN52c/d6LQ+5HE+EpVG45i+kcOUk9tySdD98PKiiSIYJ7avnZtTXvtr
         O5EsHtZnQWPzs15lwOEgSDv4/L0M555zYgTKIz/mmywxxKqa7ceONRFt5TKiVQvPIF0U
         0a8OdOjBWd5OQnJaDeQjgq4Od1ocBUm+iiMknuiZoEt7Wdf6eMV5+prRkbME26Wfeh5G
         j7+Max4ttwjIj0rY0yMaG8Bg/ozNyub+lIuASIhU+MEM3i/mUkQTs+JONpO4mx+GKZS2
         1F0LeydalSpG3rC2wkSp4q+ykTz6T81SgL9FT7umfRKf8ucGmRkU99hAffURoqUYyTjb
         k/rw==
X-Forwarded-Encrypted: i=1; AL+hErGANgNNkJ1dszn6CGWKCFChOSjDeYj0aOOJ0Dzg7YYaRuz29uTjpKOn/J1PUiNDYvEjUUsU0V6FB3lv3Ck=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0jv049BmT6MuUl1jK53cCywwJ8AFOb7O/cBs/k7GrGTSPmKXn
	qr1S15sOaO7lfV22xdHpmOPoaVif0EDmOOnKc/T/ImecS81Tet4ldIANsM6s36CkIRcOIApZB2a
	Al9JusT8GQbVoIuEXuBJBr2x7S9M2qRYPymixmwLIcbjwj4jcGmrzG84E7g5qjEz1Ky8=
X-Gm-Gg: AZFdTZd957hFBMLa88z7q8gsuFtogEqknuHYBw09KfC4Wn7wJ8NdI1k7z3Xb6C7cePL
	VE59J/mOuNWnHhF5pHKXGEcnKU3Ezi3yVgq8r7j+EiscybcKqQWcdUET1PQw9VmYM+GymTykZoi
	qnIBrTl/cK0LJUzK2Wr/nAfBH32KVWGkSE5yQhU4aWpgTx+YFOeTQ/GIYGSypDjXE8KmeyL2LaV
	m/9oyo/YjfUcKDuEtbJEw2BppoLUk+TYsWW6Smeua2hMIBJryuDodXs1Vn2GkFJKl0jhWpZoy5C
	TbFNspqOQnJuyIL7W0w/FaVkb/X7GOLbCYOdIjy4/TmT/o8vgSpVQyfc+KRPLRklAECj86ItDB7
	CRBhs9RbYt2goNsceyS/rvlm5Et9LeRah1s5QDkt9iiT3hoZ/7JP22/kAOcA/VSo046hX9MerAz
	beGiKOuA==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44648881cf.0.1797420448550;
        Wed, 16 Dec 2026 03:27:28 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44648501cf.0.1797420448043;
        Wed, 16 Dec 2026 03:27:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm69791866b.49.2026.12.16.03.27.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:27:27 -0800 (PST)
Message-ID: <558d9c02-cf61-466a-be4a-604fe1d5b341@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:27:24 +0100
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
Subject: Re: [PATCH v2 7/7] arm64: dts: qcom: ideacentre-mini: Fix the usb_mp
 port 1 repeater address
To: jens.glathe@oldschoolsolutions.biz,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-7-83980f537640@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-7-83980f537640@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXweFmLlISYZYb
 WbTBQdngsBoSUA7rxYRwxUw+YnBDW2Iko6PNRryVK3c58EGWrdciFR23pU4hgbYUwU4ksrnJffb
 vT0+5hHWd1QJM3UlQoYXXWjzJAsKsOw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX4E8J6dZrPeKc
 XYMBpQdFAYEY0x3fWkAeA5hAg0ZG6pa27Nb3kUYtwvqEdizBaF3p0VaQf3dUgZmTO2vhdjkqZ+c
 jsUdRGXjUpZzU/G+DMalc2WEgafBTZ/j6Wwe9gO7SszqRpDR0ViDejVxiiD0s5cEVR/fRqrCI0G
 A1RU/qQxWFRwROebZbJjgJkFZBcD990nJPbqEIwGa0RWnpJ3YOWX1BgH3qd22C193kajjOzOF8N
 bBYqjtQkcw1bTMKdrULSA5Xxa6wuwKKD+JfbpH7xPOnhcj0bhvyexaixt+GiZDvtoiqSjMflJSb
 kFgxmyLcqZeKUU4oy/hMr/Xscr0LCn9juGKs/p7hXsxNEz5PsLa/ghJR3eZYPDPMSndrODZzRc/
 a2jJYEZkrRlndPnVRGPfD6lJybERi/nr63Zxi1o4oqq5QvZoJLbClkQ9uZPW/mlhDgk9zFzVA6J
 Ari7vNGUznnYbKY7hxg==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b2275a1 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gxl3bz0cAAAA:8 a=rf8Uun5YVxYcdOyL4ZYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-ORIG-GUID: o6KAbGvrhTaJZtOtmAg7YfAaczVVj6YA
X-Proofpoint-GUID: o6KAbGvrhTaJZtOtmAg7YfAaczVVj6YA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> The PTN3222 eUSB2 repeater for usb_mp port 1 is at 0x4b on i2c5, not at
> 0x4f as the DT says. i2cdetect on the Purwa IdeaCentre Mini shows a
> PTN3222 at 0x4b and nothing at 0x4f (Linux i2c bus 1):
> 
>      0  1  2  3  4  5  6  7  8  9  a  b  c  d  e  f
> 40: -- -- -- -- -- -- -- UU -- -- -- 4b -- -- -- --
> 
> i2cdump of 0x47 (the other PTN3222, bound) and 0x4b is identical except
> for four registers, so 0x4b is a PTN3222 too.
> 
> Fix the address and the node name. Label, reset GPIO, pinctrl and the
> phys reference from usb_mp_hsphy1 stay as they were.
> 
> Tested on the Purwa IdeaCentre Mini 01Q8X10, Purwa (X1-26-100): the
> repeater binds (UU at 0x4b), and a USB stick on usb_mp port 1 enumerates
> and survives suspend/resume.

Did someone test this on the Hamoa one?

Konrad
