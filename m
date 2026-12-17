Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505161;
	b=hb7MNs3B9W0iaBord7xp7m9sFCuOAYB/rDxz2w94OkTm32qr+saj3Qz0yvi1WsmoJdPL
	 wiR8WmQe5QIDNIFH64D0FgldkR8UdCeiF0pIp4wEckL0c9Bahk5PiPuV09/XmuqH7pATY
	 SPlkzTLN3m0OS6FnJaI07maYlqh/stdAgvy00bUsR101Y0AazJhdvzV/6nVTzpg2YnLHA
	 LR2DLjGN8pz1UQuGrei3hm4Ltvb849GF5QSop/eVRhxbJAxY24zG2KyMdHwtSRyXp3Jrw
	 x7lfGxBalzlVUNMfiyT84SFn7qhvgqCZXac7VUitbmzn0coJm5lovmy0DBAWdruKbLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EMswvhGaEAhDAFbLf7FWJCKCSaOlDd6iNB0qGPIOzdU=;
	b=NIhHYFwMaxjhRx0okAwT9mR3HMudi/cvhsw3sf1YDCECe7cXwxuYaciJPQY/um1+z94Q
	 4LhM0M7kG/UfV2cTsNXNmnCaRsFL77QWsH3j0o9EyYc3ZoDGSxkn501m/LJIHkXZjiHM4
	 ccqWWFKiS8SshYFHEat4wcEmbJi7zsa1h/n0C8eVL7otIhND3zkxcgPGar2JgAUkai4ya
	 wbarr9J4pNzT0yAODlGf34SU0EdKfkv2QO5qwIOhKq6mOmTJYeitI3GThY5ltc3fyVRmB
	 qGDnQ5DXQUi9xt/YvFg+ZMncJWTVR1X0rUCgedtFZMpcp6YvMqepVs43AdnEh5v7L7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd95EchK;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4F4606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E4F4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd95EchK
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491971ac844so456053f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797505159; x=1798109959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EMswvhGaEAhDAFbLf7FWJCKCSaOlDd6iNB0qGPIOzdU=;
        b=Rd95EchKSxNVY6QBTAJHLa51VUPh2v6lRDDQOYuUGuG54DHpIfdJZqy1xeY+DV/QpI
         JuSLL/LIFQxS5WX+PMXTqMYp58upgCl8ZgMlopfpSsVr3hgBcIfOuNS3LaYYqtcUTsbm
         qCHkSddzKXXYWfvE2kOYWE/dkAXxfTKvv/RIrmM6so1p4lbI6rieA9KsDurGmpSYrbEO
         VYV9FhpfKYgtZ4jgqKtZV1FgKMrBFr/d6StDlkPibvjV7Aq0L1wsR2tm9cY484+cGUiD
         s4MEec4Ws0ilmjoeX4wCpjN07pBa8W3mP7vyqVhNO2Jaxi12oEc3O+oS7/jBcm5Sh15E
         9nDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505159; x=1798109959;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EMswvhGaEAhDAFbLf7FWJCKCSaOlDd6iNB0qGPIOzdU=;
        b=JdmBQzETVu5Dqp23dxwZSvtwnbaRe2g2/LPjvgMWu7ITstRBSJAIMbciPuLgG3WPam
         y3pSW04qDF3dc9cDMvyNPvmKuZjyBGn0d9ohLB0goS9udqRO08QLJQGRShgAq0INvctz
         ZmEydxiivjtkf2I5DftvvNod3227YgZSilvGvGL+nL2XVsMQg6dGG8u2fV5DQHF7ct1S
         I7IRmJWUOp7Pe93CBDNqRzKoeO9cRp3zG7jvoQqV8C2yAlhB0bd3ajucXhh146XaT/eo
         ekcDYgfdlRbMbx56R+BG/0aIcg9QhkYthVPdjfHaTANRnHxKaEIaxhCVQVXfJ5AUOU1v
         izSg==
X-Forwarded-Encrypted: i=1; AL+hErGPgm3sOZbaTtodOtlnFaGMnisGuGndAtQ4GizJT7sZEkPXlkbZTH7iW44jSlAETv6JCflDeRdQsI3bnps=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSC8V/e4Fl2D3EWdpfo6h2BaLC63dAFnFlAST8bINuGLj56Y9E
	OOmaYuU6pmoMRKNLbjetMd7lAorBoLMk24+gvtwqqq+5kXxi5zY3XE1h
X-Gm-Gg: AZFdTZd0m/fnHgfHMr0Mi9PM9ssyIhZnC0q08iGgIIRBkDndkFkOwB7k0h8KWJvutMb
	zNejRpqbx5IyXg0dqHLWr7/qIwXySUXdIQH6jXGt+oKQdBY+6/nS8/x7VvZ2HSrCqqU1l1H+AAc
	9PWNlTa8bf77//u+Pek51zgD3z5stwdPVynC1eRGPjERbDv5ICK1yDaH6njL+BDWSSHaKAgLs5q
	zW54SsjdoOJ2vQVMzILPsSjbmgXJKJvauIy/zDBcbzdb+ybMNHZCkal7LDfJ3UFWH78eb2ssfdk
	2psWBvO9ZvJOnBKIsEUIXs3yGo5Efin+/hiHqMWy9DkJ2FH8REjbzTC7q4UrYZ2+NmmkZgp1Cc1
	sPtAlZc7P/cQaID2maO8087h7IUHerjdZheS7Ypp96fiqmXTw5+kGwMgcvol4tC3TiuJC28iseL
	ZNq6WK5UEV8JqnFTH6kjbdsXhsbknZ/TFu0BicODVNpsaShPn9EZzGFk2ak1tKbXCaZBzeu4cCk
	yNqM3IR3VRtRmlfRmpYFz1gQ0pSS+T1Br2g3SDy17FP7CvRQVfdA7qiZyArPAmPpazMh9+tdKj5
	MyKBWSxUuWnCddVr3DESsJCur3rKZIr+cU6u5xJfc6QFMNNgFWMfepwoq9cmdejZlugr5otAe6Y
	6lwQVJBO6BFemOhZHbSP4nwjS1eOq2Ouq
X-Received: by 2002:a05:6000:22c6:b0:4a8:663b:63e3 with SMTP id ffacd0b85a97d-4ec1b12515bmr2384400f8f.4.1797505159387;
        Thu, 17 Dec 2026 02:59:19 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11962233f8f.9.2026.12.17.02.59.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:59:19 -0800 (PST)
Date: Thu, 17 Dec 2026 10:59:18 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Liu Zhenlong <dragonliu2018@gmail.com>
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
 mathieu.desnoyers@efficios.com, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing/filter: avoid redundant strlen() in pointer
 string filters
Message-ID: <20261217105918.08bd82eb@pumpkin>
In-Reply-To: <20261216073122.72937-1-dragonliu2018@gmail.com>
References: <20261216073122.72937-1-dragonliu2018@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 15:31:22 +0800
Liu Zhenlong <dragonliu2018@gmail.com> wrote:

> Pointer string filters (char * fields and .ustring) copy the string into
> a per-CPU buffer with strncpy_from_kernel_nofault() or
> strncpy_from_user_nofault(), and then call strlen() on the copy to get
> the length for the regex matcher.

The comment above the call to filter_pred_fn_call() says the code is
protected by either SRCU() or preempt_disable.

I don't think the former isn't enough to let you use a per-cpu buffer.

David
