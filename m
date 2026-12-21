Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857983;
	b=0aCyHGWnhkPWgeF9z6ubkmMbHS15fl9MwbEoVtkkJmWEMp11ZcIz++svb0yHU5GO8Nj9
	 L1XchkDMYQvPRlaZv1+cj2+kwMBFSuDPuQrTGXKap2Re8O3HvhO1ec+vpMuIxfEA7VXFB
	 uVOnOmvEYIqvq7oUIFQxYnarxmqS3DLJfuD/3Y90hYK4/kOtJVkmMCUQ36bmNF7jz5GVM
	 8uX89VUhmIsIdyGcp5fDl9xTiGwfFWzEGGIws5vbO49Pfcoq71nVsfKq4+7ScugMazAgI
	 50NMXWSHskjCIxmzm7RkI4YQ4/vKbr0NqNKJkeqkwZRpNeqfoWjz3faTNDZsPjbuWaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857983;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:
	 Reply-To:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-MBO-RS-META:
	 X-MBO-RS-ID;
	bh=GuDMHtfKOwe0Bje2LY6lhTDOiRDbZdOGraN+FYQ1ppE=;
	b=TffPDPSD07CWMWC4J7/uk3DWzsz9Z53DsbYPH6iBMmNxd5LnuOPRyzggd3TIORFul+70
	 EYoOQ6LL+T9S1KWD6OIMytD8q6jN9Fa/8vhJOEEQKh+Ry0sZ6K5w+Z199FF8XFBPTd+Tq
	 Y+3t5u9lkAKNo0K+QMHTBfTRy7SSWxBVIZRgGfbRQ1ihG529ThtGlqWEyUe6qb+do4UF8
	 mk+P6FS11gKthB4EGrgMuE1grY6ttbgGk7S8GyHKmSVLLJdkoKW56NQ2pcBpIgcxKxHK+
	 BEMcRb2qYSIH4Ds2S1nGSQFveJxpjQDYKFGiUKD1gGEu37f2J/myK+rIG2iKwGdpuvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=SvI2BQTv;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD040606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD040606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=SvI2BQTv
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jtJHn3nvrzMlhw;
	Mon, 21 Dec 2026 13:59:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797857973; h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GuDMHtfKOwe0Bje2LY6lhTDOiRDbZdOGraN+FYQ1ppE=;
	b=SvI2BQTvw8+Q6bEGpGwCQsGKpo1FUxhyHnn0xc3l/Kgg5HKihb0PXkuxqAne6QirAFeKpW
	AfZ4VmsWO6l0qhyxdj6IJ1s8L7/9ixIZDTASYnuxgz6NqO4Tqs57UvXJhB0K+it9is7D9H
	Sj54n+mJI1tLUXxfAZyiDfkeJXS7Y80K3X81yTwtDhgIUwult6+MtCFs/vK3ql01JJIYd7
	Yq5epqNC353xVXiAp0Sp0x3DCwLOL8tzVkH0ZD1luqU7mS6pnCnWelhsHUE3QGx3DOUqfo
	jM0yuP/3j/tCFjovna07lJ3YEhJ5xeXFwG+z5/ayZJEFn06A5gEFRbxMHkgZ0g==
Message-ID: <09c0975be88d4d5d228357a462ea4a88642bb629.camel@mailbox.org>
Subject: Re: [PATCH v2] drm/sched: Use READ_ONCE() in spsc_queue_peek()
From: Philipp Stanner <phasta@mailbox.org>
Reply-To: phasta@kernel.org
To: Yi Lu <cod2643377464@163.com>, Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich
	 <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>
Cc: Christian =?ISO-8859-1?Q?K=F6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Tvrtko
 Ursulin <tvrtko.ursulin@igalia.com>, 	dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Yi Lu	 <amatri@whu.edu.cn>, Jing Chen
 <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>,  Ruichao Liang
 <ruichao.liang@ntu.edu.sg>
Date: Mon, 21 Dec 2026 13:59:28 +0100
In-Reply-To: <20261216101125.408-1-cod2643377464@163.com>
References: <20261216101125.408-1-cod2643377464@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MBO-RS-META: m3kob83siqiqi6jbqrd83zfyqfi44cc8
X-MBO-RS-ID: 718a7f1ad89f613993f

Hi,

On Wed, 2026-12-16 at 18:11 +0800, Yi Lu wrote:
> From: Yi Lu <amatri@whu.edu.cn>

[=E2=80=A6]

>=20
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>

This fires warnings because the rule is that Reported-by should be
followed by a Link: or Closes: tag.

If you want to acknowledge your colleagues, you could do that with
Suggested-by:

Or just a Cc: tag.


and btw, please wait >24h with submitting new revisions, so that a
discussion has some time to unravel, also with people in different time
zones; and to reduce noise on the mailing lists a bit.


Regards,
Philipp
