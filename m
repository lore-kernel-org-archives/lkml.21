Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797468085;
	b=WTXdfcU6LJE4l8fUmGV0K37NZFXvYQheFDlDdtrzGByaamFXcXJO+rlxAejFmXi1IrbC
	 HHexU6lx11Z7ObmYYwIBZ3V72iU6PQ07pvIdGglaIcXKCOby7bMMKr32jP3XcrXlZW3xd
	 PGAcn0A+5oj6ptBPQTGYkC0jcqVYqdYnilGSE6FSkYc/Z9sdQDIRJbKGq7OGmjnr+VUjQ
	 2l9Prb2+f1Xajh+v9nj1Ki5+mW6cObuDpGARGh6qemR/2BT458eePZu1RMMCLULLSgDHU
	 E0jGoxT1HHghhhHI4x0YpYXJV+cZ4lyQz9kgaB8VNhJEVHGL+c8TcbSX18rgqGnS4mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=88go0DsI58F4HwIUxbH5gWpk89U68GYcrOGBV3hSWwg=;
	b=jIv+JTi/I3YYwm/hX0Hb2RzUMZ4BFt6XFlGYhkpF7MhdDlcvGhAjysdvKAjTOlhcUG6F
	 8BUnIiA9F/ogu2ytZahugu74mbHycl1AJmdl+K8HfDH3Qs/lF+b6iFbJdk4tfzdwcjTXC
	 HHucz5Rvlj8idTkJ0Ni2GVcqsMYdHPPTvt+hbWHKYMJVTPhT10W2qPpLeYOgNin/Ll+6r
	 5d+LtSKjikq5pomNc9BtsGP0yyoeOfTuQOjg1Ll4+3ArtLAycoT7JDalXE1ZLBD2kYzG9
	 dbhxHnmufFdxSqy56oXusc26+P07YR9ixw/S2LPz1Lhnele7HWYFR9+kL9i0jFGsEWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=g7IfWmBV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94ADE606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94ADE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=g7IfWmBV
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH0ScKL2848425
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:41:24 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=88go0DsI58F
	4HwIUxbH5gWpk89U68GYcrOGBV3hSWwg=; b=g7IfWmBVcDWf1ZZoyarIVDfHRcz
	fb4SDeTf/tUdEcguCMISSs/sacOpLhektjiEtgV1n2uiAYyqMIxVLCOyn+35Zxd+
	qrT/F3Hahw/Ws5erTMwZpeDCcPJRU4Ya23k7v7R9zM8Joa9+A0aBY5seYnwN+Slu
	6TZgKGUyjXap2jTtEFFGg2MFY2f3XBU85d46Mr7W5GhtOfIN2yX+ZR0bnHNB/SLK
	FWhQZLCdaOBd0nVhiGLmh7MXTA8u04pIMzM27GCvwbSvbdotdmmLiLlBAA5n11sF
	omr95qXcCoolujI7G4co9p8DQ65QtBHzQ5dNF9tO2H562awAUUjG1T/+rtw==
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm57ur1q8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:41:23 -0800 (PST)
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6b3f6d9827eso85586a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:41:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797468082; cv=none;
        d=google.com; s=arc-20260327;
        b=BpOUUwSs7rCpiaJ9yhXEvvmU4baremckKjkCz224FPt6VrW4i6jdwsb0AibSY11YZ2
         5kTY/sg44tdHGK1ubH74egQZ/zkNbXO7YkeZevh5AheCk8MXk2ISGWdZP2YlkcN5Y0xl
         QDEN+h7bCJMFwfFAC0spHHphjlTb097orsJKuDHDQNmXUVAkRS3RB8az80n/fC2UrC/2
         xkT5J+HEfgnzv7MBbApiZRlW/L+fMcriI2h/KJwyBV+zSzjkBxj2+xDxFLCGEZQ1uoT+
         OXOwa7AEEa2qZXv+WQhkhsAn/uG8jCzzXgZ1p9kYcmC4dFwxc1giGfDK1zfJ2uOG/BlV
         lrpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=88go0DsI58F4HwIUxbH5gWpk89U68GYcrOGBV3hSWwg=;
        fh=rRM9WIuqHpxfFLvyktfYoyVgzaAwzJtRREWtsW5H9HE=;
        b=rNQn9eV/FRQW7i2E/06eDsmmwfnYDYXO7nV9rheNq1OH60Pd/td/A0yEsXbt2+a8sZ
         1GS5T7ywAQDKq/lhnwv55CO1DIBSl3F9FWDeNrBQAoR2+5Cw9OWmC7EnovpVO8KRjwU3
         JNG5EOqhvX5GDQc6FwGa69u8Dyd+C575YhvEUv/BFDFjzFZJpQjQF7xpHi9pKU8gSNos
         s+G8X+oa983T4dZcsWppHP6h6AXJWr6IU2jUIvpGXlDEQPc1dqZM9CbwXJMOOkBRxMNj
         DkRrR5dYc1QS1mqlym0cBSPy8Bv45Mgrna7Iiiu3lpI/AICTqlUhGziXAUZVTOPcgXfq
         Lczg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797468082; x=1798072882;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=88go0DsI58F4HwIUxbH5gWpk89U68GYcrOGBV3hSWwg=;
        b=rWq5MOzmdn+WKz9ZGESA47wN4bm0+31rYCUhtj8ibZpteihIdsK4YgAiGHkjUHCU5u
         lppXtWC7E0sZ4niQAS4uLmE5UeYDidOPW8SzmUb06ybLn1D46FIXVRiabSouVOBeUlQb
         yvTIUf6VW1fO3NgGOR25hd3SlPljAsxgRpVuMxLXmzZlhLRT9yp5g+EUa3/tdVRGHbmk
         rFlGPGZxWfzzLO3Q+5R6xXyPjd2b6IMzH3WjY+WK/Ae7dCkE9sCUj5VaAoEI+7CaVTTY
         FNI9sJjH6L7HBUlXdZ1i+jI1d6VFjui/rJuqaZPyg7bQDduGWpo0Nk1xoNmh0t7oplPQ
         E0cA==
X-Forwarded-Encrypted: i=1; AL+hErGA4FDtWIuBqxu+A7cdiiWZR1kd79HAoLXmPdQP8XVVhDuGRBGnhmTGSsaAI8LR3sqPYHE2PYz6Y2uaDfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjaM9FBKeFfx+zmGwooiKHJZ/hNYAPWBqEG9RyHg/DdarLqpM2
	5Y9NgEAYWMRwZazleZOC+bVXjpDI1RjU40+WaQRKF5JqdSjRJYyZgHo+nnCQkxCaooA6enx2cAp
	6CAs7VRWvLdFA35ZUXFhLuhHTW4UHVhmC6c9BcLt4ExSTw3yY9RA9CrfTc3i+cAsVS4tEysob2E
	/joWloY95Rzke3OVoy53qPCFXN5Ad3qatrVGY1VTo=
X-Gm-Gg: AZFdTZcTbZnA++uRZFrRAPgFSx1ZMao/ywBgwrpbG4P1+WrJ3NOLlr66p34a7pOQiEI
	MWd1BrjNrcDfB4zbNJoceyQTnxv74l2iPRW6KAnLi3e7Y9wj2UD+xhG2YrySvjWtiNhvsxpqyQT
	ovdQ/zHhyoBLwusDcEuN0rsheYh7ttcTJMxbmR7gv8dzCqJN9SnLgH0Lvylblp7Zx0ZE4jxmKeS
	VLg8TrzG8vW8zM99KMRZQV3EUJ1ukdc/u65Bq+T+hp9VTQ5KUwjEy4z9JfHGROVTvY=
X-Received: by 2002:a05:6402:13d6:b0:6ba:857e:ae8b with SMTP id 4fb4d7f45d1cf-6cb350a6c12mr130184a12.44.1797468082373;
        Wed, 16 Dec 2026 16:41:22 -0800 (PST)
X-Received: by 2002:a05:6402:13d6:b0:6ba:857e:ae8b with SMTP id
 4fb4d7f45d1cf-6cb350a6c12mr130160a12.44.1797468082046; Wed, 16 Dec 2026
 16:41:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216141724.1653121-1-usama.arif@linux.dev>
 <ayLPWU6u75qIfimV@gpd4> <41b0d98e-c972-42ba-9b94-cc177be1d6b7@linux.dev>
In-Reply-To: <41b0d98e-c972-42ba-9b94-cc177be1d6b7@linux.dev>
From: Arnav Aghav <aghav@meta.com>
Date: Wed, 16 Dec 2026 16:41:10 -0800
X-Gm-Features: Aa3M54qmGQHuwGxbSKU0V43NdsDrX_MWfemY--jLSu361R-Hxk8-utAdLqgq7Qw
Message-ID: <CANtwnHacBOC1ReCmE3P9AnenYsV_=Go3kME2jR9w3dV116LXEw@mail.gmail.com>
Subject: Re: [PATCH] sched/fair: Use the idle hint to bypass SIS_UTIL on !SMT
 asym systems
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrea Righi <arighi@nvidia.com>, peterz@infradead.org, mingo@redhat.com,
        juri.lelli@redhat.com, vincent.guittot@linaro.org,
        linux-kernel@vger.kernel.org, dietmar.eggemann@arm.com,
        rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
        vschneid@redhat.com, kprateek.nayak@amd.com, yu.c.chen@intel.com,
        James Buck <jbuck2005.linux@outlook.com>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwMSBTYWx0ZWRfX63hmaIC+y9ZP
 QhqcXtZ0Lzas50uaUKqlzY7eWVvoJ73oUTfCpSt1RnEhgwxkUPhU9CHIfAMaTxkWgfLa3nZQb/P
 pjAgE5LkcjVpJihut5v39gYVq5l10FM=
X-Proofpoint-GUID: zvMiM5XRcK1fncbCnGS_oku_OPxSzFQc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwMSBTYWx0ZWRfX9mH4dc0AGaiT
 gdYOXWcJkakgJfRDHUrHYtLBMD/GqlcnINYBpgqbrE5lh0fuDKCPlxd01d6p5dOWV0F4IqqI599
 VE2321Wqcs/uIBhmV2wapdZuGXf2Pe3720TOpwBAj4nBuHU/hfdmG1RVv5u7QmwFlAtbafapNXV
 1tUx8iDmKj9lwn9g3bEFcp5FqjVoSkjADUEMNYzND7DnRLIEpYcE02qfn+jdk6p6/iWwEhbNzvS
 yC6iYRc5MHNv9fmviC9YsM7Gl5ZeymGwHJj3x9LCGW4dbNHq4VjhoGN4TiV/FdmHRJVXKsuwv+P
 0XBibuwdBgBZSNnvu5+oanSWOMEMVTXoIIlPuHpzTXFuRc7aNEMx6dvGA8aodfc3Ch2ohzEH+Z1
 NiWF+kBdSzUGnr8a5oPjTHwH/jl/o/GgPYZ6Yy69kBlOkE7thcfYD3nzbXl2SoRFai6SsPIZKc/
 6rqtW5IQSQQpvx39qYg==
X-Authority-Analysis: v=2.4 cv=Zox4uN7G c=1 sm=1 tr=0 ts=6b232fb3 cx=c_pps
 a=Tczdrg5if7+wQeIJmxD/XA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=VabnemYjAAAA:8 a=5_LJyWZS2TG2du0OALsA:9 a=QEXdDO2ut3YA:10
 a=1oAhN8tkTtOBK6_UvoHx:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: zvMiM5XRcK1fncbCnGS_oku_OPxSzFQc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01

Hi Usama, Andrea,

On Wed, Dec 16, 2026 at 08:40:02PM +0000, Usama Arif wrote:
[...]
> Arnav (in CC) can help in testing in production.

Grace results (72 CPUs, no SMT, one LLC; our v7.1-based kernel, which
carries 61ea17a63719, with and without this patch).

Our prod web service, 20 hosts per kernel, ~44h of live traffic at
93-96% CPU:

  p50 latency            -44%
  p99 latency            -23%
  requests per host      +3.5%
  CPU per request        unchanged

Benchmarks, 6 hosts that each ran both kernels (the patched build
also has a few non-sched fixes):

  DjangoBench p95 / p99  -11% / -16%
  FeedSim QPS at SLO     +3.5%
  schbench -m 8 -t 16    rps +24%, request p99 -20%
  schbench -m 4 -t 16    wakeup p99 36 -> 527 us
  schbench -m 2 -t 16    wakeup p99 7 -> 9 us
  hackbench, TaoBench,   within noise
  MediaWiki

The wakeup p99 increase at 32 and 64 workers matches Andrea's Vera
numbers; a revert of 61ea17a63719 shows it too. Andrea's patch alone,
on the same prod web service, left p50 at the unpatched level (+5%;
p99 -8%).

Tested-by: Arnav Aghav <aghav@meta.com>

Thanks,
Arnav
