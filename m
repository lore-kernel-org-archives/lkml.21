Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442867;
	b=aUYYZvjYG/+fag01HRfKlQGus5rtvRDb+AmTCKF39Z3kfV+BZHmw/8xUaO9gqDKDgb42
	 BZ3dGdDuO4xs6Vv1wFOk44tAfQ5bPjXU7ivk4JFhrRbjLLgA3CNLM+Zt3fU2pSicxqal4
	 BKsEVR8JpcUFb4FLcR1qM7H2lLSutoOoW02RaL/H8hNRCAtZO5+DfYe8oRYX5Mw6vZWJ5
	 kbiFANCmKpgVRW0b0wXOdcJmy2fp5h5vrusNf9/FsCFloDYz0yH/AWESQCF7jOpF9tMa0
	 tw34NqzRf+J0YwGxBZPrezOtcSmiS8FbvzQSQb7Zvr7nZtpY2CnWl80yyDTRWAyIMpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442867;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Message-ID:
	 In-Reply-To:References:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E3U+r0mxspjzo0FG8X4Lw7Vk6+dGDMdhey+TGQAy7Is=;
	b=xDQZnQdoAvvzIqajn6mqppv94A/EeJQIohuUyf21ty40lTyuTNg2CeKca3iClhz5NgLc
	 RtpuBbLgXZ2XLtDVReEfdQa0+o6hR1hG0p0s1rZdxZbhafmLxbgurES47QGwwJYux09YM
	 OoEHIM0DjS/iLPQVVd0cx3Eht1FcUj5wqHlCuTIYc9reNuCYnDmWE/n5pnrNR6Vy5mcoO
	 Hxc/kHDu7yMyy72csGW0RixsWZpSfTyxgegE3nrJPOmt50QZUjdbJ7c6zOaS9a0w7tL6V
	 UvY3TRW0eMfP1eIZJoVIgw1iZg4kySgp3aGithK2tHMfyrkI34+Ij9jMzm5/E2196YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aclaesson.com;
	spf=pass smtp.mailfrom=aclaesson.com;
	dkim=pass header.d=aclaesson.com header.i=@aclaesson.com header.a=rsa-sha256 header.s=protonmail2 header.b=lkLzduXA;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6C1606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF6C1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aclaesson.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aclaesson.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aclaesson.com header.i=@aclaesson.com header.a=rsa-sha256 header.s=protonmail2 header.b=lkLzduXA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aclaesson.com;
	s=protonmail2; t=1798442864; x=1798702064;
	bh=E3U+r0mxspjzo0FG8X4Lw7Vk6+dGDMdhey+TGQAy7Is=;
	h=From:Date:Message-ID:In-Reply-To:References:To:Cc:Subject:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=lkLzduXAtPCT59bKVCBD/RNGCDO6d624UgNS2KAix2MvP6X4TN9O/1R122hu9YeAM
	 3OupXNhWElbdbcF2HEwvkV6DFbiXa+copWWbncRGGtOTzmes4uSzZ/0XzC3xQ3n0TH
	 fkF1uEDor84vXCD8Z0FjmvwNQ8Ed2j/HjAv4sUvPPO4+L5xwK3nkrrVU/Z1VBR6yWK
	 g8jvmamlmLe9SecQQ2LL4REj3JRvWmgGP95dlCGaRz/RqWsu2A/+zKPpYg9WSSqg8g
	 L3ZQbHw2gu7M91Eg2vR0IXFvhyRYii+BZKvLNpQ5jiJQdTyCTqMe+gakjGkFjSSiaW
	 UFOYVrUDugV2Q==
X-Pm-Submission-Id: 4jySbg1Fj5z1DFF9
From: Andreas Claesson <andreas@aclaesson.com>
Date: Mon, 28 Dec 2026 07:27:42 +0000
Message-ID: <179844286245.1529016.17607603786457144517@aclaesson.com>
In-Reply-To: <20261227115216.39970-1-team@rootsys.at>
References: <20261226-ksmbd-conn-state-rsp-v11-1-bb2f61fc3d60@aclaesson.com>
 <sashiko-outbox-288701@kernel.org>
 <179827178738.1386268.16531540916144866288@aclaesson.com>
 <20261227115216.39970-1-team@rootsys.at>
To: RootSys GmbH Research <team@rootsys.at>
Cc: Namjae Jeon <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org,
 linux-kernel@vger.kernel.org, Ian Bridges <icb@fastmail.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>,
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Subject: Re: [PATCH v11] ksmbd: build a response when the connection state
 stops a request
Content-Type: text/plain; charset="us-ascii"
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

On Sun, 27 Dec 2026 12:52:16 +0100, RootSys GmbH Research wrote:
> Yes please, that would help. v8 is the latest version we have posted, so
> [PATCH v8 3/7] is the right one to test, with 1/7 and 2/7 applied before
> it.

With 1/7 to 3/7 applied, the [READ, LOGOFF, ECHO] response is encrypted.
I sent the details and a Tested-by as a reply to [PATCH v8 3/7].

Thanks,
Andreas
