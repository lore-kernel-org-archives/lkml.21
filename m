Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365285;
	b=eF7zCNS+u7LGQ3BmZvue9wyG8VXPuyxx7HWDUmPJjqtKq2V81+gPE0YmYCpWpyJVbFjF
	 03MKQVMqr1R3X9wBNy4P7iVkwkhE6ZkLOCCvPPP31Ugbl1I+Ur80Ky/MvCAvq1iC9/MY0
	 vn7kU7ZDYC73BuaITY6kb9c8rSlWz82/4q03vSEerylXS42mCyXuPscW1hErHKxY4jv0k
	 j/JgBVtcWk1DY172/TwuJY5eYdXzG2bYcjo8fTQMnNtOrFnWuUzOfFf2SX2fqSxngMvsI
	 P6MuEybeddvnJmr2mEDfkSme8R/lZYBo2ZeQCKBe8yLompLMg/YN9b8WIqQpfKQEjJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WIQzwwKvGo6UION3uYfYECFs0hOeZ4M7ZXWQNbBU+u0=;
	b=mK44lLgW+FG/yCic9hFX8DcLKfJRdMEn7lJUGP9Kqs0M/cNty6PTL17zwMQ8rvmcfUF/
	 lGiPFStGDa9dSfUJ1bVh3e2NDsO7SKm9P/QSLTiNr2IVhfIqpoALwCNIAitE/NZqw92+O
	 dmQFXUh8H7YEgdiI1Q//BrfkgMAASVrMCppFEXOXUHsfjTIe/7exSQIBSr1RGW6oHEMR0
	 Td7Cc+0SwP0F57UkBZDPJacHucamhXOGmCdbxAChDZS6p6XebxCAqyJ6wcTrEhTolCwK3
	 ihFas5Elb+amlYsQEe4YWQ5+FKgd0N2YEh+ZcZyMITLjRzXY22ZZ8yhlzt+1be7R/1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="j8PFm/5C";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="RYCTvn/s";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D824606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D824606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8PFm/5C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RYCTvn/s
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwcIO1006558
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:08:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WIQzwwKvGo6UION3uYfYECFs0hOeZ4M7ZXWQNbBU+u0=; b=j8PFm/5C1icS1T/l
	LHSEoY9k4zc6tj+jtDQB0JE1JIBpj3La2/aq01pF0dR2GNIUKb+ECcTfCVtEQrzR
	qyj9KHlk7jryXBaHlTGBlZBXvwpR1rIzZmn676pqQrrWa8b9jDKh+sV9fBCTsAt4
	tRYQ3Nh/ibERWnYMj6dk0aKZo8zVozm+NdCx3SXemSQ49Sd2WjxQghf9H2IfDOfN
	UX6NDlT+fApqfeE9tDWZR0E8ZGk9CFvCfbFtg+zi1/I4nEemqpk4WtEL5Pz3spB2
	LxdLYYScxsvOG/l1o3rQbzfsdNy+qlyt+iqWx8KQGgQTn+HtLea/AnsnMFNdA7WB
	UtVTEw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgu91e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:08:04 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a489564e1so768503eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797365283; x=1797970083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WIQzwwKvGo6UION3uYfYECFs0hOeZ4M7ZXWQNbBU+u0=;
        b=RYCTvn/sEwJ5KyqkktVVh3aK/jqA24w5+fBuVt5WaEP07wTAWOvzkKFKYGQFrz5fHz
         8nwp4gKykMRAtdpddA4XV+WAd9KKkQ+l16G6lpuMpyQDI7UoCHFAevClEJs3Z11JwtgK
         UUvDMt9h+eLxqlZNkO1H/NWFgfiwFL2y/NlGy5Yv6jCcKj2gDH5N+zDoDnsXrbHVploH
         r9cUCgVKfcy4OJAThJFE/X9nHWDxDq3HyMjnrQn6RWxFLZP1W0xQy0J6NmOQYlxYxNCj
         rHK7P842WZy+504pVrwYrjJSGa7DkZWXheEW+LwZgfSSueU4AdmsfYzXrBh2Gv7zfDNA
         7s3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365283; x=1797970083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WIQzwwKvGo6UION3uYfYECFs0hOeZ4M7ZXWQNbBU+u0=;
        b=rDTBI4+9Kd90lv88HAIMhl0WcBM6cnWZcnF9PlTbqZEwQuiqAMxaWGSQZTTRxcfj7F
         fsoUyjiz6GYUG/YKAzdf5E9SHfs7j3QD7Ut7mbrgdgZbEeh6FzKuDNPYScHGoR6/dgbH
         xTxPfgVuq1efeBcGg9mpkOQFgPPOv9E0M4/Rh6jomnPNq53JW52JvV/IiPqGYCXiYatZ
         6P7IPle7abxhpPexaZIOlQdIZ0aiY9WvZkAKkYA5kld2Iii24L2dZiFoo0Ylp663g5vS
         tV2Obh0StGSjN5RxSZ5FacUlxPyywEVrgrcPyI86lJAd+jGMlwYaQZ4yHPPFLiEXgDKw
         AP9A==
X-Forwarded-Encrypted: i=1; AL+hErGRr2KUhsDQIz3Rs7PoK8V2yKV17GoYF5dpsPNthCjrl5OJRrbv4rECa5CTiMU037tSEZWPxshqJjObUn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8H3DwtiYEANwo8of9r36bzXfxpI5bxBVAkwxvrbkYj7wTDGiG
	JDLKRFZKcyPLSCAyUIYgNVv5Hs3UTtObWJ3o9c5i8zzHPSbf0dYJmNkfQMs6KVcI7HEfYiw4Pyi
	GBJjkufQX56e7SXT9FE9uLhAqLVnjX3bKTtM6wMqSQTXvydFB4urp5Qe0ipELW7h6A4w=
X-Gm-Gg: AZFdTZevi+SwyL3M2YAsyySt9JFUls/jkuHSYYeVBrI9yyA4LXESSJvy//mYS1jWjTJ
	WPqrobhDAPdw4PlSIwAjwHd4RRZ1bDX2bwtBi7Zd/L3MXA9mOGlqciPeXLO1bXSSyprVzwf8eMG
	imyiVw1aFiDxQ9J2JeIp1Tik/zfEF0h3DzWWjUTRpdgs1tk8xOunEYVZWwHtYZMLh5cMIWyZHq0
	TBKu2k2iUftIh2D7/Uvd/zhRrEQZ8EAYsO1PELWGoHdjMnPyxHfgcSRKNoLBNFTXQoZOrs4Frab
	8BlwPDUQc3CMT2C9EPH8XVz1uZEhlqzJyUDTuZMcpp5grI3FqyRety1Mb55QtXWMxLvBTHwrH7w
	Db02QG9WHKW97R9JJF6vO5y7FIWDhy6MrWZQyhdniQdEkzmJCMJGxpxi/afEywPBXi4GhH7CcBp
	hed1zU/puSxBNSb3s78pGq5qRAEVqIwiKvEIavmbc=
X-Received: by 2002:a05:693c:3942:b0:387:2c32:61eb with SMTP id 5a478bee46e88-38a5445d570mr529902eec.26.1797365282942;
        Tue, 15 Dec 2026 12:08:02 -0800 (PST)
X-Received: by 2002:a05:693c:3942:b0:387:2c32:61eb with SMTP id 5a478bee46e88-38a5445d570mr529853eec.26.1797365282291;
        Tue, 15 Dec 2026 12:08:02 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm7085508eec.22.2026.12.15.12.08.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:08:01 -0800 (PST)
Message-ID: <bd7bc438-aad2-4ad2-9339-7ec73edf1f46@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:08:00 -0800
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
Subject: Re: [PATCH 1/3] wifi: ath11k: validate hw_mode_id in
 ath11k_wmi_tlv_hw_mode_caps()
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208155518.34544-1-hujt25@mail2.sysu.edu.cn>
 <20261208155518.34544-2-hujt25@mail2.sysu.edu.cn>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261208155518.34544-2-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: u2ZXYvEftf2lS2U5U1Z1GsvobKWis7EF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX8/XB7EwWyroi
 h6V5ORq9iF2hq6P0eVChwtmqH3QBKv0XU2nZ3CELrpFs6SrsqK0pVB3XE6hwERPvlsIiMnsLA0c
 dlah6eS28uWLTKGS4/ouB5l3/whoQD0=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b219e24 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=l67plJcAO23U8pZ58dMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX1ZCYj76adiRZ
 rpyCEotZcyu8TNqlIepaw3fgZNE0YrMXCUBZpX6UNOsa6+b2yYPX/8ck6Wd+G6++QnX/lvJecGo
 IRju945yMnKPbVrvfTM/9VF1lRwf6I94+pqzu9Y3R5vfiWZEappa+/fUT7GUmQ7pNuC+Lvs+3ID
 9BHy6X6uOD4gJel8Aua9/ucWV71tgwnRjBdAvpTvZ+KhOKa5Xn+EA349b0VSbTjzsr0sc0k1Zqm
 oWSZrFt4/2fj1FnrhXHk8qKbEQmeuZLa2Ysh6wYPQpR+uixChjsmMbKq2in5IMqK2DT51K3d5dy
 RVsCVDQrqb2liHv5kBTgd76YCPDPv4vmxUzM+4n35Udp7tcYwnIwUoXxq+ladkyNcEmLHm9Biny
 pvD6krjtVuZl/G8u6WcMW91/aodAQqXN7/twdMzqwzTNCi30MwKDCo21HgLDClKQsFZX25Iz9ne
 emVAKufg70eNY95P0Jg==
X-Proofpoint-ORIG-GUID: u2ZXYvEftf2lS2U5U1Z1GsvobKWis7EF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150080

On 12/8/2026 7:55 AM, Juntao Hu wrote:
> In ath11k_wmi_tlv_hw_mode_caps(), the firmware-supplied u32 hw_mode_id
> from WMI_TAG_HW_MODE_CAPABILITIES is used directly to index the static
> ath11k_hw_mode_pri_map[] array (which has WMI_HOST_HW_MODE_MAX + 1
> entries) without bounds validation. A malformed or malicious
> WMI_SERVICE_READY_EXT_EVENTID event with hw_mode_id >=
> WMI_HOST_HW_MODE_MAX triggers an out-of-bounds read in softirq context
> and can panic the kernel. In addition, WMI_TAG_HW_MODE_CAPABILITIES has
> no minimum length policy, so a truncated TLV can cause an out-of-bounds
> read via container_of().
> 
> Validate the TLV payload length in ath11k_wmi_tlv_hw_mode_caps_parse()
> and skip entries with hw_mode_id >= WMI_HOST_HW_MODE_MAX in
> ath11k_wmi_tlv_hw_mode_caps() so unsupported future hardware modes do
> not break valid ones while out-of-bounds indexing is prevented.
> 
> Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
> Cc: stable@vger.kernel.org

neither of these tags are appropriate.
we trust signed firmware.
any host change to harden the interface with trusted firmware is just a
cleanup, not a stability issue.

dropping all your changes in this series
Resubmit as a standard cleanup if you wish

/jeff

