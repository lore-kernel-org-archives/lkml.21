Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444088;
	b=Zsz7qc6YE2LKg/Bklruksuu5AJNzfiu5eahnJxDYJiM8vjUrvjUY9l/6yvahkGS6u+JC
	 3ghV4dm5uuHN8PSNmKBL7Ch+LXDB39qLQKRgthi0QeiEcBxDtw/AlOHHvee55nLuorQ1a
	 jHH+vFleGxlgb7gt/ZHrxweUa2zMA+GQZqvFekjVFXcb6vvyfw1asTAh1mv9R+5GqyhYd
	 lSF8dlvRqW8cmgf7E0txu42zeGMAUdj1gfAPMFrHACJZ6CMQPw1X7gaYuooLBvyn9X8W/
	 zdmdlAOn5EW7CWcwxuSKpX+8ycxPCHOCEMlP4ptKp+lbefCfiq7ZLiYJ1S/2Kog8Vzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V4gCj5rZrPwopHKwPqauyudcFhZ2eh8CtjcDGrONNKU=;
	b=kInJFv5VIqiOZlw+0jvRxdt5536iKp9AUAWQJCg/uoz+CUX0PaLBDR/YEOHUhSOXBNcg
	 ScT/5d8HBbh32X4zrB9/OBfa7iJJZzkfjTI/xpT6CahzCCejmFrPRas75env3gOhl2yKV
	 7PYBUj4OqNEHCRd3IM6ykBvZSM932NXNtcbcfsNRsL4nLWFudKXHro3mcbzxXGv3y3Q3e
	 CpyUp5+zA82cCR7x7sdA0JaNmf1oBuPEoYBpJeuRudNwtFnS4iDosAR4VZ7lOsV3joRQ5
	 7zGQtmFlVtZ02RGGxf7UuXXLY6u6W+OYk6tPYe/C4Qt8qZFKnv4lbRTlPnAt18raU9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U7kqETDG;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6FF606A680
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A6FF606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U7kqETDG
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so305ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797444086; x=1798048886; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V4gCj5rZrPwopHKwPqauyudcFhZ2eh8CtjcDGrONNKU=;
        b=U7kqETDGkbPgmW1UnlDO5MGsBSXqFv2tBvxldC5qYiSj621+Il3z4OT37LBW3i7sCj
         Cie/3IJcQQP+s9KMjLy394kzmyYggsuhs5JOT4K24WZNzjG74VGFn2sW185fDHmWxJNh
         QGNUUQbpvjYMJtRFD2K9N96mWWdp8b3Z+PKLem0jFPcMuY2kdJLI2kAZqc2otNYcbEYx
         50h8Mx3dj4DfhF43VeJQAfJPlqEUDTRdB96sPsJK9kC7olu6SRgSTcMrcrqScVw14AQc
         UZ2x2l3ijeORE5xvYzV8TgD0M7XxhWEFpwgC/VCiOl+PPSaUPjDx5WrUj1Ckz524nvdk
         lkmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444086; x=1798048886;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4gCj5rZrPwopHKwPqauyudcFhZ2eh8CtjcDGrONNKU=;
        b=sMq1JXeh/Rb/Grqmp1m51SyAmkucRir+bkQMJZMQQ0mg75NRoRdKJZF4VQGVhCaJmP
         QwBCR/XI+uX7FnSVcr0WTy7YN5XlAQng/WNs/TVAmeL9oJQuqtNnNg8tzcR65IZQ3fjd
         oqWmmG1diIaVRtD/emYSYH9VJGgWhJB2Nzl6SQk6RA4r/G7WbFpAeW8kXjpgQiit1ED+
         +wuY9DYMDHqGEB8736heKT6MkFAEBdjh0zmjtZEdREp4H46RSM2KUuXSvLpDpqOYa08J
         E1iForBsmyqBpq+G9WQikXMbxV8u9C6a4VggYQJSIsLg5bcyGA04GwrvZWIOY0MBmWR9
         A02w==
X-Forwarded-Encrypted: i=1; AL+hErEjN+W8HtlbAZmfLJYvFKyUcEDGhkibAMUENvGh6+5RoyEkXHDvHkYwnxF7fb5xTaoZw1aZJ5R1HB3fmRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQa8VDGU7q7XoTz64rLelq1IN8u2DpV3dLahHI7Q/0CP0utvn9
	m/lR2sSFU28FOeVbsoRNfm41WAo7R4NeCLq2NztUMj1bBztm5UB5SJLagfh8yZpdDg==
X-Gm-Gg: AZFdTZeQ25HDFlptpuXOfoqr8deVmUBpEsUpZIProzMhtmjJqRHM0W1B/4gdff5D60H
	m5BDXY3p7faAoRoWVAOLaT3bKLkVolcpdbjJuj4kdAtjUZGnWNoAZS33J9tUtBO+fAENcU+IIkB
	Vie8O9KhdGBCuuoGf+caZHQA0o+LiAvN2JpTjRWtyTxx93PQeBLI0JjNLMT6W9eTqohe7bt9V7K
	zjywuFOnov+fLeEicJ757F+pd8G2JV/9kl1lI0xsjnmeC3uTazcwikSzivkZeofnn4xW4ELsBu/
	QLn+XNv2vHAJqiCxfvsVy7UQgB9WdbTLVqxjc6mmA1BNxQ3RoDJv/pOY2YBFegrg7C7pFoxurQI
	GN7yNJmG8x72pVEmfJMlONdsq8CO15p69sRSDkvXrTEyZH4chie0lFJQMYdlGiB5yTX6ABFKyGD
	/JL6sWZhIO0iJSfqrFpQaozfK7ASdVJ1yR4VHGkMALO92mTcO95OFdS1wSdHzhi+P8LYARbSe4e
	IM8fBinu2sGivVZy1ID8d3Ml4AgA0rwg1H2Dnh/jR9z+7uLe0sToOw+AukPqTyeTM1VPUlGszBV
	ZJJqmeeL5DZSBL1JbfziwBwkYGqxi39sfWH9Gde8FUWlYfehfgLXOJlPCm+Lgd5oFf8nSoq1AnK
	D/4kdKenYltkOmjafEUoCsBbcS1lMXnx5v3Wrejl9kGNX2Jo2vq6tdyNYfT7cNAwdZ87qGKyWCK
	xW7igeyltXjWXE1NUeFtw6metJTfmRTyLelmbKZvvffFG3UhMQUdAfRZ64fU1aZFfiqaDG8cCYc
	mLngX+Z9m/EifUA/noS
X-Received: by 2002:a17:903:185:b0:2f1:b8a0:2232 with SMTP id d9443c01a7336-2f5206bdd52mr2417765ad.30.1797444085911;
        Wed, 16 Dec 2026 10:01:25 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm11665516a91.16.2026.12.16.10.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:01:25 -0800 (PST)
Date: Wed, 16 Dec 2026 18:01:20 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/3] rust_binder: use KVVec for debug_print() snapshots
Message-ID: <ayLR8BFqfqfTxHA6@google.com>
References: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
 <20261215-binder-kvvec-v1-2-ff0fc90293bc@google.com>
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
In-Reply-To: <20261215-binder-kvvec-v1-2-ff0fc90293bc@google.com>

On Tue, Dec 15, 2026 at 02:32:25PM +0000, Alice Ryhl wrote:
> Process::debug_print() currently snapshots a process's threads and
> nodes into `KVec`s, so a process with more than 524,288 live nodes
> exceeds `KMALLOC_MAX_SIZE` (4 MiB) and triggers `WARN_ON_ONCE` in
> `___kmalloc_large_node()`. Thus switch to kvmalloc().
> 
> Even with KVVec, `all_nodes` has no hard upper bound, so an unbounded
> snapshot could exceed kvmalloc()'s INT_MAX (2 GiB) limit and also
> iterate indefinitely while holding `self.inner.lock()`. Thus, cap both
> `all_threads` and `all_nodes` at `MAX_DEBUG_PRINT_ITEMS` (65536) and
> print a truncation notice when exceeded.
> 
> Cc: stable@vger.kernel.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---

I just had a look at sashiko's feedback about locking around `all_nodes`
and it makes sense to me. wdyt?

--
Carlos Llamas
