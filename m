Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829775;
	b=QL3PTwPEV3th3JTncX6hisISQW+ThCFrv6PGFyXM0Z1oyeYDOex8nSQRAldIe5Qo0V8L
	 2hwVhpfY21Jn1dq5P3fsjucvi8USo1sHkSqbNSpQuQ5EAP9WnzmvKZlkfR70Ldl+RwUzs
	 Ot90AHn52Fv7c/ZPS2iFnzH7a07UYnvF0qpq6Y79Al6uyirjOIenjueZHtZXJOqdsNiST
	 RB1kcnNn6lFZPYlVZjf8mamIxS94SWQlFhaJYkG/86IMHznQIZ9Q4WQukVSYirM4A8dqh
	 nBVK8yH3UdfcCOybUsrt9BHfs+ZOsxZiIwdwbJ2DGPNUj6By32Jp5ycjCTxb0hMiQfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829775;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=LAPdWJLIGDHGgY6NqBDIhn0boPFn+1acrfGAE2oI6zAHtKBumgdseZJWec3ZHxFcY66s
	 lOXFHHo87Qio7xo9zkdqazWPQuCDokoLhaoz09GDRbdAeRBzr+6hNjVsGWGsQ0lWsASYt
	 1dczKCpn4mI3CobeA+HRlmpYohQ0goKZ0YOoRo17YWZI3v/bbtSisUSfyLYfankZvvNUQ
	 RgASFbm3frlhzDggZK8PWO05y7BldmM0khctehQh739AYz7jg+lQjvCmok+p1yww4nrCp
	 NTRJqHeNUaKt4/Hsq59rER3dpbiiasK98+ILcZBV2UxTkLVXzDAP39QimtRnvJvMvDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igjwZD73;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4FC606A333;
	Mon, 21 Dec 2026 05:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igjwZD73
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7561F000DC;
	Mon, 21 Dec 2026 05:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797829775;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=igjwZD73U0y2l3hZYT8LYsgOKJ5SglFp5WeFTaEaityRM8+tUHy1r0wba0/sf4O6t
	 0HtKHuQKtKHjWPPDCbJezjcjdTY3q9OSq2NZHzbal1/RgzWMT9Zxmy1erSanv8eHPN
	 2UePY6t+tSrfQzFU2inWQHvIn65cUr529TldR9nF0I6MOjUeKx/iB8w/o0WgWxtNAn
	 zlFRz3zEyF5CseDhupg9ucNpnXhN2SjwOmigm4EkdxoYr/rr8qXGQwatKI1UfFk6VL
	 M4FmjsWxowDEqdgq1z8sHm2o2DBduuwCUdDJvQmCljG+E1BEJYI8nGMMBNsViAwv8h
	 A82TQKFnQXiOw==
From: netdev-bot+sinfo@kernel.org
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Guo-Fu Tseng <cooldavid@cooldavid.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: jme: replace smp_wmb() with smp_mb__after_atomic()
 in jme_stop_queue_if_full()
Date: Mon, 21 Dec 2026 05:09:34 +0000
Message-ID: <179782977426.382735.4165922279840436722@kernel.org>
In-Reply-To: <179782946957.3834726.2329080068939711782@otcaix.iscas.ac.cn>
References: <179782946957.3834726.2329080068939711782@otcaix.iscas.ac.cn>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
