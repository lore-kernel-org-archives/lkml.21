Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657475;
	b=EXpOnoWZq3bmsjgynfB3/x848IpamN9jdMbpki2Cdg3sKRCEPtSySEycig61Plfq5QIT
	 21MRohx3qpmhA6XMpc7UJOn4NAVFXxmld7LtOn7sCyqqc5ukx90COKR9wgJ+KgvCe437K
	 cLyOs44emniBBYOIXXldnBlCCS+sHZKtw6bLHDu10fdPbiQ7fCYpL/SYxGigsRWl1JSEC
	 mRkq6NTtAxEKkjNC/3nYCj9zNNN1uvet6sjvIzaDs6qfNodsHfVbagA+Xu5K7/bPAiXtd
	 vC+e8PzAJ6HRm2meZA7ELOQlheYeYkDat/g5Wi1cCb5VGkDSKyV9iI9KcFgWzCERuhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
	b=nmNvZwQK+vXGa3kBjH33PTM8cf8FqMY3c/o+zg9UDnEup/pC/sMxzk0dy6nd33VE/3Wh
	 Y4figjaFWPvFcconWDLS6aOqEK9bmzE7S2PKj0jDuce/uSv3vSheUdCIdrCSWpb//LCbY
	 1FqA7+kanqqWLGonysCuV8fB8sWCCxlerP7DHNcf/TKP12MkeLa/eKhothnXPfyNBtB1u
	 p9oKzBN7D7VXr/e9cwoYdz/KDbYhdzTGQSR9I96Y7iml5wwLNBiMzwJDcG19tlGl2FmAc
	 tn8tVAE8YDAPHY9LilDtklNrRWi1fpRhOhYDQaZtNwz5K4lrRpRlTqqDDaw1axRqybg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu3UOK0q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B153606A695
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B153606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu3UOK0q
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so5018546a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:31:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657473; cv=none;
        d=google.com; s=arc-20260327;
        b=OKt4UcaBfw48pZFtjyQINk3UABTrc/EtoZn0AKzTgnUP6l3gJfvssT2/+Go32Zc1gu
         YFlbOd404kMsYSXxOOo7wXQaK9TiU8xHTXZdblkXxy0EXp8d6UxQNbkHocdlCFN/29Tm
         dUqURUklRc8zhYyU3qDoQ2sP+VoNYWRW2oqMH+m/ZwJBD4hBYUoHVXkLiGjrk/RNZ0Fs
         NeK6Ksp7iKALg3GmPg8MtrLuFo8tdaU15O4IWF9ZMg08e0y/cZ6nkkhpjZw216B0TxUh
         A3F4QrY3FnGq9eNSRzYh0EK2fhxqq1mC5MrBRE0Pnn+fFox/rm4Kn6f5TVoIl0gRgtVe
         50SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
        fh=8zgUeIMRtGnBmJ3i+4csgWEHl/gwIJgkWO6TjVMtumE=;
        b=sA3FInfKXmi5KEncYLbsA9bCCJD0orWWK4/JRAIEbSHCxCLrhWxhKu129PdXks7qFC
         28Nl5hBrGERaC6e7KZL9oUQAN8GAwPBSZzJTfDTr6/Zik4oTXAMS+DAfJgQSCPONpKja
         xpY/RbTKqDJlEmMya6q+E3ZWhTxUamqyTRkZXQqDVVUX4B/mqyvya0ysfE2uAeLz4OlM
         Tt79OB04yMGNf/59xytGrqaXD73uKe7vA3YPjpKSHgRZGENugtTtf/ZlJULNRP5NYZ77
         aUJaaP6bVxncYfKED3+arESV86qh2wWIOOYY1N9PyZeTQZhFCaswZu2SpUjmAQm73TAa
         gKaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657473; x=1797262273; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
        b=Gu3UOK0q3xookYu2uT180H8T8TnBJ6cunxOB2Yg7zPgmS1H3V4+RIk9H/oRpmKWpXt
         ox2q2hxMWrG2uHOrLNq53Mm6ouZap1JecQOH5ZVd9xkoqJcL38ybkSrhZkO1olB9+t41
         miTG6bb032EHxB8/FmF9pwi5J3k4DVlX44lwLzH1QKu67vOd68vyqbLOKmb16UROgQiZ
         xSpVpyqeZ9+bhrzkn0PD9DWTSs/bcFDVL1TPpXIoUQFqIcP9z14EeeS5VWj0DiNjVpDP
         hnNbuwf2YHGQxwO7c+Dc21VWiqerDS0qzyVQNna/ptJsyRLgsYA+rAfEa/+XtpiStr+f
         rRvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657473; x=1797262273;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
        b=GfFmPq7AZfBcyumJ+PY4d42Ltzzy/4dk7enCgcJGcaRu6IgNlVxoRh8428E5U5R3jc
         +0Tk/M45W8eOnyqDvR2P4kKQJWsmphTrLkZ7iCMlSpx1HyU4GSwNENlJV365Y+iTWrIL
         Z040hGggHYSo0oAur8fKzVHIqQK0/kQz49HW6gINNRkpjWet4inr+1T/dnzbvMzeyp8H
         xNEuh8Gr1EhCi84FdbzkZd2zCx2D27k9bVJoZoi82P9VRywtzMo3gx3Pny7Qh4JZywqZ
         euwISroZMV4IbbmSC+Az0TpZh8Vll6j9ZQKoQ4xtvO9O7I/YKz+u8iYr+fdKHgCd++EC
         vvrQ==
X-Forwarded-Encrypted: i=1; AL+hErGA3x6YA5a3+zqLDg0QZOEuPm37muLU22sicVRz3lPmE5DPugwQHQKj+pN4Gmy4xNWIt1oiKqZIAggfxu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtZ9hENkYRblih4G6f5SuXdeuKgWOAa8mbVW3Cz0f0IGiT5mpr
	//A+kqMWNkiLxQUPtRrz1c9R7mDdo1kFTCMRpy6f/vBdW9j+gySkZ/EAAAi7bWpxK2iqAWBaTFV
	ovTg5by31wo21mphHClxJJx4ZhiNab5g=
X-Gm-Gg: AZFdTZeqUz/N/tI4NBiXfzRaGrVAa6IZgsdnf4f8CzFx6pBvx5AuACMvv4iwo5nlQjm
	1kXH1aFRQDD28koR3RMv6+kKwskfCaGk4/hW1mwJGgyOnRkO62eiF3OAdZ4jU0NPdBkhiHztBRe
	Pb4XRMzIlvzO2yxABjGe2NzJdU/eNe1OBslQoSzfgUcK998Z3a+VoU89+zVSTrvyk2JRFeLTXVK
	k4kgyXco+A/PGQTp5Nlgc/axBsKPQMng3vXv9g5MsMkfukRgfZWdSS+qNMiESpsk6a4z71dzadP
	axtFnkZqhWAnxVzv1VK4OhfIQR5i2hi6jrgEymYzR97i9lNb/EwBviLzVjkIuA02x5XODoADjom
	jzgrWOWJzl6ltLDhKnKvfRM5tHxNk1cPL2ojrxb2OXuRpN+fE+H1rq2KwQHJ0HUKwyQlYelJgwe
	8AIZV6UqPpEBrOrZOjRvpftVXVu6xsxqnbFeiEE0FpKznstG3t4A==
X-Received: by 2002:a05:6402:2713:b0:6b8:7e86:3e90 with SMTP id
 4fb4d7f45d1cf-6bcc2254933mr6524952a12.38.1796657472425; Mon, 07 Dec 2026
 07:31:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
In-Reply-To: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
From: =?UTF-8?B?7J207ISx7ZiE?= <ihopenre@gmail.com>
Date: Mon, 7 Dec 2026 22:31:00 +0700
X-Gm-Features: Aa3M54rZe2OWJsGpute8yxiYytYpZgr6cnnAbDg1OEfj-8PjPZFHYP1VSFUuFAA
Message-ID: <CANTrAmxg9CGpJMB3pmEPvYvtUSF6kqkSQGdFxbzsLbhTGFSU9A@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] landlock: serialize TSYNC without exec_update_lock
To: brauner@kernel.org
Cc: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	torvalds@linux-foundation.org, stable@vger.kernel.org, mic@digikod.net, 
	gnoack@google.com, oleg@redhat.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Christian,

I applied v2 on top of mainline 20eef29b7c84 (tsync.c and tsync_test.c
are identical to your base there) and ran my original reproducer again
(x86_64, KASAN, 2 CPUs under QEMU/KVM). A uid 1000 process calls
landlock_restrict_self(TSYNC) while a sibling sits on the parent side of
vfork(), and root reads its /proc files during the wait.

Unpatched, /proc/<pid>/stat, io and syscall block in
down_read_killable() until the vfork child exits. With v2 they return
right away while TSYNC is still waiting, landlock_restrict_self()
returns 0 once the vfork child exits, and there are no KASAN or WARN
splats:

[poc] while TSYNC waits:
[poc] read /proc/143/stat: returned (exit 0)
[poc] read /proc/143/io: returned (exit 0)
[poc] read /proc/143/syscall: returned (exit 0)
[poc] read /proc/143/status: returned (exit 0)
[poc] read /proc/143/cmdline: returned (exit 0)
[poc] landlock_restrict_self returned 0 (ok)

tsync_test passes 13/13 including the new sibling_in_vfork, and the
Landlock KUnit suites pass as well.

Tested-by: Lee Seong Hyeon <ihopenre@gmail.com>

Thanks,
Lee Seong Hyeon
