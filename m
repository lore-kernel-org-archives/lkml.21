Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682987;
	b=KYC4381iC+riHBoX+AhHXhAhfb3UM9SyXSk5qlxLQckqo/clk95o/bCR2Y0MjRjL/dev
	 zlNUeQ0EtntD+NbNmCg5bzLRsX85/mpuSzTb6aYXHf1fJ9EIQjGOM36p4iPfFPjsxoxHG
	 ImiIyw0rv8Z+rGuvJA9LMLLj8eSvIdhr5pmzGTIQ5piTzSwgYCho44zpBU6RRXp+vgKEv
	 D5INaztHj+5tOYuvfk7sw2jzbyptUWBI+P9ANYCNlo83CnAXJiZzUJy6vq6uyTzhZYkxd
	 xk8Kr0VeZ8KFeB/fUVuUi+mtvwqVpI2OdYBDciSLjFHsQe7qP1wRDM/SKFY5B9u/YxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682987;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=n/vYJH7W/KlqBr80CcRGmDK/EBbqBrTDq9Wr027+dbk=;
	b=JOFRqBQdL4I3c+Z/aBD3wn5jZ21/NGJ1yNHyw2RgC3U/fe10UwtmE7bBL6eCaqAvc/GC
	 933Z16pjtG6XsYsVZiVaKwpi07zZlFJO02P8Eie5kGVZi4s3s9H0ff760BP54lYZiewse
	 vqxmmJocrBAgbT1M5fWwjmTVKdUl70zvGLbX26Tc96JGv+8ru5Kwvsl8mD3htEVgY9XRX
	 dAZE9fvMJItjvr0qDMa8vGa14iYRo2T+fB5uCl4nDHzzd+POasjRrAMk0QO2Vwo1+Oe9I
	 oH2LdUDLtlBsxFVH8fcCJDHTEanD6ijjAFgwn9COcqygnMLNmOFfCQ2JdJ0dd4QzeWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=UIrF4R4i;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=B4F0FFIs;
	arc=none smtp.remote-ip=54.240.11.30
Received: from a11-30.smtp-out.amazonses.com (a11-30.smtp-out.amazonses.com [54.240.11.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77922606A32F;
	Sat, 19 Dec 2026 12:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77922606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=UIrF4R4i;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=B4F0FFIs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797682986;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=nQwRrmYpb0BNr+HAnC6T69Q9Ye8+4dse9lpw6J9og0o=;
	b=UIrF4R4iiyJoYntBr2hvgkEXlAkdR/Fh/jYdPRZ83tkCJdl7vkz1yojY9bCGnC7P
	/38bg+xp5lhjn4W/XbrO7Zi+P5qZQ0CIUegVK31s04SQWrQQMP1nWeLjW66+6qyb1qh
	o3EQmZeF7jYzFTz8IY21r8B24ttAIsT+rh1+DJnw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797682986;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=nQwRrmYpb0BNr+HAnC6T69Q9Ye8+4dse9lpw6J9og0o=;
	b=B4F0FFIsDBZU5BGe0VgNg/jF/Nrl7OilQDRIN9mEP4kkPwsWcsVghPwI/V+LQj//
	VCQ5D8RN2IEeO0rkAtz+N4L/TQR3aJpwxj/N/9Mqv5ADt2/cL342L+ycjoyXxFPwwe1
	Yd7D5ww2zFFKrnwsYQypqt3Gpp5GntsNRbKDMfoY=
In-Reply-To: <20261218-elephant-scribing-a7eee8b9452a@spud>
References: <bUhPTkswQO2GM8OO86VNtg@sntech.de>
 <010001a2841020e2-34425869-1440-4c4d-90d6-2d80be2bcd80-000000@email.amazonses.com>
 <20261218-elephant-scribing-a7eee8b9452a@spud>
X-Mailer: git-send-email 2.56.1.windows.2
From: Arthur Saylor <me@asailor.org>
To: Conor Dooley <conor@kernel.org>
Cc: heiko@sntech.de, devicetree@vger.kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, shawn.lin@rock-chips.com, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a28e417cef-9165a227-d00c-4988-b409-6b262f9c0844-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 19 Dec 2026 12:23:06 +0000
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
X-SES-Outgoing: 2026.12.19-54.240.11.30

On Fri, Dec 18, 2026 at 06:27:20PM +0000, Conor Dooley wrote:
> Maybe just use "nuli"?

Hi Conor,

Thanks for looking into this and =
discussing it with Geert. I really
appreciate it.

As a Chinese developer, =
I'm fairly confident that the "NL" in "NLnet"
comes from the Pinyin =
initials of "=E5=8A=AA=E5=8A=9B" (Nu Li). Using the Pinyin
initials of an online handle is quite common in Chinese online
communities, although I haven't been able to confirm the origin of this
particular name directly.

My only hesitation about using "nuli" is that I =
haven't come across it
being used as a name for the project itself.

"NLnet" may well have started as an informal name chosen by the project
organizer based on their online handle. It has, however, been in use
since 2023, across multiple generations of the hardware [1].

Both ImmortalWrt and iStoreOS, two downstream OpenWrt projects with
large user bases in China, have also adopted the name. ImmortalWrt
already uses "nlnet,xiguapi-v3" for board-specific network
configuration [2].

Given the existing downstream usage, would it make =
sense to keep the
"nlnet" prefix and clarify the description in =
vendor-prefixes.yaml
along these lines?

  "^nlnet,.*":
    description: NLnet (XiGuaPi hardware project)

We could also include =
the Chinese name in the description if that's
what Geert had in mind.

I'm open to other suggestions, of course.

Thanks,
Arthur

[1] https://github.com/6ang996/lede/commit/55e5e8244f668e983ece3891b2c6d29a=
abd02922
[2] https://github.com/immortalwrt/immortalwrt/blob/78eb1c4aeb24ef=
3f48676a682255beb7fa31bc8b/target/linux/rockchip/armv8/base-files/etc/board=
.d/02_network#L114-L118
