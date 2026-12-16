Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415873;
	b=Og1gLxEcxSrHDjSpFY9Q/3fRqFMhR45TdkcE7tNPI2B8oxeb1WsLSnLIV73Iku3GHIg4
	 wjiJOE/FeW068SCJqa5qvU4yqwRihLn8gmMCuQ30i+em0pw4sOP3LeEYyeAIfGpBqnm/a
	 ytkP59FiLAoXGK38/BpvxeQ16oVqM8fdFMsoMdaLFs+nrLWX5FA7E9IYT/FrrDfFAS4gq
	 AgkgYYnPrpmAYcfMfuGOWevEazscpuVk6wWnB7ob2LkPPmXGPfgNA4fpNQL8BdQmKTypE
	 H/xauMUmnPfQv/xadQsmOhHdWF22ebKH5N30U4uQOzVhJ34DvJln0sa4gxETtCpyZEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415873;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
	b=ocqMozLFWKt8PQFEWk3C6PSgxRZJ3JVRDaBTwb9L3YibgEMFD1YkA9MGsr/mNrJ4BxPN
	 wLNXlBRJpQgnHP6+o7wiBZz0N5TOH3iIvu+USTSDqlQK3LqSqZ3EjtOC7LCtaJf8sqENU
	 ZOYcvAXg7hpGVRWpG1NKFFkL0/eC3CM6ayrWymG/axCgdbYbvy+HWOMAsyUuV/RzpNCJy
	 d3OOCn3lPF8pmBLqMsGBSRzmEGszyyNEJ1j2FA765427dbDyHagE23dLZvuJHdVNE5toR
	 eQDmf2klnFtXrwsZBoZ23GUxKBciRHlYQ4GyzAQ1gZSJmRWUxnRgKuqE8g3x4DO45Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fp1qnakr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J+Z6qMK5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51774606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51774606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fp1qnakr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J+Z6qMK5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B9AY3805332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:11:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=; b=fp1qnakrrwTXx68+
	2y7fN77w+1tsY1BBN8MaWRmJSw3LREdLRWq5CoPd7CJ27Qj1UmSazW0HQPK2b9XO
	ioCvAEecIGRKQeJBpMgJswYg8LBUHPr8gAQ+AzfeMtMS7gEUd1DmZGS7p2C7Y7Sb
	xjwS3SCkQ7EbsKXMsrct1bfSHYb+0J+TPufszQTq+qtIHgYge/9SBFcQ0bZTQF1U
	0DRWT1sYlOJpKSYRHH15nmMGesTBBE0Ugq61eFCh1xvb6t+k0wB8eO8BspksIbRK
	d2AvdjEHv0yUlw9jvHDk7+E17kxvKOC9j7Vxlb47sXV1H1W1HMovYP7JSu2FoQQ0
	C+rVzw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs20t0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:11:12 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921286add9fso35726866d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415871; x=1798020671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
        b=J+Z6qMK5iSsLA6vnUjrwCjZ+LKc3GRRYVqIaeGxFOrXdF7t8LZU1P+GJi2MrWl1+7j
         88I5WLaYGBZmt2h7MeP7HMG447fawZvBvBTCgHjcsJAyS9UtwXSJ4DfQVnN2QENgCOBp
         IeyqvnuDm1ezRrG8wjoXvCzyL8LcrJnULyylMsyh70B3MBQwjAxdcIVlEgvFE4C1F+Mm
         tLqsEtFejH8C3VfMhWGOu2cgc3QDQD7nz9Y8X1EBHbpc0RnYAhgiK+X7+evPZVc1IAbM
         BiWniLVg5JSbfP35lo5mhhY9ZBfec3IjATtF+Y5BG5GVj3ppEwFtE79OSIqZZjVZU/WI
         L1Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415871; x=1798020671;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
        b=wQSybuKbFzVUFpsXQ5YpC+xZMr7jyhE0ltkGUgkRwJCH6J1Xwh43OuwrI/22sOsUjl
         AidSD4ir0Xgg8w9/1ATzMiwqRqJRcmFUehKEbG1zaiwlz35jgRgkhDxF00t8h7ufQ+HE
         jp7sfVFDET0tCz4zDjUCvWOcCjyPXHsts0lTqidXyLaPxciySoQcH1+0G44Qzk3YzG8r
         y1icmh+B0HxvSkyBvesf6vVSP9nIzyPjg74ePr55OpY5caPPLhFZvFyodWHfa5YRExDS
         X9iB8D2IuTnFzQXu2xIVnnNBUZqrgMw/W4DAhSKaty4GXgY9H8qMu6nHdZUBC0vuei0m
         5aqw==
X-Forwarded-Encrypted: i=1; AL+hErGionVdutZ0CHeMH5YcAjriDa5QMdx6ZQuhslx9iDBHUVUz6Q+gFRfRfp0KTfvJe4SLW4eplamIiFeX/AM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUSrQ8WqkJK1mmc+cbV3zYoN1AdXAIvpjEQJq/aVnOt2PDjFUz
	Yq4ebnBne1CK+UswIGSL8li2epoB6WCMq5k0yxKXk59P9wxQWmjHHJoPT8aMRHK2aWi+YAm2wgk
	ZHUqdHZsLrkT02+GWAsNej0M7LfKHZjOZse4k+KYVXu1vM+fCjdzhWn29IUAfLimamYU=
X-Gm-Gg: AZFdTZdWbjlduW24fZLXpYKgJRGlN9/dCUbLpPJ/0Rt7G50XvPJX/AXQ0EaDpcWEktC
	83MU0+5SqC2Ch2lzFmuEHCeK9tXtxCHgYNS+tbFpKSQs0d6xmSEmCBsMddR3NcKcMqG10okwJVp
	8FIPr1sQiN7/rV42pjURaZUS09mBAc1bPx5vpvgImC3VnEfpOQhffwn3VmbPe+Ps9J7Z7FdyS88
	60q5qvcZZucmUEXHTRUC7d21svKM4UsiqA4TSMxgI7tSEqAt4j+ys7NNA52O+vRuC1dvdSJzUO7
	mjR9ph+h0SdNf9NXt9+n3pcc8laW+Fkq42rbUS/z0+EFxly0psjKmoX294giEbhj5SD6D2PIBhC
	c/lbKbLrg3NL9wI+D7C53li+kSvG+nHNOixTj/ywSV5ykLQPMtySj/fRwLhFlAexOS+rknx+MLo
	4PgF+AVD0K9Zq6ow==
X-Received: by 2002:a05:622a:5ca:b0:55d:8486:8fba with SMTP id d75a77b69052e-5603ffc7e6fmr20188091cf.21.1797415871397;
        Wed, 16 Dec 2026 02:11:11 -0800 (PST)
X-Received: by 2002:a05:622a:5ca:b0:55d:8486:8fba with SMTP id d75a77b69052e-5603ffc7e6fmr20187821cf.21.1797415870810;
        Wed, 16 Dec 2026 02:11:10 -0800 (PST)
Received: from [192.168.0.31] ([212.5.153.243])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28459sm1635492a12.15.2026.12.16.02.11.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:11:10 -0800 (PST)
Message-ID: <0f9ff2a9-d812-418c-a494-348b497e309e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:11:06 +0200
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
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: Jin Jo <jinjooo0321@gmail.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev,
        linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca,
        jhubbard@nvidia.com, peterx@redhat.com, liam@infradead.org,
        vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
        tatashin@kernel.org, pratyush@kernel.org, linmiaohe@huawei.com,
        nao.horiguchi@gmail.com, osalvador@suse.de, gourry@gourry.net,
        ziy@nvidia.com, joshua.hahnjy@gmail.com, rakie.kim@sk.com,
        ying.huang@linux.alibaba.com, matthew.brost@intel.com,
        byungchul@sk.com, apopple@nvidia.com, hannes@cmpxchg.org,
        surenb@google.com, brendan.jackman@linux.dev, harry@kernel.org,
        kasong@tencent.com, baohua@kernel.org, qi.zheng@linux.dev,
        shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com,
        weixugc@google.com, baoquan.he@linux.dev,
        baolin.wang@linux.alibaba.com, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
        sudaraja@quicinc.com, sukadev@quicinc.com, pdaly@quicinc.com,
        obabatun@quicinc.com, djakov@kernel.org
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
 <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Content-Language: en-US
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
In-Reply-To: <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2263c0 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=douLNevBrtimd63D7eljNA==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=qOQG-nqM748sf2GxuccA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: _0oyoUTxdcNGXQct59S6_YOovly6ZINb
X-Proofpoint-GUID: _0oyoUTxdcNGXQct59S6_YOovly6ZINb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfXwGuf5sKpsibC
 UcT1y7DUV19a7eFkQMy4PvO1mO3fRDdlbll096RRUHT7Qm5uN2WQnm7idu5naLO0Ul3MlcpCSDR
 Oe2oQHtrHYL6ObAKf2mxrVXeAhcBVNQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX8JpXK26pIQ5P
 QKgC53aXsNvZheEDcACmlT09A5fD3RS7xH7Ee7IfxghHn+90qUfDKB1oGW0sjPQ2wgO16Ho+QNO
 QABAxsvJzUjLv3aeycVNfpQNTvnZTs9owjo9XMF+wLEsXxZFCTFijQnpYjNTy8PkLjTGcrGm0Qx
 wcIMuiLbtMra1Qr3hB1p2lP26IYzzUxJZR8lxVZwrpPCrCJ8vBfJ5WGBvcfIpfO1JNWuXRMEDa5
 uOuhyYsac/Tc8wsAmg7q1BcnRBwjVWewUylpH6pXYAbFzA6zcNd/VvgtBATPtYCjqKiJtUarqqP
 7RfwGIi4Fyj99U9J8OviBYGf5dmKqzBosYo637hzy4ogPk/zBQvMlxwgMHzuOKeeDVD77z6NKNe
 5b2TlbXx18+0hOkvjQ4TpXGoOoPg2o9hmx9IA+1ryt4gOIOb1ThMFNuNhZg1SBnwnK81H+sI9fd
 WtJj3L/PLxalEfSkHxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

Hi Jin,

On 12/15/2026 5:11 PM, Jin Jo wrote:
> Hi Georgi,
> 
>> Figure out if "ceiling" the right exposed semantic, or should it be an
>> exact target that fails rather than falls back
> 
> I think an exact target would be more appropriate for the
> ZONE_NORMAL -> ZONE_MOVABLE use case. If allocation falls back to
> ZONE_NORMAL and the migration succeeds, we incur the cost of copying
> the folio within the same zone. With an exact target, if allocation
> in ZONE_MOVABLE fails, the folio stays in place and no copy is needed.

Thanks! This is a good argument.

> Is there a DAMOS use case where falling back to a zone below
> target_zone would be useful?

Probably not. I will take your suggestion.

BR,
Georgi
