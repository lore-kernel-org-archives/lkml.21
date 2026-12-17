Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505588;
	b=FtlnXVpOtIujOAuK8aQsyTpHOZsGk5XyWPyOb2OXJsr+wSdCPCEE7vidvrV9KlnqFoPY
	 3Lym9emqy18xeD1+0kaok6dW597bOBpamCFVuse9CbW+UyElTNQ41TzU7FsPcZD1YbsyM
	 p6DGm1TZ+gd8xPz+Qf1L8FkBA/hWFvkkdd/Twrfy438v7+BfEBz/nOxbMtgcdxEKc5hiL
	 fBkHeCKAX3f+Ur5FY3AwJ8irZ6K7P+1m5oW443Q4oTlH1U7G8FHtALpTIqt+reBnIxgR+
	 +IVQWZFUzeRmLxtM02uublzTDgsoryQYMUwA0fLSOIZdnehp9oxLrIJAk9At8mf7hPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505588;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=BmzT86qUVKySvyOa/0RDwS9rnx2+Da7wPiQ4lsc7pTs=;
	b=JywiYgXEZBMPmRo7LJ0z+qxrmPf7D56zYfctrZ0PPgbuVbDMCMAQNgfkBqg/qxFWFt5s
	 kY6lLg9XLds1aAE3Na/TMohj3T1xlOiC/XN0RiXDK9k9acUG+O6a/3NoHGdRvaEmExBkO
	 /FitOj/BJfThvfOHzilP6J3D13p58xYwaNvXJ6sHl6Sa0JcFkeg2R/TnV1R+QCWuhiM6d
	 KkzfFXp+m0RYGdp1ERa/11KtYNgYVsF/8hZFs9tdlkIQvwcZk3IG9yA0I9ElTGYT3n6iJ
	 zgumKlAw0fQDoJ80N5FWFGQyegW2O9QGGjk64iFNrIIgx62QjpazJYVo+r2MkPUigcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sdmDjKqT;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E815606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E815606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sdmDjKqT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id DF172C072A0;
	Thu, 17 Dec 2026 11:06:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 20FDA604ED;
	Thu, 17 Dec 2026 11:06:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 15F04103C1D48;
	Thu, 17 Dec 2026 12:06:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505583; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=BmzT86qUVKySvyOa/0RDwS9rnx2+Da7wPiQ4lsc7pTs=;
	b=sdmDjKqTSi4C4k9SjznmILbo59biwzljkPVMJMxUFJznw7UjwDNyYBlPtDf3j07QL1nzbO
	UCDDB8ri1MuuvSv1+LuYxf9yGLR8lYUgdPPj6k1/07l41BXEv3ixfiPysCKwAfenudbmGE
	Rd27SfZioofXeszk1RivvFQfUaTfp3++EuQUH9n8rv4kf24uwOGgYX1+lLA40BgBHYMbNf
	Wi3PNUzi6slwF65DR7Lg69oTnEsZyobpXmfZfGqO3oZRgtEr6ojx/bwbsFfHGN+808v00R
	uu6tPFLqnk4sVPQpQbkudrVVKHLH34KEqJUzFOTMpWhnR8DPlRy7VApNp1aHPg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Richard Weinberger" <richard@nod.at>
Cc: "Mark Brown" <broonie@kernel.org>,  "Richard Weinberger"
 <richard.weinberger@gmail.com>,  <linux-kernel@vger.kernel.org>,
  <linux-next@vger.kernel.org>
Subject: Re: AW: Missing signoff in the mtd tree
In-Reply-To: <871p7hcp8p.fsf@bootlin.com> (Miquel Raynal's message of "Wed, 16
	Dec 2026 14:46:30 +0100")
References: <axqsAycJnfFxLHqS@sirena.org.uk>
	<8d8ca78e-ed07-42d6-93fe-2f26e7aa1206@sirena.org.uk>
	<mxnoz4nx.939ed6cc-e861-44bb-a29f-6e8246e1be7b@nod.at>
	<871p7hcp8p.fsf@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 12:06:21 +0100
Message-ID: <87ecbgf9oy.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 16/12/2026 at 14:46:30 +01, Miquel Raynal <miquel.raynal@bootlin.com> wrote:

> Hello,
>
> On 14/12/2026 at 19:54:59 GMT, "Richard Weinberger" <richard@nod.at> wrote:
>
>> Adding Miquel.
>
> I didn't know about those 'next-utils', thanks Richard for updating them.
>
>> Am Mon, Dec 14, 2026, 20:26 schrieb Mark Brown <broonie@kernel.org>:
>>
>>> On Thu, Dec 10, 2026 at 01:41:23PM +0000, Mark Brown wrote:
>>> > Commits
>>> > 
>>> >   d80191f4b4f68 ("mtd: docg3: report the maximum bitflip count across read pages")
>>> >   f972a5c9e6e4b ("mtd: docg3: return the requested spare bytes in the selected OOB mode")
>>> >   017b11217b58e ("mtd: docg3: correct BCH errors in the buffer holding the affected byte")
>>> >   f04ea8352684b ("mtd: docg3: invalidate staged OOB on page write and block erase")
>>> >   2136066eb6c26 ("mtd: docg3: check whole-page OOB writes in the selected mode")
>>> > 
>>> > are missing a Signed-off-by from their committers
>>> 
>>> These are still present today.
>
> I missed those while reviewing, I will take care of it.

Actually it's because applying them required manual handling and somehow
my "add my SoB" hook has been skipped. Fixing it now.
