Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796374809;
	b=l78k/kYqF8oV+Ufy0MASQ8wYcDp4RhvRaC9snWwfQfSsd9hdxvmdPXJlUHIrrkYLgaEv
	 EDU6hEl4vi86zjc/TZROy6HqPcDhK5fi5TtLJKQN8O9ANWKeisSbgMecHnN+krXX75iMZ
	 IYhPY8M3EYBUj6P8TlK6cb23eYzW5WSuTgHiaRw/pmAquDjns62xDPrOKFammRSIXQeT+
	 zktlNNiANMHtX+X9yTH0Rf+KKw+0p0FYiUC515uRuRLzdndYDsV1r8hi0qZYLnz2CMMnq
	 93K8SFOeSvtURtdqqcrMK2Q9Do0arWdYfyH9EVfHxiyGqAYMC5PKhzHQCutNMUzORiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=9ycwxacshsyk+Leh5BblNfEGM2TkCcuYU2ACLIhzW14=;
	b=dWDtBIge7RG7oU68p3r3W9Ipud/aNJCP0CHwMX77nLKQjiUaYYgxgfGvvi2Z9I47X6vA
	 HegYEDAPnWbX3HPHIyMAzQCDRJa7k1JtTyTJNnD6hzHms/Uwy6lJL59quuPCKlTAYQUVN
	 ewfk/HcxU4fcR4uIDdRO3N42yjhh9ALEThLkLv7Rk1r5zScWmtj70Q5//JJkDefkfuflJ
	 fMGxhK6ra3rw7L4z7IgbeC3XrroytrotXUFdA+Wa2rumCg/iD1eOs+fZjaBZGgHxRynmz
	 kq/a0itfEhmoWbJkEe9ZGPnxjep5bmC9jggRYqygygvgwNl9lJD7PLk8fNsaBC6XW+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Ci/H6mA7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290E0606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290E0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ci/H6mA7
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso6615e87.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:00:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796374807; cv=none;
        d=google.com; s=arc-20260327;
        b=qyuN5hb22UE0nkaIE+Ql295OkG3K6GP0++598W4dA0ci2ORmQY3k9H4NSC+P4kJkMu
         l8xyKkr+aSmnXqJ6eNrXy8xcf7f79oWrxMORk5LRMU2XL35QvDwkVrNFD9mthSP1U/3h
         USmPJZAlnoWs3ECPzplgaCQ/T4tbzHoomDxCUP5+HTlOMrpobtxAUftXeNOnY5aBJox2
         D0BvUjnuXGLz6PT7B4ZvDVeSFOpKmsCeS4IBg5Txs2swiPhdpQ62n/9dH2m+gVK4yT9x
         LXpRQdff0hqGADgI0WXS4Eh43BWboE5j4q1fTPVSoLxLzWpdPgtp8HkO+4MmNo+eOZkz
         jdNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9ycwxacshsyk+Leh5BblNfEGM2TkCcuYU2ACLIhzW14=;
        fh=iPz0E8G4QVCuOLTRpqIjEBg6AitZ89992ZkalFUVaHk=;
        b=s8Tw8oYsq4Wn7yBfaPeoAQOkFbBckF3n6GjjeJjhlGk9DFcR71naeZuWwJojcjOlhs
         ROIzme0e5Zcjtp2pw2hmJMGSBdoTezLnwJugASdugxQ6Xe0pqOYffSpc6znKsNECJ8o3
         B8xO+NLaZgXOeRz2P0zYVhpHKLabs/OVOZ/nCf6c75PkkYwYqwu2UeDSSzmaXyCoyAih
         4bk933OAG8VkAZnXywxRt2bkM2AznAY0MFfJWXKQkvcCwPU7j0rriH7n4Mx4KKhKmTkC
         b+7U/Ub4M8nIulsr2xnNuzqTdr+Ub2NxNrtXucwyAUeyy+GVs73cvbmg6gYUDdiJkHez
         CvPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796374807; x=1796979607; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ycwxacshsyk+Leh5BblNfEGM2TkCcuYU2ACLIhzW14=;
        b=Ci/H6mA7N/cCLzrYp9MAs7OuT+VcAlqwhdr8IY96xww9RsgGGC3NjcEEChFxJOvDMa
         lhQifJ5yv010N67LBtuyL96dO6uycyfNaAvl9ieZpBDvhrNQ3jnNZtmIWSOLp/z4wD7+
         IetDm3YtykE+UIWS8ZR+FreorlXwHxOMzWkV6GRNSisGAb9yIvxeQKfg95s+96Oe0ny7
         +hxce9GMlBVwb5Iu3t9+kdHdCZ95SSCry7eAMPVFgSJDgdzQafKnlRlSVmBYeTvLHlqh
         NMYNiJRB+6XZEV2RtUXT9+D8VY2Ejul+/15khXMBCymNr+Qu7Nu53sX5NBs192tfGh++
         aPTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374807; x=1796979607;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9ycwxacshsyk+Leh5BblNfEGM2TkCcuYU2ACLIhzW14=;
        b=zmf8lMpbP18hpWMZvhnRKBYqGBJnLCYdVb7/bmWySEgu+WAf4un12KAW9+mtVowXwX
         pcmwbgntR6mQWUWSjYY8iBfvFV8KoC6qp7ofTIyrRCCM7jTxo55f9iyTjBFLi8IhW8Bf
         YaEqdKiuZfwzrQ/9410c/enn2v1ezEPc/XUbc6SCQYn3DgdgZpeWcOmT1yYFB9W1CjEm
         teBZjpDX5ikISgHfA7ZyQ6/6RtRIPSvcTUsKrt4MHqEkHW2yJS5Kvy7ruWFjTWTb4isd
         zzUo+owSzBYs2zNVruT/RlIs3wTpzl3jk5eVotij1O6fg001Ts0U5YmoM5jZqjkUdHpx
         MJ+w==
X-Gm-Message-State: APuU4Z9sy16jXNxr3d1rKovCJrkitmkHSN2+eWRNk4aku6OlJ3Rl0QXV
	Vf0plZyGgkdI4TjCjD9Fzb0izT6Kd6vmy0QjNblbszj0UqoyXr+Kichq29/VEzMiDGIvZ9dK6Bx
	e1lY0P2P8xczq6yJnXEiLfbXLzCG7ys6MOYBQKtNV
X-Gm-Gg: AZFdTZc7yYvVBbYtCKILRCqypf9qE6X48dNhfsbQDVHpZ+Lsxea6V1L3pPRL3wVfMWx
	wJg8XCxv5olFEwcEE3qbdTaF2eOiq2BqO5OC4uQ2A++5yWoNTvuCiQUMLRgWrwF+5F+OEdTpQIt
	Q9/WEOvN4OQXUfYofJ47FTTNdns7z53Iqhhm5cqZlLh/SmRJDfeHAYvpQpWQqwNE2mozEolv3ou
	TmmIKr1cjk5Jv7AxtlNS9xUAMdAFcVIaU/du5tEKIFcUFVYyQoAfIAo/kPj0at3g26RQbD0JKAX
	Bmg6tUeEH7wwItIFTvJXJnvAHZ5W5M3mPiCqXyCAup5F+FarfNiUWD69O/0gdREeoOo+l7GbfWd
	w23Qs9Lnj3IT4OsuDKsxPpaMgNfufzvX7P1zGs+hHHDBu6dv0VzIinsEwRjWZgifVMG65/bXThn
	mtH/rGdihr09l1GjZ5GLwEec2qJjyUyy1R8MjDypz7k1gMra4D
X-Received: by 2002:a05:6512:3d0e:b0:5c3:8558:3081 with SMTP id
 2adb3069b0e04-5c385583645mr34246e87.28.1796374806920; Fri, 04 Dec 2026
 01:00:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261102095003.2940560-1-fuad.tabba@linux.dev>
In-Reply-To: <20261102095003.2940560-1-fuad.tabba@linux.dev>
From: Fuad Tabba <tabba@google.com>
Date: Fri, 4 Dec 2026 08:59:30 +0000
X-Gm-Features: Aa3M54rin5AhQkwdAeKaKnbxXvr_puI-_gCy-_hPm-pcNcLgr8Giqnqf4txwLMk
Message-ID: <CA+EHjTzecqTPLYbJk=+OJg24zC6fDOeommawGeTeGGBuYtO-gQ@mail.gmail.com>
Subject: Re: [PATCH] selftests: breakpoints: Ignore breakpoint_test_arm64
To: shuah@kernel.org, linux-kselftest@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Shuah,

On Mon, 02 Nov 2026 09:50:03 +0000, Fuad Tabba <fuad.tabba@linux.dev> wrote:
> The arm64 build target was added without a matching .gitignore entry,
> so a build leaves breakpoint_test_arm64 showing up as untracked.

Gentle ping on this one. Could you take a look when you get a chance?

Cheers,
/fuad
