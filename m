Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511981;
	b=AqrSygPdYBxhCd3Wqw60LgWghyotLjFGEQOzL+EeLN/fsHtMJ/mflce1JAD8s1nPLBUk
	 MaBLyBt8LpiVTPDFntNpiao84NV8rJIkunmoS816rQNxvIF1kT2eSwnHKSNBSVK4FYSiY
	 jIJKzZ9Za6xajCn6NwC5P+sMlWuy2ZV3vjxoR84I+oOZV6dyMYoDXkK8vVzcdz9Sa2OpL
	 KsLnrg5D05OT0pQwNxG3CT4R7b2b0hMgU9HwVDvTHBYWhKiVu2kS4MPq792xU7Tp+zimY
	 9nXwWuV4c18Yi/aFizQZa26wenC8zr3uqbS5riABVufj8xoTy+hc4zuJrcNOzqLsrMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511981;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:X-Mailer:From:
	 To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=9CSqaV+ByK6u2zlHjojqlpkyGxRL1UtYe9W/BgVdN5M=;
	b=TI77kKnke6wbu529fcErqgOl3r3E4epgZ/KhYgG24D4QQzWL3LjauT3edyZhwRsETaHv
	 k2qlmwzif4Zm3vbvUahWNW8XCWkAckgSckhra7bBLgXPxPNCGcMTh1f/P95CIv2EPsBF1
	 SE35PRHaw8IroVmML8rI5t1JHdbgMgu7TIFJ6JGO244Jt8LhU7tUZU7v+xpdB5XP8bfn/
	 2Ab0tPh67W9hKlE38QnSzCJRC8jkc6BaZzqp8seK6rgaEOg8JQ6V/5pHKu3dyJegKsy0q
	 o0AEwGnCf7FQrmlrDBbgwklkyCz4miGKDHD2CaGIexUwg0+uTQ4nEsiOV54jgnaq8LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=dilyn8Bv;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=RVomqQjN;
	arc=none smtp.remote-ip=54.240.48.54
Received: from a48-54.smtp-out.amazonses.com (a48-54.smtp-out.amazonses.com [54.240.48.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E463606A31D;
	Thu, 17 Dec 2026 12:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E463606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=dilyn8Bv;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=RVomqQjN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797511979;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=9CSqaV+ByK6u2zlHjojqlpkyGxRL1UtYe9W/BgVdN5M=;
	b=dilyn8BvxQtOyzCdNrZsYJPzzPqaCNSDLafG0YhZfz6Y319sh3YGe/fe9PANDNo8
	SBjMzkes8zWfYt9q4DkfU9JDv22W7/8Sts0xUTvVTmd6PTFWAKT8pOXWwmNpuuI2eRI
	pKIll/SilRo7l3oOqdjBgyW3CmIpO7GWxgEMN8pA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797511979;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=9CSqaV+ByK6u2zlHjojqlpkyGxRL1UtYe9W/BgVdN5M=;
	b=RVomqQjNn3jPGJcGH+cozzF62xXINI6FUPUAJ+HLO0CxCT4gPf+dkjBa48ghTa2F
	CtCS8GlCqu/N46/PkInnIdKHnK96HYMqZy4sZd2Ntql9jo06NWgGTHUlML/RQ3JVHx6
	sTX3+oXsKCyZPso5kuTXGfWcPFkIhzsFh6fI1G3w=
In-Reply-To: <bUhPTkswQO2GM8OO86VNtg@sntech.de>
X-Mailer: git-send-email 2.56.1.windows.2
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, conor@kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, shawn.lin@rock-chips.com, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a2841020e2-34425869-1440-4c4d-90d6-2d80be2bcd80-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 12:52:59 +0000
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
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.17-54.240.48.54

On Thu, Dec 17, 2026 at 01:00:03PM +0100, Heiko Stuebner wrote:
> I _think_ this could also be one of these cases, where just an existing
> thing was copied.

Hi Heiko,

Thanks, that's a fair point.

I looked a bit further into the history of the board. XiGuaPi appears
to be a community-driven DIY hardware project in China, originally
offered through small group buys [1]. There may not be a conventional
company or commercial brand behind it.

One possible explanation for the =
name is that the organizer's online
handle contains "=E5=8A=AA=E5=8A=9B" =
(Nu Li in Mandarin), whose initials are "NL".
The same name also appears in=
 the project's official QQ group (a
Chinese messaging platform), where the =
firmware repository [2] was
shared as the official source.

This is only a possible explanation, though, and I haven't been able
to confirm the origin of the name directly.

The NLnet name dates back to =
the original board support in April 2023
[3]. I'd prefer to retain the =
existing compatible for consistency with
downstream users, provided the =
prefix is appropriate.

Given the community-driven nature of this project, =
how would you
suggest we handle the vendor prefix in this case?

Thanks,
Arthur

[1] https://www.right.com.cn/forum/thread-8302811-1-1.html
[2] https://github.com/6ang996/lede/tree/rk356x-xgp_support
[3] https://github.com/6ang996/lede/commit/55e5e8244f668e983ece3891b2c6d29a=
abd02922
