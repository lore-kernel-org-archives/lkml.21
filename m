Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601940;
	b=j07JPJS/IBwR9ROqMW37eZmYrMNmHwq6xRbkreKfLIYgIIDGMzSXpHnPx3ASjpc0N57H
	 SVhwahCmmYQVbP+NYEdUgFMCoQurH+nzkbydQsphYCmaeD8jMPveXRak/XglNun1K1BT2
	 rvExp5dluhROAsJ8lQpk8Mch3Wbs6wF6wadjQZFzxO5U9/zFohWaYchkWe4zMibQNhFMp
	 jY8kUxNsqRlcKjccsIzz8orKhweQ4Z4ZlXTIDuxyCtaaRZG4hua9W6wmomCzV4ONeTbBb
	 F1BsWCWoKQzujLG64+iMqhNPjOim5bYvBdVbLayLPL42lsXyPIRVSA98xRuEg8tl+9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mdA9WQmQjgcxcaszCYoTRVguv8Fx5iRZwZEOwoFezCM=;
	b=CTvltlBUiePC0UypvOtJ63WT37JJ/Jm5O7XhcN3mtipCvDcxOUk3dB6Orv++OF8FmWji
	 8mmjMK+ZH569gRX26cUPf0LL65ge59AycX2rSaonAX3qoWhB5GcE+367dWHFRifDNDMjz
	 WIl0iuTBXbAIf/67aeblQcpw4M4Xg1upO1Qw+a62+79s9G/ADBF5KtCQ2ssQRWZgfK+F3
	 F44e8lPi35INLXA46jawl74JD8/aD3TpKjg3y0kzyYj4t5cduqpFwSp1yC/xh3a2dFIbt
	 Yw1ILf1A0HBbu0HnTQ6ejIwN50cl/dXLQVp5ubjlkh0YJcu1rbbYJOrJs952tX4oO/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXzKjvZ9;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9242E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9242E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXzKjvZ9
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f23e273f34so3050399b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798601939; x=1799206739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdA9WQmQjgcxcaszCYoTRVguv8Fx5iRZwZEOwoFezCM=;
        b=VXzKjvZ9HzB3FubPkttm4Gok2ET6Zzx8bUYXV2nhkkTDIX7WHeITg3DUEp7FRDJTix
         QwZ95gbRlZp5FSob7L3g3pKeUI6puTxkIfhXO2IgHXbEQrgQcOSq/RHgFJcV4IhKKVdX
         HRce85cM8vMM16oCOmMxieglFuBV7kHPICYZKGqFhbFQo17kcZVuVtTTE/y6W33vrRFx
         zlDMzSE5cAYrWmW6sgJRDGnxBPWMSwxIUP5+ZOvVFJQZvY2zYdX2jmqmxUcvrmRswF6p
         hLJ83rZZs8Wzmsahb75t1rE01ab+Y3b9PW+36cUattKJtTkHqyZspC4mXFO6ZNq8Tqrn
         qOfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601939; x=1799206739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdA9WQmQjgcxcaszCYoTRVguv8Fx5iRZwZEOwoFezCM=;
        b=jtiesz/EYAv/h1IUbmppYHfKVtqnQp+5RP3giL/5Cg+pV8VK9OHKk7zYgM9aGgMH7M
         VgV4dinE+qfGLyybxybHNF8M0Dn9rHpke4BTurJvgOztPzTO8hCEdM6I1rSIGQAFwPJU
         keJ9lNT7d6eZDAgPQH+/LjO/tpJOkmQnnvoSOy9nDwwEgOGpFyfac+kIEXn95vhyzluA
         2GiFPLIRu+ld1HM+Kxxvz1d6NwZZhb7Rov4goiO2RVWeepUD/d2kGjjTEjjeoe1tKZEv
         CyGiegwCGQz4+GQaIuO78pkc9aCLv5Q/PCBNBiWkDSa36YHkWEPMNwRTWvHfXMUn499Y
         8aOg==
X-Forwarded-Encrypted: i=1; AL+hErH3M0qdxv6Qn67qDBUJ+X4uOVCYW4TnwwYH4XLellpEqb480JHImoTkyUHqyXkns/C8WOc13GuKYzRs6R8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJCjo3ZptgJgkSIaKxCIJUjKBpK0gsan31J36HaHC9PYebpccu
	dPj+AJnhgwSsrN8Bt44sDMz6TRcS5IRY+VpiqIouf7kwi5UcqCmauh48
X-Gm-Gg: AZFdTZdvNROKWljGTJrzbolUwPbR3uNLQDGqxsfN5W2YACon8cZjbAmMk39rkrHD/K8
	pmHw+ib4MFZN9Enn1Ht5uc4WwdmMKIFG4lMZcu5QS8cfTjz6xREKON7xuVyGaEhK1IQo6yJRJgv
	ViBKr0nBx9W6DBvrAISniN9Vt8smEHlRheBvvHEVWev1Jh9S+O9eoC/bKdu6J+RHhFiJhuvClHa
	8gLtu8p2YaTObr7x3LXSy8Le+qsK2WvqPbG0xK/TkZLYuT4Yz2i+6Gq/fZoUJp8eiMm+uBffgts
	+VKLUZMW1ic2jDxwCUcN6Ivn3GvZy5H4TXXTGY3mxGa2gS4234d9VmqC/QRPAzWwL66dPdZZcuE
	640we8YWSEi4JOJlIkzROMgdijbL2y9UEm5KVRjd/iDsQJaWJASPQQMLuh1U/yi5ifUvVXhgtFX
	e9PVKIczyhatlH+6HZcTYelZw8cQfnMc6zl0Wd3RFKty2/t6c9slO8AIFPreQr6P/6YvsvFUlln
	riaeI9y3HJUNruc/jjZQgraJuXjvmNeh6BDHzOR4tdyfNd/IBaglMGZmgaTmMYKjOtXJzL/GqoS
	vJyS2fX19suvk7Oe8is5rowkkHg7yHVlTFNjr5IQkfoXVLit/u9z+kNSMcAT6AW8yJtci8AMwf9
	bA8yKPpQNkiOUFgq3Mhgh183hmLbfqkGGePYzNy7BasqCPQDmQk0=
X-Received: by 2002:a17:90b:1fc8:b0:3b9:47e9:5b18 with SMTP id 98e67ed59e1d1-3bbbb7d8e28mr19370692a91.43.1798601938857;
        Tue, 29 Dec 2026 19:38:58 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529bbsm23443004b3a.23.2026.12.29.19.38.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 19:38:58 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: Re: [PATCH] btrfs: accept a list of rescue options again
Date: Tue, 29 Dec 2026 19:38:55 -0800
Message-Id: <20261230033855.77291-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <c3b64e5a-4c46-457d-8451-82ba220e6cc8@suse.com>
References: <20261229215216.53298-1-evanfengff@gmail.com> <15dbb408-8304-4791-9a5c-5c323bc88b32@suse.com> <c3b64e5a-4c46-457d-8451-82ba220e6cc8@suse.com>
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

On Wed, Dec 30, 2026 at 10:21:15AM +1030, Qu Wenruo wrote:
> That's unnecessary, as changes to ctx is not reflected immediately.
> Only after a successful parse, btrfs_ctx_to_info() is going to reflect
> the changes.
>
> So that's why we are always directly modifying the ctx members, and no
> need to bother unknown options.

Thanks for the review.

For mount(8) you are right: it gives up at the first refused option
and the context is thrown away. The case I had in mind is a caller of
fsconfig() that goes on with the same context after an error:

  fsconfig(fd, FSCONFIG_SET_STRING, "rescue",
           "ignoredatacsums:nosuchthing", 0);    /* EINVAL */
  fsconfig(fd, FSCONFIG_CMD_CREATE, NULL, NULL, 0);
  fsmount(), move_mount()

An earlier version of the patch set the names directly in ctx, and
there this mounts with rescue=ignoredatacsums, half of the refused
list. With the two variables it mounts without a rescue option.

That is a caller ignoring an error, so I do not feel strongly about
it. If you prefer the direct form, I will send a v2 without the two
variables.

Thanks,
Yifan
