Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840008;
	b=Az5oIR++U8cH3b+0xDwCv/nj3r0hOR5gQskHrWq80B/+hgd81Rg5LFNlVgMXfMs9/+Uy
	 YZW8LiYVUDAot3JtC7TXpyEAGrCfKXRwm6rSLxh4qbjZxIoltyvTEk7hplkFBL48ge4aS
	 3cTFgSYuvzbxQeX31ozXGd7XlHD+IXX4mk5h3beZkW0dGqtXrGaMfqS7S1kmCJ0cQSIX2
	 YEis4uq8tGbX4Ywh4bGWRhDQeHgdBfVp1u1Tjr+GU3d5wIRGvqIm2dyzbGjr1dWD0DncR
	 GbbIvxruFkzBAFX/O5seTb5Ka79XonJiCf9c93IIYpyRVikqYxBvMdYZ2LWKy0YNMxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=NNZnNWnFMKU/XDOIW7+iNUuD226OQkrQik6feYOAL7s=;
	b=Wpm0rNVWt/hFEFubGsDfyOb3BJRIpI0SmK1zFmfwg8u5m+9pGPg6L862LXaL4x8DKsGB
	 tAq3g9IIqiNJKiGBNJmegF14oG7XMYGoHEVEuY1k3j2t1bgHTPC816z1iAGFioalO6MCU
	 4jeOOTTcsaW8F023rY39yHnvGiNc3eYCMfGXTsr7I3jsgtkWnaO9VU7yJsXiBNIXqHLZo
	 FfU0AkoYR03vwczIAJTzfLP+iGfq3Sw7meaiOBSazynqYK8iJn7ZhrL48c1DKXm6h5KGs
	 i36BewzX90qmSGjNRx+r5KsZepnGtOVqY3TIk0NDMJHLHYKFp6ZkvGDUxNHUBu7wNjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rICAh9RG;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FEF606A697
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31FEF606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rICAh9RG
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4cd576f2aso8566197b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840007; x=1797444807; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NNZnNWnFMKU/XDOIW7+iNUuD226OQkrQik6feYOAL7s=;
        b=rICAh9RGaBKoATHOzNbIZywfQKP6um8N9bgL/OaC9r1789hyvozvLyiCc24MN3vF/u
         TPVvkHq3K1Okto2+kod6omy2ZLgZXnovSwAeg2h2KmUrdiRwiyNvNKYQOz23gFjgYaWD
         V/lQVQmBfehpppVMgjPuV55Cmm6nw7fp1XUfo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840007; x=1797444807;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NNZnNWnFMKU/XDOIW7+iNUuD226OQkrQik6feYOAL7s=;
        b=N7oZAoJFPk5PipYz7bLfNYAH3wIxE8VBS7JEfQFXY0ZReYcXodDkmuTYZLOnXa1ERP
         iZdmxvQOTcW7qtNmcBHYQ7ySuQ5hNhdlX1Ne2lywnpNfFH3bQHM4QbYlojKoooJRY7MD
         9ZcT3T5/8SO/n/4ceN3UHX/3khQ2gl1gWYvWikWQrYe3/+vTOgFA+7vAGfImgJbQYaB+
         nga0AU8TR9wEU8V6QywfmardJsPAh5Lkug07oZldv4uaLiTSt2KKVesg6XofybdPuu4k
         0Z9L131QxmH+vZ4rhwvPqwFkBPZ2AE+YVX4vHoxLQOslXQPghzUsM6I4wWJ9CSGiUfPu
         tF+g==
X-Forwarded-Encrypted: i=1; AL+hErGQESt4wipXy0U6ypS7/l1eJ0IuU00OtSLFjqfIL1VFznDPhngRIqp+Jb9oaBqD1v5G9QIdtXdckY/G+VM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ftIiTPtgSKW8d0Z4poJqt1LsULNPXlH45bUss6QWxL7HjA1YS
	I5RNOGO0xqjYfSC15yxiM0PArUFsxWE8DyqYgOnxpNWODp0ADiJY3m7WZUqW1L1VdxQ=
X-Gm-Gg: AZFdTZcPCHxBioQdlsqJJJ1h4NeYjZiCm7vUMhwA0zNZTWI2oIhlGE/gI+caImuqCXA
	qo40S1b+b65BiY+rWF9mKvtXgdz4ojKzK6X62oQ6tJQrpxEs8J8K+/9b+IPZ67uo/4rjnLZ2eWG
	6LILHwBWeKiOWZaATjmQQSNpmJoiivK1PuzqBulzbszxanqWgg9/0Uk42O80r3gdoz3rToM3vsx
	cwgyQPJO+Ef42rsEIXyMZ6xrtXOrHbNOLdYcbMn+KKoBRl1Iwfb8B8d9HP2Nuc42Vd+FLhu8Y1Q
	YDXT5mesYiosxJR75R0zJ+4Gpi8EwOxcRVua/albOSIUP6V0/O1eEFKoVN3P9GUPUs41fSTt/HO
	wcgjFBRqVk17XXZuz8kV+BA99PONB16KFk6wAp4hb2dC9yipgsaQsLa8mjoWHbPR+tMRvcpQ/89
	pbEbuwdAcGCzsIMmzVM6v0ryKh0ObTysefM7jEMlvasJHtSYJQjjIG2iFiesaZgD3TgQm8b0mY1
	n3zWbE7xIWFzGhzOcyNyTZiuR7e+9hNcjMKHAw4SwtkOrKJjOY1iawbcrhnHb7InT7bbmDSPCNz
	JXTOiolUGpgxUlr8erj7oRghfmJ7t2d1pH894lQ87MNHn/XrT80XUI8hCJFsroFvu8L49tcHtlZ
	x61EvDcj6gCgcV2kO+cJ+8vXvzgTmlY1JVOWOC+O+D4OO+tLlYTrtaQTkJJKt88VTBFuayIZjiR
	1R+1EwFBObomXYl3Z/y3rIxqbBPXaDVGOjW4BJeamew8eygCnHfa3ROROG/B1CMRSRYvMUsGh3W
	QmWMXMLPxOvOM5ZHhw=
X-Received: by 2002:a05:690c:288:b0:8ae:87e7:9ab8 with SMTP id 00721157ae682-8b735b52153mr17965737b3.67.1796840007280;
        Wed, 09 Dec 2026 10:13:27 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736690c36sm13291687b3.22.2026.12.09.10.13.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:13:26 -0800 (PST)
Date: Wed, 09 Dec 2026 13:13:25 -0500
From: Chris Down <chris@chrisdown.name>
To: Andrea Righi <arighi@nvidia.com>
Cc: Jonathan Corbet <corbet@lwn.net>, workflows@vger.kernel.org,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, w@1wt.eu,
 sashal@kernel.org, rostedt@goodmis.org, tj@kernel.org,
 konstantin@linuxfoundation.org, ljs@kernel.org,
 laurent.pinchart@ideasonboard.com, kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] docs: coding-assistants: Tell assistants to search
 the lists for an earlier fix
In-Reply-To: <axkM7WrnKJHpWJdz@gpd4>
References: <cover.1796791543.git.chris@chrisdown.name>
 <cbfafb59e6bbc9a272cf03df5d227502f929ea0a.1796791543.git.chris@chrisdown.name>
 <axj6dhTYcwJt1NvX@gpd4> <axkGMTSEjFALAj1i@chrisdown.name>
 <axkM7WrnKJHpWJdz@gpd4>
Message-ID: <axmaRXA-jYyn-U6I@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Andrea Righi writes:
>I think stopping makes sense if a posted patch already fixes the bug. If
>the search turns up only a report, the bug still needs a fix. I'd have
>the assistant carry on with writing and verifying one.
[...]
>Maybe we can write explicitly to link any earlier report or fix in the
>final response, alongside the proposed patch if one was needed.

Hmm, my only concern would be that a report thread can already have
someone saying they're looking into it, and then the assistant would go
ahead and write a second fix anyway. But I do think it makes sense. Let's
try it and see how it goes.

I've done that in v3, with one addition: if only a report turns up, the
assistant reads its thread first, and still stops if someone there is
already working on a fix.
