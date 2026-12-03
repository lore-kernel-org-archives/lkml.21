Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302637;
	b=G9JlefDKErOoA1/nIniziDJxoud3NGUo5ExppeBcrx2VWi/ct2Pq8l9UTA9rbHryJh2p
	 SYgj5kUe2PzCAEwhP1F3WcHVEZkDwAgm7UmLuiXiSFfsfx+innTufhBtks+BQVuptFF1g
	 RpsytkFzU5AY+MNnHz03ctkJCYxjnkIwkOnZFik6zjQ2zSVB3inu7BAZ2bvrOx8fa04Do
	 6mQQ+NwEjRIpncEjmsyixXFcbnG8aW11tnF/bM6fi2fkQgwI/ADMTLkAoByH4G3bonTD+
	 fdERcu8ngOy6S891TAtTGlEwlcBXNlLeuYIgdNd04eZREVGT6aXNDQEkya0KeJsrv6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UlNFp1/WRg8fBN34xljPblWJc9sUbGub1ldzf9yNVog=;
	b=TKlBb/yJuXp697WTy9dZBgB+guHybUUl0ClBaFjkRfnKhPIUuNZEruVXWELYXdZKUKxj
	 bKVfuAXr68opXVfBYvXf0wbpvuGUmxhvedSZ61n2r9bgIqapRAtQjeoyTV0OXAN2c7vRa
	 n7oKzcDDOOKUWthlxC0Q116mDoeumwQBOwdvgsdBcFurzKH1HS1WQcftNBjmbeX4JSUcD
	 7HAWfJoKK51qsJ9C9hcTP8/jZ0Cm4wmC0fjVuzsXv7+AQD9Geaaj0hIG+SLLggHYLxeMr
	 pCvDZRDX9KuvraB/USKRQjCz+0Cs63b4I8q7ixIp2aRF1TlGtzDLRK/zgsHy4Q+OKRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P7FCN+oT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4RIWp9l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F347606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F347606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P7FCN+oT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4RIWp9l
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGRls3073050
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 12:57:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UlNFp1/WRg8fBN34xljPblWJc9sUbGub1ldzf9yNVog=; b=P7FCN+oTfhlSnOY4
	YsLETY9MNgNLLpZ8D9zY7c5EZccY3tmO13Z/gev5v0gkhiopsmAseipIO8vBQ4ST
	XCPVEiyksWmWsddLkd26aj7uQQmOarlLMWOU80u1CbQnAIKC+lhjtouI9ooTDtzM
	fGWLYeOUfsnleyJECfGUgc7lAMVowqNsN15wa0KviBTYw4JLEACPrn05P4axSCmx
	wxUYCm0wUncefJ4rEdtYCpoMs8Tg0v7WRxaC35mKnQsxY12KGN6XISIqrbvziZCs
	hdjmSwQR+UbG5Z18OVGFJzlejWTrbIgWhiXVyaflp1bU4JeljmcPli54NVcHFE7q
	tQlFpQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41hgy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:57:16 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a39a014daso52398585a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796302636; x=1796907436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UlNFp1/WRg8fBN34xljPblWJc9sUbGub1ldzf9yNVog=;
        b=b4RIWp9lCS/df+LYeIjLLnNmbPRQYwoNR7Up2gdsBxJ2XUEDZRzMhjWCqKqPGdlvCw
         e7j4iY1yat88SiklJY3jQwNPvRBZlMfA20eQwow1/T7N7ck1c0AkNwdaBauvXvckdqfd
         xUZlYe+boCAxdSw9ixN7ZTbZ9OaHR1Jv7MoIhhNqtaKs+02ocL5U0fxm8F2xXfwQ2aI4
         PVvLHwXkWLCb3WfpIi3/1T4ygW3PgSDip22Oe4zkbMx7v4kfQ8rR1hbmpjoGwxU8QGSL
         4+dKLVNT/t73BMuP7UiF92ls6rFTJDujbTnPjBMveMVEde6SXPuR8YPZU4a40a0GVL1t
         uHuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302636; x=1796907436;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UlNFp1/WRg8fBN34xljPblWJc9sUbGub1ldzf9yNVog=;
        b=r5ZUW2jevDvP3XcAyqsqssU0FgMIL/UNPTeiItQxk485pKpvb8uILkElXReUOqOKCr
         61Qw/iezS9Kuexi1jULW43IyLsMQNSI4PpQ0O+gBgkJPOl2HXTFAvD+Fa4eBAYv1skEV
         zgLqRut0WfR2DJhbgNvJ+AlU3tNw432IZOnWNKbzBF6urHUXnmB2LWXZoSvOSmvwt2Ax
         8Db2zQbcu1I3x+nBUmnX57io0j7vvjHh/q7+4J3zcpqMUE43lgAbqvELrwT9hTOVPHoI
         24XTBTZvbbVgTigbharXbtyOi8hw3vACV+43ehnY+nsWqY429Q8tJSjZm2+DD3/SzMlT
         mrKQ==
X-Forwarded-Encrypted: i=1; AL+hErEpz1aJjPBjC+HMWK9o9U1hkIQY+KojRxemp6+lA5BdliDhZE5hp/Lb7weVWsCQlI7TuXkv5SefiUK2WbI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TQGUBvU5t/gobjXcizHSouOf8AwNJg8vVyuwlKUNgXCup12dP
	qFcB+ZC0bg2D3krvn4aOrBINtTBDvMwKVBSc+BiL+pLYyPMPQxYHnWNAvd67+d+JuLDEjRrsfQR
	MGB/Awz+ggGLWYsx6Y+/6n2G75Mo9HP4F+2rM/zvqVkNRw85QcDzc8kP1qvZW/S0Qki0=
X-Gm-Gg: AZFdTZcqD3JFDt4Z47ybsnXdeEf0RUCIEKHtM2pICZXXaCT71QbKK56XwWTPxkwHKEN
	UdrzL5p9gPEJGqOz2L49pJCRYdHsQXZOLeVsylKOnPUqzm8KsuyB4dL1Ovwj9vsyYKuktjYoWlR
	H9NZOSsbe0Yb6bVvjLjq1LHtyI9SeYha4pzkc7JOl//qXoNRobsadOb11gQoX94XYxWYXZum7cN
	5Wr3AUWwzDWmdsYMclERAKBFs3A6AKEo2DSrQFlqNMxyx8WvQaEwgMN3qPPhOubzLX4YZJmy2xv
	iXYWlGMtbXC7bMW4ymRIKRYxmRJFMTUGoJcrLSz/2mxgLILhiYaKaRHV71SDKk73Fc+StvpRKyV
	AfKF6N5JEOkSDTSd29K/wjEczONJGKGt6G3s9VymXFF7W5dO6CNJfaaFGcI9y3pqzLlB7Qg==
X-Received: by 2002:a05:620a:e03:b0:94a:26da:35aa with SMTP id af79cd13be357-94a746b6ee5mr241678685a.3.1796302635428;
        Thu, 03 Dec 2026 04:57:15 -0800 (PST)
X-Received: by 2002:a05:620a:e03:b0:94a:26da:35aa with SMTP id af79cd13be357-94a746b6ee5mr241675285a.3.1796302634928;
        Thu, 03 Dec 2026 04:57:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6663esm1460046166b.21.2026.12.03.04.57.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:57:14 -0800 (PST)
Message-ID: <a538146a-b72d-4930-b223-3a9d470738f6@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:57:11 +0100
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
Subject: Re: [PATCH v3 1/3] soc: qcom: Add pmic-gio GIO framework driver
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b11672c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=HUBsdQqwCrYbS5pXLCAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfXwhmLH62bwm6j
 3TTiWg5ukUWRSMVmCIYgS0s9AVd/yVotL8ock6CKEI9+WIXF1MvvK+14pnfiCoC3Ssdo480382F
 QJjEtHQazF8KA0c/tqyHt20uZ7orRn53G5EqRmx11UJ1nOYoASdSl5wM11KGzcz3hAZAB9ZATC/
 fq6ns61g2K2yTnxkgEw119NtxG/dkAI1fb4P8aer/8Zo41HJ6uYbH4GOwU668oJxurz1RDg9brT
 cawcIlV7n75aaFzKMZs8W5SmG/IOiPDOKOuB9Q6Dmw1faaY/Zwq8Nd1xZ3wonEUFLwQBgmXQw4o
 E+esZhhfUp+iGECWeumimVDLsIRa0Y8Y6Gv6UQnSy+kzI33SRl3DuDSmSdSXWX0buWl5VWNpAcS
 TwX8brfv23hH7pQ6VqBcOJcWetnZralJubX51oGDNh23WmmkuGmi0ZPfusSCsLPizptxKykRShx
 exa0C4x0dFvnKSSOrnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfXxQEY7f/26UfD
 qfg3xNsg/3Dru/J9If706Q/rLonfeBIme6VdB//4gveMTFW7vI/1RgBMHZutrEuWpVAdmGHFohs
 rfLbrL+Pl8ijZUnWWLWr5P0HXNzgQFg=
X-Proofpoint-GUID: 1IiE9Sd_Pe0Hp8oXT6IBo7XFjrBPMhC4
X-Proofpoint-ORIG-GUID: 1IiE9Sd_Pe0Hp8oXT6IBo7XFjrBPMhC4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030051

On 11/19/26 7:55 AM, Fenglin Wu wrote:
> Qualcomm SoCCP battery-management firmware on Glymur platform
> introduces a new interface which is called General I/O (GIO).
> It exposes functions through fixed-size register blocks grouped
> into virtual peripherals such as core, battery, USB-C, service,
> settings, debug, and OEM, etc. The data blocks must be accessed
> using block-aligned transactions. It also generates alert
> notifications which could be identified by a pair of peripheral
> and alert ID.
> 
> Add a transport-agnostic PMIC GIO framework that validates register
> accesses against the common GIO register definitions, and exposes the
> firmware register space through regmap using transport-provided read
> and write operations. The framework tracks transport availability
> and notify consumers when its state changes, and route alerts through
> a virtual IRQ domain while retaining their payload data. It also
> provides a group of managed helpers for registering GIO transports,
> state notifiers, IRQ mappings, and auxiliary consumer devices required
> by the transport and the consumer drivers.
> 
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---
[...]


> +struct pmic_gio_irq {
> +	u8 peripheral_id;
> +	u8 alert_id;
> +};
> +
> +struct pmic_gio_irq_chip {
> +	const struct pmic_gio_irq *irqs;
> +	int num_irqs;
> +};

These can be private

Konrad
