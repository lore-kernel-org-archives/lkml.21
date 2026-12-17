Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485597;
	b=wBitF2HdKZ1dRhYBXNvkeY2OdvE8VXTeFkT+E5wfvms3mhYVTCYFkKlc208j25akBJFc
	 CZCQhJOOQGwMjDQjytCmj2ZflcL9JUfbnbzD7JZIlGnCvHiffzQvqAz9IaQ/4toC+yIZ6
	 wz+EKfacaeCCHXoupeL7goxE7pTXOV/nApr8821PsbIUcqu/NbXprbsBojsZGl4BA3Z98
	 hk29ZJbDN/EnXZmp9PvwHoPYnDWJaXEVUri2XDkrmMx13VHT2ENpVrHbdgIm5xcY+j0OP
	 8GP/EMh/4S8MTpO1gBN/KuXVKoXEV9vf4FNlIz2HI36EpxBoA48bYG+WFbcpTK2b8OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485597;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4Bvw5z3WdlOADyvqHq0buLlz+CwRnRo2zyV2zxe15uc=;
	b=DfEwDi9LD7HqZQHuSGC3xEbnMJKbg7zBfKpRQikIlYeMXXFv3kES/gZEwE9+dRPnxfHT
	 7KWQ/3kvx9wXpUakZyVi0AWip0CA2AJjciEcd/fwWBFL6UUGD8ir1pGu/dCIbM4UNgTV1
	 U5F3RmCluOcIdC8XBvugZKr0K2qhN+xy3oV/9NP/p/MOUq1sqIO8hw2KMzRSXIru/C5nf
	 hyevjumepJR7YzQ80/0Tfi8VJbsvqYrr0oB92WI4m/sGSgO833ssb6L840OiQStS5uaFL
	 9/ohnqYx7baUzyUQ6H0IeigopCuxgjwAAWZwXqD0+4xBMKh5MOtAbBogQPIOnjT5j0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b="jSwj/aDG";
	arc=none smtp.remote-ip=95.215.58.52
Received: from mta1.migadu.com (out-52.mta1.migadu.com [95.215.58.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F078606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F078606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=jSwj/aDG
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=d03M5pxDer/u1TMWXtn4V/Gs0nyj2NM2arHlZkY4n1E=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797485593; v=1; x=1798090393;
 b=jSwj/aDGLoxxWeKiGosX0h9BjPRqCFCkhYm3teNtbpKifJIECH2z/CnKIrwD9WL61dc5hxfL
 UmS5CJ/+WIUHK/s7drSIgFWzgg1+UHj9QM/cXJBOd3cP57uR9v+MbXdkJ1KVekFhewIguPv5OvZ
 RYBdapiHIOPb9W9HnVf1wZGuAwjXEQ3Ie6ujIQzunBUcPIVyvSDfyLx+lQqh287h+c/rzJyll7M
 E1rEyhZibXArmVCaqENFnxNKpswu4lcJ/6rjA7XUu5UncAiBWm2ONqo2zLGSISO4b0aSCMwpQzh
 5I3ualzFSqtNZrJ4KLuEA524MD+lF/7oqPFseMQ+e/0dw==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fc05cec3167a913b;
	Thu, 17 Dec 2026 05:33:13 +0000
X-Mizu-Trace-ID: fc05cec3167a913b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 13:33:09 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Ronghan Yu <dDostalker@foxmail.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	corbet@lwn.net, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] docs/zh_CN: translate perf security and LSM BPF docs
Message-ID: <ayN0FSBDQwk99ZFP@wyuan.org>
References: <tencent_5C60947B9E3A010B2F9C3A93CA1990D87C07@qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_5C60947B9E3A010B2F9C3A93CA1990D87C07@qq.com>

Hi,

On Wed, Dec 16, 2026 at 01:23:35AM +0800, Ronghan Yu wrote:
> This series adds two Simplified Chinese translations. The first patch
> covers access controls and resource limits for perf events and links
> the translation from the admin guide.
> 
> The second patch describes how to write, load and attach LSM BPF
> programs. It adds the Chinese BPF and program type indexes so readers
> can find the translation from the subsystem API documentation.
> 
> Codex helped prepare the indexes and patch descriptions, refine
> terminology and check the formatting.
> 
> Ronghan Yu (2):
>   docs/zh_CN: translate admin-guide/perf-security.rst
>   docs/zh_CN: translate bpf/prog_lsm.rst

Now I can almost confirm that QQ email has something odd within their
email server. It will change the pre-generated Message-ID by 'git
format-patch', therefore [1/2] [2/2] are not "In-Reply-To" [0/2].

I knew a possible solution, that is to manually correct the In-Reply-To
header content *after* the cover letter *actually* lands on the lore
archive, while it seems not that convenient to newcomers.

I don't think Tencent will deal with this issue ;-).

