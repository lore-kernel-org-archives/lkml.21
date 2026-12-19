Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713447;
	b=DZMbgohik4be0YJIQonZLKnNkyRkLngkcNnuDB6tUDwhhRUFaInTvYKAOyUzs5lKJhLn
	 Q9SjzbLQpPOfhmCADPLilqziqbUXm4iKEPzkplfVazFHY7+YnTb1tqRFHtePHv6Gui7qw
	 yHvmo0fINBgIFTN5kP460LHwWhplov5zfCIGzaq4KAo3a0oYlKwlTzPqaYLWXTLOOrypO
	 oIxJfwTvzNHeKeqzRg+63R3R3OvliK1/iaAEdVf6+iAZnA+lF+UTiTs3sqtbL2gnZud63
	 f4a9K90yQr8aqnZgrXHwNI2+//UK7ue1WJsSkYLGN8NjPDRRdnNEyuYwEmghmu9bFqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713447;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 References:In-Reply-To:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kmi6uEkypoKLh97vXYLB+eN3oa/a5CH7IiFS9CksdWg=;
	b=wT1jwXQ/B1/ixWQEma6zRTiXfOWxSljHXPg+Dii8xzK8HHf7VtoNt0f38sA7KwHWf+py
	 IO+pMk1gCYaecmhJg0kHL62PO8kXAm+XzInPIZA8m+KYNkFAjwRT0bRvO6MmPz2YURDoS
	 tkM3CmBqDEpbm8LuEzBRHNyRs7rc71pBCxpR6KUPPqi2PA8ZIInWXOPpJm89VSdUL23ZS
	 FFrwemimYCzO1I44CEQX5TbHppKoh9mEc7XI8EYcvAiy7QYU45HsHPA68mt5Sj4VI13R0
	 In7miwDgF6ZXxqHGqqpI3Y38GMEwtsr7afdtdmcP/aKcEVQyHohiUL8VsS0JbnqAS/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lE5hc8+o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xlv7BxUt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A904606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A904606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lE5hc8+o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xlv7BxUt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJJawQf2567431
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:50:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kmi6uEkypoKLh97vXYLB+eN3oa/a5CH7IiFS9CksdWg=; b=lE5hc8+ouyAYFGl3
	tNNCleK7xXUjwhl+m9wWgMYO9OmO7kWaYGs2Oml3YYfP5OqGX8hw4Af+wEcoNiK7
	RKJB5+h7ohVuK+GztB8LvANakzWLC+4sCERbO4ocq82w7KFVQzi+8bLrY0hSuwn/
	5KriXp7kVKn7LnfmC4PJPzvgSz4NxhtWhafNlQ/lMAjy0O9VkLLdPVmuE3NpwFEY
	s8FnKWRyCoreuW8/3APt4o1QOlVKJUfD4LpDF4maeBPtKj0LcNk9x4Ujv05TH3Cp
	cSJ0vNnJJw3Qt8si8+ayd4OhTwezFDBHHD0mJsuGQdPFrFZCW70De/3QHXFqmQlm
	fm66Xw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hsw6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:50:39 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so1804394eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797713438; x=1798318238; darn=vger.kernel.org;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kmi6uEkypoKLh97vXYLB+eN3oa/a5CH7IiFS9CksdWg=;
        b=Xlv7BxUtfF6Ojm+lhfdU4kTh+N8FXPG7QePy23QVTJaLvHUavk7rdPlZPeSTo6URey
         QYKZH5vf1vkQMFlBVcm7uqpJSZKsafV50D1qO1Ngv2yMeu/nzRLVi8dvZQ4BS0BKAKZj
         PHEtAuo6DzSTlPwTVB8PnsvVahqyjSdg7HU0cpKNaqJJZdtSrxD0RQzVgCOfcP7ujRSg
         xQ1oIfRDsPoqZNnzt9br+5YV/sPW9Bq/HpNZisWbSEsOOOZle/l3xNSzQPCTOIStnjlT
         8F925w2Yp1e3nGCu1sfNWURIVwyDw91tpV6lLnG8UYHTYkqsarrfuPZEy1NF1Hx4esax
         I3lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713438; x=1798318238;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kmi6uEkypoKLh97vXYLB+eN3oa/a5CH7IiFS9CksdWg=;
        b=iNu/uZVVd4Db35bJvGxr3cQFT7iG6bNlAJf1bt+x+0lZ0DdOuqJrr6Q456mnEDaWaC
         A8b1qlFySLPHM+3OfOsGuFtkUXg2ci2qD1x+jtnqkZgowGfJJWKGeOLwmCt0pfAHZF8q
         UO5YoqlkjYmrMq2SI4Sr1h3XgTjLGjOCUzs4aUX+MiEtUuGhhTQO4NJ//mOj9RbYC2HY
         8WWLyB60KXba13KyIa4cMeR0xHXynNrny4ZKDv8U4MOtBqf+VuSWjlCMQ/5I49m5zCvW
         /9AlFhAESYQm6VP1koTS4A2QzkKg5WZyum1SOr7LrNW6+9jBYUHWGZOk6+NCyxHarlj8
         xjFA==
X-Forwarded-Encrypted: i=1; AL+hErHKOpmEk0fS+gAC+sxEDUre9nlA81dYaSOwHLmZ7ZnjhP+qBso7SJb4HTPMtztQVVZLgjwPPxgPcx7p4Wk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCi83cSBPbxJxD27+sS4IEYP9FsTC1DWGQj/frffUB1HjgQzuj
	aulQZO8kq8kYiRfL46ya4ukR7Qbkr0oK+W7ymD/vBmlQSflnMumCAy5z25MN0F3g0vREijRfiUx
	631lFLfpumM6dEWFSVM1Q1D+60kvhtAZPypJOEnghZKvafmbLkVgIQ0GgyWDAOt5lE2A=
X-Gm-Gg: AZFdTZfCDxHhB524CHq4aHjrA5VRPlvPb5ElbGr+yXVf83U4O0HZcQFHgz/CpilBTYe
	sZ8cz1nm3Hd0gqWgR+g+Bp9nKfurSYOv12oS+rNUQHgTKJXct2/bVC5XnN4TcClXYaVTiiZ/F8N
	pVhFf2maP2yLfbxjvhXz25l+zfGs51Y9lhyRmtWi2S6NPiRAkstKGqUJ4SZqqp2l8tyj78Svpyq
	QSDmgJDUBXJuz6uGzMfGI4Sxr2j70+OuUH/pSx6i4humcX8sl12z82VRVBGKGo/5y832jcJRSZr
	Oc6A4CYGeoUadga00ATjZPwmuppgp99Y9f7sYRHkhN4Qn30Suw4IcMMyhtgE2HOWIQ4ANkSTGA4
	p5M2u/zlJT5yFfYHmHdxxYTYqMBIvH8zjBTRivm83q2KtMt2R1SHjd9doV24UdTphRIa9/Pdcfh
	YW8978Z7Kf9oJBvtzW/8N+Y3JD4/mLr+7663rS2uiQtX6XmVqTMzTFg7DhNTXNCvHhVOkP
X-Received: by 2002:a05:7301:38a6:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38aadc5450cmr663881eec.12.1797713438200;
        Sat, 19 Dec 2026 12:50:38 -0800 (PST)
X-Received: by 2002:a05:7301:38a6:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38aadc5450cmr663859eec.12.1797713437634;
        Sat, 19 Dec 2026 12:50:37 -0800 (PST)
Received: from QCOMk1gASIiYhG (66-33-8-210.colorado.intrepidfiber.us. [66.33.8.210])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm9551927eec.6.2026.12.19.12.50.36
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 19 Dec 2026 12:50:37 -0800 (PST)
From: <subash.a.kasiviswanathan@oss.qualcomm.com>
To: "'Jakub Kicinski'" <kuba@kernel.org>
Cc: <netdev-bot+sinfo@kernel.org>, <sean.tranchetti@oss.qualcomm.com>,
        <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <pabeni@redhat.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <horms@kernel.org>,
        <willemb@google.com>
References: <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>	<179705745664.3307.12556074402269185082@kernel.org>	<000701dd8a04$c353bc50$49fb34f0$@oss.qualcomm.com>	<20261219121151.5aa1f7b7@kernel.org>	<000201dd8ff5$bb27cc50$317764f0$@oss.qualcomm.com> <20261219123042.36ee0a4e@kernel.org>
In-Reply-To: <20261219123042.36ee0a4e@kernel.org>
Subject: RE: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU handling during format changes
Date: Sat, 19 Dec 2026 13:50:36 -0700
Message-ID: <000501dd8ffa$9984dc00$cc8e9400$@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQFZu7p3DCBC2Gyv1Q8fICZG0eplMgKlZBmhAgYosHcBDzC08gG2zopnAfZ+2gy4ITugwA==
Content-Language: en-us
X-Proofpoint-GUID: BfG-sUwmpjm9ajRAygITwcXp2h_Kg2t-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA4MiBTYWx0ZWRfX54HHvD2HdYLw
 JQsyHzXRd56GMEU3HiNbxCb08H+Qp1yJKd4YW4TeLeWNfeeu++kyPBrrOi8lsfp9Adod9/hQxFN
 lBA5ACFjuBB6btiPEd70wYSLvFjZAXs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA4MiBTYWx0ZWRfXz4IVRQ3CL4Mj
 ryYeTdKzopEi/9MmGjK5HGHqNPLzpZi/uXjI5f41OPFfvFvKXzEAQIcJTUV9GJqwHtCp5ydx0F4
 DDqtDA2dY3u+Tp5QgapB5nvsw/xeALj334/zn1zwIZS4gkcvqF1NeXgEA1p52TehCtcDZZsI9ri
 8NnGPGg2/0BhvRH9eg3YcoRrkQCQh4llLfQ5qCjUYUsVoTUdx6j2CPlDoFeuXcUgYjycwDB1r8l
 6oLAtHnhTyqxcRMWJKXTGOB358lRts4XkEQ/rEy8xA/nSmgNVe/g5sHZ2Ss5dsmMycUawWY2UR9
 CSP3J5vO1DQI5r9WPgJ+5ArOzYI0AqsDRAnWVuqtzldJTC7S8Vc1mgVwHgEUvBHRq4jX251M7UH
 5fR//kBkjLkT+HecyPyDlA1YucxANbMSTbxEeaCVqoBLxwXyQo7QNfc8qWgY8azuA41J8/3ngP5
 2idNFDT8DbKiw7OXfxw==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b26ee1f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=OltkOWFNRHEXGe+8VJKHzA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=J1Y8HTJGAAAA:8 a=20KFwNOVAAAA:8
 a=1XWaLZrsAAAA:8 a=VtQjNLtNT7blzTSX9UEA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=y1Q9-5lHfBjTkpIzbSAN:22
X-Proofpoint-ORIG-GUID: BfG-sUwmpjm9ajRAygITwcXp2h_Kg2t-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190082

> -----Original Message-----
> From: Jakub Kicinski <kuba@kernel.org>
> Sent: Saturday, December 19, 2026 1:31 PM
> To: subash.a.kasiviswanathan@oss.qualcomm.com
> Cc: netdev-bot+sinfo@kernel.org; sean.tranchetti@oss.qualcomm.com;
> andrew+netdev@lunn.ch; davem@davemloft.net; edumazet@kernel.org;
> pabeni@redhat.com; netdev@vger.kernel.org; linux-kernel@vger.kernel.org;
> horms@kernel.org; willemb@google.com
> Subject: Re: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU
> handling during format changes
> 
> On Sat, 19 Dec 2026 13:15:45 -0700
> subash.a.kasiviswanathan@oss.qualcomm.com wrote:
> > > > "This patch series addresses the code review comments raised by
> > > > Sashiko as part of the rmnet coalescing series. Changes were
> > > > tested on QEMU only and not on real hardware."
> > >
> > > And which part of this quote answers the question "[was] the issue
> > > was actually triggered" ? "Tested" means you checked for
> > > regressions, not that the corner cases fixed by the series were
exercised.
> >
> > The patch high level description in the cover level and the individual
> > commit texts list out the issues and corner cases fixed.
> 
> The bot is asking per issue whether it was actually triggered / proven
> experimentally or it's just eyeballed / pointed out by an LLM.
> 
> IDK how I can be any clearer :/

Sorry, I think I misread that. 
I ran unit tests to simulate the scenarios based on the reports from Sashiko
in the older patch series and then validated the patches to confirm that the
issues are resolved.

