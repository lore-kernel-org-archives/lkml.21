Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797468090;
	b=elB/KJEUHCV4Av23seVhSFcUwWOy26rFip5+szcm8GUfgtbtYg7yDzQlBG2OT0DOCRjv
	 NXu8njgPRBRfNA0giHbGybh0mpyh2fuuMUJ6Lxmjq+y/WXxO1mp/UODJ1BddDyXEWOhwP
	 FsAp3jMQ6hxjzN27qWbGezhaocewjP75IhPP4OJQoZBW4uSlr9VO/yt5kIbFeMMQymF08
	 fyU9L8wd9aBNgYRACXNx/qOI0B3/00aMgXqN4GTNVZm5cT77RKPJfM1MUE0/x6czOVRC1
	 dZwC01zY8wwwzjRwRUHsPPKSqoLmJxvUhdITQaPPyP4YnNhYGxZf//Q2EpP7pSWyOFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=GPIvId4OeOG5QL9Y2lMqm2E/r7EoujE0VUewRUZAIPg=;
	b=VqE9b2qaCFpEpY3+/plrPimtPOdms/pIO5UV6ycWI14hu2hqWPbtg5fwIATyuXSNkn5E
	 b/P2I0MeVjX8jY3dC2YUSCW7qRH+iDrf9W6koNrkoyJMx7vqKDLzC+MJuiqtzAQnPpMf1
	 tiQMjkle0qh5wrnyXVrSGeiDInDfPwQpwF4mtY9H0vH0XWPR7jaUomOZfBnJYeHzxyP7s
	 fql4b3vInLER30y9GDqIgz13xzwiS4tZX9h8x/6l+G+0D0DGP+IBrMp4+YX/TI22M5SIe
	 zSwPfVmlCRI50IrihkApVX9861QSNm100cAXVd2vJ4fvcg4F06ZlJrOb6Pg/j3WzTug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GXvypRgS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A04606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A04606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GXvypRgS
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNrch41531376
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:41:29 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=GPIvId4OeOG
	5QL9Y2lMqm2E/r7EoujE0VUewRUZAIPg=; b=GXvypRgSLQbkUBJPb0pdM8m8iZy
	BdRCsUm8HutByBQxHLB0CxGniewJ7Js0sGjC2Rx+EhMlhcBvKM3AF2ubIhoyzx8H
	DTHFhqhhuNgapx2iUDZxHwK4NgT9N1x3syTpntzaHu0vMiyOIDj7MHwaUAcIkmV5
	34DOkiCdTbQbAZ11hwr5fWGnjYEQdwuuXM+kqAZRoBNXld27zYxd8uYnwSGqTYR7
	X23hBATo+2H9Tvrzyyzs2iNbs67ZgdxZxJ11p3Ia/J+NSfCb616lYXwbBZ1RQNxV
	JhWWhD0vlAtWKselpi8ZXW3sKPkCr0EOy4KsiLdyvV405yRqggsCRZ0TGvg==
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jkh83fy9b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:41:29 -0800 (PST)
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6c5aef1e2b3so113401a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:41:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797468088; cv=none;
        d=google.com; s=arc-20260327;
        b=M6RBpQU23ftm8O/2noye+byQh3+9CPY4RtaeYqtr+DtZTvgiy4Abfvq5EnKeICEa1m
         A3fUNVLAVX1QUBZ0pvcrNkTPTPE14yXcahbXuLI0ngZxuyQSCm6T8zrVOl0R0ryiDqqT
         J+fjHtZuitRd/uTi9QESXr7ZVnImWlMrCwIJi+4MwPf4/gLCFI505KMukp0HBo2Rt2Lk
         OJsSrEDaouNKCHdw2HPxgrSdYTyOZse4HQng1/ga0uVdYpZOtfmEfIeWMlLJjbb8NjVN
         7qIRhoq/wuJrtdVtZlXC0MZZ2W3M14kABPzMrta4hS6uja4kc6lz6jwoJw0dsan+6W6t
         fg+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=GPIvId4OeOG5QL9Y2lMqm2E/r7EoujE0VUewRUZAIPg=;
        fh=mxIBxwJVi8ruaUgrqkmKhKmqcON8Vh4o4Izz20qje+s=;
        b=fcQ89KE5HyAT5ZB2YTAOMyVp4SWW9KSRwH8R6fmw0fEtPvsW2viZ7IXI33iuY9+I0M
         4ZFgy7SvIUBCZCYwuYpDxJyk+6KbVCUrYKqnaRZSQutDN2AFDh/7kbJhnWP5rk7FStvQ
         UbcyfqwiXTo4XGhthwmsbLaP0HGOyAj5mztOGO4A+XvTT02wBe4qTxMT8w7yDZDIoK5u
         NnvFzx6cvirpfys5j2g/Kx68cb06fWHXLCKnL+jxq2Es51WR9VzT2bxKTCAI5SPoUogl
         RaSRWIEsq3KF73Wv71QPqWefAtjxoxdon7Z8H0zIsR4AqH9HXQTS/CxQXJoGCxRfRmn2
         Wqmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797468088; x=1798072888;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GPIvId4OeOG5QL9Y2lMqm2E/r7EoujE0VUewRUZAIPg=;
        b=C5YPzvUzjewnGVn8x7gS/+aiE66rdEYV4Pq6I+cC6pWNu6vg2vkt/VGmohhODBrUlj
         Kc1pCbVLacJ41mywpYdI/+ieuS7T2T5y9ab7b3HOCHgJc2/xrVp/upVMtDTXP7SoD+oc
         Y0QwT4zGTApEKaSbTkMFgUA+Gq3TkryfDoD7ZLIeBngzjawE4IZ6FN2GgezusUFlxh0R
         EQPKFCzPndwBog/tuMAPRNIA2XigNH9tYPybLz2Kp9yO7ZUDnsXHsek3DDJ8kW4QAhQO
         goJ3q1X32WIJe1XC59P9Pz/Pe+O1wjLBWvhiCixYNEx0jRXdzGFNqoMjbuM+iiL9l+bJ
         w4lw==
X-Forwarded-Encrypted: i=1; AL+hErHswDd+8BiANuzhtv0a5NBfOceOgPvUqZnWFfVVyNILD05XyZbb+WVqe5y/pIo3lZn2M8//14E3kveky6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXqf4rHhmb1H0+/ES8GGCVXy6sM2Kb72yl+PL12F5ADpcYv4Vd
	EdzXayq7YXjCLPUOGnKEnuCaviyISgyshxbt3hI5ftfoxP5emI6rGmxvmxl8uP811qxtGi460+L
	qfFwBlzbsfkWYi/vpggZn3wDCKlb1xg2vkGGNUusEP7B1BDIYB+Jteqm+xfE5c4SD5/oVsD90dh
	CA9LkszpUKla+rk3TSQnwvrTOdhxhqat4cg2U9ad4=
X-Gm-Gg: AZFdTZeSeV7fkd46rUipzZb7AicVoAqq1307cjzsWNGRoPIxJZc9BWkSc3GNy3XycGA
	14pIidjcu7o1/mXzVHBKXn60IFVIoshPt3azeQ+KMCzbadt+A0ivUoAB4ZiCSnz6yAetVK0eZlS
	J3jAzy9escsZ6OMisBcpsxt+qSJzEJNauGc71uEomsjFsNcm7E33wzoDVutSfxcIFxcSoBqQJJC
	6dwMele2cPHdJeB1WfCNWl/lCoh0h7GqpKu0LCpH/3DKv39KDiKreUmbGaMQYGW3+g=
X-Received: by 2002:a05:6402:13d1:b0:6ba:6fc6:b27 with SMTP id 4fb4d7f45d1cf-6cb349b6336mr133325a12.16.1797468087931;
        Wed, 16 Dec 2026 16:41:27 -0800 (PST)
X-Received: by 2002:a05:6402:13d1:b0:6ba:6fc6:b27 with SMTP id
 4fb4d7f45d1cf-6cb349b6336mr133306a12.16.1797468087555; Wed, 16 Dec 2026
 16:41:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216174419.2427463-1-arighi@nvidia.com>
In-Reply-To: <20261216174419.2427463-1-arighi@nvidia.com>
From: Arnav Aghav <aghav@meta.com>
Date: Wed, 16 Dec 2026 16:41:16 -0800
X-Gm-Features: Aa3M54pQZp9T5jkrk9VsR_SGp_46tEwdXTcIiV2eA6t09Q5maaQSaZSuXE3nwJk
Message-ID: <CANtwnHaH+wRVJ3UgTsAd6C2HaHMrsfiA9gkKihfyON8=uXygow@mail.gmail.com>
Subject: Re: [PATCH] sched/fair: Ignore marginal capacity gaps in asym idle selection
To: Andrea Righi <arighi@nvidia.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
        Juri Lelli <juri.lelli@redhat.com>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Dietmar Eggemann <dietmar.eggemann@arm.com>,
        Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
        Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
        K Prateek Nayak <kprateek.nayak@amd.com>,
        Chen Yu <yu.c.chen@intel.com>, Usama Arif <usama.arif@linux.dev>,
        James Buck <jbuck2005.linux@outlook.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Authority-Analysis: v=2.4 cv=fe04WEQF c=1 sm=1 tr=0 ts=6b232fb9 cx=c_pps
 a=Tczdrg5if7+wQeIJmxD/XA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=VwQbUJbxAAAA:8 a=wuW6rMLIEX_FtFlowCoA:9 a=QEXdDO2ut3YA:10
 a=1oAhN8tkTtOBK6_UvoHx:22
X-Proofpoint-ORIG-GUID: mk1Yn257hD4i_xgkVLnYmB2Sl37QuO09
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwMSBTYWx0ZWRfX7vSqN/3PU/zR
 Qx2/62GUsUWUzT79YzbkkmF8E+8dGbDSV6Gh8B659plbdQHQdI4/Z9B7DtR36dn4jtBsind8g53
 CHrZFgTIGKc5bdYhhrnRZD11atiut18bD5zGlCum60J/P3MKuK1dNmXObpULh7sQR1Z4O+gfjR/
 P1XhB8htNLvO1yq2pjATzmD5ncB6j55ltbt0XhkChOq/si7MmOiHwv+P7fvHTzu9vX8oEpdLQI/
 LwbjDH83PbTjBmFGsqp83tgLjgZ7IzCQxv81aOqSEPEVfL609ni3dFhM3aRWLHhPBrNNIIrIfNT
 1HUoHpzVDX/xFYg8RJiV23FkLGf2EBjpwqtyVVcPnYB2KfhY3iFFqTvRhfuLsPw+n0P77WOcFZa
 ZaxmFsb6Bbi14H2C4Uj8olx34WkPFIxbQ94dTVCTkrv/+0u9LwI6oiHutOxHRl8uapZfkvwXAte
 fENQip/krTgA0Wohu3g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwMSBTYWx0ZWRfX1ccBUmf5mO58
 vp28xenjYCZVrGh0HUlr76/j3TJ1MPSL5QvLORSMoboxUy4n+bUUN1KDXfMhkM3zElnGCdSw6wS
 Q5nykeLR1G94y1Vr82O1DDa9zE86ql8=
X-Proofpoint-GUID: mk1Yn257hD4i_xgkVLnYmB2Sl37QuO09
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01

Hi Andrea, Usama,

On Wed, Dec 16, 2026 at 06:44:19PM +0100, Andrea Righi wrote:
> Such a task never passes asym_fits_cpu(), so select_idle_sibling() skips
> all its fast paths (target, prev, recent_used_cpu) and every wakeup
> falls back to select_idle_capacity(), which scans the whole
> sd_asym_cpucapacity domain looking for the idle CPU with the largest
> capacity.
[...]

Results on Grace (72 CPUs, no SMT, one LLC; our v7.1-based kernel,
which carries 61ea17a63719, with and without this patch), from our
prod web service on 19-20 hosts per kernel at 91-93% CPU:

  p50 latency            +5%
  p99 latency            -8%
  requests per host      +1%
  CPU per request        +1%

On its own this patch doesn't recover the regression here; p50 stays
at the unpatched level. On the same hosts, Usama's idle-hint patch
gave p50 -44% and p99 -23%. This fits your note that the patch
doesn't help when target, prev and recent_used_cpu are all busy [1],
which is likely the common case at this load. I haven't measured how
often the new fit path triggers here.

[1] https://lore.kernel.org/r/ayLPWU6u75qIfimV@gpd4

Thanks,
Arnav
