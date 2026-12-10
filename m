Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895669;
	b=Hrnoja1AQXOWbjf+w44CUNfCBRHZ71Od+FWFInRkvwZRQt3A05xwMMbGBgAmGo2Dm9kD
	 uij5p3QrjbbEqciv4Z4OmIB9c5eFuaitwtSC8eiF0/Z6sQQkCADD41M4eWBkHK3ZTgi+R
	 1jg1GtfdrbkPQOiPd0FxDz8kcrkghlgbqE0UzaF6MgjpY892fDzXF206WGyFWOI9Op++p
	 QpeuKX8+k/KfuGIGjzScA2+x/ntDi51sKfd20FzTYPh/t9vHd7CJI5RkDpvpavvfNX3Cp
	 GFJeGAlz4TLtQefQXXyw2t/uvtwLtGsve7ShweYAm8QWpuH3R/Ru/hiEJVQGGHwKF2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895669;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EQwD6IAxXdKzJ7qkl0Q7qcqGZtGoq/vO0XWsj0gEL4Q=;
	b=QypUjZxiCKUw0m93eg8HBJ9vMZl8KqUoYTFRIs2CEfoULecr6NoUrdxWazlwWWeAOU97
	 BVh0e0GrNWbtOC7zqGbryA8R1yDN2hJHWQJD4KTn0qRRMxIzjcJhx3G/FzGFmmDC4s9DZ
	 LkoB4k+/y59qW+/WJuwd2sCtX22d9swFn9+0aLArnB5NZREfSokA/aGvBsW36C+7FVdpn
	 yeZeYGSO/WdAS9W7zdoPS2CjRBaLUgkpfVERhqF6KXmBC08Wj4NjbvYZX0B+Lm4V98I6l
	 1PuyyKiELRiHvMzJ1flCcnzh5MqIKdcCqQRklIMb7fS0uIble+m05b9OYEDYaiqht0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXdirPVC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UhuFGUnH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D8B606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88D8B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXdirPVC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UhuFGUnH
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA692qV4012932
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:41:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EQwD6IAxXdKzJ7qkl0Q7qcqGZtGoq/vO0XWsj0gEL4Q=; b=UXdirPVC4ol89kaE
	3RMY4/sLeII/WbeZLVrQWG59ghrHBQAEJLh8RQD7t/MVO9zA27R1bQeuXHYsSeq4
	vibOoCFaEm8X4j2duyQl4VJn9/qt6IzcFb71p4Mt4XWtTiyipiN0U2dv+SHkAHtX
	uKp3B/VQ0rhahmXecQz7mNN7mzUx0+mAiEtOMhUagRtvgz5UHYs8am1NG2+9Cb/o
	Le1uASv6rv4V03Im6KpJhnrtHquEgiN2zxfbQ4k1zOwozSneQOC6eS4ZhhuvAyz6
	9dK7iL0SDwQpM229Mh376HwuaArYc18gTUISB1TBWWy2M4BceWyUFVUNeQ6Y4d1x
	QBKJxg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje8rwr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:41:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so4097121cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796895668; x=1797500468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EQwD6IAxXdKzJ7qkl0Q7qcqGZtGoq/vO0XWsj0gEL4Q=;
        b=UhuFGUnHnmidbDDb7kHAl1MJZNwxzAhrRrhNJ4IWAeEV7Yahcndk/lBf6RTDAGAaV9
         jF8IX3GP+d89TU5ihkskH3iqqu3jjRm6+nSsghwPPQtkqY9sPjS5Sw4N/2C7OCvBjtUN
         3x7PVjL+Wr6JxwOoMZZKccYLd4YAJIDQUm7c3Wh9R8cuSnsR/WfchYMsL9qGuCPtPBoV
         CBqPW6as2ag6B9dX5LDHCAapglpvw/GJ07YaturnTIr2cfSDaT18pgjNi4Bk9wP4mvfK
         fh36dh0L21KI1XI5YAStA+rObYLdhyK9t3Hz3eQVXzZMn1mEVn6FhPkLnN1h9WkE0n6M
         2jVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895668; x=1797500468;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EQwD6IAxXdKzJ7qkl0Q7qcqGZtGoq/vO0XWsj0gEL4Q=;
        b=pNgrwDj/JR+iX6YtnKMbPqaQti7jvnhz/KbOGzV2nFs8eoBKzNUKG9wQEoAuS/D6i1
         1HEfzSLh70yN87qf/JIETHa8zBGjKWRz8phlRF8QxSoFNCOdioKTY4qzj18oXkMa3NL4
         nKNL92PGmKanvonBxIN2WKxffOCeRTAM1nAiIS9lqxdbgsmI/hpvicQHYlDg0LsEUm7W
         JsjRytfvt7UlhEBesOMS8O29udAwy28MVm0Y5GBZCQIIp78w/7ovm4OJ1UqnjTNcKeC8
         gznQqnBqanLzfgGKKuS8+9FAx3tikqsZ0f1wmkFSLPpRE3a9ZJXQFKhixjwBDMPYcYka
         X+VQ==
X-Forwarded-Encrypted: i=1; AL+hErEBMu+AFFz90CWLxltw1rYsaOxLI/wGq5+Ozypoi4vlg2wzFU41d25xdR9mud8NuKUS6S1koGyL2ZeLnvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lhLBW+3QdAsuspY3t9w2nIA/rh1B7Xfdfe5jfijViVt1gcxrv
	pLimBI1ETw5ClLXNT3ybKDqiuNjxNbV3hQ3MlDkaTI/i6P72C1BJWqJSbysd146ybcrO1gZ4XkK
	RQ4l/odbGqjDrff/Js2Kpo9Yet9r75327+qaHTCw5kWGI+1cw6oJu/jxxGKmO+J/U1ME=
X-Gm-Gg: AZFdTZcX+P8l4rgt6K8HykvSGi4CJ0mrNCdZpNfTV7qJ2b+cEDBOkowez++ChLrM7TZ
	k3Q8+rO4pKXvjYiCiO5WWlmPHuY3CmxEcfWaXGXYg3l52dIQu8qe2Cp2D7WWgNrxxOiv+dRTRRT
	YqL1F+f3VnxKTTlqPlX1E6OtlVKtI+tjpHgG7CR1jbVacr7hYtYX9kvpt3FsUMB8rCGfere/qUj
	8iUul1A1o/pcvdw2Ccb/Ke7K9xaAMTjfEUiayvYQ6GzPNBTXUqHITmoPi7BDvACwIay5w8W+gJI
	OzJ2tu2jU289qTuiVL/EVaDQLMEHAbThG/ct3ZSMN4BPze/B+0XumpzIJRTLmk5qR+x2aPXMXam
	WCH1kYgUNFjncrBE9TBNM5Ett9BpicfJRr8424eNdUyaDJLwF2GSUkhqyoc7uX+9WYbk/zLk=
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr63273711cf.1.1796895667603;
        Thu, 10 Dec 2026 01:41:07 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr63273381cf.1.1796895666886;
        Thu, 10 Dec 2026 01:41:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55979839d2sm173410666b.4.2026.12.10.01.41.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:41:06 -0800 (PST)
Message-ID: <26eec715-823c-48fb-b27c-73c240bca646@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:41:04 +0100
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
Subject: Re: [PATCH v2 2/2] rtc: qcom: rtc-glink: Add new driver to support
 alarms on Glymur & Hamoa boards
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-rtc@vger.kernel.org, Raj Aryan <raryan@qti.qualcomm.com>
References: <20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com>
 <20261103-rtc-glink-cleanup-v2-2-895eb6e8d890@qti.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261103-rtc-glink-cleanup-v2-2-895eb6e8d890@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a73b4 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=yMhMjlubAAAA:8 a=EUspDBNiAAAA:8 a=tOZQrBwpRYuF2ubywHgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: Dtjh9deqkVNulsNFd7Gy4rs6tPxwlPVP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX5o1unnfODOoV
 s29kBOlsjhKuIZBMV6g31OQkabPlwANw+129rt/A6wyDMEpVSLKo0Xe0p6cEPFc44dfwKHslKBx
 JuSTaInR0CIpbTKbYfpI66qiDDByO5MpSfPUBKhC+slqMaVGwLOa+xdw+T5mNKvxlIQyc1c8rZ8
 MXEQfwAtdr5xi0zB8nq/W3cVQ2+23lt21hZp/W4YeEqvZTqlT27C49CeEDy/+uBSOOcytcT1vc/
 JarHuRe9tsPCyV+u7k5iPHf3WTQLX4M8QItM5IU3w0ppviPcf1O9merh2zmsWXkTVPHzTiNW3DQ
 oBX3v2muLeQzXz6syTlHDuVx+daMd9i3lEovoaAzbJb6aRS5kM3IRCMarI9b6zW1pip1iF8876e
 StA2DOVsFU0LAH2PX1BNyO5/Esynn5Zir1q6toptYg2APuMKZKqbzf06xaI6nP3zsL7imYwDX1w
 1alH+NxWQJhQtiWJE2w==
X-Proofpoint-GUID: Dtjh9deqkVNulsNFd7Gy4rs6tPxwlPVP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX6oA988Go7rph
 z8vG/24XBuYmCtAf6Jk+gnpdMomxdnZKDt9gf6rcBPIoD2pxgwMdwu/Cv5JuGELHhX8HmDj0iEb
 n4MgBBJkT39wJnGjSz2VkzqtdaxGV+o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100038

On 11/2/26 11:42 PM, Kamal Wadhwa wrote:
> On some Qualcomm targets like Glymur & Hamoa, the SPMI based rtc-pm8xxx.c
> driver is unable to receive alarm IRQs. This happens because the SPMI IRQ
> permission for receiving the RTC alarms is routed to remote firmware that
> implements the TAD feature [1].
> 
> TAD feature is a standard feature on Microsoft Windows OS based devices.
> Since Glymur and Hamoa were originally launched on Windows OS, unlike the other
> Qualcomm targets which were launched with Android/Linux OS, rtc-pm8xxx.c can
> not provide alarm support on these targets due to the design change in the
> RTC's SPMI IRQ routing.
> 
> In order to make the RTC alarm IRQ available on the Linux kernel, the PMIC RTC
> Alarm IRQ is also relayed to APPS by the remote firmware via Glink interface.
> 
> To receive the relayed alarms on APPS and also to support normal time
> read/write operations for RTC, add a new auxiliary driver `rtc-qcom-glink.c`
> under the existing `pmic_glink` base driver, which will register an RTC device
> and under the hood will handle the communication with the remote firmware for
> RTC related operations via the pmic_glink interface driver.
> 
> Note - On the Qualcomm targets, pmic_glink driver is currently used for
> communicating with the remote firmware by 3 clients i.e. qcom_battmgr,
> ucsi_glink, altmode_glink aux client drivers. RTC glink will be the 4th aux
> client to this pmic_glink driver.
> 
> [1] See "Control method time and alarm device" in the specification:
> Link: https://learn.microsoft.com/en-us/windows-hardware/drivers/bringup/acpi-defined-devices
> 
> Assisted-by: Claude:claude-sonnet-5

Please drop this tag for the next submission, it's deprecated now

> Signed-off-by: Raj Aryan <raryan@qti.qualcomm.com>

Either authorship is wrong or you're missing a Co-developed-by
(which signifies pair programming)

Konrad
