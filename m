Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050644;
	b=nBFPNQVdGfoii/t+ih8X8IZTccm8Rc6uyGisbLa9tuoZfcVP3dqS6f4QWYZ2eLWyxGjS
	 98GFig6pi+JzMkj8CBJGTxnGFy7YpCToJ166P3hpV8PWq8b2zGf7k2RCN+uv5aRspSQ52
	 SAp98lT+cqKuOntms/if0CThlnrJKenooWySI+/cTnt4xZ9+8pxBhpGyvy86YqyElTxVx
	 efFJho8f25MHQU9P4rYaEq1wjo3MK8TeWU1fdg7krlzIW2nf32Auhj0to4ckRwqbcTh83
	 fMs7hme2zr9CcRzgigYnQ4n+JgUUZoKM11ea2qXp47HPJwTniQpL77I/QsWSbmGQHYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050644;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:User-Agent:
	 In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=F2X5OLihHyfN/X3PncnctAXxqniPgFNh+DT7DB/5nAk=;
	b=j2rBPxB8Op2sFZ+Cu7Em4ioR4dZWwooc2k/DA40/O+Bx1QdH4g4QInVjU/Ewug8gmcAP
	 MBMg0NB8e36mpVSeLKHp/m2x3D4TrRh1544qk3zM20aCEKJNwGqgQ0AWuoZXCziQsW0XN
	 /Q6lunwKAlI8gI77AmTvEAol5FcQUkX1g//0Q89sPmJ9ry5e1jyerhjeprKNNJjoCzzPY
	 ZOpXslIwviw+8jf+oQfygl1bPsW4CWIHhNz9DK2bqCwzzdjBNKU1KXg2kPKL4kGXjfRyc
	 KiS5IgyyM2ZbT5dpCMiahU7rzvP/bcJ0zoqMwftfrytjt1fhOzJfdqOlwWkDyqBoG4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Qwq/E6WS";
	arc=none smtp.remote-ip=95.215.58.223
Received: from mta1.migadu.com (out-223.mta1.migadu.com [95.215.58.223])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A28606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A28606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qwq/E6WS
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=S33ALPGnd5tmLgDRkewQPJA7PQl+bXRFLlOFRe+KcAk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796050641; v=1; x=1796655441;
 b=Qwq/E6WSp06+N3kkNlWfuEQorUzykNr/eDXkSuXOpZLAZffXC8oigIKZqD9W/M0eA2vISAwo
 er03+HNuCoyyjNWZs8vdZuvhG8kcOqOCfp5jSvvfHD/9nanwKII9Va/qBtyOC1/hmONWOtw4kFm
 M6Q891Y2H7do1ufpMi6KKxts=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id db6d0eb55c83a471;
	Mon, 30 Nov 2026 14:57:21 +0000
X-Mizu-Trace-ID: db6d0eb55c83a471
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 22:57:09 +0800
From: Tao Cui <cui.tao@linux.dev>
To: Bart Van Assche <bvanassche@acm.org>
CC: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, cuitao@kylinos.cn,
 cui.tao@linux.dev
Subject: Re: [PATCH v9] loop: defer the queue limits clear to a workqueue
User-Agent: Thunderbird for Android
In-Reply-To: <6eed3fd1-3c0e-42ac-8d86-634522516f05@acm.org>
References: <20261126054223.176824-1-cui.tao@linux.dev> <20261126135628.495497-1-cui.tao@linux.dev> <46cefe96-a193-40f9-bc1a-facc73cf6afa@acm.org> <0523850b-2049-41ff-8dfa-ca3a8f055a5f@linux.dev> <6eed3fd1-3c0e-42ac-8d86-634522516f05@acm.org>
Message-ID: <2FD3BF4D-509E-4A3E-B605-D6DD16226148@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello, Bart,

=E4=BA=8E 2026=E5=B9=B411=E6=9C=8830=E6=97=A5 GMT+08:00 22:04:09=EF=BC=8CB=
art Van Assche <bvanassche@acm=2Eorg> =E5=86=99=E9=81=93=EF=BC=9A
>On 11/30/26 2:20 AM, Tao Cui wrote:
>> I'm planning to send this as v10 unless you see a problem with the
>> design=2E
>Are there any lo_fallocate() callers that expect that
>loop_clear_limits() has completed by the time lo_fallocate() returns?
>
I think no, nothing depends on that=2E  lo_fallocate() is only called from
do_req_filebacked(): both call sites return the fallocate result
directly to request completion, so the failing request completes with
EOPNOTSUPP regardless of when the limits update commits, and nothing
reads the queue limits expecting the cleared state right after
lo_fallocate() returns=2E  Requests dispatched before the work item runs
also fail with EOPNOTSUPP, the first one reports, repeats are quiet, and t=
he work items serialize on lo->workqueue, so the update
converges=2E

Tested with PROVE_LOCKING enabled: loop/011, the concurrency sweep and
the mkfs/unbind stress run clean=2E

Please correct me if I have misunderstood anything here

Thanks,
Tao

>Thanks,
>
>Bart=2E
