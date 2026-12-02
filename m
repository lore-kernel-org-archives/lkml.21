Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194426;
	b=LCz0gb2isqqbyPbRYEcCvHG48VUyCuHGlTaotkSvZWQO/nmK8lpTVn6E/S2JlXrp1LbS
	 RrzW4gCyYNxRRL0j38aX1l6bFyjS1RsMX4g2nhDe1wXtS6qyPFtBAh9ACK0iAiag2R4NY
	 cDBn04Ku3K7NkNYSnSO0Ml8wcugUIEBinSCRskqjrAFwAmKI/WBm3BfZlMsdI+G7f1ob8
	 wRk4sV5ihj34jTWjgXcqa85wMP0gFU+k4jSaLlRniwUzZf4OuqhQZHNqeNYG5eh1mBMT1
	 4R8NUvn7/jnhUvONx/o6kAb8hM7xy0B/ju9ZHvX/jGlShp6YrZARzWq/FDi6QZyD3xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=5mFzBduMttjtlzOyfFYMyi/AN+nktM/m02mfM+377Ls=;
	b=Zu5gwA0USE2bA/NKS1GsmjasE5f345AUHYD3uCl/3pM/rC8VU2rKxCK0JOw5DXBcAiXp
	 3Hd/CTiDS12iF4YcGTAJSLlzYw5GvBT2TIMt8VscE4NP0XK+CBuEefII0eQCamn/q/ysz
	 RpRKXYrXxQMdIQ1kyD8Mf5jdurs6ixyxyqsY2F0NRfvKres5qwKNDFmYO6xaB5JI84PKp
	 rdaV3CxFzMFea9kyU/5noqpt6DEBLQODI5rkVqdChydHx68Zxz1NTdyFajsuaRX/BzIqs
	 KfiWJwvUptwBRgd6Avd/Vr/J7FsCkjFYfyjbKzqTA5zJARrISeYr0/xMh+IQuzacJMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Fn5xEW2X;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B486D606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B486D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Fn5xEW2X
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d26094beso108933207b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796194425; x=1796799225; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5mFzBduMttjtlzOyfFYMyi/AN+nktM/m02mfM+377Ls=;
        b=Fn5xEW2XQ18SX+6azb6zjeA3O/Bq1/TGF3kkfnAIXNcxXYYKpALpFmBcGZrCEcEVPK
         kxH0vkTPwZI4LoXVWA/iGwIP1alPKi4YUkQMnT3tHi+R17qmjmkrrOyAo6KRT4uAnD41
         b0T0BmDkQbM4ts+DOqFDQoAeBgTiuM0XmHpYY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194425; x=1796799225;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5mFzBduMttjtlzOyfFYMyi/AN+nktM/m02mfM+377Ls=;
        b=rkSViNhVZ8ep/aeB5liLelnE4lySEQKQtrSatwhA2nW1yrArozS0XfQN2cVccAm+pq
         4EAgza6GHcWbmBEUznqeRuYgUARmXs+RTiazDG/8DFH3Qq1l8N48SF7D6j/6AAC4KHES
         D6PdPqQLWVQrIjCiocB2/KB5i0yHKd05jWo20ToI/eCwzeTDZJVvsFoYUC2CqLrjL8fz
         5R67PbEg1/f8DuLVGxda/y8riwwiXplpTmCcB5We77QL1r9cPWQy++CDUAtahmt6EfWt
         pkmRb8Lid1FCdZlX6CwfIFGdjmCuF1cQ7/Aq/IINqJm2UIRpq13EtYoV92JJpo3TY/n8
         6Fhw==
X-Forwarded-Encrypted: i=1; AL+hErGPpx3Vq/FrFLV9F2I9cnCaWF9qP8MEzj8WjXrYm9Ir6P8SXyMOetcAdid41MwMT3ZF6BNZc8UpLUMMI+U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tE8xgZHxQFh/sdcnEbV5qwAq94wQ1tlgyLi5Qrf/OjVMwV3Xx
	JafbXJ9lzLX88klFHVPf/QfNvCbJunXMILCmKO18rJ01NAk/vvcpgmiCxRPtakIwtR4=
X-Gm-Gg: AZFdTZfEAcop/dolrLO2DIy3gkS6TAk8VC/NANj6c3mRXf4EqN+Kf3YSbOwhCFlqhMq
	hmxfBXjGDZgYenHC2gfjPVRQ7QR0Sk3ztyg6jiKaLQaqJXbNDVzwnqNUs/DCv4dXQabvMbwYzPe
	qzQKADgPHMvdyWnkawF2EgV0dNsSXyk/e/1UHpL8fT/sCUmFvzth6JTFjp8quCOXKDDa/g3xvnl
	tPjIA0R/PI0LDowHBSyxyxTwHdIVunKL8pIWcz7OdjqPje2oh/F5QgrRilGdcJBDneCNg1MAj2V
	ZG76EtqopLmT6HTbKoqqY+xmk4vqzBkYp0rpkm8HV3EBPyUEsxQUFtTkTlTG3W+fUpp2k9tZGOq
	ZBCh5+LWMZSl483OwLbStWxQt7LaYJuK9GX2Q5FlSj1khLomP/e2wafRAcCJeODxu4zu5aBE7/4
	D7ym/L6FHeC257FlSBP/XqQ2l6GuKmrk5knsKY60mveveUoasUKUZbHC+lLGzxwPTip1MFjYIRM
	SCXCj6Tv8cHdXKJ4z3zegnE9DBoIZSQVR/olqY/sAtg5jqJl4+XVyxOhNgpDu9d5+6JiRPcdUM6
	HWdqy6HyMUgLQ6SW/OU5OThimvA0rqjLL/EJVSXQuqV5S6Tw+WYhJOdT/5OwzBOorQ2dOCLEdad
	9URdC9kvs+py06N2nJr7TOClto9T/DTCLYLlbR/Lwv+yWmxW03XvjPPRVDCNRVTw55HMW9zdhPt
	3qmUT0HlC2wITBBm0v1E87k3bWzAsisZ+gSxyjQfycm5pXrPTKD3xBxDVE232U0nwyr5VdYODf9
	54VQzBJR+KkjNSB/GWmLlUh8ygB4xUwcOo8VUIX6msh
X-Received: by 2002:a05:690c:6182:b0:8a0:76e8:c738 with SMTP id 00721157ae682-8b5201f370cmr174075037b3.0.1796194424885;
        Tue, 01 Dec 2026 22:53:44 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028d160sm155862887b3.10.2026.12.01.22.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:53:44 -0800 (PST)
Date: Tue, 01 Dec 2026 22:53:41 -0800
Message-ID: <cover.1796194107.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org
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

luo_ioctl() and luo_session_ioctl() return -EINVAL for a command number
outside their ops table, but ENOTTY for an in-table number whose full
command does not match. That contradicts the errno contract in
include/uapi/linux/liveupdate.h, and it means a program cannot tell an
ioctl the kernel does not have from a known ioctl with a bad argument.
It also makes isatty() on a LUO fd fail with EINVAL instead of ENOTTY.

Patch 1 returns -ENOIOCTLCMD for out-of-range numbers too. Patch 2 adds
a selftest for it.

Chris Down (2):
  liveupdate: Return -ENOTTY for unknown ioctl numbers
  selftests/liveupdate: Test ENOTTY for unknown ioctl numbers

 kernel/liveupdate/luo_core.c                  |  2 +-
 kernel/liveupdate/luo_session.c               |  2 +-
 .../testing/selftests/liveupdate/liveupdate.c | 35 +++++++++++++++++++
 3 files changed, 37 insertions(+), 2 deletions(-)


base-commit: ec459d99ed222228b3d601818fd1e24822a450d6
-- 
2.56.1

