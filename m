Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901453;
	b=RaWMFPj6kHfWcMy/fzXbQCuCq0BeEpgwMVD/c9QeGxtyWu4+hF3IHJkbKxZd6Wz+yjPo
	 Zl6ojRgM7BvnL/sHYxvGbmBto89Lig7+zBmP5GQvH+L+ER+iXJZu0qDpgGoxKhl2aVCBb
	 waTtg80l0mxh2W+VJXNlcaotE8MBIyvqXNXjfFr+4E1bypCjiqOtoWUyy4100jARhqlOY
	 Y8zoRByHY8HRDXTIEYh60SyQGQL2nySFCpCFzcF8xX00303Ahfhv8HW8UewbuliV6+QMQ
	 dbS6zu4fT8Ti27YbMZ9duKtRxOIyeHJ1RjAMnCi+KJuGCv2ye9wcBiRkPpTFQd3DRIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PeCW4ugMZ+wLAmke3iU3Tvg2WOwwk36flH1LO++S7dA=;
	b=45V+GdP5tvL3EkZKa0BUrZrNbpyzOKdanm4Wp+LsVdUjM6077+St/KdWOh9VWDd7DtCY
	 ilHHpEqBblJxUJ71DNvLJEVq9EuUGM+WCobzjBr567Jttc4iR8ysnyxWhbqkBgxM9MdpC
	 xh6I/seB2K0uy69Ugkn2Ob6hGk5f7BCZDJDvU57Nrz07niPmIB7rysF8A6Cc4FnZYMwtK
	 NEjxiAdMUPyfbI0g2A3lF8RbhNtoIV9ez169FPsNhCPxfLq1DA0aTGinzcZSo5Lcguy+s
	 yWXs8YXSG6JCS7SfFYOUIRTtawwY3GuE91bf254i79QvYNsUibw8qn8MrZLtpiHdwWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=I4WvxIbZ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E1E606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E1E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=I4WvxIbZ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so1213807f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796901451; x=1797506251; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PeCW4ugMZ+wLAmke3iU3Tvg2WOwwk36flH1LO++S7dA=;
        b=I4WvxIbZEx1z57u5FG5qmedABQ0WTiMDLQVvNeFjlJqzMFeX5EqLXu2Flar4G6a8Sh
         juGCPMwm3P0IvoY/kMKKGXDR7dSGLsbPskgqctbiadWvd1kwXj4xSHA0TUhu7lkEcOpT
         KHBDLXvkIRY9VJqDK5ouoV0E5yzrHWn8yZnscvPA36ut5Qer4iTC+TbPc1Tn9gpu+/Zd
         AnTWa+EjIqbzZ1HcrlKqkF/SN4Ll9salfDfn6G8cNlfWR7yOTPO9L8NB2UzXiuHUVPFn
         3tU/ZOlZdsLIdSEZV5yy9DH2UO++wNfjGrBBoachO0DRH6gVzC1Q4gagODn6ERaV1T43
         zt5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901451; x=1797506251;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PeCW4ugMZ+wLAmke3iU3Tvg2WOwwk36flH1LO++S7dA=;
        b=LjmRBqqN1hR3KDxWzjoaPhe0GKVJeGGhXX1DXQhHWGH2XOEfMXNH9cFVdtS/I7mJtj
         TEe8TR3aTdfWiY31k1GHC1Ms/m9z6vzOdN0FAIrQXzjzHm2HBsk9/pbJ8jHTPaKHYYZv
         B+HEIRBtIXDqRLv0UNwAmLm2lrPuFmcmwRwZ5KDeDbSEGo9vbvs8ceM2sRqogvCBraAc
         5WYaQ4QQTltyCHTp5uHQzw3oXCsdk6j4Ml1WaMnTbQeiNkjRlG/iJh/gVwY/YLkuzTKE
         skyLy3ZAaX3atY3XwURok07uIDzg691H5Rn9TNkw83jH7B043vOYrT95Izf3KXqsdBu9
         HK9A==
X-Forwarded-Encrypted: i=1; AL+hErGPgq9vAKEYaxJR3s4tqRB6or7K4eBPmNdhT31L25ca71tGLP7qK+S0A4X9PF7i26VX9dxjVWCEo3zVP70=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QBdLEdWIP8aq/ksAgac1W6sMb+At1WHl6FqzwHYKO8Lks4qRn
	toZOVbmovo70ek/Jt/y3CjIRMj5CpNjbb6zPKRK47y8S3KYzYVN7WwLUqgwA6i90MH4=
X-Gm-Gg: AZFdTZc5usXFKE3ZvfIfRNcM55GKMbhL+aCJTgjYz11J09+GYRkWmBQrYVVYRX/9msC
	lDhenJjBA0y7jjJEfZrz2Mp5itP6W2dr/QZBIEtZDRk+zCrQhdGEz00+fD5VbrKzaY0FXrg0Cwz
	gRwgw9D83cKy+L1DEdRHOLkheJsQYDcgSIUvaeB+97pswaN3b0thi0mpCTBkwhglVBfBE/iXwiC
	SN9MWffHQlENR9MrUNPlKhzgkbbQ35DuAMrjfQfJKYrRQEh+CooK9Qotda2Nej6JB2ry2f65NQi
	t/RMW3mFwDt5G55tjek8+2qjIiUPumVxYT7agu3vodHSML47q8ACE9TUDfeZ8Kd3+QZIvD90IHM
	ukw2mDLWnWHXSpkAjvN7nKbK3TYm2axu7ST2XF36noGH1vakKWbsELTkZVemMdgFLh586gVKq2t
	qApkPrbS7zvX01rR6ls2uR3cVotjnQ1S/9wY2vGwzBxjffvtxCWIeTSihJON6lGrGkHFvQq2h2K
	Pbr67eEH++dEMO7HQbMtVLOXm4RlXzqDLNDK7UYqLYo1Q5Ihiz/AUq2PTc25ljd2Ff+RkPkwUfy
	S/mLDWj/6XX1ZZ+WDlS3iQ==
X-Received: by 2002:a05:600c:a088:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bc0ed372d9mr104027285e9.27.1796901451167;
        Thu, 10 Dec 2026 03:17:31 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b1db1fesm59462515e9.0.2026.12.10.03.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:17:30 -0800 (PST)
Date: Thu, 10 Dec 2026 12:17:28 +0100
From: Petr Mladek <pmladek@suse.com>
To: Safocl Stollmannovic <safocl88@gmail.com>
Cc: John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org, printk@lists.linux.dev
Subject: Re: [PATCH v3 11/14] printk: fix duplicate extern declarations
Message-ID: <axqKSCgSGVP_X6ir@pathway>
References: <20261114165612.368785-1-safocl88@gmail.com>
 <20261114165612.368785-12-safocl88@gmail.com>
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
In-Reply-To: <20261114165612.368785-12-safocl88@gmail.com>

On Sat 2026-11-14 20:55:51, Safocl Stollmannovic wrote:
> Compiling a kernel module with a C++ compiler results in a "duplicate
> extern specifier" error.
> This occurs because the code contains `extern asmlinkage`, and `asmlinkage`
> expands to `extern C` when processed by a C++ compiler.
> Since the code already contains sections that respond to a C++ compiler,
> I believe it is a perfectly valid approach to gradually move toward a state
> where kernel modules can be compiled by a C++ compiler without any issues.
> The `extern` specifier must be removed.
> 
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=222257
> Signed-off-by: Safocl Stollmannovic <safocl88@gmail.com>

JFYI, this patch has been committed into printk/linux.git,
branch for-7.5-trivial.

Best Regards,
Petr
