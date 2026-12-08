Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745335;
	b=Z+1wcss2hPUczrKlI7zYzPqG1jQHhy3udBjmNzS6b7BsD/eozVuDMWb/w834r8a1JSOD
	 076RH7Utuye1k2bzGf19Lbm6jGhE9F52zCXHb1/cj/A+I1Kq9Jj7WcgDzPvaNOKWWANIE
	 geQnrI7mpaVaksSMOwEgq1qQRODOP/NuSmKSYOTGzMFgKSAmyYPZzbWYxyQc6EotjOG3p
	 UvCAlWyJ5BVpsUjcS28awpIDjX2IIKt6Xe+WXq0aHQHEfjdn/VEmY+LhjtgZND3UejrtO
	 HKDtRT9cUKBQzz76YCV5Ies3HdVw8+ckSO+C4AcZNaT3fbeRWzKhxu5Me88vCw/yX2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=CSV+xKz+QHs4RWd7FDdrFUxSo0Vd86amxjI+7yLr9vc=;
	b=DTorLysddyc1Vrh7DxEyccQww+h1oz7vUHmV9fUOGXXSRK1cgzu/m32zQK9KSETPzfpE
	 v8UAjfaHybjA8l49u9Nxn3oiTnBdijo4Tf/d2KIiLf0eOksIiRTKQ0NXEN+5UPZEtk13b
	 jAKNkq9jrQcEiYf0glbL9zqHOZpfJcSlq9UQlUm/yQ87ar59YvJ/CuG9R8F7RJYHy+8A8
	 ZMItOkZsqQJf0NoHf4NCU4PkcmKg+QDVcR1zJRy/LznxJ408TnpsnRjaKV/SJtY12CW8e
	 s89mJwJHXBWElIKcxH/YDRWngaXgpX2knrZKFB468CTz8fZfMABvsYEAtTG4fG0H83g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j+4kYVPE;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFE8606A69C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFE8606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j+4kYVPE
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b51871c5c4so8090877b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796745334; x=1797350134; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSV+xKz+QHs4RWd7FDdrFUxSo0Vd86amxjI+7yLr9vc=;
        b=j+4kYVPEwGwl4VNnYRyInD5XVmyHymmoxZNyNFCJsGNrTk71rSlaexnnXTlOJKyZ50
         PPwi77ZmWmS3DqWIW/+wwHhAcIxV3qrZOF5CTydiMbo4TiRl+IHIJZ4LyvaeqNyeDmh1
         evxN4DIdMfuHUEjWuO9PmKker2Qje5uKlh4JE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745334; x=1797350134;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSV+xKz+QHs4RWd7FDdrFUxSo0Vd86amxjI+7yLr9vc=;
        b=piIfwx33Rk064AqkxFSjXwx4rlbqT1ViaHyUNeDTWAtzuO5IoWU5LIvK/EcSKkf0eE
         qzjPjXyvbE/zguZOO/vqW/v35qubffCVF/y/LQNlYhUWisHRpsR5KS79U8VNnpJNxraV
         o0Ce94mn2b5PUNJMQhgYLnK7zpT+MaM1ddX6mlVZxkICEiLUmjtVoTLT/6QfkkLQtrsS
         hl5uZqfaNWIBm0MkS3jAEW8BqUGAvBq6ujmIXozHJTuoV26eDwusCtax/Y8eSPy4NtZK
         /Q0fPvC7gMG1ipV2+U/YTBnk/H3pPUDt4jrczgs7Q77IjCFO9SWgEO9rNQ2PpP/48S9+
         hNoQ==
X-Forwarded-Encrypted: i=1; AL+hErEnMQR+v6nEe2gfDGfYIPIMQfYSUJOh85hGdQW+kbvx0eWrbGE5GBbT5Cw8eZwNX6cJM970uFNSMMG2vsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSL/KW7eYK8UkScOVmtinA1UQoIOyuy6idYVXOu/IlDQfKC2Xa
	3OpbMZdkU0QOvl1PmKj2PQ1hbbidVzOckIK5mP0LDVvNVe2hePXnbpElyp2YAmlZIHc=
X-Gm-Gg: AZFdTZeGBxZ9b9ZroBp2fj2YNGHwFr0xpwR6iGvJZiKbzzbj9MBJvnHr6k1KRMLlaQ8
	V1Sg1AVK8g8uDNfpUWxz1oAVULeHO1OTY4mqsTEpuGyVIjaaLUO75ZEQRbFUnpkvmRQWI5UXla0
	CRZ28nQwm7yyGhCuASibH5hH4pTnWnPWJVYBXLXpvDrUvetfPCfAODloRUQd6wCXEWcBRvYWVbl
	KRoCNQgpgMjqmjNhEWgP9RiAq7Endku+GCMPm+6vDmNhorl6+wG7SEe7q1qgGHvsmceFRt9pXwn
	x3uPL9Kc65zlREpKx0dSh/dcnn+ni3z0UdkTfs2rdsW9NoQmzNGQrGvxBsGKp/CAU3T5pJPTn4t
	pQk8jwpWo/0uEdp+f2hrcjMxiCswHVb7GBcZpnYIhnXLX6rq1xxv6bDmvvp2k4YaYg6MHPPz8Fe
	j7Xh6uAL3ZdkTS10L96SSYke7km+2+L6H3Q48Kx39nULDacy3qSjN66zq9dlcAqCsLtpSXDa62M
	mJ1IRkW+mhr+GUkMZ4PpTAr/5JUZA8qa1XrAW5Zn4jYcJwwbxk4WCNP/jAHX7ZPM8xI3VSRzZcJ
	ZwJHfhcxRnpRFW5zNGQX/6i/JMHoecky8Q4RQMRL5W6n4+x9vnKs+jxK8hLc8ddWKtCq6RAwSjR
	o/ufJ+QqAh4ML7l3oa2hzIdNgtbfesZYlAzT7ILJnBwQAPmmGw1yE109XAaKRmEAFrqsU+6LsuT
	4EbjYpy4EruHXW9nWrXRr2RLv3aGvpXwpX6vFrJX94zJ/aR2mdLRciNu8ZGOgjC4sTe/ejCO7QA
	u2h04qdAe31+NTOeTM=
X-Received: by 2002:a05:690c:9d:b0:8b0:e13c:2852 with SMTP id 00721157ae682-8b724d8af55mr14513817b3.7.1796745334301;
        Tue, 08 Dec 2026 07:55:34 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm61079057b3.1.2026.12.08.07.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:55:33 -0800 (PST)
Date: Tue, 08 Dec 2026 10:55:32 -0500
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: pmladek@suse.com, john.ogness@linutronix.de, rostedt@goodmis.org,
 senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] proc: consoles: Stop repeating the last console when the
 list changes between reads
In-Reply-To: <axe8fqVW2WhYbG2V@ashevche-desk.local>
References: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
 <axe8fqVW2WhYbG2V@ashevche-desk.local>
Message-ID: <axgodAGroPsmHVpK@chrisdown.name>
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

Hi Andy,

Andy Shevchenko writes:
>This might be problematic when the list goes over 1 page. In such a case show
>simply may not give all the data. Also, if there are sleeping functions the
>output can take ages and produce stalls. I believe you need synchronisation
>of seq ops with other netconsole and/or console code.

I think that might be a bit outdated, perhaps? seq_read_iter() takes care
of that.

I also manually tested with 152 consoles which gives 5328 bytes, and
reading one byte at a time still gaves the right results.

But let me know if I missed something.

Thanks!

Chris
