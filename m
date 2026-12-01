Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110824;
	b=HtX+lxHWNLltoGlGomPk0UFHawukamSjBffU4VnbUhk47cY+n+I35FrhrxBCqevohPd7
	 4Cz2GJOM1LbHDr472jNwyWDrWcQTCgZXTtddEIDkQYntCQIRNv6nFkM+KmAyQklblK8Ue
	 o8yPcvarZsP91G7Ja1jGhpRwvviQ+XmNUjtGKEA22pqdNpIYd+WxjKd09RGuwS66KEH6V
	 wwUTnIjkJ/GS7hm4ppuJ/7a8sVq1LSYW4WO2CvjR9VspAZt9Tx7GiYfdK/bFOwqvXl+8n
	 P/ARwSlEXKTgvw+RGbVogmGQMJI5h/nY++w53iEc0TDZUn9ZofT5NJbKb53jQABR8QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XWzjhN9Cv+Ol+qeflFMh5/G7q2Fw6MEpAAbh2GX9K/I=;
	b=W1RqRBefA7r8Ny5CoE/GzKqL52FTYp6KykS8BrVnMNoSM4v+oYkKNNp6Qw1g7vKs8WOD
	 kMkE/NbWNq+0qUGrT4Yx71+2K71RJnoqRsjj/QIMgkml+I5Iy4ned2XgcL6DnP4Y51Qfq
	 yr2cr0mRtGbZI7Vp5ZCPGfuVfIW6S3pdjXiswrN3bpwgVCNEVwxxwxMRezroc5MOfB7vb
	 G1T2n3lvZW0KaBdTs13M3g6A6b9kuaN7o9rDZvmW5iunIKJNLsWxNP1kvklaEdG3fEO/p
	 Sf+yUpuMEnPRuLM7OdY7vSbdzIamvKwIY5N2Ma9/rm+3UvrFYa3Xtbs2FPmdK/qpa4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qH05quIz;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07677606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07677606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qH05quIz
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b589050416so4935908c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796110823; x=1796715623; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XWzjhN9Cv+Ol+qeflFMh5/G7q2Fw6MEpAAbh2GX9K/I=;
        b=qH05quIzDS6WRvRGPI2xq79wCazpfIu47f3b0fshPX1uxINCFUUoW1qMjxAALhL8yI
         TVp1ArcNfOZhTTsxuQ75EwCIQmfLaRIHC2O0USIZ2voOWaNkuydb6J2z3TIMYOD6rku9
         /uvWba27q5zbNHhsCdHV7N9eYW/284W7Tz5cXA0IPYRf9ckpru2feKAeiqHfg5CBNqp+
         Xkc9FxjyLoSggZQK5gPx6N5Xo/8Z6HLWQwJ4AzTw19Te0r/SYs+xADqZ82a5lq5tRyl8
         ENeDG8a92CutCJn6OAHjLrJeAjSlVOwfFWq88/PFhNAuL8WnyFPYesy2lhQaE84V9kCx
         T2Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110823; x=1796715623;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XWzjhN9Cv+Ol+qeflFMh5/G7q2Fw6MEpAAbh2GX9K/I=;
        b=rpwTj2BZWRA9TNnhtF3l6QL7X1MeBTFFqBxKNw7Dd2/3n4N765G4Vinanwl0iMod0X
         sZHS4arYegnC3LJmhCslJOHPpPyso5Pg4Xtfv5hHMEqR/m32k5bnkiFi+8dWlnQLcvUv
         dWA3ypgFny1HGZp6rYUblyiuwEpUJyWSk7lrS/PyEoOQwWDMM/PEK+PKlLNTc1xArU0L
         kYYes1wqbc7X5hxwgafeHUTvDMn2tflCmc2U4743SkWh25vMZIxmfB4wJDIxowVNgfkF
         j/Axt4ZiqvzauaZ78rpzqlJ5BOINDnEvqQMAlUegj+rTHfzfGf+k76y2UWlspjaHol77
         PYUQ==
X-Forwarded-Encrypted: i=1; AL+hErF1SclgVLWWBd1JIb/D4OZjnv/Bv4rlQoR0v0bMFvWCdH2tx6k7dEmUg61QJKh/UecxLqDg9GePLFOSq8A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yptBPb8GNN1AisgR0tBNL8MUNQrXH2899PgG+9wrIegbo+arv
	TzmPkul3GKGAqjRjAmdnsWGnUK5KmqPq1ghvmeDH+ms+4D1ERQ5eUhuE/+FLYWKt9Pk=
X-Gm-Gg: AZFdTZf7UIv/szdLCA8bYqJ8yDfuBWKIWQsYVRMukLWbgaJOR7GNFDOv+8c1ML0AzVz
	UC9LVIO2vr0ETEnbtrKIogJoY8fFI96gXR0eaquW7m/sAL7L5wa0XLwORDAFkL/hLzfaxVu5TwQ
	Ad/SdLlUR2bzkw0lXo6qqiwoIcVBVEXSAnjge+aQG7Oko5YrsXqqfGXy27OL3Y2dEVoBy+rWmrv
	5/VpiZPFy6n3M1HAGo7tDJ0iYgmISsI21AG7VjVycwHMdu56RJ8/xpUM5K3M1es8Xh4qatatrk7
	iIe28qRQK38VCkWnqRBPNbg3RQVnm4JHaUT0qMMU8gFePEi53G3UZNh1O54NXpk2gQ39aryVMLx
	JsNL90zBjj169/MEULRbmAkNKVAR1WgI84KlCPGARCwUCCuRr0zRuVlrboSH55lBYJDI5l9D8Qg
	PEazkrvqXktxeA7WDipkJRWKZDDvS0Rz+Qz5tQTZXVRJQ/n19Fg2nvgtx2VpcST4WWOBrmEalC1
	+ysDgLNGuzQ8F5qx0yCEJRFQXRbUGdZKmT1bKrF9sdneKjHgLqeDVxeJMMvE9EieAapkE08NXor
	VQ3aFz0EiPWONjmr9q+HsqdWxskW
X-Received: by 2002:a05:7301:909:b0:386:a3fe:44f3 with SMTP id 5a478bee46e88-386a3fe48d9mr31800728eec.4.1796110822591;
        Mon, 30 Nov 2026 23:40:22 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm111878300eec.6.2026.11.30.23.40.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:40:21 -0800 (PST)
Date: Tue, 1 Dec 2026 13:10:19 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Bilal Hashim <AeeSec@126.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
	linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] rust: cpufreq: mark Policy::data() as unsafe
Message-ID: <aw5545xCAe1duCue@vireshk-B250M-D3H>
References: <179601931477.53916.8421457569118687551@126.com>
 <be8af4cd-3617-40ad-beb9-1e9fa538fdc4@oss.qualcomm.com>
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
In-Reply-To: <be8af4cd-3617-40ad-beb9-1e9fa538fdc4@oss.qualcomm.com>

On 01-12-26, 13:45, Zhongqiu Han wrote:
> On 11/30/2026 2:15 PM, Bilal Hashim wrote:
> > Policy::data<T: ForeignOwnable>(&mut self) is currently a safe public
> > method that casts the untyped C pointer `policy->driver_data` via
> > `T::borrow(...)` for any caller-chosen type `T`.
> > 
> > Because `Policy` is not parameterized by `Driver::PData` and performs no
> > runtime type verification, any safe Rust caller with `&mut Policy` can
> > invoke `policy.data::<WrongType>()` and reinterpret `driver_data` as an
> > arbitrary `ForeignOwnable` type, causing type confusion and undefined
> > behavior in safe Rust.
> > 
> > Mark Policy::data() as `unsafe`, document the safety precondition that
> > `T` must match the exact `ForeignOwnable` type previously stored in the
> > policy's `driver_data`, and update the in-tree caller in
> > drivers/cpufreq/rcpufreq_dt.rs.
> > 
> > Fixes: 6ebdd7c93177 ("rust: cpufreq: Extend abstractions for policy and driver ops")
> > Signed-off-by: Bilal Hashim <AeeSec@126.com>
> 
> Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Applied. Thanks.

-- 
viresh
