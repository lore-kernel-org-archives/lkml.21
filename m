Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798043541;
	b=X02PHD05DFDC1lrvEqoZbmbFomxJOgB3NRSRpludmkk6ByjdxOnWyXXTrhk1U80j7fCw
	 crKVbWoVCLgcCJL/hMyiegJTXg8QdoVoiDWNAhAVMRoNi5zkwA9G38J70MZM8nWmhW38R
	 amGB4vytHycafPHr4xvBMHTpkhUloeXDXAFQUkXb6tZGF1Gb0/d0tnXh5mpqVpeW92g+3
	 ulMX95XBYXpcOp2o+YQYlFytwrYvZzV5BFKIyj6rTio8L11Yu5YR6RCy08HGE363luya+
	 yZjHegp0hfKJZiBorrd6MvGEGyZK4+rasIXvRJaAiKAnh8XikTgIovvcx2fIUESpNlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D/5VHr4izHRqiTBFRK58x4UTpFMd/jKBHR/kHos7Z68=;
	b=emGws+LaL4gxZZE2yKjguzLmVPozPTZzOwmmQaPHSrG967lV4UBPZ+PtCKDXRfPb2DzA
	 dATuW0Xdr8MaqX1rJ7RcaU2yNe0AHMwEFJnbh58NdWqXtdPTdIdd2fLUbdaA0r+2qloF2
	 ljX40d7jIRJiY8Bhfr8yNBR80b3KfRhjwnqXrEug4Y9PXj9w+fo3Pjs2oT230pF8/SmV1
	 6Rm+/LSO1ng7p3SYgO0CEV4ehQPlstZ4Kq7y82zfn/8FGlKShjzNJyy9krXWQ7aVwx5h7
	 ljJvZXHKJvCe9gQXCcc6yHa+jSCcUnjACjk7Cliy0DDDYLblwUgjJJOl2cwSouHEICg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+fKNgc5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031CE606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 031CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+fKNgc5
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8f37c79b2so20933937b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:32:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798043540; cv=none;
        d=google.com; s=arc-20260327;
        b=q7rWO1BhWv9Nmgea7FJXAe8f4rxjJgCEXjN5rJqs3WbFz+XJY2cUeajFfleEj3s9yv
         6HNvmdZWiyhrJJxMnk+/XPTlS1wFcu3KstWJOoDQS4HBOTKJ/lPllXVLsnyr96ycVRHW
         bGDyLIbPt4dLmTZb98UOi7i63EX6aLnE2E3iISkFUiE8OPnJBzLh+zTlWnrLbkTGmPGs
         1bl2TaIu9Kw7pLk3FDXDTEtyGBKoIVvPSgMAELZvMqxkTt4SyW6tR3no6d03anVs9dFx
         whUQO4ALo6QbiynSKg0tRoZ+s1NGRCi/ntYMfTCJ1jCEYR/BP9R2w/Ws/aEZar+OO40p
         7sEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D/5VHr4izHRqiTBFRK58x4UTpFMd/jKBHR/kHos7Z68=;
        fh=eYv5f7nBcdWA7KcTxs3we/WlK+EK6KVCj2aW+PldCCQ=;
        b=UpVXfz75ALKhuArB5TrFnnBe0Ov0RnBWTcAJDvuscVMju3sYdRAsIvoAzdZYOidBfY
         2Kj+qdCJEnSoA8eioiKrTZuDBGLQjpVjC483XkIPgkNPk3vtBn4C8TazBMkAqXikzFBy
         aSHnCm8n3itVZuP4oRhS74SZq5IOhOeoRbPNfbJosRjMUoZPcqiWbLM/+CEOQU2zrgT8
         pu1XIjfaV16Ddovup6K9SG9RUg/ksS7NHbLUOFY4dRd6Ok2k/SAE+oFAWjzcNOoN1ATT
         0Kp09ghUDp7cbtDWbOtqHEZF6hYgyISGr6j17rlhdTdxoToUbDl/13iA8miwzdd3RIqw
         yezQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043540; x=1798648340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D/5VHr4izHRqiTBFRK58x4UTpFMd/jKBHR/kHos7Z68=;
        b=v+fKNgc5lWtJFHAQmDBfwNS1VY0+ZNwiqLz8FN8fQkIk0C0eYfgdNZ1gBieauAjZF1
         T8nw8XSiYz9cGKO6f13/fEyshXeA4oINPiQ7/PoWQEDjPgP6B+hWMfWKGt0n0EK58gAV
         ejWkOSilyXBnsF8g5a9tFMHFZXklhXjpyzxIOBruCe8iSrhKZzOAp9k48HdzfHRoIBNf
         MAvFelTU9z/2tZkhZ6DaUXJmNXsT6nba8GPJ4wUOKP4FeM+qGZdUpNBxYlteP2fouAZU
         BDq6ScAopIrsfgVn/Jx8KwrQh+vlmh+7R5SvlY1/zvbmQTTNh9MBytYnGg73OA3YnJjs
         O9ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043540; x=1798648340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D/5VHr4izHRqiTBFRK58x4UTpFMd/jKBHR/kHos7Z68=;
        b=v8RedOthap3Ktldmvcwlz9YLtMjj3/8reXqHJDD7eIb11SCq3KYdUThr/LYLAmW+cy
         /vD3k8ld2uccbG482Ymzf1aFL8LdZ77tHerfyXphN2MzUijMx8CY6gqvoijREilXTQXw
         g8HkPRQHnUq0Njw2EGFrS1u+pA7Dcsr8Zelz4tKUQX1iKmqhR9foq1c96V8tJ1qEGuys
         PCpk/9yJwqP3KpAkjkl+oQIwvTTqMrA32k+DiadPM3jHd2+fRgYFsAPJCTc5tldvmTHb
         y4K4pJNfa+qUT+q5W3iyDM3yybFwSLSdm5YlBmlT+B6yE0S0WEF3E1nEMLLkmU/dCSVM
         6Ozw==
X-Forwarded-Encrypted: i=1; AL+hErGSNudJpD4lPK8bclSwuk2b/BYyYGVYa3GfzTL314N5+ON8uXobhB0BUFzUC2eTcMn5KCVCLJdfGXNFDQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0vJIXMs8+q3qsAhllki/MRlltmYCuuB0E1II8urzBdUv9ummp
	kwYN3oNNFLdy0aX4BRQ9uQGcqwbLsxcn804U+plLpwD1kysjMrO6ywNRqIUAsUXFonzRpRy5GUm
	AN+//b3yS7Ziac3ozckQJA7XuULQFUSs=
X-Gm-Gg: AZFdTZenELiR2acHKPLwxxY+1D/FyZ3Ig2jmwdLpHmk9Fnfrz0ptksEFS8I7bHz2ZHG
	7DM1rgCjPxYypLmui4jT6dq0BEjY3fFJYTPxFPkOaK834sASJwG8V/SiOTEeYtCK19bWpHXkp/c
	JEM7ljtIQUJepDQsFMwirPCZSzy/ySMwJ9IpgkQaKIM39S53dEQAcPd6x3emMQtDEO3+21GBWaA
	aJzWP1aqUutr0jlxvuyo0hNl0hNRSyKYWlVOBMkAehrbdZzgnv0catjbQwszViH7Ku4LcVlH3nP
	a2UjNXLpyteKpeI2Bq7fMCWXd1rC4V4Qs6+VoxWuVKiHKcP8xZ0qmbW/J6FD1IWGkK+EGDhC5GH
	Nb8E4T/wnAKE7f091Wi6c0CvUS+umvC5KFRQCKk/xJA5lCov80ghIe+q0zZCASAxRXw5c4vIcYK
	cgnIQ=
X-Received: by 2002:a05:690c:450e:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b911a78552mr25678557b3.29.1798043539935; Wed, 23 Dec 2026
 08:32:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179790647555.33736.13837188157915614869@gmail.com>
 <179802600280.3646083.1912140611308737449.b4-review@b4> <CAOhL8pZjPQ1Pq8xSnGOYuH67aHo2ODwNsOBXdMVgYvcbvYtskg@mail.gmail.com>
 <896628182.2064896.1798042031581@kpc.webmail.kpnmail.nl>
In-Reply-To: <896628182.2064896.1798042031581@kpc.webmail.kpnmail.nl>
From: =?UTF-8?B?5LiB5rOw5qOL?= <yinshibai114@gmail.com>
Date: Thu, 24 Dec 2026 00:32:04 +0800
X-Gm-Features: Aa3M54pwn7O7XFf2YcdvFb1H475dcjebexubWimYuEQ-ynxZ21UJu5FtIfCqUg0
Message-ID: <CAOhL8pYXekE4=h32FkqR8dzdQimTXu+GNh2JZM6AudGUaQiwQg@mail.gmail.com>
Subject: Re: [PATCH v2] selftests/run_kselftest.sh: Report failures for
 missing collections
To: Jori Koolstra <jkoolstra@xs4all.nl>
Cc: Shuah Khan <shuah@kernel.org>, Hangbin Liu <hangbin.liu@linux.dev>, 
	Brendan Jackman <brendan.jackman@linux.dev>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jori,

Sounds good, I'll drop this patch.

On Wed, Dec 23, 2026, Jori Koolstra wrote:
> Is there a reason you're interested in run_kselftest.sh specifically?

Nothing specific -- I'm new to kernel contributions and started looking
at KUnit and kselftest because they are easy to build and run locally in
a small VM/container without needing special hardware. I happened to
read through the runner scripts while getting familiar with the setup.

Thanks again for the feedback, and happy holidays!

Best,
Taiqi

On Thu, Dec 24, 2026 at 12:07=E2=80=AFAM Jori Koolstra <jkoolstra@xs4all.nl=
> wrote:
>
> Hi Taiqi,
>
> > Op 23-12-2026 16:17 CET schreef =E4=B8=81=E6=B3=B0=E6=A3=8B <yinshibai1=
14@gmail.com>:
> >
> > Fair point -- I spotted this by inspecting run_kselftest.sh alongside
> > runner.sh (which already checks for missing test files) rather than
> > hitting it in a real deployment.
> >
>
> Then I would suggest dropping it for now, until this happens for someone
> for real.
>
> > If maintainers feel this case is too unlikely to warrant the extra
> > logic in run_kselftest.sh, I'm happy to drop the patch.
> >
>
> Is there a reason you're interested in run_kselftest.sh specifically?
>
> Best,
> Jori.
