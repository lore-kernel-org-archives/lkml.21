Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576280;
	b=3OIP4QgQX2o8pVmXIAvFuIjdYUJgP6jX+SPSsdBaCk9MD4EfzIng6zzqh+xnow9rVaJp
	 k4ogwVJRABvi7CwsmejypEVdqXeA5BnOgSDzyss5IbpB7g/ajlSkiGHaw4QedewqF1gcR
	 VCPUTpDFmBR36q+fZN7Fnq81Y0xydueMT3KZfpblLGnYZABn4GKs0PV9GcvC7Fia+E2NI
	 2RFC3JHGrhqh0jJf0bg4A1TDcDK5gv5fvACIxuX10Wa+2WF6BiF7xCcHIpqdmDLwmDyNj
	 dYMBa8R1bxs5DEEnGJvBnHIJoJjdqNI/K07/4w/gLjcljn+H9WZmJaexjsRi5J8AbZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NXfAL5JgokjlV29Het1vff1KFyJItQJ1TV30bC04ssE=;
	b=Y4QjQalJY/ToE0P5xawkGiCGgldmC7JKCScI/IZDBjNDe92B8eO7Egf9kD9psYzB9pWu
	 PERyK7BspfWdDkXxPFubzElK6GCt6ZFq+quyZLNhQiUie91mXKLtX98YwuA9T5teVEMxB
	 3O/JqLck3VfR0e534qPxw/8R6fX91/3DX1hbS7Ot8u7JwIqAj0Mcb8+Ln3UzlKPBtqpZz
	 m7j+6/B93nWGidBwEaA3hqr9VpMg0JzaZlTqEGFkNXASdq8aFtjcbclXb4i3aNaNTGiuk
	 vsgyCksNwsM5RL0KAnzL/xySSX27xC8oolLpH9YQpvCWz4ZJgC44viZCGSox/RC4G+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JR3NAkga;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64ECE60A2604
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64ECE60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JR3NAkga
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a358881793so1408749f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576279; x=1797181079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXfAL5JgokjlV29Het1vff1KFyJItQJ1TV30bC04ssE=;
        b=JR3NAkgaiWFFlDix82XpkolJXJ/lRMtcxWQUMW5XXEiC434d4t8ouIjE1ogqpzWYXN
         So0XCE51Fzzy4jK8xriLh9lG2p7a0pwhxv9kRtk7kF7JMBCOXViE1lmHUmclTlfF5TKk
         quU29ts8ayX6TmJgP/FzXtCkKS4/Iz4o6T7l+qYYnsuJ3k040bAtoMHRPTBull8iAgDb
         X3Y0VVFzH7GeIlqGFdm8JK200AI3PDXrlKFd9QNnciayFeS2k3YtlAliYlxYzm/1nhvF
         9BYD4W7JI+DkmtGAfYHBvVcA7oUg7NK5T2ZVWK40bAk+RVfpmIsIis6eLLShr9CSbV4P
         TJkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576279; x=1797181079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXfAL5JgokjlV29Het1vff1KFyJItQJ1TV30bC04ssE=;
        b=BlGA/sVJoQq3I0cluz5DaEaGUPb+JRJIRp3c9EiU8OAqhu3neohoUVKCKQcs6dIzEz
         o+teEi8HR5OZp1XOoIfQ0IzLTGVb7G1Z/83jV/QKpma5mmqRCkwmffNPWi1AkqIht4wg
         E5nLrgnA7asOaKh5d0GGs9pAkHHFV+HMRQ1DS8pjGB9plc3aagHtP8OLZmENA+tsskLF
         yBz46UvHW/bqSDDDP8TK/Irnn+MSCxeNRAsWwqhLTp6hRp8eprKg7NvURxZK5JmoSAGj
         K/mH25KDyH1aKIre6UnyUjKV6zRPrdqYhpbn+B+T2oxMSyWGdTOzqgRaBEtgNHN80asy
         L6Dg==
X-Forwarded-Encrypted: i=1; AL+hErGpm210E1GeBnqlhtc4CIczgrDjCFjJbuWhJlI+MpGHM/kYJ7U9F4glJ9k3Q9pycdLZGLQwWd17NHzVPgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoyEadXM6hE7azKvfmuwHyY47i1OUOXY5cUR2rcnYnyFcXATtt
	chv8SVlDWTh3hVWmTVv+69oupl8EnTJkBM0Zv3b4ubtGCPLi0j8ltLs1
X-Gm-Gg: AZFdTZfusX/qUsV4wb4bOKbwNTeB5ScfBm8jcmtPLGThZIR8YxHH5qySPavpRdG6rJw
	YraoELK2kwJWT2jF9t4PIa0cuxxAOBaN6oofZbxEETAsM4eC6FqtBl1wWHu6RoqLkEEMY4oinUm
	lw3gdv1ANlAEHKt6X4Gb5n7srnFIWAttR8QnebTgrBRYF+EOvO2fVhRb0a05mbONHCA8BEdAp3L
	8NoHR09u1rTENAnWBsSr4w9hPUiViqCEKr7CVKNQYp75c3CY2yj9DqfSry6gG5/5L1aQKcolTc0
	0RzeD2VNh4m1omasRGzwLmRxFYLmaxC4VsO2e3rHfVDdaCwoV2MqDOUVscNRXfSLoNZ0vehHeh2
	DbRtNf3tHEgnTJMHJMjEXiNRRZzmYy2SzSMc3sRBi3u/d0D+O5S4dO6YHnFPNDiKfd3Vr8pgmhj
	gWNjej4GL1nthIY0Ea2l1GjdNFQodAWJtrWayZdDcvHGMe6/QWNaDYPyLLvfWgBZx17hd/PFUwJ
	2WJnENh0StQXHz6++Y4+HUAXENqs8RjQ45gKXjOU+sUGMZxUaq9iLi910Gj9CzhKXVYhFicMTyN
	Gt3CQermvJp/ydztQdDcRt+Fsw==
X-Received: by 2002:a5d:6f0e:0:b0:4a7:a7d2:eb45 with SMTP id ffacd0b85a97d-4d1ebd964b4mr15209599f8f.44.1796576278691;
        Sun, 06 Dec 2026 08:57:58 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm17248991f8f.46.2026.12.06.08.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:58 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Sun,  6 Dec 2026 17:57:55 +0100
Message-ID: <20261206165756.71197-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSVZ+NbE62q_3SNxzp1yXk5CH=ODVBk9JmzWukv0WKp0qA@mail.gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <20261204143652.386911-2-wafgo01@gmail.com> <CABOQOSVZ+NbE62q_3SNxzp1yXk5CH=ODVBk9JmzWukv0WKp0qA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Jie,

On Sun, 6 Dec 2026 at 15:22, Jie Feng <hjf3108@gmail.com> wrote:
> The block does have more interrupts like the WoL interrupt. Based on
> vendor sources:
> SYSPORT0: INTRL2_0..4 on SPI 96-100, PHY/WoL line on SPI 101
> SYSPORT1: SPI 102-107
>
> Could be added later when more functionality is added

Thanks for the numbers. I think it is better to describe the hardware
complete from the start, so in v2 I will list all six interrupts in the
binding. The driver will still use only the first two for now.

Also I noticed the example uses <&phy8> without a node for it, dtc does
not like this. I fix it in v2.

Thanks,
Wadim
