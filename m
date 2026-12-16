Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414712;
	b=4y5iOC/BSiVvYhRR3ygSi28nhar7zXShoxN/39v5d1erCA8m0VOmMfXAEosnt288SYRz
	 R/GOQNVsdOlSWp3C7P0PONLk5s8Nw2nFF5/DS3LMVMGqHNsGhhM3odUpk/zli1mzCsWvD
	 r72w49KEII+Dt5B13+tRMWfvx0zgp6gZWFNRQry1u0HSuY/xyylWH8RQ1y7zf4GiWOyfH
	 eIrUqBPpa++2xi0FamQo6AYFlFNntyHU0o/yH/T43VzDbxdwS0rozSzkGmNEuji3fRyUg
	 vaEuxTHb0g4AxeyWIangrLU0XGxnM02K1xrV2w1ZhXiwH3D+kOxnvQD/jI87lqn2LXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414712;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=N3vcqH86EbUbbkswFYNHd2bid/MJhQ2lO0EMMexQEmw=;
	b=pvuE4sLori3/Pc2CZb/E1mOs7ZmmcYHNwEZX+AM/+BFAEAFci7egeEhef5rnRDCDyJvA
	 wGmhZXpnz3o56Dj2kHHJFdC25vzWSysD3VbxUegZ719NY4L7qysSYO0M23GcFJV6w3swx
	 /4AU3fiKFdSVTQVhWGRlzwCwNRr+Ok7OvGiNDI0iUCwUFCT8xUHTeuVzcex8pDudHFBKx
	 lyoDfOLF47qtA+tYc5AuxKftMFtc1YqBYQ/kRc+V88XqO3z+ZlTxN0BDrhKvOPEhEJLWe
	 uixO265m6CalkDVOm/yZuLFNcxSw6RrSMoNG8NwEHdcW196qPhnShOH0Oyh9qe40lYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bHLMupzl;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05F2C606A31F;
	Wed, 16 Dec 2026 09:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F2C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bHLMupzl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=N3vcqH86EbUbbkswFYNHd
	2bid/MJhQ2lO0EMMexQEmw=; b=bHLMupzl3EK7heo2n/+8VOJ5BQQxp1omlSaLf
	cAe3MWOUd8PMAyFXP5+VD7/g4agEQ9HzNNElUDlYrqJfU22yK77trHeew8/7P8+g
	ZU3wX8gAfuLzDMFJb65QunD8uKW0hXJ6N6qgxj4zIzRX6tn2je1LTTQQ0aWmaj+N
	QbDuOU=
Received: from [127.0.1.1] (unknown [114.214.190.185])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAnlSknXyJrfMVsAQ--.149S2;
	Wed, 16 Dec 2026 17:51:35 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, konradybcio@kernel.org, lumag@kernel.org,
 abelvesa@kernel.org, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>
Subject: Re: [PATCH v7 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
Date: Wed, 16 Dec 2026 17:51:35 +0800
Message-ID: <179741469512.1556162.15541583598991212667@mail.ustc.edu.cn>
In-Reply-To: <f83e5041-33f5-4446-a9c1-29cfea9c6265@kernel.org>
References: <20261212045832.2974122-1-xiaqinghuan@mail.ustc.edu.cn>    
 <20261212045832.2974122-2-xiaqinghuan@mail.ustc.edu.cn>    
 <20261215-married-asp-of-artistry-bc5aed@quoll>    
 <179731390898.2248249.1404454949053631449@mail.ustc.edu.cn>    
 <1922ae41-1f04-44d0-9f66-a8481670cc27@kernel.org>    
 <f83e5041-33f5-4446-a9c1-29cfea9c6265@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgAnlSknXyJrfMVsAQ--.149S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYl7k0a2IF6w4xM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j
	6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxV
	W0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAa
	Y2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4
	A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY
	1x02628vn2kIc2xKxwCY02Avz4vE14v_GFWl42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxV
	Aaw2AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWU
	GwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI4
	8JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4U
	MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I
	8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU4189DUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREDB2shzaUf6wA9s-

> Really, where? I see no such code.

In v8, which is not posted yet. mdss-common.yaml allows 1..2 resets; the
other 28 platform schemas add "resets: maxItems: 1" and
qcom,sm8750-mdss.yaml adds "resets: minItems: 2".  My earlier reply
described that revision before it was sent.

> Not mentioning that I cannot even check as you did not bother to send
> the patch to all maintainers.

v7 omitted Rob Herring, krzk+dt, Conor Dooley, David Airlie and Simona
Vetter from Cc.  v8 includes them.
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

