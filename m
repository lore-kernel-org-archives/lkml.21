Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350137;
	b=mMdlAPOIlVgh0uKi2UjFIh67XOr0twjCuGL+n1TQk7GO8ryXPYGN+1bsXMvHRQyxpeLm
	 kLmMHIlnBYnh5G0PUUuFjkzCmqLlHgb4tp9JVyXM9i6O4HQq6ydjxvr+lmehOeie0vWom
	 LFUgLW/+jOZ5Zv5tGFrOL9YWuHjk9tXpQBESOe2bFq0umig5BOY/AMcpnLHO5gRHwEl67
	 J7jb1ojs2giDsiXBHdufR5Tc7KNsO2r1SD+xoOLRm6Bq/boRqScpbiMMspDXL7MYgqsC6
	 C7VR30EjeZve5oH5B5TGuOXYZLhMDNGo/23HCLlS9PtYG6k2JF8b5aB+tJ5+haFitUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350137;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=;
	b=OioovM7gOwpB66Muv1SV5ZbGse7WliuE3zrWIdb8uvtG/hX4URsVuYan5Si+4w493efK
	 aafNfmkhBxT6bRfoE4hj0kNZSpwpT0vWv9jKxbj7wpe8RR43LCbIR6t64xbAUEjiKz8X9
	 J8elwjQ30DB8bLZhW9pwzLuRCGTNVhI2/QER2iTJVDyTq5NI4McD3pJi7r4+fUKTeti9Q
	 L+M1afBOjkie98VpGQs3weHpsN1d3JQsNIQv1ARh7ctc2QoMnkQyA/i6qJSC2ViYt9vOb
	 yylzWswsfMmP/7VIdP2hxczPIKMsjCmRI24bkvEnM3uY6xoZRIhulW+dbPvkTmhHgDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lZLVKOMI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWfMQA+W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA72606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDA72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lZLVKOMI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWfMQA+W
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1pnA469212
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:55:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=; b=lZLVKOMIkhhXx+6Q
	oBiaprA1TjqK2TJR/3lXofFVYMiea+Gx3+sw9YqNt5rc2rzh5NPLxe1I+YYhDITz
	wDnmpNBXCwlD1uflJaC+7jDPu00W5i6CQfDrRcjv1N8vMvHlu8TtYFJqdNZCh2T1
	vieytRv5dPYEllALu/0DjnpPO6syzl4FWdg/+Z2W+WoAuqIJeaGE1KlKDoX7nx4f
	qUg7ZSqguk82i06g1LLwBF5sbeOfNNWrgolmYGTYPpAQPk2hluZ2DGRESXQTUizB
	aFB8pk2hwo09tgZPnJqz9KzFUMSKe8lkFvOm9FM/b9izeohEwG7k5Noe0AmM99kE
	etn3RQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt823-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:55:35 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ece60633fso14828371cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350135; x=1797954935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=;
        b=eWfMQA+WdLIIMPEq5MgzyhYZ1Dh2lQLSzG9sZSoPudlGUlNIMuZ4faPmlB+ppq8j2T
         HXIVi9hZEhEsQbfaJJqG4SXGtlKQQovMNq60f+C0TgNinhjpUqD1tcT2CeHLClW1b4OX
         SLwDFlA4GU/a/QF07rNdA8wH64JWpjm5Pur9iF2PSkZiDwBarmuIcyfDcIyBM/rxDgja
         QmCZPbqXL8AWNSKGG3A2xAJgGWrHMqobLQ7OohWcJ8jdWrXQY0rxw3WB6u9neOR9S0dR
         xlXD8b1mmoBzZ73yyzLiWLZUGK+bKbpB6hfiVWH9ZQPznZIueOUOPmnbu4a6xMXRFJ0y
         22pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350135; x=1797954935;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=;
        b=jzClZ5j+3jUg44nXskzM1PD23AKvzdFxnAwAU+n/SzzyfrRp8716v3UryAMeQk554g
         DcUscTZgIdr3dlslkyCOM3eOCqUOGZdI3+ySW4HvfK8DnXtynbAP4RkNmpwOLneTOgsW
         qRBQd9dPA7WemutMgdKze0Z44U+h6W0zA6y6ZNlxlGZOtpainSave5uYVmVWw9dXb69x
         vwJF7jbe0vZAZRbjh/I20v8e+crz2wl4yxFjXDO8G8Q5HfIpcGXYTwk0uPSXzXFfaEn7
         F/tMY+M8mL7T3+cI0QEPmRR1SN23T974fhZ2n4V6A2Ogi8plm8jLDs2Lk8L6e0jcsqWi
         vBaQ==
X-Forwarded-Encrypted: i=1; AL+hErFfgnyfEvv712q0lxdR9ccUM/RLBYojel5vpqb5bDnRip0EZloXHhdCnZg0sxoa58I2YaeLZJZ4tnNDGtg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs6Nmk7iQg+Za4s8bLx5z9YAztWnTNO7nquuYf6gMRBP6JYngX
	nmu60JJurt1MyjLhwEPsIS92nWoI5JLfa4nU+TzvcfaivkBWLZlpcLMMPqdUc5QlhPDlkysNOuK
	Hq7SpOizonf6ZfiVWbc/R6jToWrj293j4ET0aAkNyT98SMTmXr/N8MdybcPjxHoEkTNs=
X-Gm-Gg: AZFdTZf4Rq7+xkqt12X1arIYRFSM2wj7gDfojRaj18AQeKZ3fw9iYO1ijjXe4vwnjmS
	MsSkkr7QDyBW8EWbOcYE9m88R9k/qbsQta/AmUmi9D4klzkGH6L4UWE5+6sP+ITEFu3sNcN4y5A
	ClDtnttu0uCg1C3XgSa/VAXVniZX5315a26gBsXH3E++9ZqVdv4yBpwMwPjZQnLXWmMV1QTKrZ1
	tXmEJzkR1wesMdadV+l9G9kY+rpdfuL6yLH3sSHfUvodpiwhXM79162XLJzt+Wa7xVecDCpnxi4
	bH2rS3kJvJz/QUClPi82BW7bgC7vBNSuIQyen/XczSk7s7CkoTNSZFN+SPElD+PC2nvcq1jQcKC
	e1Pv38/7mkhYD9MYIXun63D0/dVvVw4KPLKje4b0gK5NAPgsqLd45eINmyM+T3yxxfFZGd6ilNT
	J0N1YKNTO2PtyJbHVZxqjHO6RKtwG7+Uv/0hM=
X-Received: by 2002:ac8:59c1:0:b0:560:260d:ca3 with SMTP id d75a77b69052e-560260d0ec9mr97931541cf.16.1797350134466;
        Tue, 15 Dec 2026 07:55:34 -0800 (PST)
X-Received: by 2002:ac8:59c1:0:b0:560:260d:ca3 with SMTP id d75a77b69052e-560260d0ec9mr97930871cf.16.1797350133842;
        Tue, 15 Dec 2026 07:55:33 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b546fsm89129625e9.12.2026.12.15.07.55.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:55:33 -0800 (PST)
Message-ID: <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:55:31 +0100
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
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Sebastian Reichel <sre@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, kernel test robot <lkp@intel.com>,
        Francesco Valla <francesco@valla.it>,
        Bradley Morgan <brads@mainlining.org>
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com>
 <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de>
 <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: vCR4vtdHdNRduMM6e8lGywwCB1f-V4Du
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX5A8nNiJXPlHt
 sUwBZHU+crxh7zIrzZzHWCKd+9IlJYPND0Fhj5Mb715nzuHAWHNlUk2lBpa5CODGU+ZI8MQWTiR
 W8QnqmVzX4xlTf+KQjxmGbo0Xs+dOjE=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2162f7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=i0arM5Q4bOdGGHDWnUIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX/Ts9W5rKSTFj
 KjOCkcVqnQ0kYKnNci24cMPalKt0ZkmAXB0CfvfDpsdOUVTxmr5w8dSRipOlf33EUyiJudY7VpB
 /I3CeLUfinBm1/vSDY190LXE2fXVoVfAALOWzwNSbw7dW0zGnGt1ctKbQ0fVckMM05zsLGQx9sA
 Y5lelP+pLhhDAgFsnzFQ1JmmKMLdHBtwxROlesp4A9MzPt/bB5HxeTlLV2C4Kt5EJQwDo/eGW5Q
 +o1cMUhskrazGsJNp+pPW/jr7A5V2gNrG+c9+n24u5xVTkehoeXY7dSXYG2DRyl3bxSQBv6QuG6
 JaeE+PwZeKHBi7LAr8tQHe8YOHHNJPejwusumBcgd+1RidxTHJjtbu3e5qRNeSDMPoLorh08JX/
 kYRi9bZkgFmzNfepwOUUe1gua97ZRO/Xl7aLRABvUXmIAIhhycTpIZVbecPkBtw3/yrBc9dYYca
 dcJpbZrJAkzx+A4C6Gg==
X-Proofpoint-ORIG-GUID: vCR4vtdHdNRduMM6e8lGywwCB1f-V4Du
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150063



Le 15/12/2026 à 16:24, Ulf Hansson a écrit :
> On Mon, Dec 14, 2026 at 10:10 AM Oleksij Rempel <o.rempel@pengutronix.de> wrote:
>>
>> Hi Greg, Andrew,
>>
>> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
>>> On 5 November 2026 18:22:07 GMT, Faruque Ansari
>>> <faruque.ansari@oss.qualcomm.com> wrote:
>>>> Hi everyone,
>>>>
>>>> I believe I took into account all the comments and got the different
>>>> reviewed-by tags from the different maintainers for the changes touching
>>>> the files out of the scope of the 'reset' area. Is it possible to consider
>>>> this series for merging ?
>>>
>>> This series looks sane enough to me. I recommend this for merging too.
>>>
>>> Let's give akpm a try because he does loads of merging.
>>
>> could you please merge the PSCRR series through your tree? I wrote it
>> originally and asked Faruque to take it over, so neither of us has a
>> tree for it.
>>
>> The series spans several trees, which is why it has not landed in one.
> 
> I was expecting this to be routed via Sebastian's tree, any reasons
> for not doing that?

The series is posted since Oct 19th, Sebastian is unresponsive to the 
different pings from Nov 2nd and Nov 5th. He must be very busy.

Bradley suggested to ask Andrew to pick the series as the changes touch 
different subsystems.

