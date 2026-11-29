Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960656;
	b=V68WuA3ImtZFNcEu6FgYRW9J09IQYvkTG67B0c7qXCEBR+q3E6PRE36IpMlzwUIrWYfc
	 S5NtRHVVCHE7WedTkzaOuGrdxoVS7yLwfMHPodPdBba3BCN6D/XXo+AayMTrXmO7DMdVz
	 6e7+XY7huc8E9hSGaFzrdFs78N9Hge5yzd/UXrIAwovxcjxr60/p7d7awsTMBss2F3Vuk
	 q97W3qCrJglEajHei3wxTK/e9GLeNxnLlWE9obnydlq+YrC8nHRqutz4luzj7BpojS8GZ
	 NU8TTJjW/a7Z0Ag015ZIfpoI1u2PlSS/t9N6ByStKizADdpxtv7l5hWhA390FsLM+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/faUI1zJ0Euu6DL/5yF2O2KF7pndPoR6MrCmbloBLUQ=;
	b=vEiHfJgi5cXWO6bsqTK/HIkeBVEGmqpb8VrAZJja303fVTEBBL8apl50RqnnD1ImPxkx
	 Tv2CRCGrmycnnkxnYx0gz4tPomUhJONpRtW0l/XU/Br8e8wq2KI5I6PxiOHCuqoT/Au3X
	 Wes/y5tiemeadNb2+RQGwWDnY7e5Hyg3xWCGsiYCYd2bzusCi9rtrlGWTgASVWHVfq2Wd
	 JkUtavGCanmtxqgZRef+Vnspu6L8ODRlLOTezsato0pj3cu2IhTN7lE3BEwC4ATJKBnm/
	 XlLJxic129jD+0zQHyV/X9pA9RBYMlJ57nChV/ggPHKikh01bToQcx0h8SqIYM3ebnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frMxa6Q7;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17785606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17785606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frMxa6Q7
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1666192eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960655; x=1796565455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/faUI1zJ0Euu6DL/5yF2O2KF7pndPoR6MrCmbloBLUQ=;
        b=frMxa6Q7oExky/i4FVa4b++Bca1VNmFizhXrT2IolPGoX5gSqxYW0pA2CBwbXen2Ak
         Nci+uyJgiIIkyRmnql+10nTijami1Ux/XVysvVbuSXZ7eLoSPJGqa9hZouzkU0PXzvvP
         2Ksblp1wCHUnDkvWFeXfyoEneMk2c5sa70sIhu29nO4ujxaZRcBXTfqZ2Nb/1C3dHpZm
         ZcHWDTGtcvCW1t/2oaWzEGqDpQL4ek+MdS1T1oTWmYuVzSR/Y3F+rjj5hNIUSEZhA9aA
         QsQkxn6E49p0h0nH+kpNliowx5wjOptTZ2dou8niok8dbA5iQ/LoTmqdKZMDzuk6QBis
         Ag7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960655; x=1796565455;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/faUI1zJ0Euu6DL/5yF2O2KF7pndPoR6MrCmbloBLUQ=;
        b=FxIOu9NXA26xBPmxLCL7Hz6Mnyx5xr2iJbpuwlzOqjr42LGwOopN/RE2jggaEHu2Co
         jiMEtX7CDOu3GYR2zuIJunscK/fwepkepf25Ee0AIBkx00ZjJk/N51e2i18hcDK7hhQH
         1XNcZkdP7gYCYWwn7sf8dVlBloE1jUCmDOTY9GZPAGZVGew0n0gCgyyMwD+utuxOeIkc
         sdbUnaL2GzK8pwWEzun/Rj6jjn4iTaM7206d3Z6o0z0v1mAML1O3wHzHH+x81+iXUVe/
         eZSnEKnMWl2gD+j4Od0kyftLNMJbyh+Xm4zypMrJVkr1rDalg0ByzwPqYXYck6MtqXmq
         PSHQ==
X-Forwarded-Encrypted: i=1; AL+hErF7WwRg6GQI00oVcBBtgcRTq9fEU/Dnm21tRxXKQl1docayNsJoO0nqZRzdpAJlrwDcqp9HBNz83kvIKOU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eGnktBG6ay14kkrYU+QVQK8cAEd1YmcWeNHlXYwBi4QydqVMF
	8QlKrijVVkOgcy+EYPvnTKZOFHFgIIc2xWKGBMlSffNOKLB+EcukIYDX
X-Gm-Gg: AZFdTZfgthM4YsBARMEzBX9GYCT0lmmhdpnH7PV8i47YH5SmAPPZc7uJF3y7acVC4Zg
	EBLTuf8MJodcfoPV3Yyy0S5ASIFkd/rSbBZRABfE7kcpQ1bYm1gz1wDBV1abi+dwuHY46FxRj+4
	/ADR4EBfI2Fib+LkMbZ4OiCYVdwu/LcagP0XbTy94rpsFiRLrf9DkIJRyYVXHPr2+CFZenSIb22
	UoAR3CvKPTS8K1awRKFu4EerAYUzzt/nXG7Zc4qgYCAxNDkf91kOr8z4Yf6vjW9RDngJbzmJNid
	wNAXfJWtk581jqcNE58f1uhkvAQbqhDoHa/atiQglXUT/6JbUM2P/oP7rqrghqEu/71lSSUfInO
	2j/HdsnD0+xyE0y3RLjcTqz6QJBQEoFkotRkRqw86OdWwic+x2Zvgd2d1MB6iQpOZTeocZISwz0
	geCU5YVxX/jCBonXjWOX3AkgioaSSrwX09pE/JTL6NPoj5f7jOidUifAU77/dSH+PZIfMm4ymDU
	unBnDoR5uoUxkvqklNN3YWOC7MHQlNk4wc+4rnXAgRtNpVgB1krlPjL1IFNB/sbGxfklBg4QB3P
	hX0xI4Bu9Gm+CL/am65qi9bfolwvwQfBCXjrW3phZM2rsdaO48g=
X-Received: by 2002:a05:7301:550e:b0:386:e952:3455 with SMTP id 5a478bee46e88-386e952358cmr8695160eec.34.1795960655111;
        Sun, 29 Nov 2026 05:57:35 -0800 (PST)
Received: from [198.18.0.1] (104.194.78.75.16clouds.com. [104.194.78.75])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm85803428eec.13.2026.11.29.05.57.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 05:57:34 -0800 (PST)
Message-ID: <ef211224-f9fc-44fb-ae35-a17366f43816@gmail.com>
Date: Sun, 29 Nov 2026 21:57:29 +0800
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
Subject: Re: [PATCH] docs/zh_CN: add clang-format guide translation
To: Dongliang Mu <dzm91@hust.edu.cn>, Alex Shi <alexs@kernel.org>,
 Yanteng Si <si.yanteng@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261108070826.2000511-1-dzm91@hust.edu.cn>
From: Alex Shi <seakeel@gmail.com>
Content-Language: en-US
In-Reply-To: <20261108070826.2000511-1-dzm91@hust.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026/11/8 15:08, Dongliang Mu wrote:
> Add the Chinese clang-format guide to the dev-tools index and point the
> coding guide at the translated version.
>
> Update the translation through commit faa395bcda43
> ("docs: fix typo in clang-format documentation")
>
> Signed-off-by: Dongliang Mu <dzm91@hust.edu.cn>

Applied, thanks!
