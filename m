Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359504;
	b=lpJwDW1hxbSpGt0iJwKGd7FURXB6tNcc4kiKrXcI3AVaN1ck7PBX379qBBP9RgTlV9J+
	 iskn80bVn6JkHmNacj6l3/yu3vk8PfDtoMMst7YKLTsSNNgfG4MbFjZDuOBuutK9+nrgS
	 Z8QwKTtnDFYYwiRK1PaxccmSU09qDzliVOYo1kPZ1bLVF7yC27/SvwDAQZwKXbO3puMdH
	 In7GrcHdA9qqpe/V+e83/nJE2oLzDYT3womyX5tlOoRkbV8I7tbMIVrHuM77O9jgmvf3N
	 i+1gpHGuIrFlpZP+ZAO21D97hU9xd/hD/HJIlbPEe+oboSbkA7QNCXlb/kW0f9r81Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359504;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:Received:Message-ID:Content-Type:Date:
	 Subject:Cc:From:To:Mime-Version:Content-Transfer-Encoding:X-Mailer:
	 References:In-Reply-To;
	bh=gkz8EXOwClCEY5MH6vTJnCbnl8okpUHAdeYhMLuPUo8=;
	b=kSfVSeGPTiiPhGIp21SRSl6eA+3bkK/+ooC3q9a1B+Qj1LgzNV3NAaSPxZLiodJDX19g
	 IkY/UJ3bIHwu1wBkXmN+/w2FJcc/gyWMMY3zSxpwUGnrgCoe7GaWgU6OuVPhqJC9c5TwC
	 R/X1LQXbTKAwvR4WKZ/CcsLceCXfSZe2xmjsiPMHltb4hUR54PeSduL7wquV97jlHVz6w
	 vM/tDXIDhVEYwUxMvddwG3ohgXpGTxUkr2WTcE6PNH1jIJ2+BTIyJHCtHW3PFtPLLlLy0
	 fUrulpZjLKDhMkkCNNWowDTNHpuC5Cm05Og9bJeYRBnUFeEIl2VZVGq48WgTGz7UcHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shangen.org;
	spf=pass smtp.mailfrom=cf-bounce.shangen.org;
	dkim=pass header.d=shangen.org header.i=@shangen.org header.a=rsa-sha256 header.s=cf-bounce header.b=VvEohO77;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b="JmZ64E/F";
	arc=none smtp.remote-ip=104.30.16.114
Received: from bg-bbe.cloudflare-smtp.net (bg-bbe.cloudflare-smtp.net [104.30.16.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844E1606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=shangen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.shangen.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=shangen.org header.i=@shangen.org header.a=rsa-sha256 header.s=cf-bounce header.b=VvEohO77;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=JmZ64E/F
DKIM2-Signature: i=1; m=1; t=1797359503; d=shangen.org; mf=PGIxYXVrY3E0bm1i
	NHhremJ5a3NlN3Y1Z3llYjc3d2E0cndoemlicG9kcDNldjVkYnlldnFAY2YtYm91bmNlLnNo
	YW5nZW4ub3JnPg==; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=cf-bounce:
	rsa-sha256:LYE/Zx5WJlTk6aGl+WtB6CsFPCqdQvp2t7Dku3kHj32xNVnlTIjSaimT5Cl3oQ+T
	oilJsok/mqIrsAmrIXCsyQUe4PLzBCqrWlsNErEE3p4wF+nx7b/QjJ2rUj71PL5yE55dcjDN
	3bhd7mbSj0kEeaZU3N2oMDLtK21XN3bXDan/hsEkXFumjDY94w0mpUN+JQgONvZSr7d/Nk4Y
	JQs/IPqVeIqCnynOjHqpFRngZhkwfUN7Pn36AbJbjyYuj3XmNUKLprZ0fp3zAjF31M3rf0fw
	hNNESj62Eo4j07rq5Wirebz+e/aJ2hnD0D3MfjuYTbq1rDsGI118eBsDgAgJ6g==;
Message-Instance: m=1; h=sha256:vEEJDkINfth2tYgH0kxOFn8g1nrTM9ZrcEk7s2/b
	fIU=:gkz8EXOwClCEY5MH6vTJnCbnl8okpUHAdeYhMLuPUo8=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=shangen.org; c=relaxed/relaxed;
	h=In-Reply-To:References:To:From:Cc:Subject:Date:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797359503; x=1797964303; bh=
	gkz8EXOwClCEY5MH6vTJnCbnl8okpUHAdeYhMLuPUo8=; b=VvEohO77GOS0748SffuFFYSU7Pc
	6ZJFk0wVX9vRN0uSpcK83TxNF5OrGVrX4psnXgZwMzbEyDbgWIknd6WpLo23r+OXGAFertIuRD9
	gdOwFsjbKx1m20+E0NQEeNSEfn4PQCTYk/DOhVhrp6yoiJohtrd2Op4J4z3c6pq7foQM2A5OoQo
	V2t3pJuWusr7tUmKAOUNrBG+hb3qAPI3dFca/VfKw8xCwPz3Ga1hAs4lUEd+p+yuC+Wk6kRgtby
	qk2IzLczZmYZODqGV6j54eimmrifg0nOj4hVB6kAlrTBKqP/loi7n/TDVjA0nXpw86uv9qRBI1F
	htEQnvXpEI4ZBiA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:From:Cc:Subject:Date:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797359503; x=1797964303; bh=
	gkz8EXOwClCEY5MH6vTJnCbnl8okpUHAdeYhMLuPUo8=; b=JmZ64E/F25+y+zTn/bLc0q4wndN
	55VCzqKOOs9klJlK4cOAL6FvV5utR9urSDmw5jzqDFPgKT6zh3Won6ifuwJLAV9bsvxIaHh3FK8
	h8Hm/C4AW5QJlJJsGtRRhMJvGLXL1tcPnCsqu/tPl9j0pYNcknRdwMqYVbTzxqZgApEdtAjoLzJ
	4WlD0whtEzDGA+ZbojfzOUKWXUeiHIYVtkHxn3NO6irU2Wr7eBepYIzD0w1yvkBKeETPNr87eN8
	v7O8HufXh3BW2D+bAvbwfP0jPSIdHgH0AZ40s1c44lgDOKqOTbRihuHKAiwA+IZXqPSz1fO7vSB
	TjHtuZ+9qKQ9JHw==;
Feedback-ID: shangen.org:5:5:Cloudflare
Received: from authenticated-submission.invalid
        by mx.cloudflare.net (Cloudflare Email Submission) with ESMTPSA id utcAvMVVTvXF; Tue, 15 Dec 2026 18:31:33 +0000
Message-ID: <sGMB4t6AHNdu0KLHFrY0tL3oUq97hQdbXF7I@shangen.org>
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 12:31:33 -0600
Subject: Re: [PATCH] platform/x86: hp-wmi: Clamp PWM input before narrowing
Cc: "Krishna Chomal" <krishna.chomal108@gmail.com>, "Suryansh Singh"
 <technosfan14@gmail.com>, "Emre Cecanpunar" <emreleno@gmail.com>,
 =?utf-8?q?K=C3=BCr=C5=9Fat_Abayl=C4=B1?= <hello@kursatabayli.dev>, "Radhey
 Kalra" <radheykalra901@gmail.com>, <platform-driver-x86@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
From: "Shang En Sim" <sim@shangen.org>
To: "Shang En Sim" <sim@shangen.org>, "Hans de Goede" <hansg@kernel.org>,
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: aerc 0.22.1
References: <20261027233512.211524-1-sim@shangen.org>
In-Reply-To: <20261027233512.211524-1-sim@shangen.org>

Hi Hans and Ilpo,

Could you take a look at this hp-wmi PWM fix when you have a chance?
I'm happy to address any feedback.

Thanks,
Shang En Sim
