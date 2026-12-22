Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960637;
	b=nwRY1KdpRBQNxPcSw317KliErgbNM2U652nqzQfPXwUpvcL/HvXlaBy8NIJLs6Tx+Zl2
	 2I5NiVU5L0ZdilLh8iOzJycuQpcUoV4QDLDkBTM/i3XivkfOzeNp1O6f34Eo2Q/vcsZGl
	 pPIEFp526IwpsEXsqE2oWaFxRlrO0OMefuszaOCxMO7fpMMDv/AcItizWzBZOTqP++/R5
	 4S+dMspZ4QmFSsK9v0TuAnojJQ5aPTxP2A/HLoyALQbydMrmi63Z+qGDbJQVopbx3nFSB
	 EZA7mG6wbHvlfWylvhVjqylVBRSEWAPNgY7L+7ZfcG5/PbqsH+gl+X7U/cDsSxG91AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kK/2FJlFsaZ1QB6MiCw+wN3Gi57hPqAz+2ZDssm9WG4=;
	b=O0BVAZfEMUmS4bwaqI2XnsAsIDZtgSblnaUVUkoeOs7UK2PuLNekiRIjzaMxwYUIjgvn
	 dUlhOGE3VsSwJDpmw5OC6ahciYAsYgyVznnXvnXs8YJdt6joAwqiDIYUspRrQqY8eJIyc
	 XrheY1Ug6TmFlIKoHn4Sq7Hsq6GZ8mta5Vvt64TstKmurcwH+Anyx80YPsdlBXdZ+mdSe
	 ubBLsLv4eXMxZhx2xVeHKk9ZoASqNNM97bS9gq43sTHLD1Wl5tDEC0siOeaDtsmzIa+j9
	 n/Wm/WJF8g99CAZABSaEEfhuxrPJFzOVej09XMOIM6j9pbK7R2TGyC8Ttrt/3arCo/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LVwc/wh7";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B71606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B71606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVwc/wh7
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f712c0186cso6989055ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960636; x=1798565436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kK/2FJlFsaZ1QB6MiCw+wN3Gi57hPqAz+2ZDssm9WG4=;
        b=LVwc/wh7sG6eo2RMWChZImgWnWpGt9Erb/i7dmrymi0A3slNxAIw458B1nWwPTy51o
         5hPonvO5A50ZsgUgK4YrggllsOQvNbn0PLM1SyIocHQY1sQrH+khK8CfEqhHWUObBoWm
         j46autPx5fPuavnmne9A2OhEQUPqIXDOwhrvHGykUsGrIrUt0nNLvbkxNhflsytnXz9j
         Y5MOo2pMLGZMgha/LGnpM8RGhuUzCBBnBeO5C1xhZzES36DUtZGuW6U0WBwOq70iiQgN
         9qnmaJGgo7bcyq/sNP2YG4TvCCp35u7DgjV6WOCFrg1tu3xUkjBu9Sz0fT5INhZASFQF
         GYiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960636; x=1798565436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kK/2FJlFsaZ1QB6MiCw+wN3Gi57hPqAz+2ZDssm9WG4=;
        b=CERiPl3OQhaAEqcKDBeOxdcPtYAggdxTywB5pw6r5dcwQqD0px5BJKtmU3SkN5VxVH
         PbSuXOaRwfDReDllniv5u9xbNwsRSWoIhGMsRo95J3buGka/FP8UCgpBGoIVU3FFBgS2
         E2MYH8Xoszd1q/NcRovGKK1YCWenIAJ3+gVycCohWOaOrIQZOph58tKOhaGAeO2J+7B1
         hK6dqzTIIvsuZxqxQVghCx1sS9oIc8w7/hIdOnDe36IQ1iGYyvbZijR0DEnp6J4ezNW7
         jW0twZY4DKVwpHP91+s6No4WpnmcbZK2f2GaPiEWFq9lNbyw8NTxxkjFZ37UzeIW++HZ
         C+JA==
X-Forwarded-Encrypted: i=1; AL+hErFOei8sqksYPnCtmyDqhiwIQD/RXY3nQ10pXwhqLq9cVQPVogMjEZ3f67Am2KoBoqZ8aZNmbjQT428SYn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuZD5UfzvQGpG9YDyPwJDILl/471RnLiTreuwk+Gww0ZlXTfiE
	smyOLsyJTmcI9q6K9kK7RrHfGbwNGvyod/Fbe1+x5HYakqGXWxoVpNc7
X-Gm-Gg: AZFdTZdlTUflZqoeZfXiiQIyJLdLNw6g+cSiVAR7xAbvS69hbL+CZ+RkS5CLvvOcxYQ
	E1zi/WLYzfqMW0BhQaSyOJSgguhBkt9M78ehEIN8QEB+CQtYO6LlZVfcCfKtn6oAIX+9bpV+jEm
	TMllgTSXi9FhH9l8WmOuPqs6TR9YY5AQuji/dG+v0PPhjQlGPWMWFiB0LljbTv6F73qqUqrLFIP
	lHg5SeINjI0YS+IjIQuLDLgtR+Hp016Qj4bDUMBauEwFKaQasz2IBOJDoxT6E6ZvP6YS7KS7+0p
	qRQJlDB4/b7qwsXecTKPeYBniG0ch+edfYxlPXE9u6TMTI/mQCsv20BxbO6iy9ra4RkDYx1D3Og
	3Rr6qj8uk4uu70RINA8F/xVWSw/Twdskg04UQzFEHxcu9YooKeobWfGGJkIBODkhlkfO2873JrU
	ncDIA2PvhpSZL8Voo025NjlP0lYIrm9ScyRuH8vRaJ927peTFO5MA/+KXNBX6o843taHd3hy2z9
	Di410NoDd0kgmKfQVqsAbaxafEZYZk52jZQFkRISOWenMQ/HS3C5gd2o73ziBve1Gz7Z9+KpMXg
	byLmO9hjzkkCEE/LbtDwhCUMPJ8pIT58qb5YB9Lsx9czjmH/IxRiiencjA2XAeRgsZcDDnFcmO9
	eItv8VlVzhEDR1SGLWLXvAnxjdQxV6a4iadeLr8Ffdqmu/PdjHNLcnFe+YxryInbtmYKjdVEhiw
	==
X-Received: by 2002:a17:903:2302:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f77233b21dmr28633325ad.62.1797960636407;
        Tue, 22 Dec 2026 09:30:36 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-f1ff-88c0-4a48-f34e-97d5.dynamic-ip6.hinet.net. [2001:b011:2019:f1ff:88c0:4a48:f34e:97d5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm70318155ad.46.2026.12.22.09.30.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:30:36 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Chen Yu <yu.c.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Andrea Righi <arighi@nvidia.com>,
	Christian Loehle <christian.loehle@arm.com>,
	James Buck <jbuck2005.linux@outlook.com>,
	Usama Arif <usama.arif@linux.dev>,
	Tim Chen <tim.c.chen@intel.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC system
Date: Wed, 23 Dec 2026 01:30:26 +0800
Message-Id: <20261222173026.53806-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130081607.3814336-1-yu.c.chen@intel.com>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 2026/11/30 16:16, Chen Yu wrote:

> It was reported that scanning more CPUs on a system with a small LLC
> benefits the workload more than limiting the scan depth, because
> scanning more CPUs does not cost much and work conservation is
> preferred. After commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support
> to select_idle_capacity()"), James reported that one CPU-bound
> multi-threaded work on his big.LITTLE arm64 board Orange Pi 6 was
> impacted a little bit.
>
> Expand the scan depth so that systems with fewer than 32 CPUs per LLC
> behave like a 32-CPU system. This way, the scan number can be scaled up
> for such small systems.
>
> The effect is as below:
> nr_idle_scan before -> after the patch
> (LLC = 8, 12 and 16 CPUs for example)
> Cell format: util_sum : nr_scan before -> after
> Util% = util_sum / (llc_weight * 1024)
>
>   Util% | LLC=8            | LLC=12           | LLC=16
>   ------+------------------+------------------+------------------
>    10%  |   819 :  7 ->  8 |  1228 : 11 -> 12 |  1638 : 15 -> 16
>    20%  |  1638 :  7 ->  8 |  2457 : 11 -> 12 |  3276 : 15 -> 16
>    30%  |  2457 :  7 ->  8 |  3686 : 10 -> 12 |  4915 : 14 -> 16
>    40%  |  3276 :  6 ->  8 |  4915 :  9 -> 12 |  6553 : 12 -> 16
>    50%  |  4096 :  5 ->  8 |  6144 :  7 -> 12 |  8192 : 10 -> 16
>    55%  |  4505 :  4 ->  8 |  6758 :  7 -> 12 |  9011 :  9 -> 16
>    60%  |  4915 :  4 ->  8 |  7372 :  6 -> 12 |  9830 :  8 -> 16
>    65%  |  5324 :  3 ->  8 |  7987 :  5 -> 12 | 10649 :  6 -> 13
>    70%  |  5734 :  2 ->  8 |  8601 :  3 -> 10 | 11468 :  5 -> 10
>    75%  |  6144 :  1 ->  7 |  9216 :  2 ->  7 | 12288 :  3 ->  7
>    80%  |  6553 :  1 ->  4 |  9830 :  1 ->  4 | 13107 :  2 ->  4
>    82%  |  6717 :  0 ->  2 | 10076 :  0 ->  2 | 13434 :  1 ->  2
>    84%  |  6881 :  0 ->  1 | 10321 :  0 ->  1 | 13762 :  0 ->  1
>    85%  |  6963 :  0 ->  0 | 10444 :  0 ->  0 | 13926 :  0 ->  0
>    86%  |  7045 :  0 ->  0 | 10567 :  0 ->  0 | 14090 :  0 ->  0
>
> With this change, the regression was gone on Orange Pi 6 and Radxa O6.
> However, this change can not deal with the performance regression on
> Usama's 72-CPU NVIDIA Grace arm64 server. More investigation needs to
> be carried out for the large asymmetric CPU system [1], considering the
> number of idle CPUs besides the utilization in SIS_UTIL, e.g.
>
> Since Intel servers usually have >= 32 CPUs per LLC, this change does
> not impact Intel servers much. AMD servers have 16 CPUs per CCX, testing
> on AMD Milan showed no significant difference on redis/mysql, and a slight
> improvement on hackbench/schbench:
>
>   =========================================
>   hackbench threads+pipe
>     num_runs:      5
>     host:          AMD-Milan
>     kernel:        7.4.0-rc4-sis-patched+
>   =========================================
>   G   FD  | baseline s/se% | patched s/se%  | SPEEDUP | RESULT
>   ------------------------------------------------------------------
>   1   1   |   6.352/ 7.57% |   5.680/ 5.74% |   1.12x | noise
>   1   2   |   6.225/ 8.75% |   5.624/ 7.27% |   1.11x | noise
>   1   4   |   8.834/10.23% |   8.799/10.24% |   1.00x | noise
>   1   8   |   4.833/ 1.70% |   5.060/ 1.72% |   0.96x | noise
>   1   16  |   5.471/ 1.61% |   5.551/ 0.60% |   0.99x | noise
>   1   20  |   5.220/ 1.17% |   5.298/ 0.82% |   0.99x | noise
>   2   1   |   5.558/ 6.23% |   6.114/ 8.63% |   0.91x | noise
>   2   2   |   8.056/10.44% |   8.029/12.53% |   1.00x | noise
>   2   4   |   5.292/ 1.26% |   5.152/ 1.89% |   1.03x | noise
>   2   8   |   5.493/ 2.15% |   5.403/ 3.38% |   1.02x | noise
>   2   16  |   5.557/ 1.68% |   5.407/ 0.88% |   1.03x | noise
>   2   20  |   5.224/ 0.68% |   5.341/ 1.19% |   0.98x | noise
>   4   1   |   6.047/ 2.89% |   5.797/ 4.41% |   1.04x | noise
>   4   2   |   5.597/ 2.19% |   5.791/ 1.77% |   0.97x | noise
>   4   4   |   5.397/ 1.62% |   5.501/ 1.18% |   0.98x | noise
>   4   8   |   5.468/ 2.67% |   5.155/ 0.95% |   1.06x | IMPROVED
>   4   16  |   5.989/ 3.31% |   5.507/ 1.36% |   1.09x | IMPROVED
>   4   20  |   5.267/ 0.79% |   5.101/ 0.60% |   1.03x | IMPROVED
>   8   1   |   5.322/ 3.12% |   5.273/ 1.96% |   1.01x | noise
>   8   2   |   5.531/ 2.38% |   5.367/ 1.64% |   1.03x | noise
>   8   4   |   5.672/ 0.70% |   5.814/ 2.60% |   0.98x | noise
>   8   8   |   5.037/ 0.93% |   5.100/ 0.97% |   0.99x | noise
>   8   16  |   5.455/ 0.45% |   5.290/ 0.39% |   1.03x | IMPROVED
>   8   20  |   5.388/ 0.36% |   5.285/ 0.18% |   1.02x | IMPROVED
>   16  1   |   5.519/ 2.49% |   5.296/ 2.10% |   1.04x | noise
>   16  2   |   5.398/ 0.77% |   5.503/ 3.05% |   0.98x | noise
>   16  4   |   5.274/ 1.72% |   5.363/ 1.72% |   0.98x | noise
>   16  8   |   5.416/ 0.37% |   5.185/ 0.20% |   1.04x | IMPROVED
>   16  16  |   5.596/ 0.41% |   5.337/ 0.24% |   1.05x | IMPROVED
>   16  20  |   5.292/ 0.88% |   5.076/ 0.55% |   1.04x | IMPROVED
>
>   redis (redis-benchmark -t set)
>   =========================================
>   THR | baseline rps/se% | patched rps/se% | SPEEDUP | p99 ms b/p  | RESULT
>   -----------------------------------------------------------------------
>   4   |  1492165/ 0.76% |  1480823/ 0.00% |  0.992x | 0.541 0.546 | noise
>   8   |  1665556/ 0.01% |  1665501/ 0.00% |  1.000x | 0.490 0.489 | noise
>   16  |   984279/ 0.60% |   974545/ 0.00% |  0.990x | 1.124 1.109 | noise
>   32  |   887091/ 0.01% |   883212/ 0.44% |  0.996x | 1.713 1.721 | noise
>
>   mysql
>   =========================================
>   THR  | baseline tps/se% | patched tps/se% | SPEEDUP | p95 ms b/p | RESULT
>   -----------------------------------------------------------------------
>   8    |   151897/ 0.76% |   152428/ 0.54% |  1.003x | 0.07 0.08 | noise
>   16   |   294014/ 0.59% |   296699/ 0.28% |  1.009x | 0.07 0.07 | noise
>   32   |   386817/ 2.18% |   377835/ 0.31% |  0.977x | 0.09 0.09 | noise
>   64   |   560950/16.97% |   481494/ 5.68% |  0.858x | 0.19 0.23 | noise
>   128  |   752079/ 4.92% |   729685/ 3.89% |  0.970x | 0.36 0.38 | noise
>   256  |   772771/ 0.62% |   771630/ 0.21% |  0.999x | 0.79 0.78 | noise
>
>   schbench
>   =========================================
>   T   WRK  METRIC   | baseline/se%   | patched/se%    | SPEEDUP | RESULT
>   -----------------------------------------------------------------------
>   2   8    rps      |  1683.8/ 0.04% |  1681.3/ 0.10% |  0.999x | noise
>   2   8    wake_p99 |    10.2/ 1.96% |     9.8/ 3.82% |  1.041x | noise
>   2   8    req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
>   4   16   rps      |  3369.0/ 0.03% |  3353.9/ 0.44% |  0.996x | noise
>   4   16   wake_p99 |    10.0/ 0.00% |    10.0/ 0.00% |  1.000x | noise
>   4   16   req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
>   8   32   rps      |  6724.6/ 0.04% |  6722.0/ 0.16% |  1.000x | noise
>   8   32   wake_p99 |     9.8/ 2.04% |    10.0/ 0.00% |  0.980x | noise
>   8   32   req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
>   16  64   rps      | 10933.0/ 4.10% | 11179.8/ 1.80% |  1.023x | noise
>   16  64   wake_p99 |    12.0/ 0.00% |    12.0/ 0.00% |  1.000x | noise
>   16  64   req_p99  | 10051.2/ 0.13% | 10051.2/ 0.08% |  1.000x | noise
>   24  96   rps      | 12970.1/ 0.22% | 12971.0/ 0.48% |  1.000x | noise
>   24  96   wake_p99 |    13.4/ 3.81% |    12.4/ 1.98% |  1.081x | noise
>   24  96   req_p99  | 10179.2/ 0.21% | 10185.6/ 0.21% |  0.999x | noise
>   32  128  rps      | 12613.1/ 0.09% | 12667.2/ 0.11% |  1.004x | IMPROVED
>   32  128  wake_p99 |    37.2/ 3.55% |    34.2/ 1.43% |  1.088x | IMPROVED
>   32  128  req_p99  | 10467.2/ 0.59% | 10358.4/ 0.06% |  1.011x | noise
>
> Link: https://lore.kernel.org/all/20261113153157.2495664-1-usama.arif@linux.dev/ #1
>
> Fixes: 61ea17a63719 ("sched/fair: Add SIS_UTIL support to select_idle_capacity()")
> Reported-by: James Buck <jbuck2005.linux@outlook.com>
> Closes: https://lore.kernel.org/lkml/CY5P221MB09262B7D6A68954CC1B3199FBD442@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM/
> Signed-off-by: Chen Yu <yu.c.chen@intel.com>
> Tested-by: James Buck <jbuck2005.linux@outlook.com>
> Tested-by: Vincent Guittot <vincent.guittot@linaro.org>
> Tested-by: Christian Loehle <christian.loehle@arm.com>
> Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>
> ---
>  kernel/sched/fair.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index da0d9e19c457..15ddfce49cb7 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -12936,9 +12936,16 @@ static void update_idle_cpu_scan(struct lb_env *env,
>  	tmp = min_t(long, tmp, SCHED_CAPACITY_SCALE);
>  	y = SCHED_CAPACITY_SCALE - tmp;
>  
> -	/* equation [2] */
> -	y *= llc_weight;
> +	/*
> +	 * equation [2]
> +	 * Scanning a small LLC is cheap, work conservation is
> +	 * preferred over limiting the scan depth. Treat a small
> +	 * LLC as if it had 32 CPUs, then the number of CPUs suggested
> +	 * by SIS_UTIL is scaled up for small LLCs.
> +	 */
> +	y *= max(llc_weight, 32);
>  	do_div(y, SCHED_CAPACITY_SCALE);
> +	y = min_t(u64, y, llc_weight);
>  	if ((int)y != sd_share->nr_idle_scan)
>  		WRITE_ONCE(sd_share->nr_idle_scan, (int)y);
>  }
> -- 
> 2.25.1
>

Hi Chen Yu,

A data point from a small PREEMPT_RT system: on a Raspberry Pi 4
(4x Cortex-A72, one LLC, no SMT), this patch reduces "perf bench epoll
wait" throughput by about 13%.

  ops/sec, higher is better   runs  median  range
  v7.4-rc7                      22   37093  36566-40874
  v7.4-rc7 + revert             12   42789  41471-45187

On v7.4-rc3, which does not have this patch, NO_SIS_UTIL gives a similar
drop (43222 -> 37586), with about 19% more CPU migrations.

My guess is that the benchmark pins its waiters but not the writer.
On RT, ep->lock is a sleeping lock, so the writer can
block on it and go through wakeup CPU selection often. With the deeper
scan it is then migrated more, which costs more than it gains because it
only runs briefly between wakeups.

Li kunyu reported a hackbench regression with this patch as well [1].
Should this one be considered part of the same trade-off?

[1] https://lore.kernel.org/lkml/9f423d1d-e55a-a516-754a-ce3d57766eb0@open-hieco.net/

Thanks,
Yiwei Lin
