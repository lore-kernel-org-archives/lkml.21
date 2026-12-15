Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345745;
	b=K9id1Fo96DJh0bYS5E6zQsWd64WfFfKwd/zREDCL4S4A7g+w0H0kavlrluaK84311VUT
	 HlMd9wAO3VrZgceDDzjGtcWA/uCP+ERTJeU3q6cjlstcW6jUcztWLMhQ0skPwD4E3wU89
	 LWNNUjHi3MEFNsk2e07V/rqEe/3VwU0gQ8EWFtUJpZEjaakXiY9KVubKZ0XcuZlB2QHPq
	 bQq8tjIK0twz9Cw6stsGA9NR/1BYDf3RBdzuzmIOSh/zlpKPO1vG9afUL8BCS9e1FOCAu
	 mF5CRh76df0WR4NoX8q4wysky1U/xv1/aRlf+2O3zo6FDC5sZOGsZEXwX99HEIMnmaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=;
	b=y77aLInLNAt/tAPYdCDTGOzGLsjVPF+gZmZ8AcFxKppQ/yivb/zT1BID1tOh9Tgv7+Bp
	 B85rBAJ+/d3UvnzBlFKb1xJ68WKe5VlRe5/v8S8bEG9jbJuJNUSy/bkWZnET0gF2d+kL8
	 kSPMgBY4czEo3Ubrv+DPdYdGvzuRaZ/SUzebw/NZn4nR4iXGfL0o7tpcrTGRZ+2Y8NgQL
	 10ADTiAZUznURKH1cUIsJG2qq90mLG3/xGLPypaDUEkXIB62Ujtzg8Go7B0a/mcZTy6xB
	 cFL8TtOVc1vY5VXp4NGGj61BY6mZajZgI0QQNg77R/79H+1DgvnBkoYy6YTCz+xwHqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7+H6g2Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jtlYPrUF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2C0606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E2C0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7+H6g2Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jtlYPrUF
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1G2w2602952
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:42:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=; b=B7+H6g2YHiMfwNSn
	JK8j4T++Ms8UtKUq/WyVGdslGejB+P1rCXEF5NSd9xbKPZtgZmSmxpPGEUYH51yG
	H3GeEKwA2HJL+JCLrJY59zmsCmRp3k4DVKraNmUC7WhCglP6f26VEjchw6kruBvJ
	E52yhp4QYtvM3tlMZocDhdxUowT/dJ8U0cm24DvAsnZo1fOqiE5eIFQStgeS4UwZ
	0rcNX229IMf50mdGNxdOTYbN9gLo/9Kf8UpYcP67j0Pe+sQ9IQ3EPOGYx6K6paeA
	pPmf+fsKFcgAzLxg6NUd+R+kZ8Bm6Wulru/F0Vx3DTZgoQFvTYCPm8z4Dp+p+pm7
	lPuHAQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma229k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:42:22 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99077a0be0bso142105241.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345742; x=1797950542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=;
        b=jtlYPrUFKR0h6WFktcgMkGc/sW/xl0WlQLmGz7dVNLx2ihqXDtgxNnG8LEaq+8TFqH
         y8YZjEXCoTjzeyNggDMougukT51438h0Jb5qIyh3bzpOKaAqyfwIE5osR9ZOs7LX9Orh
         S5PV7S+A40gIC2k3aAppB2VIGZCN12rOy+LChz6RWNUuG2VMlVnjkn28iQAOCGZzt734
         7SRMygHBBtp4n/wpKCA5NA9F3Dg4yFEZiuk1Ch39R6YX9j9e3VMuo8GvI77rv+pWPUAk
         JJDhgDtpJLJwO4QZJHpCH8ueAJ2bgAfcidGalR6xyACdKbkty8w0MNtG7LraIGUkUDZz
         Wtrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345742; x=1797950542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=;
        b=tzdJLpOdkX/ki5Zcj+iC6alLFSV+gtPVMhzUC+xtU/ApndP9NI86VnwucRV6O6KBwm
         o0nYfGJmiIJs56w9ZzBr14qQtmWlAJ6kJEGRtWexuKQa8YtW51es/MMI7oKy1ib0i5Fs
         ZFaf+wruj9/5wnYPNoK60zL/+PQMFQ7Nsza5R4i7adKg3K9i9HpTBgQ9/HWqbRmiwPl0
         xlGijspgjVyyGW39Qbll2NMPFRh8wa1C8gJveoLyhZLu5qw7Rr8aqrnaVLIr0etL5Hkk
         6+CJM3VHNbFBNJhHl29HOLwKwAmiLfCotRBwgHLz0pr/dxH476yKMDD5fX7UKC7cPbyE
         gVIg==
X-Forwarded-Encrypted: i=1; AL+hErGCF/N3D5REywhTVhIMsqOgHnPjiFvMYWN1cw9axvd7u8Q/qopgc+50NhDtdpmDGy4KHyVw3wge7QXt/3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDPmU7bsTq05eRCkxQlo1vEw0BoFu01FDRlakH+VzxH6g8FUyd
	SQtvbyYpg1EAJxVV0JZdzveaE+D1FK8DVpMWmm4ScmOa2l4e1pOKdf38jNVLXxRtvSQOevBPXsT
	JhBzcG0prDJMwXyzDZ6p+JPKj7l4oRz/wkJW7YHGwXHwAHwNdjwawlWrFxADcqYX5l7U=
X-Gm-Gg: AZFdTZeI8D3IByiAAY+/PKVm+1ORGvY7T9APYRJfgiLebrkW4X84Gz/iticKn5VrjSa
	38C9MPMkAUhpkGbrmLxlh5dOTC5We4b48WyigcqVcE84Rd7GGpWCBF0esLPgJE4La7NxrpRw2A3
	AUbHe+w/IPlBhUqhULTe+9T9Zi0FoksgwX99hVO/5wrONEFopV5ZMxDb0pTeK2VhdGjUIVFRtXC
	sSGSXC3ZpKmkvR6qEG3E7/5VNY6hAp7ejw1TYTZS8rXoiM+Bim+i9MCLlB/LJ6RPPAXF4ANJV/S
	vE6ci0KsV6LfAfo/C9ccrz1p/Ff5D5SftBy41IiWYOQpYQvMvrxMQwI82i0ZwmKovGl/YDtfhhv
	cUoLdKxPMWhUD/Ijsfgmz7to4MCKlvaRwv/Sf2wS/W6rwyQzwcbeCt9gvwHsFW5oqEXtCO14B9w
	Ne1Zk0qb0OkGxlEFwrjoBauoDfMVFNJ5Zwd/8=
X-Received: by 2002:a05:6102:390a:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7db8e1889f3mr4462500137.10.1797345742170;
        Tue, 15 Dec 2026 06:42:22 -0800 (PST)
X-Received: by 2002:a05:6102:390a:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7db8e1889f3mr4462484137.10.1797345741674;
        Tue, 15 Dec 2026 06:42:21 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59f5sm3897593f8f.29.2026.12.15.06.42.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:42:21 -0800 (PST)
Message-ID: <152f0fb3-817a-4498-aff2-3a5594117d9e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:42:20 +0100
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
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX7zOksA2B/M0C
 nTb1DMAtxExUDr1S9le8DxZSPuqNzJQ/QytBuXlhsbtaO2bVdxIBtXNY5KVPezfkyMrUYex9eJF
 JGr90pCMQAkc+aLISErX07yUivW8PX8=
X-Proofpoint-GUID: ofwnbMMgeXlzDfimLsh6RKz-PKcjCBS0
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2151cf cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PRzqslDV_4ahnDttGUIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX2IHadecGC/+O
 3rGflrZlHBs9tYQf+7Og/O1xrB1pZWZ6WZO4i6rPobxwk8Ol++nKEeOdRgZGy6yJPRi9wBOuK85
 D/wT0cMAVVPz0+OB06HnXynmAeigOWBbbnw7EzADSjwfL5xTbswk2dEwVb9W/xl992K3Vbw359u
 kHuH64vZUh4x8e07gP3c7LFWS7zc8E5b0OIELVYdVHO7+QDuW9iBxOfXMDBBInW5bZlZi9BRUd1
 9ZVr+GGksgjqqjJBDlWxSEyJvIvLLXNMz/xQBaEkggQACXbiQx7CV1iMrKyuO0H73O0gQYft2jX
 XFAyp8Ba4d5D382dt3PSbctBUABX0MLzSTmNHY/1mAQeOSM+w95p/8qB8diFZ8Q0yRXys23UFtw
 mNdt3Mela35XsKF3xyjMvPvg/uEy3yFQVabvTlh64FXoyBzf/5hjEONbVOX7h81FKW8PXqRMWqP
 dTWFW4OxXTGJlji4vpg==
X-Proofpoint-ORIG-GUID: ofwnbMMgeXlzDfimLsh6RKz-PKcjCBS0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150058



Le 11/12/2026 à 15:18, Manaf Meethalavalappu Pallikunhi a écrit :
> This patch series introduces support for Qualcomm's SPEL (SoC Power
> and Electrical Limits) hardware, which provides power monitoring and
> limiting capabilities for various power domains in Qualcomm SoCs.
> 
> The SPEL hardware enables:
> - Real-time energy consumption monitoring across multiple power domains
> - Hardware-enforced power limits with configurable time windows
> - Support for up to 4 power limits (PL1-PL4) per domain
> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
> 
> The driver integrates with the Linux powercap framework, exposing SPEL
> capabilities through standard sysfs interfaces. This allows userspace
> applications and thermal management daemons to monitor energy consumption
> and configure power limits for optimal power/performance balance.
> 
> This series is based on top of the powercap hierarchy patchset [1], which
> is already part of linux-next.
> 
> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> ---
Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
