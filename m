Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649954;
	b=nx3lMaUENEsIb5w+SkbEFsNOzyWAhuhgoukaRFfv48M4B1lr0O/gL19EyiLun3DweBXI
	 XIMX3Pi7xh8eWi5YPKBlpJmuodlo4am9qvppZpllddlOTgT2yYfQnIcZX94EISJEmDFnh
	 pvKSMDZ4c6gAWdz2RIR8+Tqu4hEjVluDXUnsHm3MCgartlu5tUcppOMzHQ7j2cIBCzb9O
	 t3WOMeVeTv7/0ebl0Q/ohiQQz8TgCFos4gFB6lXIfSuf/sRO+LkDs0rj5p2PPpe0it5/9
	 1q6ESngDUtnuqVXzaBZeNPIXMVZP1o4fZ34FRPcD1dpxiJbpMRcUoybxYaARe2bE3cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xs3IMF03cQGQVGv4mXwgwb/14VCrgz8wqyWEKn36Vkw=;
	b=zzvTzW2aEV2oiONz9j64tOcfqqPT3XTC1764VC0EiNVutVosNRvfrNLAnZ9sinVJUL7U
	 ka8yKVh0jZ4O604S0AAfSU6wCpttLUifz7XvekzKQ3vtANLSfNiIMO6z5cI2KuNTv7Pkz
	 1LDMF/rzf2pShhtsnnEWyabfbgIb2g4NeINbq0hJv/DkDAnKPc/K8kBGs0ftUu2tYBCoW
	 NYkKqqH8/Qd0l/oOyEFziRvqZzP//VKG/sLNGsItCmhX2rg/PgrqOBmbCxZE9d8D07PxV
	 rqYyScAzNNi6SjaOyNmPI9z34D6tK9t6JWDjQKyvNktnlfw7gKDTt63sN4GQX2cHK8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IrsOutDu;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA114606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA114606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IrsOutDu
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so4160535e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798649952; x=1799254752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xs3IMF03cQGQVGv4mXwgwb/14VCrgz8wqyWEKn36Vkw=;
        b=IrsOutDuKkdg9S/Twpfqm7RSupsXq5oxhPat6tZ2gn+Jhq72lzKbU3urvgrRwMWJqF
         xXJ5t8TSecff10IvebI0cdFWrGwUvmAM+C6XJB/ycW1dni0gJYvrOAR63NMwZXi4Gz+2
         my7GTUlluWWwa7MKwTpstAFiNyFcoNQUSgnmS1/VmtnJRIvnvD6poGNhJcZQsZ8k+Xa4
         0qZCN2goyXBVQW6MjWO3gKVgbn1Dc45aGkAt0OWqp2Dm3HNrKyPqdWYtv/YAw6Fft0yW
         kkUdHqOXPRpQO9ssrUjlqR026ZNzlCaft2qkjn9EQ3h/Gz1vFRSP8HrNpZ7c3UVpy2xx
         6VkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649952; x=1799254752;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xs3IMF03cQGQVGv4mXwgwb/14VCrgz8wqyWEKn36Vkw=;
        b=n2vQo9dUtBf8hSzRoq6bGyQ0UCsIz0w8OXK9u22B50Z8LB1JoBth/DxiSgi443z0m/
         lEm7VQxScQZD68Q5Yy3krO87H5pJt+4cWUPS2iwLghOyLsuqLDd/3PfOs5qWP1Io1UAo
         hSPJCHmEoeZdf3YkkU9bABdyNcsCXL2lYN8HOqeV5FNGpxu2xcMx7Ibc3NS4S+gRKf3d
         +DLcmyC+eaPicLPbCJ3dFcHmNpA4bY5jYe+Z2q8k+kHM7+wweFlflwZTb8CcfGtWFz3D
         j1FIJtBt9W5OTTNIU+rCI1BsZIiovvXtXl7UR/zyj+/6uXsR4F++zrt5mdwgZKCeCNqK
         2Y5Q==
X-Forwarded-Encrypted: i=1; AL+hErE62EeZb5zJna+unl3+9L9CcY7vBaiPDFqdwt4buqIHiYUslIF8DraTgOu2mTIHgCdxMDaoAhPXaoKMhbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR6ZbdNoGJSpe2OB1riokhWxXztqr8fFO7K3xNuW9p4BRY5bBm
	dTq9p05gj934Y+kPaFZ7n659eo+L8hKgdlHjCxwQVfjKBaiENAfH0ZB/GwcB8g6wHwo=
X-Gm-Gg: AZFdTZdFeRLD+Fu+YusNhECNix+qE/lSPvfP8kEFAt7jI1NijeK1+yQgRdr1l+9CviF
	31c8xBGGRePRhdR7MM+084TJ9ZUfZdXU/4sagYjIQyEdl4IjC7xQ9WuZxBy5ZH3ph4IK5BaZYf+
	6lo86qTJ7S1FCDpnIqAprNpCVBjelyst15MhBl0Kg/cNMH3Au/CiWmd3WfNa8Az8HeftLAjDXyT
	BpIgud9anUDXpN+PEiZdcaENLIDcdBXSViBRh0p6VITCfPpHsJLvFC1V8iij8rc+T1ZonMOylhd
	IRhS0irJnm7SuGDHb5XsIbhcxjeXzgaE5fdIQUrO/wzz37EZCeDq45mrbl4kfD3bNJNosGweDXb
	gGf/ujSlqxVbWAzxy7JgQ++1JcWFPtiV3/jtsxQ+z+7TFHqyoAkAkI3TTc04sllVjkcL2HC5zdp
	X2dQDisDuZjTfFwk5ECN5XtPNb3+oc2zRPYLaaAMONkFr/A8lQwTJC6b875PD6MIdzTFeUcobTq
	IX0wI7/n7QKF6SIjI7+Kci/KRUV5PZ+xcqn9zDeWJSTmC6BYzOQl/oXzIG3XvF954HPENhHg/iG
	4lBHC/ounzZk6+VN7OATh1WOibGZ4u34egmR6hgKEmL9vDQhXulKKZtpuTKYUwvkGKjIzHnrwJu
	/DUr5delExjU=
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr420707735e9.6.1798649952229;
        Wed, 30 Dec 2026 08:59:12 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm663805105e9.2.2026.12.30.08.59.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:59:11 -0800 (PST)
Message-ID: <e05e55f8-b5a5-45c6-9aaf-55fbed95d619@suse.com>
Date: Wed, 30 Dec 2026 17:59:11 +0100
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
Subject: Re: [PATCH v3 5/6] dyndbg.lds.h: keep __dyndbg sections explicitly in
 module linker script
To: jim.cromie@gmail.com
Cc: Arnd Bergmann <arnd@arndb.de>, Jason Baron <jbaron@akamai.com>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-modules@vger.kernel.org,
 Andy Whitcroft <apw@canonical.com>, Joe Perches <joe@perches.com>
References: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
 <20261226-vmlinux-lds-v3-5-245fba1c80de@gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261226-vmlinux-lds-v3-5-245fba1c80de@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 7:35 PM, Jim Cromie via B4 Relay wrote:
> From: Jim Cromie <jim.cromie@gmail.com>
> 
> Isolate dynamic-debug's linker script sections into
> include/asm-generic/dyndbg.lds.h with 2 macros:
> 
> - DYNDBG_SECTIONS(): move the 2 BOUNDED_SECTION_BY(__dyndbg*) calls
>   out of vmlinux.lds.h DATA_DATA into dyndbg.lds.h, preserving their
>   __dyndbg_classes then __dyndbg order.  vmlinux.lds.h now includes
>   dyndbg.lds.h and calls DYNDBG_SECTIONS().  DYNDBG_SECTIONS() stays
>   unguarded here to match existing vmlinux.lds.h behavior.
> 
> - MOD_DYNDBG_SECTIONS(): keeps the 2 sections by name with KEEP(),
>   aligns them to 8 bytes, and sets the output section base address to
>   0 for relocatable module linking.
> 
> dyndbg.lds.h includes bounded_sections.lds.h for BOUNDED_SECTION_BY().
> 
> scripts/module.lds.S now includes dyndbg.lds.h and calls
> MOD_DYNDBG_SECTIONS() right before MOD_SEPARATE_CODETAG_SECTIONS()
> (consistent with their placements in vmlinux.lds.h).
> 
> This isolates vmlinux.lds.h from further __dyndbg section additions.
> 
> Cc: Arnd Bergmann <arnd@arndb.de>
> Signed-off-by: Jim Cromie <jim.cromie@gmail.com>

The subject line should be adjusted, as the patch is now primarily about
isolating the dyndbg declarations into include/asm-generic/dyndbg.lds.h.

Looking at this again, there should currently be no need to explicitly
keep any sections in modules, since they are not linked with
--gc-sections. Strictly speaking, defining the dyndbg module sections in
MOD_DYNDBG_SECTIONS() is unnecessary, as the default linker behavior
should be sufficient.

Nonetheless, if you prefer to define these sections explicitly in
include/asm-generic/dyndbg.lds.h, I see no harm in adding
MOD_DYNDBG_SECTIONS().

Acked-by: Petr Pavlu <petr.pavlu@suse.com>

-- 
Cheers,
Petr
