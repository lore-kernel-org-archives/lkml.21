Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026624;
	b=GnrP/kl/AJNc1Dm2FkSF5Ae36tClPiqz0SMQVzjpSeqi1Vlm7yNNxARGas5lE+6Cttda
	 ZPVEZ76mNBHIo9Ai7mSfNyvfb05HcJiiZsSB7XxKQbI2mSJ1Q3ICKvxVSSn/mKBq7M/bj
	 dyGaKfyGsrNtRKPPHDhPN7CkL2aQHkIApoWDKXpERZMWQmBhMPL3NbcWOUmzJRfudJ091
	 jh//PiXaPhTHbKnXg7vkAvnINOSuivAtYIdRXMJv5PDRIVUrie7glvdUMAnJZeTBaOs+B
	 VOjIw7ETM6AeJsBZ/lKiBXUutCLsCL6IyCA/3Z+jHu3eWoIp1J+asGniQ990Q7edjAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026624;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=U9rcrvXS8Y1Zug9v/kshrXajSIZjIbxuCXbqZ+cw5Uo=;
	b=UzktD67Qn7m2wV2B1k08qdoX2FnOMqbeYuB1CYSysP+/zifo78VLn1wdlB9WXFi35BIl
	 4o9Yj7WIu1JewdLUcLBhztyZwgfwIIrFAM2Eh1oZ3EeqbMwRytDnLFVgl25Iz0erZljsy
	 zeSeB59Lyq/AwigzLVwfmXj7EKaSenyl08zwYDSSKdqaFmYzRL0bYvSClMjb9mUcCc/Y5
	 AuKtg+0R57yatdmEpuVCOuiTpGLJ/ZdU5YRphIlTRrz/9ydDWL+S9ndpScDOD5QA56+GD
	 NvG8v/vZHlFoU96DifCQLZzbGvULRUzcb8bKDtgVDVSJGuR8leCYx5AiqoOodAmOZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=XMoxDGej;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60688606A31C;
	Mon, 30 Nov 2026 08:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60688606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=XMoxDGej
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=U9rcrvXS8Y1Zug9v/kshrXajSIZjIbxuCXbqZ+cw5Uo=; b=XMoxDGejfbROgEeMm2PO3U1j2O
	OD0OSpyPm9mahE1f0jVsoxwpThCrb0JF2taH6ql9ATwUhOnbmYgPZt0MUh+mHZPah5lOM3wiMPDAB
	HmaeGYPuFEvHVxVLZl1VaqyfVloOACX9Nqs7YyHuaxJNGai6d1btYWWGEOS9CDhOQdguYzaSVI9Kb
	ugSC55/J5Zv9xTR9isTdhAHRMLbDFnehM/QWXahCfukZp8FofgAJz0au96guXowKBqqjbvedqEZNP
	YXDnGlKld23Zm+p89SDfhhm6nxIjwIPVRsViWGfZApx5H3GYOvnHguWP4v1R4bf7bsxLxopa6u11g
	gLuObBLw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwZH-00000009emZ-2nBh;
	Mon, 30 Nov 2026 08:16:59 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id A38623011E4; Mon, 30 Nov 2026 09:16:58 +0100 (CET)
Date: Mon, 30 Nov 2026 09:16:58 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Marco Elver <elver@google.com>
Cc: Chris Down <chris@chrisdown.name>,
	Alexander Potapenko <glider@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, kasan-dev@googlegroups.com,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, kernel-team@meta.com,
	the arch/x86 maintainers <x86@kernel.org>
Subject: Re: [PATCH v2] kfence: don't allow static keys mode on x86
Message-ID: <20261130081658.GK2668804@noisy.programming.kicks-ass.net>
References: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
 <CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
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
In-Reply-To: <CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>

On Sun, Nov 29, 2026 at 12:36:35PM +0100, Marco Elver wrote:
> The main problem is that x86 systems that are used for testing are now
> artificially constrained from covering these codepaths, to the
> detriment of other architectures where this option is still valid.

Yeah, this is bad.
