Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292931;
	b=0HfB0/z+gRlko2tSaW7b8EwCSZ62figxNGRHuGqh5jryprAlbq1WnomUzluWm+xPM9Kz
	 EBm31pd1CD58aDFQ5BFJYUJHFCg1AjNZiEvD9du9PPEayw//f6YXLOkhH8PMgPTLEWoPk
	 yJa/CnqV3oXTrjKFfZYV3jHm7WtjBjNLw40Ati4H36pllfoQciPOofwb0iw6ZY749BTCx
	 3XDeCHMybQGySoQ4BSjYrMzokKlqTfers+Va6+dn3fSwzL+8aiE1OtxQfAQVdVIR2OJCE
	 gVNoLCMbQn8r1ozgZA5qJBXUiZSuKENUuJctd8RXihN+Se8p7tJdP/UQzPt8PYYDBaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IIK+IPtHVk4iiurFjnEglTl0NIGLpuH/sYLtlxKooNs=;
	b=VRwlOPShvu/PJLaPeHYmbo9ANGPhOATYgo6rFO9+/G6ZKJAprYND5UnoaxrOslMJhLKJ
	 nFTE2PvTIr6T6BXMbWuxTJTM2dKZyqESowI6siV+iQJFG0MlRH1vk7IKRqlJj5hjpYyrN
	 QN55n3hGkpR56LaW2R48eV3XON6dlT9n5AkaPig1U/ZwHsBba9l4U8anxiGdUThlEJYev
	 HFRZEpobzWjgpZRn0K2lXnwstlbIX9u0q3rGTnD6xxJ2JPmeNHULy7cb+nk0CS0114Z4X
	 wKpn2iMCh05cjE8hyEZYt7AIvqXT3t1bgH1mpj0ROesIrfs/mhnqaEDB45Td4EEvVJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LN/mcUXg";
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9530D606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9530D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LN/mcUXg
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3c29300ebadso32038851fa.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798292929; x=1798897729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IIK+IPtHVk4iiurFjnEglTl0NIGLpuH/sYLtlxKooNs=;
        b=LN/mcUXgFBZhCzScS7cE8gNyq88+Qa/PemYtuJ/aFPGn1XiWAkH1JEph53a4i4mVUN
         ZzT2DCUjv5PwhMCPPJLvQKSfTKp124n2cjomFVZu2dD9qSyFh513p05oyPLFpbCoP5OR
         yh9Zhrg7gPL9JCIyW9E8AxrnvTOyymPKWIzv5ZF/JQPAnHtxOu/M0PxCsoe/8ErhmuML
         sU2K20sKV7jZ2lFGnevrckQYTu2MSX6pzFOzCTR0XZy9wFmVWvjEo9CjxoX6cAq2u1cM
         Sv70GdG9WVVDm0axWjPLdECFQ/z6l6NpNcxLbHHVkDJM5DVAfrIvLhFL2P9I6r/YdqI4
         Na9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292929; x=1798897729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IIK+IPtHVk4iiurFjnEglTl0NIGLpuH/sYLtlxKooNs=;
        b=Pws7c9heG0pJck39fSWKkQ6bwButRSxF6vAnG/hybcrs6kvsFAbRK9fyIW/FtaHGga
         bklMNjVpVNq7TtiNYHYssHfJLXCVM8lQIbrXS+WKrv+wzgIM/gQPGFOf9vQMns5D6J7h
         H0HvMwdXPkKCMoAHRGv5HNBFOE5u3AzEfHffh9DwY/LLe/PnEnkKcGvkZObf285LUaMA
         eSIF2NbaZkubOrqgqGEaTa2M4fQnk1TcVHIC7TZU8iwpdx9I/m4bMCgf4bWyk8iJk9k3
         YqmkfGFB1c8itERJNoOeIBi7KXWwDCry+rtjy9HJbncpPebI13J2smo5diHZMEfuZgGc
         iLYg==
X-Forwarded-Encrypted: i=1; AL+hErGbDgUCjx3EqX9CoSO62ry5YXp8Kc8dhRso8Dz7Z/pTtyrEXHRgwfcxWIoQ/qa7d+g5Fa5peR/09C1AvN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjRMEZkQtoi3593GrnWFZNI4P19ScjCrm2ggBJ8Bx2F9cV/pea
	Lh+9zOMsCpP8eOO0QEGjCMVm93IJoQQOE412Uz7PT6KtesfcME7I6GMX
X-Gm-Gg: AZFdTZcqLt10UIILLnzu+bpniKppSQK+Kl+9XVvA/jCGjdV1cI06KLJpWOVuh4Tkwuy
	5j7tDMM5X0ynrdRsn6KIyzd9TilHxETMNcTb3ye2A07bTHTZRD6iQE3ypJXZo1ww6dMKYNsC2go
	UGjWeEfT9+iLJEmxyqtss4o7dKBlZc94k+TR/v8+fFhZY4Cc4DFY9UygKlf0wO8u+L7ZxoBeDN7
	YmMI1fdvOCXMvwWiq+UR+TjXwlkzRXTqzqOlq2TQ4ytmpS/8/8pL9EJe3qzDtm0Ur++FI9Niw7j
	UI1tHBPB/0lOrsoTGNisfWOi0ykG73I92fmCchTK4/gpK81ef1nGbPx8IcVmlCRzwNIO0ZdqJy1
	hErSZURtw9QCy4dC9Hirvv5MNDSEaFE44yr75yRdwp8nqb1+iEhfRZUn05MTPHa65zuax3bFB76
	DG6T1w3a9Tf4aQKnVora8ZnXudcWc6NBg5JGQnGvc14oYPLd6B/Fie9FVjvLTy0TJyE4wUfUbSZ
	aY6Ed4drTY5S/ADjcwDuvtM6Q8qrNvTvdlN/WuBMfKnjFUXkQB6nfEvSC3JNW5Mp8ZfunteeAK8
	psTAZkwwQg0EK84EHjRFy5NjtKwePM7KfQIbsrCRd5lms30RjE43
X-Received: by 2002:a05:6512:31d0:b0:5c5:84d1:4b53 with SMTP id 2adb3069b0e04-5c5a3d0976dmr3221551e87.28.1798292928309;
        Sat, 26 Dec 2026 05:48:48 -0800 (PST)
Received: from home-pc.lan ([91.244.16.130])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5c3022b8esm2144953e87.14.2026.12.26.05.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:48:47 -0800 (PST)
From: Pavel Dubrova <pashadubrova@gmail.com>
To: nathandu@outlook.com
Cc: roderick.colenbrander@sony.com,
	jikos@kernel.org,
	bentiss@kernel.org,
	pobrn@protonmail.com,
	git@jonathandilks.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] HID: playstation: ignore DualSense Bluetooth microphone reports
Date: Sat, 26 Dec 2026 15:48:44 +0200
Message-ID: <20261226134844.9258-1-pashadubrova@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <SY8PR01MB9299DCC08E94B1569D076B62D1432@SY8PR01MB9299.ausprd01.prod.outlook.com>
References: <SY8PR01MB9299DCC08E94B1569D076B62D1432@SY8PR01MB9299.ausprd01.prod.outlook.com>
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

Hi,

I tested v2 on Linux 7.2.14 (Arch), built out of tree, with a DualSense
(054c:0ce6, hw_version 0x00000617, fw_version 0x0110002a) connected over
Bluetooth. A script enabled the microphone through hidraw and compared
the reports in hidraw with the evdev events of the driver.

Microphone enabled for 60 seconds, controller not touched:

                                          without v2  with v2
  audio reports through hidraw                  5998     5998
  state reports through hidraw                 39183    39348
  - with the microphone muted                  39065        0
  button presses in the state reports              0        0
  button presses reported by the driver          250        0
  touches reported by the driver                5826        0
  presses of the mute button                       0        0
  changes of the microphone mute state            19        0

So without the patch the driver also takes audio for presses of the mute
button and mutes the microphone, which then stays silent most of the
time.

With v2, all buttons including mute, the D-pad, both sticks, the
triggers, the touchpad and the gyroscope in use for 60 seconds,
microphone enabled:

  audio reports through hidraw                  5997
  button presses in the state reports             50
  button presses reported by the driver           50
  presses of the mute button                      10
  changes of the microphone mute state            10

No "Unknown tag" or CRC messages were logged during the tests with v2.

Tested-by: Pavel Dubrova <pashadubrova@gmail.com>

Best regards,
Pavel
