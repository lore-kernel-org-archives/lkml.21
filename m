Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796783106;
	b=pokzYHJgVwVF66LlEXrL7aVo5X7380IJw7JF9ruCqQF08utekMIxiwALiIBBtT8i6yV7
	 6l94f3k2Pt/RilSqLHD26nErIxO0KsUsMWTDn8/LiRDRMjysp8B0mPdBQarYBSTZoOvf/
	 qHk94EvMa3hiA3of9Wul25PFsZbarhODE9P7qQ0x4fTqGI74t8V9yPfKzEGcHBBVxBay6
	 d1pzbvt/ubReD9TebLBPBglTJKP8ER0JbPKkLl93GQMWl0rykh5BsTZ52oeaZY9U64wIy
	 WfU++gEkJRxfXu2UArtZ48/uI576IdbfcV3TBRc18h6t2bL8MMmijXKjhssK6EfZI3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NJEc/yxoklrXO5rMLEeKpSgeBHEU7HormvICYGA25zE=;
	b=4OzgxToPlQ3DVxIvIrQ1yXSmwnSK93HB1kJc6jS+Ob/GPCLcVvpwVwIOJHrjdxHjLpAt
	 HUW/4DJV/TAtI++4GT7MO9sGeN4tD/sq3p5hLCqq5Y60Y1sXgBbbdCCq6CqbsrAxpywt3
	 3ZMJDl8ist60WsaBputjwdtNbIjiIa1HAq+Z3zOC+KPhgKeS/yEphDy2xGATfgaHmaJ97
	 G1aPDiCULY3T6R+xPFXF3cqotASsfG7BSE0xrHlE0TwYbYGIpiz9CY4jorChEAAXEjZrF
	 14yZB8mKdF4Hi2CYK5m1MlqUyGwh1rYZojiudMG5u5M3PC5QzkWnzPZMl+o4B8f8kWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DshjhumI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C7E606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DshjhumI
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c527383d51eso75224966b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:25:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796783104; cv=none;
        d=google.com; s=arc-20260327;
        b=YpQDj6GMSgHSkkKJU+TL6HLepxpn1Rq9SQJtgNGMx9JguZweAsuWjuj1dqbABmxxUE
         aaM54I/Ym4f2SicsOm6R/M4O7lYSTM7LdF6WOVOa8c+eyQj4cdBOw6uOLisHPBFxDJhr
         /g9ovv5fiIEr2btYcRzALJYhlYWUGF4BQWPDA0AImKvcLuPVZrdy5QJzUWJWWvY3afTu
         Q8MDE4KzSteMA8jTurwaaTqfVfNPNLahpMaBCJSStB8D8Fm+K03576/kD5gwfv+MnIZq
         v2x8gxIMdF0TVkxVNfO8RS8KQBp62I5xsfMwWg9L3qxAGYixsef7K/cj19ShOaIfiIe+
         Gk5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NJEc/yxoklrXO5rMLEeKpSgeBHEU7HormvICYGA25zE=;
        fh=8/2KkpRhIZPjrCVvIcJbHVFUznbI+4zSPs/pyx/Yt/E=;
        b=ogYyi+kpRMD3LKIm6mBwd9J/nZrOZHNoBErC+8/T0X0FEAJgwgxgEhMal3igvxUu1J
         BKKXFtLMFRTSwSd7bPArAlsOBwiPCpEpuMlSkmycR1PZM9oAIjLm9DgNzcOCTKxx6IYE
         /IHQgJ1vwZYJHCx1OdrmwBfkJwJuiaUwaTfF4JxUMv1uuZFOrraMixiL+ihCS3apuyto
         BVRvPOrS6rJwHxCY/M82PGDREcMDxUPX6pLbHn/SZosATsfnz4qynWBFVmwSfEvuvoY9
         CTCxHY3NTJokepRyrCOcUMnNLEnznpO/d9uzgVMbvZGNT8O9IYWL7OLbJYrdJZn8wqOs
         CR1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796783104; x=1797387904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJEc/yxoklrXO5rMLEeKpSgeBHEU7HormvICYGA25zE=;
        b=DshjhumIP+fIy7gomKsIgLgwB3Cwj3PNnxN3/doyRwBnDw7Cu6dXuCqc5v2YGdXUAX
         aU7CfTOUe0L/l3YUuM3/PIp20ZBG2ZKJzfZwSEjnkSPahubC37j/MeRQBH4Q48Ch17vM
         j4QuMq0fHh7q9dy1YH7FXfWTx1GUyl/46ouOXtiu1zbrLIuBFjomW1D4FdCfvgfZo/l/
         kRbnWBbtdjMa9pxyXEHXJQYitBAJwq/BWG24IqHce7v0S+OwhFQ6QpVpEBjpFFd0cnoz
         EebNQHEE+YYzkNXp7v3x6M/0K3OfGxVmCDa3+nc9GZtbtuk2HBhihlWgJj7llL2u7LW9
         I11g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783104; x=1797387904;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJEc/yxoklrXO5rMLEeKpSgeBHEU7HormvICYGA25zE=;
        b=hqKzNHCGFPo1/eEgPTmfzT8a8/Hb95YhWtXocYZiQaYkCxOS6CALNvleZFKdI4b3He
         oK/wQbBfsZ9h4pNP4DyY7jQY1CRB1mEsF1A1NId4qjbPxNf/zWKXQKFT8LLbrfWzQMdU
         Y98/YO8/uQ6Zse4RQucgX8WPW7N+C9k7gdoIvlEbWmc9u/bI1gTFc9VTXBZHtA4qgWWN
         VlqwyZLBWpycsR42b3KFvDdEHUWY0KUuzHkOIR6bOeLWC1a3lp56RgMfdqyIs7vzZSoB
         arjptr481gfUSYr96mSE+bk1i/n7EYTE1JcPyW6+XTqB5oMOZOtWs0UZYv4o8XNDdERw
         MsPA==
X-Forwarded-Encrypted: i=1; AL+hErFZK5U4cczlx/wQ03q2sgFv5GCCjBNaFfGudlALf91CwBtb/5A1l58wZ45KBm537Rm2MStulgXoyL5smxs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Vnq9cpGiLA9bZ7O3f+bQUlnUfLLicla8DbhdiGs7rVPwRhsH1
	ogJRVebHEGLvy8zn5yLr7zBcUsKVWjNsrIfU4Lest8lLW3BffsyLK8cw4mY8dP7vxbHwSeFduWd
	87mvV9j4r5S2d9e1W3iDhvAE0dkMspw==
X-Gm-Gg: AZFdTZeg0v5S7WzcvUzCcILU3GoNtuK9A9iINqqIl+YgyIRGZIyE4A5F5UfhIzJBaLD
	yKWlx3cFhjO1/0T4q2jQUCgkYrXHpNEXThnXgDjOiD5iXkSd+6tOkftH4ZqeC7XPlCsZRYL5zgZ
	X4YzCZb2FVI2GbOgRiE/Cdsfx623MWAl2Ayzmoyv7Vp6lSuc2wLOh9IxFVKSA1mJ7Qko3UzTSAd
	sgZmfhJY8NWibwfh/4R4VYd1/+mq2uLykXvTYeXTsR5U+EoEX5L2S+/GBHTd3dE0Sz/TB4Yk95D
	z5/chQ7xim5REqjt8F2pJy9yDUr+jRpS7YE0wPsxlm+x/JT0oVTfmdM2au3Hn2WSgpz8Ihybz9p
	YgMX55VsOmS0Saf/HkUuvr/u9aAELoYs5oUDOVA2+u5q6vI/mSL3+hQ5wZbOooZh9xQ==
X-Received: by 2002:a17:906:52cc:b0:c50:8612:d441 with SMTP id
 a640c23a62f3a-c55961372fcmr74522066b.21.1796783103865; Tue, 08 Dec 2026
 18:25:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125194951.19072-1-matthew.laux@gmail.com>
 <20261125194951.19072-2-matthew.laux@gmail.com> <axgbqPIT46OmZJ6u@mdjait-mobl>
In-Reply-To: <axgbqPIT46OmZJ6u@mdjait-mobl>
From: Matthew Laux <matthew.laux@gmail.com>
Date: Tue, 8 Dec 2026 20:24:52 -0600
X-Gm-Features: Aa3M54qAfTV4htXxGtBj9JioQMvYOM0Ls4ox4lVYaGebA8-1yFIwq76X2NG85Lk
Message-ID: <CANkyri_iifGdwPVex-xt9eBBugCe-3OeGz3wM1n7zE2aPHfMbw@mail.gmail.com>
Subject: Re: [PATCH v8 01/12] media: tw9900: Disable regulator on runtime
 resume failure
To: Mehdi Djait <mehdi.djait@linux.intel.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Mehdi Djait <mehdi.djait@bootlin.com>, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, 
	Paul Kocialkowski <paul.kocialkowski@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mehdi,

On Tue, Dec 8, 2026 at 9:06=E2=80=AFAM Mehdi Djait <mehdi.djait@linux.intel=
.com> wrote:
> Hello Matthew,
> <snip>
> Could you please add a patch to convert this function and others to use
> the guard(mutex)() from <linux/cleanup.h> (this driver has some rather
> ugly locking patterns)

Yes, will do.

> Could you please verify if this sleep is really needed.
>
> I clearly remember needing this when upstreaming this driver but it
> would be really nice if you confirm it (it may be specific to the hw I
> was using at that time)

In my initial testing while bringing up my bridge driver, I determined that
some delay is needed, but it might not be the full 300 ms. I'll experiment =
and
see if we can reliably set it lower.

I appreciate the review!

> --
> Kind Regards
> Mehdi Djait

Thanks,
Matthew
