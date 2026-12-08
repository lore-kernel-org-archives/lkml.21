Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751797;
	b=3wvcYpiPg+JYJWKg6Hgh3YEC5LfkJFqQx5ZplKAR98WsuNFlehF4zho8e7be+AQeeczH
	 v41t3o5BZUhkbqR8uSoQLoK0QJ19LRfPt4+PsxW2dxU/sd5IKxqHhIqmhskNxmoceNsJa
	 m/j/+B1WSrfNrLFX9krgEYIR+qHvBe++qXdp+JOcv89rhT7hh9qYCJIqPwftScPpHCHom
	 cz8deTsdFO/i4JojD4PdMOk24sjavGe+6Hbr6yHYniKIPoSiqOFdkEWHJPuHJVZyRC829
	 5ZwJ1LVAo0++2eWhlHig3MtdcmrS/qjSMcxEoMFMh52SoYf6OjftdkoM4TBAbVQCHLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5INesOcuifB86SFKzvht8SMpABC9+eQfcJTFc3zP4jE=;
	b=u1QuqMg2xfyYHC9QmwCyPw0DSB07ITGAlRMqYoz8swYfdBkP9P6Vd4IvweExcm8Psopd
	 oDQ+dQVNcKZ5VDgCAyLXA0NgkBLvyb+jF+01+smptquXUX3V1roQEEG0uqWBxVQtBqN/s
	 Zy3HPJJ0QgB0W+9ZgFQk6lPqr77skJcRS3DXqqGIRjmk6G68nX22ZUvtVjQqcO6CgpHdq
	 iPF8DYBWEh140RA2xzZJwOXEDe3hP+qACy8pB740z6L/divB2c5cnjt//i8f0rt9XXLhX
	 VSkkQaIDbFZl6uhrTEhjn6kbtE+xdkJmfnWOG9F9GpGeS5pMbQsipT9UMGjZHtdq5gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YDiiWf1X;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B107606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B107606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YDiiWf1X
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4ab4f652f9bso12391b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751796; x=1797356596; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5INesOcuifB86SFKzvht8SMpABC9+eQfcJTFc3zP4jE=;
        b=YDiiWf1X2TmNuPbzM5riprVR6x6Ks5UBVfCu5syYKeV6UqAsMwurIvjHjlyucCbjqU
         QWTtJ/S4sGPYlUV2ekvzPmYjoWLfg2ePfdlnDycXmorUnN8w4Rx+NbHgS1gziUZIknhD
         0W/Tt2SB+5J3FxMw/vocR8n2HCS6dbMRifqxV8r16OZYZJjU+leBLnFnxEIlolhRAxyK
         MTxzcipaJ/PG2E/qGaR6RSfTl8YE9XB5OzncN7Y89Sjj5UsZuE2Tsvieew2jcDWxaK5n
         ChTe0pjhksZPqCdqzjWxOXuHh3juSLAqyhjD/6rFHQoR8IJ/zGRq1+EhHl4z8Reo1nv2
         dKkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751796; x=1797356596;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5INesOcuifB86SFKzvht8SMpABC9+eQfcJTFc3zP4jE=;
        b=A3Gg0NQptlSHNRV69jK/BQG/Zt7YVlQDMN3P+DomXBdZMrxYbNF0YYOyQGHMMjV1dE
         6A/TOYu8kO1EQY5QnWI5mhr2Ior1dnp1rbCv+32dTVfFdr+GGNbowwr6ZyVACH+qGTeb
         bdN2KJfVFXuIbPqdx++EeRhc4r53wl6TT1i2ZwGwIPWaUpl205sPS0/yxfgzKuoYNvaz
         ABn9CKmqwmVXzFAXM0BYs8y+HMneK4u2czIiTnAR3FuWJKjv7Xxu92SZ4E8wTqbs7Q6j
         h5bGga8G7OtDu5cinv6DAnuhaVvLQXZlFADv3Yz3TwWoLFdixOsnUX7AJ7cmLDWt/m8B
         pNDQ==
X-Forwarded-Encrypted: i=1; AL+hErFqgtPrFHS8rMO7Q14FDNL70plasi9qnRPFgYtuiPw2xUrTL+Havk1rsE1DjrPUQxaAyQzLxekoO7S983E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Bo6oK+1I5cuaniwTrg+KCqOSQhR6KmHT1K4ki8p77YY+T0GAk
	9BRpA+W9CMjKQYC5WEX5HGm5RqQs+Qe/xB2E3Z+2Xgq3Vso48/DgVNqrhZ7igrKtEKSCdEC2/Ee
	rniu2YDTwKZqwe7tqUQRiSN3F6m219w==
X-Received: from iowj17.prod.google.com ([2002:a05:6602:2cd1:b0:9ea:45a0:994])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3209:b0:571:b166:3d5b with SMTP id 5614622812f47-57f93e68092mr92185b6e.56.1796751796226;
 Tue, 08 Dec 2026 09:43:16 -0800 (PST)
Date: Tue,  8 Dec 2026 17:43:14 +0000
In-Reply-To: <CAGudoHEF-eAh9QULj0ie+S=iPAOfeZvqft=6VrHCOUBecUiSDg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205132700.3482493-1-zhenwenliang@google.com>
 <CAGudoHEjY3htJnV8d-K6YsqC6YRHibpmgSXisGMOJfKSdpYsag@mail.gmail.com> <CAGudoHEF-eAh9QULj0ie+S=iPAOfeZvqft=6VrHCOUBecUiSDg@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208174314.1629839-1-zhenwenliang@google.com>
Subject: Re: [PATCH] fs: order the i_readcount increment before the
 break_lease() check
From: Zhenwen Liang <zhenwenliang@google.com>
To: Mateusz Guzik <mjguzik@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

v2 posted: https://lore.kernel.org/r/20261208174049.1624612-1-zhenwenliang@google.com/
