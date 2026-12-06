Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577475;
	b=Sm/fK1Ig4RxgSvNadRkBWXFkiP7Q7dlM+3LwPvmHOTRBw8L/XZeoV5x/Ob1kTWrEXwSH
	 3YhcrxwZAciLzZGL9tvqPx1kxnz4+5xXAMr4opO1ancP2fsc2wl6ywJMedJYpzheOiL4c
	 j1RTJHW6wWqLXaSdR8ccDirQIqbhxiyJvfAcXi1I0P5MoB2ipRfS2gL59UISxUYyPXQfF
	 uwusYH4laPQOYYlNEb1zS2njIScENudiBZnuZH3j98nl80SjTREiDQO4+ouGTs7ADTiy7
	 Az9YcqXSUHhZ0KXPs9ZcJcryPJBdwoHlr5V+1wpw/4eh83XuWIf4+xP5wG9/7Yepgwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vB7+C1AJlfLaJuJq0t9BMSXhi4ogT6W4pFvq5mbCo2s=;
	b=geHnsogAz5VDAkBCBQF7xVU29IgFCHjqzErRFwu8+RgefsCrjC1j2iJlrqsukAg4uLaD
	 RzFuwVoFdFOkjfqMo3oyItUGxOYNg71cyTUUsYYke9UvClrg5cNrfXrmYduDG/zjC2Gna
	 +EwXkQwvImCg+NVijLtEJVjEldwtWV3cFAM0sAcYkrcahB0w1rMJxFU3XvFyjcFNDSlqc
	 5Hfc8qLNElBwPXJePPvzzLipzI0876UsGNkirXr7HOUZX+i7L3c85nenn7lLFMgJ0S4lq
	 02S1nWsZv/zrJQ5k7YA6fcJeI2eKTRNRUdiLYLkzDhXv8rXiy+TaSZ2ML1+FX07QXyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybY0KP9W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D00B606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D00B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybY0KP9W
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67ede48c826so1621696d50.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:17:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577475; cv=none;
        d=google.com; s=arc-20260327;
        b=rsWSo9iSyqE621B0Zpp0LuFfFKOzDMgvNfAzjC/ii++Ic/1sYkjTWgTW1cl51BxuwL
         eNHJ1nD89iKpauLnRHxEYLnLwng/RmGKv5QNTEpcurK+fN7JyslJvq9FUeiqNqMxUwGJ
         bo1Q0Sm6jTyOZ6TbA8BX4GpIyZxuFqdjQw8eXicMiVVXotc82rMnzOBPn+1QFc92mZ9F
         Jhn0O4RQkHRNQQaYheym2gL5rXRmxcV0NVRaZzhmYs97n2GN09e81zcfj0usYFeiI3WO
         iCjxF7gW6vVFrjRduUNgBgrGStRyalNok1IhvhtULgzcdO8vU1Rnp/8AJe6OzASpJCSn
         zn7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=vB7+C1AJlfLaJuJq0t9BMSXhi4ogT6W4pFvq5mbCo2s=;
        fh=m+tGrBHtnLGfMMDs8FDTZbgm7ElCCqQHcNHvrDn7qfg=;
        b=JKHELci3ZKuDjs3YEXJ9PBSXI+0Q9AJ9e0WEcOakhgA7sIuQZdePKjs36VhOSA15W3
         I6wHh4s2+lw/ctJ+O2Y9jXNOj/IN6L3Ht04PoxXDGr4XRkVBQdo/fD8XRksj2FRbvPCf
         05MzvVubTGSife1mvRiOoak80Reqm84piqBTX6uH11xi99u/bwGmQU0VpNpPU8zG0sH2
         DXha1pgfU8OtiHVxGsSsxkzzr30XeDShXnpx7Yw1Qtcjw/S2Kpn8Dk1M3blFCRsleuo6
         7mqCPwJfqv7T1+DO1/gU7JMFs5VUqfaACSIxUK/RKKK4VEnDRKski9KzvcXqdbz0V7Ns
         4CcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577475; x=1797182275; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vB7+C1AJlfLaJuJq0t9BMSXhi4ogT6W4pFvq5mbCo2s=;
        b=ybY0KP9WzZVDh5Jz1CNj/K2gudeIEZXNH6iRlcmVleJLcZ+q8WcMZNDuu7ECYHeh+X
         Csvmu/b0oriVhJyeFdSrJc2gjUAxXpFX4iYEwnrWAgjiTjcSapgY2tDSXAyN6frciB6f
         qHJrz0VFF8turHn01M20zXqZaorsPpTZdu82jgf3uWxivip4ER7jk46JvTfVRfp0NRP4
         WPM9YMQlFegQDJ0qEEM07skFA7SY+CUsiH4PsOzPmxmTLlu311tSyatO5jtIAStDzZSx
         hX0cNiuYDeI+I59EdrLhPbO4UxUbR/8qgLw6FUH0U0J2XiNzPYc1dGHRnXAwGH7vyut9
         v2SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577475; x=1797182275;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vB7+C1AJlfLaJuJq0t9BMSXhi4ogT6W4pFvq5mbCo2s=;
        b=Ajll8aoIjpolQJpVwGpFehDm0QEVxl0vEuQBltFDbIwFcLup+tuPjNlfKOJ1U3v6MO
         8lqenIqqcJGRm/JXyH9lPY1s827+rEXOe+tXS9deJIBnxjl2bKrkZ6FrX+8ZbFneGMO3
         jnvU7cQ42uc3Ec6HCS/zqobuc/aowVLaaB5OTvDp3JAMSE1+tfUOE1GNWTjJRDb+gvdY
         XE82B5pi1Wd8lqHZe0s5PsAr0h+/PSaBv9srPR5DmmPOtsuKk4dK5YyRlJrXz9ndvIbS
         sNjhgLVgFNRja5hkLkzEA32nyTbXcgHe6WpoWiO8Q3Ws6bVFf5atmn2MtsIlDLjXaN3m
         Dm0Q==
X-Forwarded-Encrypted: i=1; AL+hErHfU2ZWkV8I7B+5jDXq8vA3Heq7H2xyS2sn/LjD7hBGqEUp4teBYWXdUYYm150TYH3GaIIb1qqU8nbVMJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4c6J7592Wva5qpw4ba0oNmR0DgKwrSSazhLzm49jxCKFjXJrr
	oJkgdAuRaDrUej2QNu8F11ZTk/71ltASN4Rts7DHBa0Q6JTXs3ZMyYh8M8RhIib6KN88y6QjVy8
	rYHMD2c7YiR8vMEbOX1A1BxfAH3brG9E=
X-Gm-Gg: AZFdTZdki3XrNMMrPgRdiFSy0KH34YcEXvoPxQ8aVVMroJ1LmuAh16R6LsVIRf/fMI6
	iJ7+WWyRjZ8XIDiyAq1hWGxtQBWkIY70TfBy9QrDlcJzi6+GBn0JPsKg4VUM7f7ks7g3QnHlBAK
	Or4Trq8CzDqYESkiBn/ckPil30QcEBNht6dvN1o9NtpZgjRHB3Q9mKxTQeX2Nqwe1ROeHTP/iF5
	K5hIP9vTUvhVy6vSvlfzUKC8cgRtO22bZ/vwnACaH8QTDJv0poSKggIPV1qjK0MlnUon8A6Zoyw
	GE2F6PpbnqGYcNTPX9Lq7AZ/KuQgmuKW7I+HcKHrEV3n20FaxMKKZ1KwZBoouFqxXRJHFqkg9c+
	FAqEgQSHpWtYKvlSEcm/y4DHT1hncUcKgGA==
X-Received: by 2002:a05:690e:1241:b0:679:b192:5eae with SMTP id
 956f58d0204a3-67f724364bfmr2874104d50.24.1796577474602; Sun, 06 Dec 2026
 09:17:54 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 09:17:53 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <db2ec08d-f9af-41d5-a361-208432c201c9@amd.com>
References: <db2ec08d-f9af-41d5-a361-208432c201c9@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 09:17:53 -0800
X-Gm-Features: Aa3M54okT9lduxP3TW2mRd56ej8tNMOQZ-3Zh8ATq3Z74Kwg8qzzTQVV1NDlOZs
Message-ID: <CA+gYdc2jwb4Yt7Xjm1KENw+oQupprh4nC3Bppcf7XxAOd=Urhg@mail.gmail.com>
Subject: Re: [PATCH v4 1/5] ASoC: amd: yc: stop the shared IRQ before tearing
 down platform devices
To: Vijendar Mukunda <vijendar.mukunda@amd.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mario Limonciello <superm1@kernel.org>, Venkata Prasad Potturu <venkataprasad.potturu@amd.com>
Content-Type: text/plain; charset="UTF-8"

Hi Vijendar,

Both points are addressed in v5:

- the defensive !yc_pdm_data path now clears the write-1-to-clear status
  bit and returns IRQ_HANDLED, so the level-triggered line cannot re-fire
  in a loop;
- devm_free_irq() is gone; remove() only masks the block's interrupts and
  the IRQ is released by devres during the normal unwind.

v5:
https://lore.kernel.org/all/CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com/

Thanks,
MuXian
