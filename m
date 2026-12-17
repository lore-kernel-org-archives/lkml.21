Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489078;
	b=q6egznf4EA2mpRVNQYLDcU/aXOKV/JxZqmsYhtBNbbULi1FbNnGFeUpCHLaQQQqWyB6A
	 6F95jEYsbGU/qz4ysGMcpNiEQ/pCvYEbwPitLv12sWldfjqJ0oG6toSCi5HiviHfOjMIe
	 TCe/xJBc91X5qwq+4envpMs+7yzY1AWrg3QuXp43EnIZLwuF+4fUog9Po0yOxPhNvfurV
	 D55M30Vrv7Udo8YVjJFfSwSazojz4epYoJhjAAPHmNip3TtkbNWt8u1NjOfCc5E85O2cE
	 53KNO3vexKQH+kLIY/3484nWYM5v29Gh2FkdeEg1yburpbeBKaITv4VL4rz0BhKyKCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2M+z9z0X13qUihFHloLIevRyZ8RH51kUC9ivPCYwLZ8=;
	b=febJVSGdlWU8dnzs2rTlp45/iSe3fANi3U0jikt++K3WPIunw3pwr6hXllto5O2B4me+
	 mXEGciOpbk4eYIrf6CZC+w7uEpUrfM1cAtQaryN5FkRuHQWqe6QO0gT8JS7y3BJ/hljSJ
	 xwo7viMf3sO2D1FA2fyVshLrNvpbhQKbzZ/xIJrReur+V2y3WarGTPovua/O2bFGAoKNd
	 DY36JD9aHQdHWlJUpkd35X82oeEbLzhv/wex3EZo8K28sMp4Bp3k8zAW6niI9jjAG9QEG
	 GsilyxYR/9jsHZYMr87GDA2FRrMUuilbNniWV5N6bv/D5fwefgKMx5Z9Q61YIYUMJwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gOIjx0/2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kLQ/LqWz";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0C1606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B0C1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gOIjx0/2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kLQ/LqWz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bNAQ2230300
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:31:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2M+z9z0X13qUihFHloLIevRyZ8RH51kUC9ivPCYwLZ8=; b=gOIjx0/2KSxhIO8k
	rEx8iriT+tHtjzg3LbznOOapln5AISNweW6U6AYlzackbUX2qXs49HD9z0yxOEgY
	EtI8PFeEAtlVPRQWNSS04JF9HrPLzf2GMEKMXjFxEFRD0Z29OO51p+w5nnpcwXSi
	wTaqKi3iQmdqvSCgmGRWhLRHaowVl8V4KvsQVGJ0qUpboG+l1m3MQ0tdjG+ozNll
	Ca9WooJ4YsCKqw+Tbjg9fqgOgSgubPki3so1KNAb7pkMT9qmFfWPVK9C5J3makH5
	xNbVWq7g2pf0M5+PMYe04WVABWhGAyv3v0QEE6tnznseOIfNMJdBWL0Am2O8kqec
	cC4e/w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e2gre-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:31:17 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso541058eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489076; x=1798093876; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2M+z9z0X13qUihFHloLIevRyZ8RH51kUC9ivPCYwLZ8=;
        b=kLQ/LqWzOUPVc9OIa86SJ4U3NkMLp53I9QFrPL7ai51l1AAQxv9RcPekMpnOw7HUF5
         kIf3BlZ6SJtx6fZ03POFr552e5q/hBQyWPdjYR1tWeljeN/eFogkFvPIYNjofJ9PrxL0
         /ARxFeeUWIFA5Am44xvAs2h502plrNh/O202rYm0pB7PFxV0AbB5ZR8bgFlG38PXUSap
         hLyreEWZAIwi13kHwHbcOSheOr9hkC1/RkSKDlwPSqM5yReIwugKmW8XqBC+9qx7K9OP
         C/BIwVu/c1m08wPtKzhq5s5Iwj4W5Wc5jns4M6Zish+6HTUp6VtPpa+0OmVCjNDeNYKe
         0H5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489076; x=1798093876;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2M+z9z0X13qUihFHloLIevRyZ8RH51kUC9ivPCYwLZ8=;
        b=A6ehUxAyMrvcDh7x/W12Ae/NIug3zhTWWFDfAApwPW0Kvx3qlgnjy8pMPNizArcvVj
         EgXi5n2uno6cswBcCpAjchZb7CcQLjzoALdjbMkLRoSLMrjivBjAWrvP1qtUoQ47UtyB
         sE9NaQLsuAhlN4Aw+fRNG1t9fJXwalVIY3Mz7+lcMMk80ldbM4zWyPtbqyBj3JbegdnO
         wEGbHKvl3jq1sQI3phAWdUDdfnBTNfufysiULeNbxYqOLMVUAc0CJ1/XMr1gufpkzEXc
         dcP3K1CjxuIuc+LNeJtXgmyg5BoN0gN8tsXkY/K9qTzAlAMqLPaHVRv+XbXulQb51DrA
         lOeA==
X-Forwarded-Encrypted: i=1; AL+hErEJCeIuOsbHtO3yqgbxuQrs8EGSB4f6BqAxNPk9meQ+XZV3DR3x22G6xfxpe2IQbycny+oEjJdeKfTC4H4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoqWBNikuAhRxjAMA8b1t4gGLT3U85gPsawYkh4dbpnadSTZTO
	sXzIdsdGLZzTaUbftpWKoNZh7e4lQXZQj+xmv0GGujzD+TAEvMhTrHtkXF8E+AqkK3VYBYHHw2X
	u4J6uFA9YzM1HNKa5epQkm/Fdihsg0BfKHg9aZlvzzuFjVk8s+th6llhYh/vdAFuBPw==
X-Gm-Gg: AZFdTZcl9UBQqkWDB8dC2XC96lOfQsltjSYYCyDIPMRhcA7zPzaRljcRoHlYMxzsbXy
	djmejcccNpHI5ko4NQNtJxCT5PYvpqbG8L9hZKMA/qeZm2ypLp7OVkjxqo/kT6e2zTvyiWVMNRD
	pVNkknOrBFPoJojn4wv587aDa+yA/TbLtn2IkXHSrg1Pa+kZgFEsQpaWckVGEr0SUyXqvVBQ3NP
	3pFBFMbiVfFdymHwuxDE1+fyYNAjCrtR0tmrv8nohni8hyhb08I1rqoDbtGtNBE2TIspQyCfVer
	uOw/dCyaZZ4RhqY6LqzFyScGLiQEaZ1vzw+eD+1HdAFWPE9x6ADVMlsWxEF47Bdn7Ap6KolF25D
	YNFulKoz3yzXapZIZ3BIkRC4x7jWio0IMn92wrG+CDjBby+Yn78nbvlibV3GUrDvcO8qzTIInUy
	jejl1SvuucMEUOcYE=
X-Received: by 2002:a05:7301:6884:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-38a7262d78amr1063455eec.16.1797489076190;
        Wed, 16 Dec 2026 22:31:16 -0800 (PST)
X-Received: by 2002:a05:7301:6884:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-38a7262d78amr1063415eec.16.1797489075510;
        Wed, 16 Dec 2026 22:31:15 -0800 (PST)
Received: from [10.218.24.172] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm17853635eec.6.2026.12.16.22.31.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:31:14 -0800 (PST)
Message-ID: <9373e386-da9e-4cf4-b8c0-48672e6af725@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:01:05 +0530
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
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Sebastian Reichel <sre@kernel.org>,
        Bradley Morgan <bradley.morgan@linux.dev>
Cc: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        akpm@linux-foundation.org, Benson Leung <bleung@chromium.org>,
        Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, kernel test robot <lkp@intel.com>,
        Francesco Valla <francesco@valla.it>
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com>
 <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de>
 <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
 <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com>
 <A776F6A6-30CA-48C3-A156-75C7D89EE810@linux.dev> <ayHt_maLIjz7onaH@saturn>
Content-Language: en-US
In-Reply-To: <ayHt_maLIjz7onaH@saturn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b2381b5 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=K77K02VTY8rowxkMp-EA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: OFP5fuuOC5YklI5TN_oXTcNtCxoklfjm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNSBTYWx0ZWRfX9eVmCSU/WibA
 Ohg7P4utGvzcOymqs45xL2BBmBa4sPy/0iNENIqP7l5KmkwSUeYLW3+UNOgE7vN4PagXsVb3Y/y
 Tw/f5We1/6fGxlh9KMBRtkA433zOBag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNSBTYWx0ZWRfX+ZWnVWo4+HWo
 Uu9Xaj2e0YQEea6p+bD3km0JqDHy6N/2NqAZiUL7VJKzsK/lpNnFusn66U7MJ9sj5E5IqS0pCmI
 uUB4hOhex2HZsx4wAQnds07YmsMM1LmdjqAmRaQNP/lpBCSYVApJHl8jLzLSje6MZkD3C0O90Zg
 7yNkgrau9ShNoRSVA7itRSvVHXROqgo+qDCd4Lvf81A1tQr9qiXLhWwYLy/iR/LIzpgnXN8z99n
 wjFkFbuHU1cRVeAdm6s+XBI/jS+WvcoFloqzyos/Kg2VSCpkseY62A1Wt5AO4FiHJiAirVVYCG+
 M+wJfM4SxJ1wcdi62TycOcuUsyWwOATFff68veR1riT/za8sKbHa2HiCPcvFV1HTzgwXeWpmxev
 5F3cC7lnk2sc7iVpa4kVLLr+LP8UNRC1blR3pUPfSHR9SdLiqJpCM/x3DeZ4MejfXuSZHbCSVMN
 sJ7YOHpf6cQk3h5GmGw==
X-Proofpoint-ORIG-GUID: OFP5fuuOC5YklI5TN_oXTcNtCxoklfjm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170025

Hi Everyone,

On 16-12-2026 07:33 am, Sebastian Reichel wrote:
> Hi,
> 
> On Tue, Dec 15, 2026 at 04:31:18PM +0000, Bradley Morgan wrote:
>> On 15 December 2026 15:55:31 GMT, Daniel Lezcano
>> <daniel.lezcano@oss.qualcomm.com> wrote:
>>>
>>>
>>> Le 15/12/2026 à 16:24, Ulf Hansson a écrit :
>>>> On Mon, Dec 14, 2026 at 10:10 AM Oleksij Rempel
>>> <o.rempel@pengutronix.de> wrote:
>>>>>
>>>>> Hi Greg, Andrew,
>>>>>
>>>>> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
>>>>>> On 5 November 2026 18:22:07 GMT, Faruque Ansari
>>>>>> <faruque.ansari@oss.qualcomm.com> wrote:
>>>>>>> Hi everyone,
>>>>>>>
>>>>>>> I believe I took into account all the comments and got the different
>>>>>>> reviewed-by tags from the different maintainers for the changes
>>> touching
>>>>>>> the files out of the scope of the 'reset' area. Is it possible to
>>> consider
>>>>>>> this series for merging ?
>>>>>>
>>>>>> This series looks sane enough to me. I recommend this for merging too.
>>>>>>
>>>>>> Let's give akpm a try because he does loads of merging.
>>>>>
>>>>> could you please merge the PSCRR series through your tree? I wrote it
>>>>> originally and asked Faruque to take it over, so neither of us has a
>>>>> tree for it.
>>>>>
>>>>> The series spans several trees, which is why it has not landed in one.
>>>>
>>>> I was expecting this to be routed via Sebastian's tree, any reasons
>>>> for not doing that?
>>>
>>> The series is posted since Oct 19th, Sebastian is unresponsive to the
>>> different pings from Nov 2nd and Nov 5th. He must be very busy.
>>>
>>> Bradley suggested to ask Andrew to pick the series as the changes touch
>>> different subsystems.
>>
>> yeah, but he's seemingly busy too.. hmm..
> 
> Sorry, in AI times I receive patches faster than I can review. This
> series has unresponded Sashiko feedback, which looks correct to me:
> 
> https://sashiko.dev/#/patchset/20261019-pscrr-framework-v17-0-69ea6cdf4731%40oss.qualcomm.com?part=6
> 
Thanks a lot to everyone for the reviews — I really appreciate you 
taking the time.

I'll address all the comments in the next revision, including the 
Sashiko feedback, the ABI Documentation timestamp and copyright-year 
updates to January 2027, and all the other points raised in the thread.

> Considering how much core code is touched, I don't think this series
> is stuff to be merged after rc7 before everyone leaves to holiday.
> 
> Assuming the Sashiko bug report needs a new revision anyways, please
> update the timestamps in the ABI Documentation (and possibly the
> copyrights) to Jan 2027 and I will handle it in January after rc1
> is tagged.
> 

Completely agree, no rush — January after -rc1 works for me.
Thanks for offering to pick it up then.

Thanks,
Faruque Ansari



