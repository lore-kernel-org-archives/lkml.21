Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342306;
	b=EVWssdGq5/B++el0pzvNmMepK262vqFhLx+Fr9YEel3EJ9IPXqM1AdspO31omGmdUxxo
	 mnIhD74fOtrGwb9/jXnWBT+VLTiwVIgMzr9T+ksAow7jti83yfZGHPIVr3b4QDp+4k71S
	 96KW957t81dc235l6U6DfGoXyKhSPFSS0+y2GX8f54NGq8x/4xLlK3vt3etPyzC57eQPq
	 e7bllSHvTHsvBDygok6Q5UU/B1O4KEm5mmy7pvf8oMxeVsiR3LSHPwmfXwLUCuHX+OZqm
	 6ycT3/XCr25lLeUMzAe0IVeHW1/+m7Au/hSFx3OWq/gi79vn04T8vxEWPKaAo9a338A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342306;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7hmPAWaRvC4MGxEy+hYvyMRQSa2ARucyBJ2fUhXU6CI=;
	b=Vrdy03ZZ0GhIMlDKbtCa7by5/5O8YsIj6ui/hQomSVntGqEMjGrO+rAyqU8Sj4J93gHE
	 XrMacNuYRx9GnzcUsF/jkF+QNmcmBEzg6eEMzx7YZzS6f6dHQP5nEcu9P3o2OyEe44Tj0
	 NDIBYWJVhKHke0Dbi+Re6fXOFzV2AeymFQDCvKTq9qYWCmS5ukuwS+3RkrteyOnWu/6zF
	 yFd0Zjr5+6BZjCZfFLeg1mANFKwfWdj04vKYpMpPM7SqZlwmanbX3Z/yraQuqJshcD4LJ
	 +IHGwEyVAAHggdoKQuC+25MGZ8HzXajOZBDuEkOq9fwD0DU4W8doW+sP2OlLxZ4Bk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJnlz0we;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163E4606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJnlz0we
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB871F000C2;
	Thu,  3 Dec 2026 23:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796342305;
	bh=7hmPAWaRvC4MGxEy+hYvyMRQSa2ARucyBJ2fUhXU6CI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HJnlz0wePHYunipcdArpVpnRJ8N8y5kx+pyCqX2fk9ohvHXguH2IUXdZMxN9rV65I
	 2pOhqFqv29ri1RQ7sjxK95w2FcfgfaGc6rxEwB0jCGq5maFA07XvMN4f0sJsv5SkRM
	 VhmzlKGeFvdnTPCOxf6MVPDsfHI18eOcpv1UXym+hiSnzMpjgExTUmFVEYDcfDMwEs
	 xlScMFE9WdSlV7mBOnbM8RXmJpv2gPOJHdLDveJPNgDCA2G3d49cXIvmiaSYor0ByZ
	 zcNRMFNYGQgduEpqIQrOv8/0cC21FeP+JRi2P3T1ErAoK5QoW5xpIt8sTiWSz3dKl9
	 azHNc29qveUdA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: blum@kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>, "Mike Rapoport (Microsoft)" <rppt@kernel.org>, Christian Brauner <brauner@kernel.org>, Breno Leitao <leitao@debian.org>, Ryan Roberts <ryan.roberts@arm.com>, Sang-Heon Jeon <ekffu200098@gmail.com>, Wilson Felipe Pereira <wfelipe@google.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] init: Use scnprintf() to simplify setup_command_line()
Date: Fri, 04 Dec 2026 08:58:21 +0900
Message-ID: <undine-1796342301901447335-b80ecc583db92cf1@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <awinUAUXoDboX9Gz@kernel.org>
References: <20261117234805.551734-2-blum@kernel.org> <undine-1794960632051140078-b87135ce0906bd8f@undined.local> <awinUAUXoDboX9Gz@kernel.org>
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
Content-Transfer-Encoding: 8bit

Hi,

On Thu, 26 Nov 2026 22:40:32 +0100, Thorsten Blum <blum@kernel.org> wrote:
> Have you applied this yet? I couldn't find it in the bootconfig/core
> branch, which hasn't been updated in 5 years:
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/mhiramat/linux.git/log/?h=bootconfig/core
> 
> Is there a different tree I should be looking at?

Yes, mhiramat/linux.git is a personal tree for experimental patches.
(Let me remove the branch from the tree)
As listed in MAINTAINERS (EXTRA BOOT CONFIG), the active tree is
linux-trace.git:

https://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git/log/?h=bootconfig/core

Your patch is already applied there as commit 240475e90565 ("init: Use
scnprintf() to simplify setup_command_line()"), and it will be queued
for the next merge window. (I've pushed bootconfig/for-next)

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

