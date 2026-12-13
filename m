Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171604;
	b=phB2EE9HJANZ/cJMXucKH9IAtJ1Izzy/IN8TAV6VyBoyqhgJDp8yRqh9Z1MrWpIFtZCt
	 G0dz6S+EUPioNH9lJ+sY433LGPMvwtv5kDBt/15wyuC1Q9Zz3bnzk9htbICHTQUp42mV1
	 ro9KPcLbGHW4JiQoaBPDM/u944rhC1TJn+iIDj6D9R1XQnATYHiuLPlTny+ooBZTldo48
	 4xfPS1/8zoIzV84wTyJpf6dBAPetg/Q5a5p7qqYlsg6T1NyJfGMDthTcnIMZt3Uhu54T5
	 9ku4avMrmfhBw1+2ae8agpspSyMhasuIgLtTyuOc3uUF+Y+b+f3tZ4YDDOoxQvpfGUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171604;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=wYDcWuoj6HKchpSO+optQm7RqAalTjX4QfoaSIUlIlQ=;
	b=4QFLhJeeZVWe56bAH+phIMPjFRks8wYBIpU97jrjGwYX0HPLZoJz4WvtebzwXX6Rb0It
	 YpBZt1SPLRMBwFmU7hRXKBmvCwxKnZI6NQOzVSQzP6g2MEzroEkUOWBlUluRJiygPSIlf
	 Cb/KluOwNRG53ZGmW/vsI/UZXsU2XKzIwWX0duCCai15/eOSJdXP//ktXDw9G1QmI9gno
	 eIE1xgGfx9pUCFUkS13wyDIvM8gtxgoUIy1lXH1QygPPVOczfIGOyxz3Ag7MViFP280u3
	 eEw09GQzpE9SsQVf0lZmnISgX0myw43n1P/h7z5wTmNWg+uWKX6BWCEeDbhBapvvEYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=xVrHsNFb;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02121606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02121606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=xVrHsNFb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797171600; x=1797430800;
	bh=wYDcWuoj6HKchpSO+optQm7RqAalTjX4QfoaSIUlIlQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=xVrHsNFbeWcBQMVKERDTGKO0w2ImeLSXuGfrcKCOxSTp4F8Aq0HmzEr+SyxFdkeKR
	 KX7ub4b8RKe5m7QnT+f8VgFOtJaX5I7L5OfdbNPNtCgMB57ex4orYD6k6R0/ui7O1x
	 YCO+E0kZMbWMYZ3XftOkNBaIGh51OEXSm7IsEDEQGlPwvlz4Skv20A+vk5tsdX18JU
	 M7VZMNLC7NWi3g3K+rdEs2P2jmRP4e2niJgGHyQ5dDziqXGzT0BnLG6VzhF0G/LuWn
	 t9wfkzb35AeN8UJaTi9t96mrwmwq+8CzMzmJva55HFgtb8UC2yafTZX/YMxUgBbjAz
	 TgYGIZlNviszw==
Date: Sun, 13 Dec 2026 14:19:56 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, Miroslav Cimerman <mc@raidlab.org>
Subject: Re: [PATCH] null_blk: reset throttled state before device setup
Message-ID: <fibqkBTCDzqEP6H4sWJtF4wQCZ0ktnf_0e7mhmdkid85rzVpRf548XiamHQf70ItiWE_V_WP07qN3TcdEKw6e1UtZvhAqJ1G-qOUqMpnDpo=@raidlab.org>
In-Reply-To: <20261105014245.436826-1-mc@raidlab.org>
References: <20261105014245.436826-1-mc@raidlab.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: f39a97cee10c59f3022266df18703fd8dac57b81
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
Content-Transfer-Encoding: quoted-printable

Hi Jens,

a ping. The patch still applies cleanly to your for-next.

Thanks,
Miroslav
