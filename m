Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189583;
	b=eByDtn/2CawB7sPvc/h1jaQJ04S/wA+vEj86HFX1/f5bmq21HfBZycQMzUrX9L3y5P3N
	 ojWoVxKqz9PMfp2WWMcaLz4vEvprwPImUiW+GAP+EM8dymoDlkseQPsgXPRM2HWHxnh8R
	 ZCzeuaizry1lwmSQsMmx/K6Oj4P/8TjhBQVy9I2mzP70UQ6JkjzyYrN5C6PIdcYmgr4dL
	 LaJY9sjXa3bZwxFif0wvioKZ8hKkKjuRkjVVXDj/fgLO5/fN61dHIIRTz43gRhT7ZNVVQ
	 RTV7V7gWdPgIxs3lH7Ha2J1+lRAFffRfLLunOC+hLRV+JLHBiajA9mg3jJ/D11eLXOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189583;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=RY7yMMrHrk07R0cHrqJt0uNH2QIFhdAttVgyuB7A4GA=;
	b=5X9nZNPNXfQHeNbC1KSOJo3cSDVP3jhp7smsK3rEY5cM7YAOEyEQFjWKNHQkGeODILLS
	 J+SE+J/+KT7R8WI/eeOeDV3QovKjKFVgfd9w9q1IRekbAOJ/l6VI/aV1HmxoiWrPfz0h0
	 bvXlSP3UBNGhff1ROUlh8rAKZDX1FQIAG9lEd3K+Xinzw67FPgEVh9gZpem5Wy4t6hhqa
	 drUlIC5FivL0vTQp4af/utX34S1M7+2qMB7pJKhiOrYLs2U4VksVnjW90xS7RzzvoG4Nm
	 e6gUvJ+ev19zW0itWX170KnsCGB7Zy6dVQsqE5z8p52BPCwHvLivTGSHZr6QEPGIytQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b="CLu9TZ/S";
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89181606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89181606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=CLu9TZ/S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798189581; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=RY7yMMrHrk07R0cHrqJt0uNH2QIFhdAttVgyuB7A4GA=;
 b=CLu9TZ/SjQwkVvYqM1w6ICRowhIh7A7xtu9l1q2Qfxs0msZS50EU0ZMr2G1mhK3Fbe/BH
 +QhCtBr7OamQPpqoIV0xZwgPYxbp1qnpXznljbjZV4jkBcqo0LsFdqpwcZWGb/zybVilCPK
 Vr/p35kEipGqxwIcUxBS1J589iLYueaR6UtA+PgkacxyodSttBOe2Qiz01U77rXSCsrj5C5
 uw8nX88Dtx7mnl5Pjqgu+EZ92tzskUglE5nMN7ajXip+aDzaeSOJOEjSfdEu4rXFcn81Vm7
 hQAFaavpKbzHmjt0cDkZ6KD9IJJjWW4CxqBJ6sIkk1sVDMFm9CYxIpqFSjyA==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xh1Fg-4o5NDgrnSUn-pcx7;
	Fri, 25 Dec 2026 09:06:16 +0000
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
Content-Type: text/plain; charset=UTF-8
Date: Fri, 25 Dec 2026 06:06:12 -0300
Message-Id: <DNTP05E1UBQN.25PZXX6P44JZN@schn.dev>
Subject: Re: [PATCH v2 3/4] HID: hp: Describe the Cloud III Wireless
 protocol in a struct
From: "Sofia Schneider" <sofia@schn.dev>
To: "Brian Mak" <brian@bmak.me>, "Jiri Kosina" <jikos@kernel.org>, "Benjamin
 Tissoires" <bentiss@kernel.org>
Cc: "Stefan Ghetu" <stefanghetu9@gmail.com>, <stefan.ghetu@nxp.com>,
 <linux-input@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261224033418.3235929-1-brian@bmak.me>
 <20261224033418.3235929-4-brian@bmak.me>
In-Reply-To: <20261224033418.3235929-4-brian@bmak.me>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sh-Jhgk2ZV
X-smtpcorp-track: TlgN6Xo41j3v.3SmlbATaFXvN.cgwmAwwpcRO

Tested on the HyperX Cloud III Wireless, confirmed no functional change.=20
Thanks!

Reviewed-by: Sofia Schneider <sofia@schn.dev>
Tested-by: Sofia Schneider <sofia@schn.dev>
