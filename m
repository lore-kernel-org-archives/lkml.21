Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796928366;
	b=4iqSdv+mIud8S/OgH3OUq5zX5IKogt+nNhogT1RdBAwuLctxfIgP1aTkzEPjFMXyn28x
	 W2uRIAKS/zmVXySNNTAiJGs43ZkBGRuEF3aNrxfCKAjWHVZh3JI4dnx0E603mJVeYRmpN
	 arnB1OJ3jVkNtNkUSEDc68ChHrbbokYfhAziEDfW60QQLRHtXTMMEDS7bqMv9959woTIa
	 WOMhNVRYcLyqyTfsk6PiSS2AmZwEycYW81OESL0yWJoqj/EoyX0Ibgi3og0jhvVDSYY9N
	 J0/NCccC/ZUfHlYBILTmRVuhhhrPwb+fWOHO3Lx89LVKNq/pU98hL+hurr6pEn+SUEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
	b=Uvv0ypYS0GgIyzyPI88uF4r8TVY2KSlQO48nXFZdZOStx0icNApqT1Ur7Qm8+A32hQwV
	 oCWgwneHoI3m87Bj5WZlwNzuBDGeAF5Gq7eZLrhL4vWp3taeceo2nOvx/Zk5tgDtMD3zM
	 2ohvyg0BPi+4a4hvBYEs3LnQ494JdS7avc2VHzlcqCZAWGtUmRPgmCxXf9ln9Xity777f
	 5lkwWt4i7CGr6561DxwFOs0X5YRNSd5h+QaAXH7cAakLd4rZMEcqoLia04WhwZythdCEs
	 mA14p2JhMcAy8+CxgQkbAFU5ZRRIZK/6Pq/kw/kB4CENDmnzYprJ49qn197eekuDt5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qcza9e/G";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74CC606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B74CC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcza9e/G
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b02a46b889so150201fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:46:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796928364; cv=none;
        d=google.com; s=arc-20260327;
        b=UdDSlq2vz5o9QKpp3qWu0Ep5CFXsUywlMYdxrVCpkrZY7X2YQPfiq/ySjg30iVaRuk
         hBsRltkuYCX1FK84QbtRqRKxSyGqMSYP2Qa9qN+OfgLNBb2Tuds0Uw52kImGQoZCcApj
         dXBqwsvOpSqW7YchAbl0EIw+7gyARHVR1J2DFqDFXGsQAbkshhGrnan6ZDtwP9xOgdpl
         RYKnrhY3UfNmHkvNt6y0dnqKWQ3LlQBS9EcDCf9dpy8Ay3X6mHeSgQP3m1OsaiCAJO4P
         YxMy7EDGR6+agzinfPdLVfb1H4ZnOJ4oBaBP8hwAolUIjEktpYnnVDf61ncCEA2Z6UP3
         CMjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        fh=S5bDvplPNgtCcnrbBOrbvovk4zyA/tIN+HLkdCcHRtg=;
        b=d6D35bsuOsMR29I7/sv4UIRXE4Bl6I0FSNRcPTZH505VBqvR4PgPdzNTx+1w7n0tWS
         TkOV9sgZltlRX0y6p2eevN1oR3sB5iLLUe6UYSUV3YNc4c/ZrKpbXPsUBjCT+XosehtA
         I/WNPXCvRLMglh25/ij+XqI2awx7bfyrry3I7+vGdnM15QqHBnrWzpwh5CNXEATOtE93
         Xsi8IPoeVHevCEcnD7MXTj7d2VcEbSpHrHi3jBw5K+OW2JGi+ciLjMC1pqxTV8g5RMiD
         O2d0Wg4wS3NmDpTeOupOcz4YF/AvUXqkmotv0JW6P+AhlJBQ0+PtrGbC2boDJES5LUZu
         W9NQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796928364; x=1797533164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        b=qcza9e/GolaFaUA32ZtC3Uxk3O8hUMWuw3HNXTghR0jp5zxuCvnQSVFm4B4ap4Bt5a
         j+jFw/lkrvtTq1HQF5OKW+E7/bj4wlcdgYjnzBtttV/uHqbYzdrGBcwHS9vRzk9K2A4W
         gT76KRHrDNffyA8kX1uhZolVYjVlC84vHUHo/K29iFFg9/p6YPb50tbsyevG+DIuZkOw
         8CCn6zcuw3k+yLuVklI9s+nI2AvmWRZxtxEqvJPMXC2izW7pUHWMuRXZXAMNNAzDnVbT
         9V5WkgcLs2yrKRo15WwgMk0M2P9UA4xK2eCbFIJgDBt/bkFE4cxHeYS9505gNSckyyJv
         6d4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928364; x=1797533164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        b=uAlWfiByRD9+JxsklKoSsTa0Bm8HtuEVnSWOX7c/ED054/lQJn7oQM+LlNE5AXQfus
         ZNTNxlr8CoYmKCYDG+ACMAoIcyMmDi7FkzSa64TCwhqfEq1PqGfF8UnJQ7RR/jso5zh3
         rk+869FeCefxdcRkl4ntOLc6QjvUAG5o6/X297UAonwEht4KUMqYrk1g1LyYDfzSpueN
         c+fzOBvt2qgmrs8lrRi3YPCjU5zeYIfT5ddJWc33Saxs3auAqnay6dFu4d8bd+aE8rEF
         /6D/3qjzlelHdQDNMIj9gwjLAOpUTDKcTRZpQu6Oimm/RO+L1tn35EEBs1GxLpGlPA2k
         vQnA==
X-Forwarded-Encrypted: i=1; AL+hErE2di6md/TG3CxUlGkYsK5UNwAkRu4Zo9tsnZqomNYL8ij9FkRljZWCbUIpjULII7oLqXB2mTiOpLvvgG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE0jeH2Ks7CReW07zjxdSubCFxSNy+6yo8iODbEIxzgjqvLSeJ
	bbp/UN+lq/iCzqJdvWk/+ovRb1GqBVc9ftgLhXaec6qZotwevUpD5yxbN+akWf/hQqm/xpkBv9v
	oRUGXA41hXuweDlDz9pknTG28BLNFiXc=
X-Gm-Gg: AZFdTZdZqKxg2eKogtIJ4rl5o3XcSZof9vo2sFR2XqB7FDjkAMxl9ebjf/95DN65SDL
	hQ/4SlC9UEoatH86hhH6TKXQZo52nALB8qXXq+yWzBJPUK5P+CItN8j1/iJdGs7gMBu74EPd3GZ
	qMIoN/xEbBLqi/Su7p1UutJFts/mXtFKhnPqUK2UqteJJV08j0DkUopxAN78gn85T//bpzJJq9K
	gTPg3ArspcnZNgzh1K2Gv5WhKSWqEM8uqv5QvEB0tIUNySS1P6j/31m692LeDz8Xx6UGfXxPd4Z
	L6jBoE6+rBjWHlOho4AMxYto3A13kCzppAIB1aIvaz/9fVOi2Zk2hOOU2nNr+meDx8xEqusDlDl
	aA2z6V9KuR8NXMK0v2giSOteJ6c3mYXSjKujyygKqZ9f4ImJgernNTT/0mKeAccdAdU842aVZZY
	XLiIgXAiEqwoZNXs7Y9CkbTo5e+UHZYwW5Pxc3cY9QFosZut4g/RnSOPdIwdcrXh3yuIbM/H75c
	4R6ue5A+7Uzw+rppOZzb+YjFYdII4OzuOh4vFeCiP4J6NHWnC/cdU1ya/haWpFE1Da+PHIpWG4f
	IdGTo5EC7hWIt2Ej/HA=
X-Received: by 2002:a05:6512:3b8e:b0:5c1:57b6:c731 with SMTP id
 2adb3069b0e04-5c5053f26c8mr52998e87.0.1796928363753; Thu, 10 Dec 2026
 10:46:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210154611.2648364-1-xinmengs@nvidia.com> <20261210154611.2648364-2-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-2-xinmengs@nvidia.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 19:45:50 +0100
X-Gm-Features: Aa3M54qYQaq2gP2n-WcIzAl5VspcRjUbmP50TBPONy0ijr34lCF2lHLHply2TY4
Message-ID: <CANiq72=pQOHrTYdXFPA7DE57LJiTUL_wd=-uL9vx9_pE8ASVKw@mail.gmail.com>
Subject: Re: [PATCH v6 1/7] rust: uaccess: support bounded forward buffer traversal
To: Simon Song <xinmengs@nvidia.com>
Cc: dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev, 
	linux-pci@vger.kernel.org, alex@shazbot.org, jgg@nvidia.com, 
	yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, 
	airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, 
	boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, 
	smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, 
	aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, 
	linux-kernel@vger.kernel.org, zhiwang@kernel.org, zhiw@nvidia.com, 
	boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
	work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, 
	dri-devel@lists.freedesktop.org, peter@colberg.org, 
	"Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:47=E2=80=AFPM Simon Song <xinmengs@nvidia.com> wr=
ote:
>
> VFIO PCI drivers need to bound user-buffer transfers delegated to C
> and traverse device-specific fields without fetching preceding bytes.
> UserSlice should cover that use without a separate VFIO buffer type.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Reviewed-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Since they are public now, extending the documentation a bit could be
useful here, i.e. for which cases one would use them (and/or an
example) and what to look out.

But that can be added later:

Acked-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel
