Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614105;
	b=Tn5INeyOEo/pP9F5lTCYs0iNhxy8G8NW2NPcEfR7pjmHs8xu9xJQDLm3fr+Q5OOLl3f9
	 NV/4ouwEJOxCQIeRaU15ncfhoehYFW7BCpd4goINMvM37ZmUGsjbyUB0IutluJQrf6cqt
	 j0uK7+04E6qytUWENWteAqtYo5zHV1uDHbo40Jd5cOPNVgXNL4zu3dy527X1qjxAZ6J73
	 /yJziKiUYhmFSuni8r2azYXyMyhDQrcpMgV+UPltPIIHHrXjVAN+3vhW5F9M4NtledySL
	 pW3TrQxdGuI0nPSspubRZVsbJD3SAV8SzonDCkRSj7KCg7EKxomG4UnBPdkXBJdvOyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614105;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=n85Cm1M1JdHrVRt18SwpO15pbG3XV8ZdyIeqoTtYwU4=;
	b=09w0ESnkVd7lcMjBgEgAeZtOgFV1SpSHeeu1lHk1BRt9RFKex1BkvDVf7U8AidKzsFMz
	 0E3+I37kLZ7MAkWn9hNLA07RIzRwTULidhu4Yp3KSpA+jrg7C3Vr56PZRf3W1Lj5HKgU/
	 dFee+e+q70b3X2DBADkMcB8BeX1TMBMw5+mj9KYOv44aCD+kXuFepV4AwOzPw67eHJVtb
	 50heo4bqEUAut/BP8aEkp0mknYC0/AzokD3yK16fkiepTHT6O3iBoWYcpDohxWvZLNNRf
	 wGklfO07OUcFBujFkY1fj0XAMpcGG5DTJv7nHxdMAxwsRPA1et/mtH6pxxZla1/FxRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=fs477auR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xOUxNdi4;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A50F606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A50F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=fs477auR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xOUxNdi4
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id B9819EC0367
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:28:23 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 22:28:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796614103; x=
	1796700503; bh=n85Cm1M1JdHrVRt18SwpO15pbG3XV8ZdyIeqoTtYwU4=; b=f
	s477auRR4iPavNC0LRS/degmia+48J0NbzVL7dXDiO7w9Sx63zuHjlAE2RIrLcPK
	3kTfykm62U2fQmJDDcm1awQ6cRGGtVKZpyD2peKQ1Q+r8dZd4EaAHiO2JxQabTrb
	BN8huX8vyLUfT1bscPhiCZWq15mbx54K2+zL2pkft1IRR+icQC43Qr1YI2lDcVg7
	YSTQtlrbSURvkgtC6RnLTkgXMjI4sklyYywfp5LedfX55i8uDwQHFpWL6yKJfNXz
	wm1DeQvnUIAoz0tZ5923BXRqqSCSZbBK5UlbWyaQGgwdlo6UPE1SvQAxHtmdXe4h
	sdu6OLv1JAxh6iXw2EPxg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796614103; x=1796700503; bh=n
	85Cm1M1JdHrVRt18SwpO15pbG3XV8ZdyIeqoTtYwU4=; b=xOUxNdi4nIctuZcNU
	XRAiuftrsUxEj/vjD0wUaZoeeB/z/VjNP1/sk5RjqGyygByp6FtxDq93GsLd+R6+
	jngZ0069hQEOfc6FxQLzOeMVOMaLw3jxWQpoetC90e1oWYQ++3EgUMeh0kaBjmJf
	Xk0XVK2DnTEuWsPYrRKltAMDF9jgBtXfk3op+6FRkfDyoqTKd4x/siSK9keLJnrF
	m4UuZNniDdGmUdxvcXwL7dG+U2V6hwPQolV74P6FdV4dsW3SzlpJK93da62eXTGt
	yxFGaa0ZiqAzhc8xjJf8V03seQxtzVwv++7xtCUm5SJPgSApV/iM62LDuBeodqCF
	KpK7w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796614103; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Bpe+PIYr7gF32fS0oJ4QhKE81wQEdHe7sTsaBBe6YvHBY9Y
	9weEIWRnJf3EkFuPFj07OySlZEwXi9dZFP2jElkSx4zQiRX8scFtxA3gT699WATf
	6nLuSMceljE2WFuBx4bYc8Lr7fsGKgrW3Az2eUIKpRgin8zVmKJBgZwO6lHXSY/Q
	j95dXuj9yUp3Qfv4JaWUhGCbjxC51Vtwi8qIsMfsjLQUJV9r174KkxsZbwwAJxKo
	9I00HGT6E7tqmRR6zY21S1xRjcPzvwlYDUMoFbXREjE5kvGtUVL1BW9ZdKj+A9na
	RaN90MhxOW5/JSFE2//ZHRMsX+n7aTuV2l7RPug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PR9uCGblCL6qcRIYPdKFmym8CD4YW0x2EZqvow4RMTM=:n85Cm1M1JdHrVRt18SwpO15pbG3XV8ZdyIeqoTtYwU4=;
X-ME-Sender: <xms:1icWayb9xyKlafXpv2qkrVrnhPmy-6QxyJVm1BKgYkhvHKh-O6ro1g>
    <xme:1icWa4fuEwAFyDR-7tMxdN_nwwLGN6XY6f-1S4KC9CQ1bVStVz-1YIGHh9iRUt0UW
    qi1e9HjU-w5kG6pUwgMQVurmHr1ADAgJhnCR4sLsUcT-8wawc6Qhzjt>
X-ME-Received: <xmr:1icWa3mxW0MNVGXl2JMze2fOaw4Afy_KzPwtCMRnqC70EVrbFjASPGlIWu5O7GWS>
X-ME-Proxy-Cause: dmFkZTFpEF26vwuU6Pw/7giKMXWJp7emfgG+A9chr6AqXpCKMM9ZBh0Jpn7U94ts0RqWn6
    zRx5m04zK5cs6u/nd7Hs0rjhtPoQ+0Mmos0h9qivU90zI/xe2n7fhUX5OyWZYELbPb9fCB
    h3r+f0ds6oiYpcrTjbe9kYECBAk95BafTCinidqIEtvYc9ieORhX33XfQtnAtxW7bxuGFG
    tBNIu1dg8OGwzrGd9FTuFfhwAoPxRVuXt2GWdmJ94PdxsY4ZdtAYmghrgTVp+2TzugFSVY
    jVMBuHVxF2FOIa8eHXf3hURmgN6uLek9jKm4wId9JfboxHZWuWvf2XaEZTFAMi84Ffjdgu
    woTymkjZu4FKvzJAJm9bA0DOcNmyIKQtWRsfucOr+bh7zLLRbgvfx5VKKhPkMIxjdG1vcf
    zqc9qnp2sM/FpML5IKBqJgGmHqH6FjpUm7E8YjUT14MGAgHWql1RC6dcyseMT7oRDrwmR0
    jOckY2X8YqXjpA1DNFhWTSPVSOZTfEXXSgTWMVviLqGw5dnuxoBB0e2roeqS8LzP0Ch9jO
    oNAu8KmhyRZY61Zoh/vky2L/NclQ48KhJcBLs8gXdb1gCmqdzk4Z0cgRVTaMIQLtdv69oU
    g6Cn38N6BWkpZMBOKvQnvveoa9cgzh6owErxx2dpj3OuNh/LQ/bXMpGMghCw
X-ME-Proxy: <xmx:1icWaw2-C3I_dEgwLBQAyxucOIkaV_xTTgVevPqxy72CiFAYzcw-FQ>
    <xmx:1icWa4cCfCnMuRAt5UQ1ISqaJ8X2UU6IQ6XE8fc-lVbwysk5F_zF9w>
    <xmx:1icWayZu-DwLJ8K7IyJjw2gvTdVLCo3mhZzF5BQgDsLTdVw2xPqi9g>
    <xmx:1icWa1HMPzFBJvfav1PIG3xVYz1XhbTVI6-pLIdosqkbd4qZgPGHMg>
    <xmx:1ycWa0T16Ohe89t_wOiqP75jofy2LpEdSrsOPHI9wyQo_Q4VDdo0fBtE>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 22:28:21 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	hyc.lee@gmail.com,
	lsahlber@redhat.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v4 1/2] ksmbd: require read permission for FILE_EXECUTE in maximal access
Date: Sun,  6 Dec 2026 21:28:18 -0600
Message-ID: <20261207032818.2517696-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206155254.47001-2-dennylin0707@gmail.com>
References: <20261206155254.47001-1-dennylin0707@gmail.com> <20261206155254.47001-2-dennylin0707@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I tested this on ksmbd-for-next 26855f3110fe with KASAN, in x86_64 KVM
guests with an ext4 share. Without the patch, a user who may execute a
file but not read it can open it with MAXIMUM_ALLOWED and read its
contents through READ and through FSCTL_SRV_COPYCHUNK. With the patch,
both are refused for the other, owner, and group classes. Directories
and readable files get the same access as before. smbtorture gives the
same results with and without the patch.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
