Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004772;
	b=oT+soHGok07gbyAi/eUbAJrHa4//uLI4RdNXJ+vWbERLTws5+tuFQ4UhKRocpMJiQ8Ca
	 FW1vD4VjdvROS4Bh5FVexsV3iBPu7QoeHxkifMTg7pMQVf/W7TBQyEE8+nMM2qHONMg0H
	 6rBMaYyjS1Yfj+WTIF7mLAT6Eg775QUDUCcMsp2djLiVmTWeVksxT292O1kQResp8I2zO
	 nEZNxSQAnOuLPFsyoBSKGrjxrCM148np8K1xoCJC7wle4H+5Y9jf/fZTRMQFI7WcJwpck
	 u4OYoJZNeuroLeCohwg5V1kFPd/F9j49+j3YCy3beOBQkv5oMcSQiUU8mMUqsqaSPMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=12SzUUjb7S3anzisJauiBF89HkApqqa75JjtI3QnR4s=;
	b=Fl0aaLO+bwYjkk2i8heFGJmCgEl/6svn/rBVxiCDy1wa4plDqhp89GMjUAm5i5VPDHVO
	 XN74nqyNq0mPSDnMYqZKvk11XZW+sfNZ+U/3pPVbO2P7uTV9H9DEILCpyHwXO/QbYCSCx
	 5fmeGcDKaNKQ4J6KhbqtMze48Yddg6nq7BHccEGbHMZymdiCJ2RZCysJct5V6nqZu74fM
	 Z4E3laU46C46/QugHpbaZEOFd/HBx/dtcgUIK5XYZryq7XR6aXWpzxS/w4oh7vdGS1ON0
	 CyZM14OfawamJM8+f72ZzlqWhKcHFMjBODhHA/6kTO9IM+tjUx50bVRDbi9oM+Z9Wbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwXIzpr5;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D477606A331
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D477606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwXIzpr5
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8d6a109a402so27571b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796004772; x=1796609572; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=12SzUUjb7S3anzisJauiBF89HkApqqa75JjtI3QnR4s=;
        b=vwXIzpr5uel39UQZYKxg5vJud4Sxcb6m4JD0mw1hjDPc/BC+MIjE6CjHoLAkCU1t/j
         59rjoBkZj0OlPcLsT4CzUVoTapA21L6akb+OVb4VWdScVlRi/iD2EhyIq2Osuz2pAKla
         YCwkIppSNFvwCXk/YvX0HdG63inLOmXhmHVEL2j/DfM85ttqgJD4xUMKyLWEQ2gmPIAg
         3g/OohuiaRwpYdixKJ0/ybZPxkNKA4lWXjnevFXgD8Dr/NTwHJQYS0Ldbz+HxCq+b9Te
         t972fBN4hxti9jb2VLteicPRNltzPwnWNsoXxW7FonbWb4XgPFgnCTX2l+MXGaahkAKG
         17gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796004772; x=1796609572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12SzUUjb7S3anzisJauiBF89HkApqqa75JjtI3QnR4s=;
        b=LcO4fJrsCBGLb1vi6NzIoCuTUk6h2Q/n0p4xXza1VXLzsEvzAVAypJ7DqXwWLozMyK
         tHfEVxqA+p7VPQ4nYUCUDfAjLcI8DWNVfve4vALNaebbBBLyBPWdh25mI5PR+ActQk6K
         NlY9koQN2w52WU2sHymHkbEWmGd1Yvbzcx0MrkAqx57f0E4eUI4uxXNNvTS/yRrjaWmI
         VjQwSTgvAOX+8yePkrkQr+0Gl0kipUb9eIdu0aWRH0+s5iaoCp3us6dM+sSQ19H68ppW
         JGuu/dpNJGACdmjQxlNypBOHKfD0GHlufcJWTRs/NejGgm6WG8GRW9hwWWGrtbxpPim1
         GSXA==
X-Forwarded-Encrypted: i=1; AL+hErERNGxAbjeb7HYG7Bo1x8gG+X5/qQ70hoG5vcIHQNVtVtH0NZWCqc5ftUF+lTbS69ebYqNATMfIFsQ9Ftg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cqfARl2vXC6+DCKypwoywmaNxZEwk71ZYFcYGc0E90MD164Fc
	/IuGih6OaOelinkwSYuGav/qf9FG71qhbdNj+6aQwPDZ3qgXqD5rhLyK
X-Gm-Gg: AZFdTZd5RzMFBYsW+ikRPloFbvsQgVfl0EqRztNPmuOn46J3E4ExIw4fAMExPHnHnDd
	c2jak6dqDNk+sDslYZzFeLd1Pnu8EcVeig4o913XXb80KDe8lKMI2S5mnm/CkFT967/7tueITno
	Z+xk/nENY9kgqLSz77e7S4D6TEb6G2nQb4J4Wtnz4wD/OL21GYwAJ2vk3IMRuyk5Hj7TkSY6h8a
	ONd5o8xTkZCcshqrhqrNF9s+lyURfutMNYANKQ2KNmUt9DBbnZtBSw41HU+I45wVqrpJ6fvTwkI
	MhhlEO0TydExkKbPTLU9rbW/wYs8CHTq4/fnNXwz72Z1C2xT/opJ5uQXqIzHP7n8AnmnbGbhap2
	uRY1lh1vKnIVBqcvmAAg3rNbzWu/a4DXvIOESoV5mTppequ7suFEEpdtuHdy617pAM8MBmo9GE8
	qb6qHEJiw0+OVWOIS8IaOWrIkQV9adoAF9LW7pNzyrj95mGFGLNv6tUDJG0gu4rI0iYouHpldSj
	felftQP4g90tusZ1Wmh0ysGRrkUF3rqRGZlaqukQn76ovfzsT06maIlJr9FxQS5v5lT2OD/Gu+y
	F//+Q0yb8qIRwrJjmCbxObZz
X-Received: by 2002:a05:6a00:93d9:b0:8bc:35d4:a983 with SMTP id d2e1a72fcca58-8c87bead563mr36065225b3a.3.1796004771698;
        Sun, 29 Nov 2026 18:12:51 -0800 (PST)
Received: from gmail.com ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f571sm16308182b3a.34.2026.11.29.18.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:12:50 -0800 (PST)
Date: Mon, 30 Nov 2026 10:12:02 +0800
From: Wenwu Hou <hwenwur@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Frederic Weisbecker <frederic@kernel.org>, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] tracing/hwlat: Bind the sampler kthread instead of
 setting its affinity
Message-ID: <awzbcmIfEDN9843p@gmail.com>
References: <20261125084600.2306377-1-hwenwur@gmail.com>
 <awbklFE66PIMKFop@localhost.localdomain>
 <20261125103822.2129a7ec@gandalf.local.home>
 <awcLwio_qyE3d1bL@localhost.localdomain>
 <awf4-hjPFkBxPUev@gmail.com>
 <20261127110037.6ab35dae@gandalf.local.home>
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
In-Reply-To: <20261127110037.6ab35dae@gandalf.local.home>

On Fri, Nov 27, 2026 at 11:00:37AM -0500, Steven Rostedt wrote:
> On Thu, 26 Nov 2026 17:16:42 +0800
> Wenwu Hou <hwenwur@gmail.com> wrote:
> 
> > > 
> > > Right, the affinity should only be changed by the kernel if tracing_cpumask is
> > > written. Otherwise it doesn't seem to make sense to let the user play with the
> > > affinity.  
> > 
> > I agree. Perhaps v1 is better.
> 
> A version of it. It needs to remove and prevent user space from modifying
> the tasks affinity.

v1 already leaves PF_NO_SETAFFINITY set for hwlatd via kthread_bind_mask(), which prevents userspace from changing the task's affinity. 
Is there anything else you would like removed or changed?

> -- Steve
