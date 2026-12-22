Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797950635;
	b=MhAk9nXIlxmdg4u4xo8FowDBjBl6SxE7FlbL7pmp7vnSxAhoEnJs8yIwH0jpBZ4ncNOS
	 potsa5vS5L5J+zECwBEQijEaWF3wNt7kEpy2GNq13b7AXqQtFJz9fuvPejBOSZQsGuZbN
	 9XY/BbctSrjKXlQLfs9bBwsn6OMKdyxV695QQeRXTf33TZ8oPE7q4d5yACCosmxGVEjvN
	 Nog5dzNwwM+FEyWqn/8jp78TOGE7IP8QH/5Er3TSpLm8NOf2AmjzeZLTt8bElRwKE9zCj
	 jrd6lpJkaP6aJO08g7ZWfjKWbFwCPpXs3we3v7g9n0K/8g/NH7dXtxOzREnqV1BtgNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=NEWOOjI86f7kSgdlNBzVfh+DH3Gt0uoz3sJy3nT+fIQ=;
	b=ZOgr5gst2/yaxr9oKifRCKiZrsLxgvCvptAcopJyJiqtkkhBlTP/1+DTVA46YDj3GTNx
	 pGplDbyqlaAEzcKM93+Uz8+DeeBt1PDZdkvd32wtevc5hpCcVeX4cg1BsjLtFUguFXLzj
	 XU3+VwFYX2c8uHNrfFxACDX4qKOW9+zg//tC/kzw9M2Pu5l96A2Sfxuwwzm2TqbP1VGXI
	 ZAK+tfpMCom4T/S87zzWDICw3mL1aj2mdiOcqqMUhnh5yBC01AYvnv8JTEKWQ+/owIBe/
	 xDQxvTbbsxXxsXXBgfwOBKG3QETudL35sLk2iZjY1+EsoXszJa3ZlrCvxPY8XTcXF5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L95Myxk2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12429606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12429606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L95Myxk2
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86579a5c818so582234a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797950634; cv=none;
        d=google.com; s=arc-20260327;
        b=OhsEjX3HcESb2fW9l7nyc6WDksZWjRwvbnJbwoTunQIw3ZWsUXI2JUBwFkPm/+YBGR
         rq4i5G79MeA1LtqUyXpzZOtznj/nwbdgUe0GTsSWcsdguj6cQdnHxBUxyw+dFktM+kkP
         FrGi1kxauhIer8oZlt73e3eSImoEpXOloWcbqvw4webeyZykij9VXkm9zhl6sn8fWPJ3
         B7LsTrVHbaBZ3fyLCVx+aQUKYvPOji1VdeR+XIsvOia+HVeRCTKg5FpE5A+XjKwyuHgq
         UWKk5fzqMrN7Zs4tn9aeh0Xc98D7uzXIsPXK6GPzAeuGdMhoRT7xgt+9/cz/ZPpjGZSN
         o1xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=NEWOOjI86f7kSgdlNBzVfh+DH3Gt0uoz3sJy3nT+fIQ=;
        fh=BPzBx/wy2V7MYxWyz8rlmnpPoipxHP/ht7c6n2K0zLM=;
        b=g/LSOnVhZjQOz06aiUYqbsh7nmxA3qjs26oXm0jJJnWYVqSm2d9DYOlxzLHhQea5UD
         hZwQSzv7wVTVneIsHxAxS93YCCq6MIj36Ci3Be09nkLzqj+SwSAGCddDdxcOQ1O/MbJM
         GFFTHEKQiE+X7FXzsXDbXV0Ufj+CTEDlsDrj0KIGQcxICZjHnhquMbGCj1QRej0g5bOy
         t4zOQaKkkvrkcQDiQJWjZllagrfdK/r33Oar/1As7HEyWX1Bv6xQGbWjnwIyoF2WEoyd
         E8yX7PqE+Y9+AU+QXytC1We5n2b7lxwrrrEhVuchg1sap1wfPyT4Ch6teOxqWKBxdDU7
         4mHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950634; x=1798555434; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NEWOOjI86f7kSgdlNBzVfh+DH3Gt0uoz3sJy3nT+fIQ=;
        b=L95Myxk2GsB3zmgYTBaygMhnCnul7nJHdibBcK1YNB9XS7uu7hz/CNyWn64j3seP/K
         VdXNWwyPNmCnPYZVm8/aujtkv6r0s/NeoF1dWJaA20QiwkcSe1PJPrcdaUKO9AxTz/yl
         O+1oqdjVaqS6uQz06c7Q2pBnqrySqs9rVEUeoErhi+7STf6y9elblhSgI4/55BMfSNKD
         0xCdv+DX9UqomREamffHO2JsaYoASoawTwKa5LWgoPiC/Kv10+mReTgQwseGRCtw60hj
         HZIy1U4cPx4aq3NssVlwfvRwP+2YhYvtBINHCDNH4oBGun90Gy6SnkLMMbWlbabJYh7B
         O//g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950634; x=1798555434;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NEWOOjI86f7kSgdlNBzVfh+DH3Gt0uoz3sJy3nT+fIQ=;
        b=Qe0AxPq713CPOf8iWXFTbI/aaNng1zxTVY6N+gsNKb/3Lb4Nd/9+Yvbp/6ezajNXv8
         KuNaVRLxIkeeIkeMmvT10ommI6I6sypQ8N6vljDdyBG2lNfYxDr9H5LveXVdw08BG3mk
         u2hT3ntsapUsW7KRWP2f5QvgbxDdeChptHcDfi7+ef0HNMz66iVm2FM7wTXwnwShm/Lj
         SX6LdujhajVM3yrKS7LAVRqMz8wD9G4RnwyPDs89obQDInhDTXnqeY4+MCjKu9HJKDaN
         gw74h90SHjs4vb5xnD9Sa1DC2y54WSODrT8CW9rKEaEA2qy2sV2D2r/cexzIr1EKc8GX
         dxLg==
X-Gm-Message-State: AB4q+uHGavi9awl46cZtHp01WgDFk48gz86vLCWMBterNIxtqFKHMEp5
	+xO63Xq75/mKTK2q/0nma/fwVbfYvLwYohEcemP8pTiPvSBT0WBIQqzMbG1E8m6IxQCYQUgH7xV
	zBy7pEOkLDSX0TupiIPyn8Cj4dPoacNRrrngi
X-Gm-Gg: AZFdTZfl9NTgCP2H/34DUUWAiTSuGCaMkNArCtt0gjh6xsnQlol4EgSbXBqHscmDh0U
	CZWhcd+W8cvoB8UNN742nW9PeASdQj98r+Bu4NwwYdT5tlMJF50T8GyLJn6b2EHHkp+RxIf3Ldb
	smlcicpiwohz61s1pb2+UT3kvxdBnUF4yaJRWbfoR8nVerh0GSR5L/+ZSye43qIQWCMOzov0P75
	srejVOLGOe4lWQsM5nfzPHPlzwYE9AXikMzCbrYMspZ2aJzmw73dbrLHUo62gAIZYBATCxzAc/v
	mr/LwLZUQmQdwtDr60dx0Z8lvxB5chOG3WObMWOeFmlo1Mi8YLSwpukCSFCyPXs1zBR2vE+jRbh
	c7CqA6bmf0QWGH3ZevnkWcqL3pSKGMyJ1d5iuz4VpDM/9SZ/KwXky2K6ORp0Ccc3c+SYU+Exgg2
	oP893WJ2XZEH/t6g==
X-Received: by 2002:a05:6830:2e03:b0:864:acf6:4aa9 with SMTP id
 46e09a7af769-86683fe89c0mr1667343a34.5.1797950633979; Tue, 22 Dec 2026
 06:43:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Aaron Gray <aaronngray.lists@gmail.com>
Date: Tue, 22 Dec 2026 14:43:35 +0000
X-Gm-Features: Aa3M54qeeyKQCDNzuil36fh4VddbDG5wEbyplQtaO0sj5TwhINfMMNTYePfN73U
Message-ID: <CANkmNDf1y9MO9JmAjiQ46ipcNsKGvvwyoNGwnayPYvLE355bzQ@mail.gmail.com>
Subject: [IDEA] fix cve command
To: linux-kernel@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"

Linus, et.al.,

Just came across DirtyFrag and spent 20 minute checking my system
which made me thing that it would be a good idea to automate the
procedure with non local curl'able bash scripts curated for each CVE
as they are discovered that will work across all the different linii.

This would obviously require a cross distro coordinated team effort to
generate the bash scripts.

Ideally rather than a curl line a new command 'fix cve <number.' could
be created.

It might be an ideal also to be able to have this automated on a CRON
job for all safe fixes.

Given the flux we are under now with AI zerodays this could save a
awful lot of time and reduce security vulnerabilities.

Kind regards,

Aaron
-- 
Aaron Gray
https://aaronngray.org/ https://bsky.app/profile/aaronngray.bsky.social
Meta-Mathematician, Independent Open Source Software Engineer,
Computer Language Researcher and Designer, Type Theorist, Computer
Scientist, Environmentalist and Climate Science Researcher and
Disseminator.
ACM Member Number: 7317118
