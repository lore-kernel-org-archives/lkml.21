Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337688;
	b=cOePT+zrp9ZfTm08la+NNpx28SNFgqyOkpA5E4JWKT2dPrOvWfCyBvsZ80hfb6lxOQL4
	 RumyEWNluI3whoF21v9Lv1ANlL6WjgXfEsqhSf8Yz6mFMcTP1olE8FLeu8YUc9e2PQLMP
	 Wf+JkXP0+XUvbr9g4F1lArMD57pYqbZsTZwkzmTRULi82swVN0R0RwHCxD+DNBMdpvsk9
	 Caq62C7RMZ9RjUVtZ71JYWKHVPeQbcwlXDcn7aUF+59xfO+L7RHLWsBcB39R2RkHZFtMb
	 dLHclcJDcZUi/AeJg9DLjyUYXqBAr3HIUhRW2+ujpLziVIYOI46ydWdpd75zZliDmmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UrHR8LNGnYd146SrWaXr8GqMb6OLDRb5bA1wCQMI84k=;
	b=rk/bo3iUfY14mUnthaT29tDhwsANHWu8Daxa/mp3+Dd14zQ1N4GrhVQpGY9H7AScnFKX
	 2y38f7g0yGEip5SgF/2yOONH/3CP3ScZxCBvW4OeSbpEDEacGjXF5ERjACMFixPP8Fh02
	 xwFPWo6QCEh90E0neUR8gXl8LRMsWzu6vPtDQ2prRWkB39nBtnaSSQPIL2WNBggpNBd3S
	 Os6VBzNK1mTM/hMfmaF2zefuMtLB5CFWAVYKbYHnFbVime/6sP1gUxevSftyaXgMNn6uA
	 BV1X4yk9jz1CSStiLLt00gn0c5WlcpgB6l9GpyvkQH1DSnCRNAQuPf9SkAGYjFpE3sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="grmUTm4/";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D8B606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6D8B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grmUTm4/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so1956835e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796337686; x=1796942486; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UrHR8LNGnYd146SrWaXr8GqMb6OLDRb5bA1wCQMI84k=;
        b=grmUTm4/tvXjEYjNYLs8J7gxrkpryxwx16WBVThLVTY43c6a51p+C0w7Xf5q+2pxiW
         mUbfOEULlyi0nXoxStsipVRH3gF1L7Pe+PXKParw+BECSg6NUS6cIIWn2CrMUAeHlARr
         VFdAJBeeV5afA7UYJ/9paebGSw55jSCSEhFnMXFdZkJHM5/hsnz0pLZsylAtLGDiG6NG
         rE/GEC1aausJJsnfZQeUzMSc2DgyH8pKdpbMp1TCM+fHKhDK0B8FS6JO+d1cScMMrSMz
         LkkR8a4RDqPnKsPRffpD2JrQhNVoigQzi9TgGfpQ5mDsiU2KrYRNBhWF+cy3mJjYnNmo
         S15g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796337686; x=1796942486;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UrHR8LNGnYd146SrWaXr8GqMb6OLDRb5bA1wCQMI84k=;
        b=QJzveVXJPBzY0STyhqABgDz4wVgIWWJp1hsSJmDWvZEGXIUeeNmNUiDQs8bROjMRbn
         j7o9L3jyQpvct3tKSXHszCyAM8tYCAEaFIiwBXPnxx9xuythSl8RHyW9l3algTRtwm/u
         ojWgWhgSKsghktNUSuGD5g3sZFm/7FnlAcMyQKHbMru/RWLqiqdLAGQbs/EThb1e9X3g
         EiFYFXVDNFvhvho6TtopZktrSVqHou/GIjHr0LodioOS4W2DYPVQtL4bbK+MY8eaWOCa
         5FGvyy6a1vL+PW79LmvZKzfME+wZ4Recn6Tnx5+OMluXpO5bJ7B1BDJyZmfvuerFHlpg
         s2Gw==
X-Forwarded-Encrypted: i=1; AL+hErHSIefqQc/tX7ZWWXEyiOqE+ZCBfZ1kMRqOPxVAP6PRaCh5FRMvHIuiwuRzM/LefpEkPeW7SMP3smhBteM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gX7RmukvRIQRdTp82SCVj0HgolOszQqes7XP8OC2EZ0OsNj8z
	WAgSJL9L51BXApYQ8+wboNuxHaqC480kAF1q4v4bztDOVpPgaQC6se4F
X-Gm-Gg: AZFdTZcHvx8Y3CrBYdpSxBwxOvksbBtn7hQze4Wk2QsF/Skr09Vry48NXQufcrqMeWS
	hOW8u5OKGQNaUujL/XZqZrd9OtktHNgTZ8MvqmNBI44qX9sNSOEEP52pvJQnv3DrJsqsncAnhsH
	PVSoxGs+3pelCI9C+JG42N6OF0ukbTiiYVm+nzDDnE0/iFipBKoBdDmTfq0bI2YcluQXKNNBKRl
	VjN80kmDDP2rvpnhWg1EjTRRlRCiDhPE05lvZY8QAuuK6/JoKxdzkzzg+DSIZcGOjXb9NNITtdn
	8A3Ux9AWzj7miSpOWBz1uVabvTzHLWk6bcqIuXi1k33naadOogwMFdHtLzPrDbvqC0dXpKeQa1F
	54npICxUrLLbK6XfDmlEJKL34FMupiT9TPId7X8opPsIUEuFpX6q9Eu85Cv2aOBMGZnQ2mr1W5A
	cM+7B4DwhRNvKvkltO+c414nLKIyEmiftSRVBSCF8kYmVULliMq3D5Ez89jUQjrz0XGtjueSuWk
	T2Oa6YUMstZOg0ghy2VBGFXXEA/Y/L9CQ4PB8pF+cmstevLwQKDEmcGPP+vrKww8RrWilg6UPpF
	TcMb7bnT3lf7RqoGExR5tXymgD2AD6AtLIiGsLakj6nYsS7aCAyiYhXyRTyvc/Fn
X-Received: by 2002:a05:600c:354f:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bbeb8dc31cmr1391625e9.15.1796337685943;
        Thu, 03 Dec 2026 14:41:25 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm175410185e9.11.2026.12.03.14.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:41:25 -0800 (PST)
Date: Thu, 3 Dec 2026 22:41:24 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Marco Elver <elver@google.com>, Alexander Potapenko <glider@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 kasan-dev@googlegroups.com, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 kernel-team@meta.com, the arch/x86 maintainers <x86@kernel.org>, Peter
 Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH v2] kfence: don't allow static keys mode on x86
Message-ID: <20261203224124.5377af4b@pumpkin>
In-Reply-To: <axCgNQE5y6jFX8JT@chrisdown.name>
References: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
	<CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
	<axCgNQE5y6jFX8JT@chrisdown.name>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 02 Dec 2026 14:48:21 -0800
Chris Down <chris@chrisdown.name> wrote:

> Hi Marco,
> 
> Marco Elver writes:
> >Having pondered this a bit longer, I'm quite split on what to do. One
> >option is to leave as-is, but does knowing it's constrained by EXPERT
> >cover the case you were worried about?  
> 
> Hmm, let me think a bit more about this. I agree with you and Peter that
> losing x86 build and test coverage of those paths is a real cost for the
> architectures that keep the option.
> 
> Thanks for reviewing all the versions. Let me get back on this once I
> understand a bit more about under what conditions this was set, and why
> some tiers are using this. But for now feel free to consider this not
> needed to worry about :-)

I wondered why it was done at all.
I can imaging the static key being used to enable/disable kfence, but a
single extra memory access inside a memory allocater that is running with
'a bit of extra debug' enabled seems unlikely to be measurable.

I was more intrigued to see that is can't actually be turned off, and seems
to always be enabled (some time after boot) if compiled in.

David

> 
> Thanks!
> 
> Chris
> 

