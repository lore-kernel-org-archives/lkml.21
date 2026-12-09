Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806737;
	b=KkCu5gBCEP4vjmcU5csrLq//4wm+jR3m2xkC6JHNVCtdR+ueu5w3m4nYXqMDn1QJLOTL
	 rHCu6TNTcpBEZtBfJFezfXoK+YelIThPJcvE+AN8zVK4NxR781V1dyp/PwFcJ/IZmNvCU
	 NiZk/1nSwQxnXXxUl+FbtNBMkuZ4LWiyL7dUcaWoXBCrfqu6Pi26eEueAS1QVAYYq0w47
	 I0dpRD5Xr4UTggf/GJnAfAcDWZ+yMVXoWS49KSW6DPf3qrJ3Z/f7iMD16YneSnH3mE4L/
	 ysZP34eCMZPcpgfm1EV3gEW4JAysR+FMpxs+8YaDf7jMyu7IZPSQPr37q+7IXXdmebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=H2uJ1Y5xnQCEBghwvwX30VC19KuaiCdjINcpSXuscds=;
	b=booouPQJS0dUcag704tzzjJlPVbyiooICclzFdqwpZu+ickK7sLrQuWniY3cnBOoGSal
	 uE+grx2XRMeZU68yfMnMdl34sy3Qois1/vSQszYpbvOSdOZAIFXd7j7IrHt56swDsalnK
	 +IZgIskwgYyAXeEMlB3FxO+10RZY6U4QqAOwMw3nD95ev2k3W2vd413LBipJPOnFV7mrI
	 p609tIBDaj5UZSC4sHMIMHon2qylyZIr03VWPwPS0BtqkhOj3mPhDINj0G+AStHFNjgKG
	 pV7RSv4kQLdR9X0zby2GBHFrqZp57EkTlQj0n+wqr3Rr0jBaeOfZNJZWjOVaDXwbOqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=of5NtrtE;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA24606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA24606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=of5NtrtE
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso5916655e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806735; x=1797411535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H2uJ1Y5xnQCEBghwvwX30VC19KuaiCdjINcpSXuscds=;
        b=of5NtrtE/kYO+bqdy/NgDNQwoBL+sKMuE7tnrETv20Y5G+MliaBhIECbVfJmbGm4HX
         qOPufJhyb766SXZv24EhEo/CUlffE6Uosj/9EzjAnLH3nxHqJHAwVkLv2RHV+pNuHYG+
         lJgMOOK467293Dd/wfJkMrzP7V12yMqBUSSLDH1S4FMt7TQeQ90hVZoEaRS0WnJQWd6v
         0p9x3QcYUzmyVgzg7mhDjkwp8wzTcQwlanTFONSkbZlvb+Jqpm5i56SssY3nokT29GNR
         FmdTbk21V7o+b+5XfSy4bqAJPbVXcdyOpAfGdHaqBmMVia2Rm75W10I666dYHCdYBD2l
         vPUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806735; x=1797411535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2uJ1Y5xnQCEBghwvwX30VC19KuaiCdjINcpSXuscds=;
        b=C+8C81Y2SmTPZ39CAiH+I0K9dv3hisuTMqmgZ9/wlkgILsAp34hIeA0yC/J+KAIBde
         REt0/IOSN9OUWzDCqwDtZYsSycabwg4pWPHpKJvN2yJ36Lnt0elTkUVtiiMjqNjkzfy9
         KS2hrcrKCR2RkxHqox35/yCOc7JsLt9kkertKY+Nq5COjzuWkxWCcdJlxBeHQIViqLiO
         eGdAR074Pk51FhBlCR0GkCcJMItp4jfE3vZ3Ux9ZdEv1GUOIBH0K6xWVDiymWEGS4ej2
         5hh+RDGk6j2rb33CD69lnOqylcdmUDSHzUZJL6ltAciv+qgSwvbjX0P8Saqq1La20/18
         bJ+w==
X-Forwarded-Encrypted: i=1; AL+hErFW5FtXHESVRq/FQpkHZQwOfgtygGSDUIGEEOUsiH3MbIeUJ7gaf2n5p0EP6TDR0GKdnuTYaGfprxAuVro=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cFvSL7w/nCKkVBu/HQHSAunwllpdZd+RPnCYdhnUckRa3DK7k
	LsUTfqnRvBfGMqVfY2J6YHmsJB0kqM7geM7PniYhCIRforOXzLlb6nav
X-Gm-Gg: AZFdTZeErdnxPSQXDN/Nz7q2RllpTDHZgeeOclX/gDOK0gLfMbAWc+Fwt5gRjG0s/DF
	++DSr626Yf6owb85F0tcTAs092sR0rcK5wg40BtnFa4mDT4UpcPcS5Qkurev8Pumu2xke2IdalF
	JY3YVRFBZdJMAOShIYGaQF3xrOSvNhIXfdHw8Vjx2/lJtRzAUTW5f/eEhWTfhg5rCzd3Qxgyis0
	Y3EJjyEjD+gKEl0cZdzvuhpDmuLFT+skoCVagbI7+XxdJlmWmeDqm68jVYBferb/Dm/N77lAcdX
	TSj021Akr7RZxZaj9NFCpdE7b47sDePTW/C9FiaawPJPuJj+UKCxNCpAUWkVBRlx/ROZuftrKcJ
	UTgrjnBndd+SPL7M1nycDdbPjlk1/MpMgPbYc9GMTr9uYLVO6iV4/E3nOmL3MgN9CcEGpq9/zz5
	S7Sq1gWtrFAv0kes6yetIYvsHlAtWLqbI532iH2mjKSSzd6P4hGMFYv3h7XLItSmdOGHJVopsc5
	YebuOd43lr0VE5ZYhDi0QJCbkNmzEWgltZ9580NPuJLw4/g6z6BWB1kRepcvmnQt5Zu20VzNzIp
	ZMnaawYI1hAgTHC9QaqjDJFHwq51KLDeIYMsh4rww8qbV09iST6JK1js3urJ3pjvS+UTLowvxXA
	f
X-Received: by 2002:a05:600c:8b28:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bc0ed11509mr37203885e9.18.1796806734857;
        Wed, 09 Dec 2026 00:58:54 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11cda50asm23038865e9.5.2026.12.09.00.58.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:58:54 -0800 (PST)
Message-ID: <58fc373a-a6e2-47ac-ad10-3249d86593df@gmail.com>
Date: Wed, 9 Dec 2026 09:58:53 +0100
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
Subject: Re: [PATCH RESEND v2 4/4] lib/tests/slub_kunit: add a test case for
 kvrealloc()
To: Sang-Heon Jeon <ekffu200098@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>,
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-4-cb6b2be5e5db@gmail.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-4-cb6b2be5e5db@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 5:58 PM, Sang-Heon Jeon wrote:
> Add a test case that kvrealloc() zeroes the bytes beyond the requested
> size when it falls back to kvmalloc() with __GFP_ZERO.
> 
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>

nit bellow but either way:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

[snip]

> +	p = kvrealloc(p, KMALLOC_MAX_SIZE + 1, GFP_KERNEL | __GFP_ZERO);
> +	for (i = 48; i < 64; i++)
> +		KUNIT_EXPECT_EQ(test, p[i], 0);

nit: maybe a KUNIT_ASSERT_NOT_NULL() before the loop?

-- 
cheers,
jose a. p-a
