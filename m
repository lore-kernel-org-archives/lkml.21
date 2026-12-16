Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431855;
	b=Jz8YdauUUCFsu5fLcgKQqLdsbhrGEaYU30JOtn5wiVzz/C33YD5PrtxwJgaYAU8+QqO2
	 T9csaJBWlnjVWEv1pQ4mHPlgnciL+yoF2H8yu9wi85TVPAPmGLagBmn0SVWdoaRnV/U0/
	 8nhnP88BpgbSvJR1fXjH+t7ADCtk1yz6tbUkXrNL6+bSvRggIVvHqpJnJynHNjDKYNsX8
	 PiENYQdd0RvP2IS9HSSv9sYrxXfi3iSfR2HwEdbKgJCBe6d4UtozsQIRCj8BnO2CPhYhj
	 gpuG5AXVFv99KqLrmJ+k/IL/bzpoKaPqm9oc6c1XzvsYwNtH3hEZKm+FQpGuIREyvJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431855;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=/j2cw+WxtdK1iWT/seQDkzMo3BwKO3JWDGewyGqcvCo=;
	b=VAdMzJGxQ6A1UPHJkzGCo+Ov6kaA8WhOJa2OOLA/rUATBfCjpCvlnGutEu3bVHmdJ6Uf
	 3pzcjDL/Ry0/m+bTyT/J3hkMekRZZJQGy/nKhXwZqz88Q1O3Qhgy/ITQXpi5nbeUd3KYl
	 m5BWuvphnfsXM63e/swSmqjSW63jjYNQiTP6SSf2O3SFZFEAg7+PuGWJnmSLPU6fW9/j7
	 AVl4icoH0PkfdCE3JMP01yvYMYcwlVOncszyHvTaCQ1g9HeCe6hlxmJwDpv/QiQVJHYea
	 s0qOUwEPvycCHUaH/ggJ6S12jC6UWY9rBrgWwTNOIJHoKJTkRrWlvpnHXNXKO3hZ81A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UAxiHioO;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBFD606A320;
	Wed, 16 Dec 2026 14:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFBFD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UAxiHioO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id DCC8DC07290;
	Wed, 16 Dec 2026 14:37:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B419860887;
	Wed, 16 Dec 2026 14:37:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6308F103C1EB5;
	Wed, 16 Dec 2026 15:37:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797431847; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/j2cw+WxtdK1iWT/seQDkzMo3BwKO3JWDGewyGqcvCo=;
	b=UAxiHioO52/wSiTlYwmV57MtjD/GFOe9L087LcDA3WOKa7qD95gBSxbXC70jjiQ8KB+4JU
	3fVSfrKRlI49qzeD+OgFu05MzALkMsEqGTD6GqKAjIExwwpowD+FtqQlwE5VqmcZDQI5A4
	LuWukik7uMllHrgW81uS9IAETSdopY9tgURkjCqzGkbBoviyem9g+cPwMmynrr2rfUdxLo
	SwLgdERc4oEzjM0WQ8eD7y4ZfcUZ7i5n8uvtPlb1/jKgDyHo8aH/HACbrxE93NGGO8SF9R
	tGIhuClV3ce7TBlSYoNiVM2u73CQ83Hm7irsVa5i1ERjvzD26y+XbM8uZ1JLpA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Cc: alex.aring@gmail.com,  shyckless@gmail.com,  linux-wpan@vger.kernel.org,
  pabeni@redhat.com,  edumazet@kernel.org,  andrew+netdev@lunn.ch,
  davem@davemloft.net,  linux-kernel@vger.kernel.org,
  michael.hennerich@analog.com,  horms@kernel.org,  netdev@vger.kernel.org,
  kuba@kernel.org
Subject: Re: [PATCH wpan v2 3/3] mac802154: Hold the RTNL while the scan
 worker restarts the device
In-Reply-To: <20261214-wpan-v2-3-c4688fefa57a@gmail.com> (Suyuan Wang via's
	message of "Mon, 14 Dec 2026 17:26:03 +0000")
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
	<20261214-wpan-v2-3-c4688fefa57a@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 15:37:22 +0100
Message-ID: <87bj6l9tr1.fsf@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

On 14/12/2026 at 17:26:03 GMT, Suyuan Wang via B4 Relay <devnull+shyckless.=
gmail.com@kernel.org> wrote:

> From: Suyuan Wang <stevewong@hust.edu.cn>
>
> mac802154_scan_worker() stops the device without the RTNL, and then
> takes the RTNL separately to set the channel and to start the device.
> Aborting a scan runs mac802154_scan_cleanup_locked() under the RTNL.
> That function does not wait for a running worker, and it also stops and
> starts the device. The two can mix in several ways:

Should we wait for all workers to be stopped there before acquiring the
RTNL? I don't like much the idea of covering this whole worker using the
rtnl. What I mean is in the cleanup:
- wait all workers to finish
- acquire rtnl
- make sure all workers are done

Thanks,
Miqu=C3=A8l
