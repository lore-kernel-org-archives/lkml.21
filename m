Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729432;
	b=JwTcsUDy/2Vh9otDAW7oF1oTtKx9sFbqnqTemkzZQjmKCwFoMZe2FpkRIowJLGsGt3Jg
	 FKlKhM7o/rgxrIinw2O0i+EN0QUQ+rVoRU1mKobdVNtHfKLu19hcUg4lBqNUdGWYySeEx
	 pk6PaQRi3/naQdZOkrP9XBRCFENyApKmP4c86bVG/+rthOj18LwNl6Ia/kpdKl+8uF9sZ
	 zAPkifvA93riHu/Cy/EjgJlZ9ipD0VMCDUcf3jZA4bjuaexxf535tVkuq1ufRKvDgBa7q
	 4+7xQTrb8YQeb3NffjiMGuU7uNOs9QXJQ6UoHgd+0CxHU/NIjAz6QAJmTEcIgQ+rZ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=1jfcKXJKNSmf9YHR69suUMw+eBQGlSskVcUGelRNDvg=;
	b=AFUgGtjoGK4V6wWfjDamBkRqbPAO41FjpU/Ch3TMgWcmKfDcqszpTTNHcbcywqpwuNZA
	 xVaK6QUIGiVl56GY2nZScXAKhiAvPkW54/cTz1OhazQFsU3hBcupF0MVi4VEcJpx8ZW6n
	 5Nd5R102kN5FunLbXmlU/lxmQ5nN1Irs9WUaQaRc+b8E/W6vJZhkEh9VXoybDZ5TYSAqg
	 uZ2E+IqdkaPrkUvzRJqacsggUMSqvZO0KDMPXZiUeWmOH6VBDBAgQqBq1S3DzK3twDgkV
	 qbUwrEkyz1TzsggtZCQCL7D5QAWDmWKg3suvu19Px8TRlVdZTKH/smt31RtS+iz87Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmr8XZZq;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F74606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F74606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmr8XZZq
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9243c88ca48so86491376d6.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797729431; x=1798334231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1jfcKXJKNSmf9YHR69suUMw+eBQGlSskVcUGelRNDvg=;
        b=dmr8XZZqqIZn7r0MWacWJyhWWDePaJNinBewJiBmjiYnDvoPGiwA2OA/7j3Z3KQK86
         h8zPRdLuXI1AL6EWK3QqbeSMeJW4FP+oWKI160Gv/jyRyVVtuWuSvZ9H/Pju+rZdQvif
         k2dnFlHbXsqw9ZAn/0E5XlR9PaXP8SKuRqY+qc8DVuYcpksDPk5ri9M5dxAo62SYuaQc
         785kqvcsWfDW/Msi1dQ6dKhj9f3cCx6FMeKi0o7SU3vObocnlqDKa5BF/iQ5ATaINcjt
         rwPysYEylGq6iejDL+J6ZGBFTJlYtQZVvTAXq54BCfENdwPyyzH3kgMDSTahcfd3x8XH
         PVgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729431; x=1798334231;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1jfcKXJKNSmf9YHR69suUMw+eBQGlSskVcUGelRNDvg=;
        b=SxLhWPygEEo9iAFGsFJRbWsITQ4rIFY8SMZemkwDUPDyUk51an+1FOtz0eoJ+kd7Ym
         whdYfeWhc8rEo1ydrfEJO6JBFFb4xs7r2qmyY2WUT6+paQJtEEPvBEL2aRiMQhKHwtfN
         Umku1iF6EN7oxtkT15G7JJxeL+IsbVauobtF+YibhQmJyVHOKVSfQAmR809PdO2F3Vrd
         P4Wz3SkDURFRHCEv4+7Idbc1JYdXgPTUFJi6ZiRPVJOaU9Z1i4YTfr7No6w/0U3yNvVV
         yFT43ySNDUapepzfl9+7Acw7MF5GdFEjfgv7xyLm1jU8itE2HNa77CzgQ7pefT456bw5
         J9ng==
X-Forwarded-Encrypted: i=1; AL+hErH7dxYkpfiOIYMDZMXnuSNcFg+yvJ/UPGU0q+/uOs1XhoYO2YIHFOYP32EdaASFiml7UoWFOquSx71EQhg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/FlEcFJXzDFSaHEpgSS78tGdPrWWM3kzKPflZ3LZ0svgULZp3
	N1O6NJur5nVYIUufSf3JNHjETWqOjvRpTt0OzvjzcHW6e1ZytRZH+Wuh4dnK5xaLj00mYs7qN5P
	ZcKVXppC9kA==
X-Received: from qvbna2.prod.google.com ([2002:a05:6214:2d42:b0:923:b615:d53b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5f04:b0:921:dfcf:981a
 with SMTP id 6a1803df08f44-92471d240famr52328176d6.42.1797729430669; Sat, 19
 Dec 2026 17:17:10 -0800 (PST)
Date: Sat, 19 Dec 2026 20:17:10 -0500
In-Reply-To: <179772730472.3147.4282749215905339617@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216032654.2892229-4-shaojijie@huawei.com> <179772730472.3147.4282749215905339617@kernel.org>
Message-ID: <willemb.719792063a97@google.com>
Subject: Re: [PATCH net-next 3/3] net: hibmcge: add RX recovery via RX_DROP interrupt
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, shaojijie@huawei.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, shenjian15@huawei.com, 
	liuyonglong@huawei.com, chenhao418@huawei.com, yangshuaisong@h-partners.com, 
	ningwei15@huawei.com, fengzheng6@huawei.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 2 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] net: hibmcge: unmasked RX_DROP IRQ and no OOM backoff cause IRQ
>   storm

Follow one of the common patterns in other drivers:

- Allocate a new buffer before sending an skb up the stack.
  On allocation failure, post this buffer back and drop the packet.

- Schedule napi from some delayed worker, without NIC HW IRQ.
  hibmcge already runs a periodic task, though at 1 sec interval

- Tell napi to repoll immediately, though that can cause frequent
  rescheduling.

Please also take a look at the other Sashiko findings for v2.

pw-bot: cr

