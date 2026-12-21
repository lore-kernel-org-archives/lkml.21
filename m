Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864957;
	b=j5R2ELs2710XOjsmtyORPskvQ7Jm0jdEosgcSA+Iiu/jodiCYCEiNWfmPE1kML+W6q35
	 9JA1zRzOFTezHVLFKXYYfiBlSBYb9tjRBszLA+NLiusz1YevZVidOs2RzKmFl2+qA/5tn
	 rzdUvoxVje3BRHOTMxzIZkbtXhXWvapg7bB1U/3BYbFTfB69GYdELDUPnaRkoAWA7rHvw
	 NgUIociof/+EW90u+aRCqa9xOGGLdk8hRuf644iD7+bV2k51TAmlR1HpYq0A+zGB/ltmA
	 poyAgUfQjBiimXOBwGxAyKXQuvZDTsKceRc9QQ5+rcBUg9MgBVLv68bcH4k9TiRAh/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=2FnoXdCs3h3SHtPNSZ/M75SoFiHb8PlVFgf9fkbO5ks=;
	b=L7CeXuq74cEf7iFp0UWgZIDd/1ieIP43az5poahme2kp5eS2f7LD9fOwI/mtVzc6rxj5
	 +9IYh0NrfKP8aKL5gqFpEoJFx3zRuzo3iYSRaVjfYZD5E2XUwMRybRpZx+6fymgQPwdeC
	 FOVcwbYOMWLQRxYUR85Za9Z2jrPSNWe8j88UAHilXJdZABNYn76IyM0u0oCMvxa9Eiv8k
	 PsqdYPI9Ai6ZXSB2R/21BgiKBy6+wau0VufeQr/Zg5nhSsybIU/qoaUFRd/IyNU4POFTB
	 MQyNIOH9YS/bpBXNgVTxHcGS3USV139/O/SBI42opqAbWjynCCs/GEl4V4JNARm76sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2ZYNBig;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B33606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B33606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2ZYNBig
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so3283388f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864956; x=1798469756; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2FnoXdCs3h3SHtPNSZ/M75SoFiHb8PlVFgf9fkbO5ks=;
        b=i2ZYNBigeU4TfsbYfY+rEbqpcjeAOnNvDXiuDbuBPBkOt2X/8QkoLCVzFOAgtw+Asu
         rddY0mJyLHhwX986nKJ6gj21/1VzPE61iXkAFN9VHG9p8963H3zFJKrTrpaqNok2kqkd
         sDwt2fcVjN3zgC2WE5PbCf1hNbjMNXOSbeOnGew6KTluoZPjqJ0DJqgLsysIJC9tRPll
         wY05RpuYYTSgj+Zt0KiDy8WfGcCf90Kr8gLd7RYIzfLMrCDTcA3b7BqpMU1OvfnHvte2
         qTn+GXFn0+xAHR+n7w5gamG+aBCtHEkvOdCVs9c1fvO0FR50xM5D9PpJcQuHbSU3QnhR
         qzXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864956; x=1798469756;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2FnoXdCs3h3SHtPNSZ/M75SoFiHb8PlVFgf9fkbO5ks=;
        b=BvMQAm01EhmcDFJmDK1LQxaoubRXyhLX/Hp6y01aYmlkmpyb5jrCwqWAZpJvmtOJ6t
         DlPjYnDhIXE8+96sVKPobRdQBnGNKo7wFzCj0Dvs7K9lKoAIKsT7Jw5+FXrQ955ZaxI5
         Ggo7f+ATNXE47+m9WXDwPctjVjrUDRf4CxcGbv/nnB1QLwGv9gnDWijAp9gA0T6dw201
         snasiJ4OaQWREu2GvtophG/LDU/dYMjo5WMN1Qm6JaITinBfuQLeS7WSrme9MVmJknrh
         E+MR637OHvruLsa7pRrL76DbRupcjtoHITvz4t/QtTglHUkG3mP5h4mIgj56AtjylcJh
         DZgQ==
X-Forwarded-Encrypted: i=1; AL+hErFw+Y2R7Igkp9ZVmgAAiO55pBXi0lFZgDjcuy+wEzBFxb/t46Q1tUNMSwJjyzI7jTBAjPF7fkR06l2O/No=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+OfA0GPmw8mewAn3MERqhxvP6hECqeug/OJCPhqWsvOHs0qtH
	bTMvpD3g7P01C1r2+4/yBBYILqZb2yga6UV90aWwF1jev3hD2lBkdgie
X-Gm-Gg: AZFdTZdh17h+SUyCoV4lKZBepdhmoJ6ZYPaSeGAfbQXHjPXUE6ERABr7/vEb93kd7FS
	Twsh8cCC49ULJbGN4xUFfTg8bfMCaIeDsyS70Dzm1tGWKZfbHBj0pXMn+nzJuXXeBEc1ZOIJm2X
	BZZRYe+p/OBMccTaiO6Q47Cnp/2CHxmekXqog4ojSwzCRBlRDnYrKB0LBxkvP9PYi7iK0pHb+5q
	5TOD/nz5Sg2uorHlJA9axC7e8BX2J7kBT5ep/ni9QyHwSJspp8Oyr8MyH3kygbzZ4DLe2XkNQHD
	VWr+Blf+A4gstXDvSTy+8VrIRKt4ESgHvismcT27SjOrsj7Fc2FIXvrZ6pSRsCQA9WwQBZdMIvv
	/q3hu48VmsVtDjQAL5BALww5qtGk5x5nDihbOFab6J/AacgvQ0BMmxyeTcbyr/ED/0ljGr4vs9R
	hhIfsZ+xeFhFlv7ZnXSOdJP1xMYw3xfm90PIsZXhbSjyBKXNmzvMDid2mnZvosuRG9AeXQ06tEO
	y5RVRq4wfuidlnUjGc0gBzdSof5ZzyttMcXYRKBveWQ2Vw30pvIfNELfwtgeDRRaFqlIUKR1sy0
	vpGDKWF/Pj5E5gzoUMM/eTTUOB/hCkNzmA3MNNvWVsbYo2M/pmCh+cn+rLQleiXAdlzjyLeuRjY
	=
X-Received: by 2002:adf:e907:0:b0:4ed:781b:6596 with SMTP id ffacd0b85a97d-4eef68eef44mr9631706f8f.34.1797864955661;
        Mon, 21 Dec 2026 06:55:55 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff14707a8sm4362748f8f.41.2026.12.21.06.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:55:55 -0800 (PST)
Date: Mon, 21 Dec 2026 15:55:54 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 24/27] selftests/landlock: Use ASSERT for syscall
 failures before errno checks
Message-ID: <20261221.fa67df1ec4d0@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-24-c52f23f7ce33@gmail.com>
 <20261204.saph4sah8EiT@digikod.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204.saph4sah8EiT@digikod.net>

On Fri, Dec 04, 2026 at 06:07:56PM +0100, Mickaël Salaün wrote:
> On Wed, Nov 04, 2026 at 10:09:10PM +0100, Günther Noack wrote:
> > @@ -414,11 +414,11 @@ TEST_F(audit, trace)
> >  	ASSERT_EQ(1, read(pipe_child[0], &buf_parent, 1));
> >  
> >  	/* The child should not be traced by the parent. */
> > -	EXPECT_EQ(-1, ptrace(PTRACE_DETACH, child, NULL, 0));
> > +	ASSERT_EQ(-1, ptrace(PTRACE_DETACH, child, NULL, 0));
> >  	EXPECT_EQ(ESRCH, errno);
> >  
> >  	/* Tests PTRACE_ATTACH on the child. */
> > -	EXPECT_EQ(-1, ptrace(PTRACE_ATTACH, child, NULL, 0));
> > +	ASSERT_EQ(-1, ptrace(PTRACE_ATTACH, child, NULL, 0));
> 
> I agree with Sashiko here: if PTRACE_ATTACH succeeds when it shouldn't,
> we still need to wait for the stop and detach. Could you leave both
> checks as EXPECT and only check EPERM if the attach failed?

Done, OK.

Slightly longer now, but understandable.

In one case, in the audit.trace test, I also added proper teardown.


> The same applies to the namespace tests. If clone3() creates a child,
> wait for it even if we expected a denial. If setns() succeeds in the
> cross-process test, we still need to release the child and wait for it.
> Only check errno if the syscall failed.

Done.

I'll also rephrase the commit message slightly for these cases.

–Günther
