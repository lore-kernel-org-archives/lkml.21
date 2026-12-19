Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797697411;
	b=GIsp0PwMKsHNGyAI0jzXflDA5c5q4tqRuDee1rR8Yeo3RkXf+5xJGz0vujNlqbstMuXZ
	 UcG9/+uoAv8Ua+F+oXZv8glmdUlwvP653UNKHZGMoggbJu8YobA3EREhPGKkN+t+sZJdm
	 vcOuSC92WgS+ATMZUhh1d86jz9QH+aZJQW9SE44R3ZvSrUWdjGWmALOlGr3c0P1zaMdHY
	 3lxNLsd+htUjvlnpcRNeUjCxgZzgAMRfgcCuxRkZpln5+FYUqCywFvNTaauiNaR3b46hQ
	 7SKehwsioO8mI83G5yc9sFijiFbrEMACV3awLVhl9hNUAEaOhQhVBaR+1ljBKg+UhWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
	b=XIcJ1EyzRAYN6M0Yh84YMg53b7+/jSZiB5FnOBi54XCMGgKLms2ZRm/phTW9h56Ieq6Z
	 bqLUO0laHpQvhpnUYO0kb0hulKebx/uv4Re97E5dGR0z25OsJUFHUkYCncGoWpQuMywM8
	 1fYLn/tlfOGRCEYe6UBprLFMtUwgu8XtWitzj0C2xyXHe+1VJvw5awS/l5kXbSI200UMU
	 CyFSWqRPjLw0ZkLPhhEoIbgUPMspXUA0jviUfcpMrjvhHkPtvK7oQM+wCFO2tzSnNfxJx
	 59Pb3XR5zQ0scCtM1e30EeAYj4X+aw+gklBNjTU2RtfDzrFDmqLeqHotSJsiHi7QiGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANyUBZm;
	arc=fail smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D30606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D30606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANyUBZm
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-5102fa0e0ddso968738fac.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:23:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797697410; cv=none;
        d=google.com; s=arc-20260327;
        b=iXRiekMzVLiMGORO2mmBzEDqaCF3odsvfYY0/NyaYyykrWp7cxmiMQd7gz0NFO15xk
         TmMgj+sBsSFgNaIbtLCsyfJV3cDXleGU7g8qPkiX/SC2t6EBpOnFJPLaC9rW7Q9UB1VM
         +5DULj3tzfqBVOVaQoCQWBCNT2CNRQGvE0MDnqSBLJrfxZYcq3ricYFx8lof7KCzVEpm
         E2+TKbeu0ErGh5FmGmbAC26uE7RbkqSeH21W3+mYrdSl3eH5JuLy/0VOnNfTQefpeMM5
         SvYejv/gm1YBko8jufKKuDeR0l8Lq3CPkPYXWB4sD7KI+5G+ISkCs4jWCkX61oyHGpFo
         EoTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        fh=nrPT8RrP7RzBwf7UldMjvW8+67dOxa6EoX4gteRwDGk=;
        b=ERSGYoViYcE0YTFN7HdKk6E69iWNF+stSL+9v275MnU+mQYBsKfXRDgkp8az8SAGZk
         U8nGQvBwzXxq4jWIDWCEkS8QUMR/yNPj7/5YfK2bhWb0iN4AvQIox79MrFyGJt4DQkeK
         dYIroey+WQcr5BKUvANggR9IRGN8gzg0ZX2GJoALqKz99NeAvCZHlBgryX+n6ho/0RuW
         b0/QmmJOg2PGP9ghb7Oj26vvgka5/39+AvW8TyER+3K1WLDP2XSsQoDG+sch50i5Iv3Y
         aDDZ9BiCuNmqNBwSAAznGoIUkITr//YyMfFAPFGy8zFs7nXbApK6Z4csP9abqKSuiwHg
         AFzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697410; x=1798302210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        b=hANyUBZmBxG1zl0XGFMnilWGgobfzWJWM0bYq5VtS6d8J+4GASZISLBIm5Fhd3/ivB
         gSJHcvulaeF46YNilAkqC8CjDph8sC/W7Zu9h/xZ9EPJeZVyV0ZFHi0IBYQB/KhJGrw0
         +d8sr/+GW4fKwHYCpljVB+IjX54gegYN3A/u0I8T5G8JwNJ8TKxRAZ382L54+zDYILO7
         ti4xg3fuChorfPaKwKNEiJCv30HVsszeW9ARyJgfKQOIs+mDKjOXdJUXtqNIpBI/kKDu
         eLhdX2eKnTJtJ0ilg6g01LtSuwO01deG5/rBKEv46HKPGx9fmS6BQ+o1K5PR3oV2uzwP
         51vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697410; x=1798302210;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        b=tQEXQlnaTdAsf+Vs+7GW0zbhrWAtdt5W8yCErXV7fQpzpOE3SnoS1sGm3usLC3swLa
         967s2Fbx9hCtmj+4nkI2q2XWJVZLvRpau6jdHQyd3GTPwsAXkOYvCF+xTk/5ecgFO2sN
         lksdyOCV14BD582zVeOncX0daVhC+x94ODqMoX2aDqcGunV1rs6b9GcXbhGMR5urSVUS
         jWKASAwjMzFW3zZ2OqnPPsm7N3qaHqZzIeVsRJijNXj9w0UZnCZhXfEngzTPVu7HviZK
         adR3+NBJUk9C/tbBV39yzC5Ws3fMDjNOtHzepzRrO/GXn6mmJ/FOdTNYEZnhw8Ic6CNj
         gYKQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ0y8Numt5JDK1gCzXqFYr7gOchYG0BYvdIhIn56QQCLJjJCk8ydGKxq5ldHx596wbKJ3SoOl1L+jMM2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuRVwlTsv0XAZKH1Y10mKVwe+s5f83rD/cutAOjf8TYJPaiRel
	bhbmcfSwZO7iu8dalWlfGZtBSmewtOsgnCi9BAjoaSqGWGMvpe4m9ySFb0LMBJBNz+d1WvQg+4a
	m5eL8XnNYF1ApN3UVtaF/mmyXZYh3Mw0=
X-Gm-Gg: AZFdTZflPhkqxAVzOic8OFXiS9tyvB+HJ4k6vK1Ib6D90F3RlEsVR+QXQVK76jXBFL3
	2GZ5XGU0GJshSy7uvjb6Q5DTWzFBRTqGq0NDG77UoQxcU+ImWE9x9LlxeunwxFiQnPEAC70+8ke
	CMfJzedmd1p/yu1Z8/gQl31rx5FIXUHxkQXmUeDCFFbGxntje62Go6uuKrDf6ES6M06wcy2phJD
	sZv9TgFiizzBgEOyydZnQ7cvgHWM2sKAZo2iCULmJfv1zkkgOEWtwASvWwFjCaUBxV/+N7l0wow
	KFR3oG+RqoqQJJYTUvbeTyv7AVCWxDqUtJ3Q9B6N32wLIeIH2YBXIBJXCzzv6kff7w8j3hNxIwM
	q944/IUbplp1Fax24fafQ9foZ4DnWbWS1NlyzKhYja0knRJOsPxNHpDH4U6RTFYal0wwdN/ak4g
	Dk5V6tTo8klq0a3YPMTRJn4jWf3wnKtJMNdxX9tBQ4tu6L/nEIdALniLdp5Z82B5YoelPQuBYzp
	7tzAsxaQSccgAaapoBpw0RgnrzqFtDMA+P1vmRu7cJd9cg=
X-Received: by 2002:a05:6808:238a:b0:574:54c:4dfb with SMTP id
 5614622812f47-5854195b2bamr1828909b6e.15.1797697409810; Sat, 19 Dec 2026
 08:23:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com> <20261213140538.d235cdb9ec748da8@gmail.com>
 <ax6yivwZA0cTIWIc@fedora-laptop>
In-Reply-To: <ax6yivwZA0cTIWIc@fedora-laptop>
From: Ming Lei <tom.leiming@gmail.com>
Date: Sat, 19 Dec 2026 17:23:17 +0100
X-Gm-Features: Aa3M54puMT-F0m9uJghF1-V8YlEuGn3vPvRtk_EX586k7vQ0Y5a_T6UiqcDtOSI
Message-ID: <CACVXFVNjK8xeDHQtm-Eo4LpP2ZUpf7z1oRjkfkx-c+VtAnuz0g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-block@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 3:58=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wr=
ote:
>
> On Sun, Dec 13, 2026 at 09:05:38AM -0500, Peter Graham wrote:
> > With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
> > pages match a registered shmem buffer still returns
> > UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
> > buffer index and offset in iod->addr with the server's buffer address,
> > while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
> > The server decodes a bogus buffer index: kublk fails the write with
> > -EINVAL when the index is invalid, or if the bogus index hits a
> > registered buffer, the server silently writes wrong data from that
> > buffer.
> >
> > Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
> > ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
> > writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
> > UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
> > Documentation/block/ublk.rst.
> >
> > Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Ming Lei <tom.leiming@gmail.com>
> > Assisted-by: Gemini:gemini-4-neon
> > Signed-off-by: Peter Graham <petegeeg@gmail.com>
> > ---
> > v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev(=
)
> > instead of skipping it in ublk_dispatch_req(), note silent wrong-data
> > corruption when a bogus index hits a registered buffer, and document in
> > Documentation/block/ublk.rst.
>
> Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Hi Jens,

Any chance to merge these two patches?


Thanks,
Ming Lei
