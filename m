Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966145;
	b=5f6h4NCPH7u10Qp6syxeXnFyufsXQv5/3nQ/qhUs5sFhMddKy91yHRyUS6a9AKeuEsUJ
	 LwSWvgRXKSz5MpghLYEsO7X97xLNo/PH1yCWoV9JE5C6y8Q6BRQn3yOqI9Wck/Crl3A25
	 WcV5qjMRcwOpRaeIa5ps3Z9jXM31JmkCSPhOxx7ppuTOBTBHYdvI+nPKqv6OlheH2YUgc
	 Uo4JADqTG/+jjTK+Lv7/wRL8wcIe5pdE2y/Lp1vkS2RJ770U38OqqSvJfP1EK5obrLnuZ
	 nFEmhcEEU+Gmf6tsiluAw3bOqv/I2R75onmp+U5QrFnNHgfn9IOTOgFqnPI691VM13g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
	b=vU9NuCc7aoDM+BZgRKnjS5ki7gQFxYXn0erC+WxWT8U5jzrW2TyT8XFJ3xiBovNSFeJh
	 TYpVjoHKyO0UjvTJC3bEef9xsJLLlcsPLHnablv73rOOIK04LDmJfvSAe1AKLUZMkDCAb
	 qas6wdxC2nenTp70xzpCVkBVNO0YbTo+7EhDhXiVCdOZew+HSJhVQ8FSL6cnXMQoMCHgP
	 C7tr+Kc/gh2r7g81//jM3IyczOuHiKy4x+EfsDn5OoS+aIowQo/Kggt1exkax2XfQS2Ip
	 iJdGSCQ0ZMdaqiynilG5dRn+duIJP4cnwUrRXnAJkcjiPyLrJYqD9Fi0W6ZyIaALZsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oBgbEdgq;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF961606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF961606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oBgbEdgq
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff4679153so802219f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966143; x=1798570943; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
        b=oBgbEdgq+hy4nPpTdzB0pQ1wnBIY3ik0YvFrj9MQ+8deem1ih2h+mbhiyEZtnTqn8D
         jDn73d+aE20Dua4SR/M13e4DoOkfgxjLc8HLGdXWMvCh6qyuTkYG+pc22FCFc0qd1J+i
         hLetkJX+q4MhSESxt1NGLHUQkMxnXEvocEVmg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966143; x=1798570943;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
        b=P7SBPwlrJT6TbCrfEDWnLXryGYsZO/jvEsfJN+x6iZkVEI3TrhOPDHgW9HctKAT9Pj
         aedLNHRoKuvqhDZdmhDmo/Bv60rpbCegvHVq7ErYRxEJmbRQxpGRyLSQcVe6TLXrm47v
         mUQs0NWSGgvVeXTce3MUXURCfPAJUJ0PH8RIapNzZC6F6FFoZCwMd8xrUIvPvZ6N+h3R
         ltxM2DPRA/keG4E+igxhjWNMSdBfU3tspI7yF3O2pJwN+9nJaC1KSnn4N/1l6v9PaUHo
         ch9K87laQEPoevxSvdWRi0mp6lO3YMvu1fr71X1bD5XmzD3IyyENY/GBk9O+fu0h9foU
         gKcw==
X-Forwarded-Encrypted: i=1; AL+hErHZQTct/CVnIefvOhplIjPRvsmHRp79sZrNwC+pqwL0PX8qqNcd8pcT6xErsuNoRAe38Aer+6ZCzJXqLtI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo925Qixg83blXY7mJEQZkEhStjRFWNPK1YvLl6q6+gCWuuqxt
	bSGiOjfhXeTHsKA5Qs+y4meBJFxCX0dFZIoByF1zt54OtGdql+VKsrAF0oL7JJC6M+g=
X-Gm-Gg: AZFdTZfFHlfcO7GOOhpRoKshYovn3hnsAVQTM/UfEDqPfyUbc5wMA4laCUL0rNtL15K
	1FDx6c47e7lPaXE6Pv7GnE1o1TLJ3iJ5kp4KMPVPkVFeHsEm7t8zSc2TtNyL19+4/IFTcyZXXhj
	opatLJowWvCnY7zKLIRHc2Rxe8ff0VTzCYB91uH+M0VE0rYfQg28LMnWr+gi7PUkzdTMWUJloT/
	5a9LOrB4FhQxYnMN58UiB17LixNWJ5RLVYYRgnB5gfwKyFj7htwBb9HueRsB3QOyVKfc2nJvCXV
	ff8C2AsXP7gRDMk+5DEVoJawpsZS61pL0SMmKdg2hYz8Iu65WJrRmm7fU8jtkQP4TkjojgUiB5L
	sA3jLMBgfvcFNfMsgn6d7w6BhonnUXC5zhE8Kvu867NOD3Xv6zXy7FbYKlHIkDuorK1pmkuUWD2
	EesCS0kK4L0L0AxkiGPkPvODjZVCd0i+4SrRWkGi35H/yeZeE6PqrHfjTmJxG9VFAZd2DewjWTk
	2xWO7mB7IR3Zzwv2KpFZD+jWn8z7aV+dy5RK7SQORkaELlvvezcac1c/1ydBo8CQNTEdJ/hJWPo
	CDwXCqTesw3/twjMsi1A/a0jFHmZi5TtQjbCmFXhTKsJ+jKTTkgFHTk5R3yjLO60xJ+I1jg0rV0
	tFhrAUp+Heei5is6KcJ9usdc1Zq39f6WEs7TzxVjouEok1p85BVYUzFRiyhQ+2ro49jIlF5Z8xh
	s1KevH6z+Fihio77NAp4MkIcX8m7VRbj0lbwB3ACYjm/s7s2jUptHpXgbKQ+/Wuv1sdeb2/9e22
	EyVDuz/OEIN
X-Received: by 2002:a05:6000:268a:b0:4f1:3e58:85bf with SMTP id ffacd0b85a97d-4f13e5889ffmr598880f8f.3.1797966143018;
        Tue, 22 Dec 2026 11:02:23 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm26495880f8f.20.2026.12.22.11.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:21 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:20 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/8] kho: report how much handover memory is preserved
 and restored
Message-ID: <ayrJPIDSlTV9A3l-@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
 <179788894484.2551658.12098689162788791039.b4-review@b4>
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
In-Reply-To: <179788894484.2551658.12098689162788791039.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>I would clarify that restored_size includes memory restored and freed,
>and that both are 0 if the handover failed before reserving memory.

Will do.

>Move this right after memblock_reserve() succeeds, since a failure in
>memblock_reserved_mark_noinit() leaves the range reserved in memblock.

Good point, I'll move it in v4.

Thanks for all of the reviews!

Chris
