Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798327859;
	b=XdJCHyGzrkCFTzBi5bG9oo6eBpBuok8paMQzZphNhLgpJiCCA0G3InSgscbM6zBzGqtU
	 6tt4LLYkTtW/2bfwU+vFkUi22z/YA85qJm+eJvtjsUdBhGrCwim9zhENP0y94Ou2vmAvq
	 1Ck/jN/f/mBrHP/FuP/R2rs6RUyHqVfrScFe3Ei2z/mM0aYZ/1jkIM3ZkdVZ0fwldSkO2
	 IVV+1PLDN/OLgAaFFH88l3bCcxefxRwhb4MGZz6bIhPR3+BXlqv/j4iRquwpAWuL4Cn7E
	 XhILUwKtjDlPKhb1ebCK7fx4NksUArEgNSVxwv1ySE4nmALX6gr33c1PFoLhxz4WkbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CJZjy/26sJqFzkXRewi0N0R2OA1LbLel/zhRDFXmYWE=;
	b=SzMj80FzpU5txNi1RFJpr8KfMjQm2rxOe0VcxiM2rLO2i8M3aROB9hFP428fj7BwI2KH
	 URkSQfW2JPVDMa5dySkyu7t3nM+hsdCYH0CwSjwdK2qlYiRIanVwFHJaKriN9FHRs5Gu/
	 7/K6W3+oecYSjBjLlCW/J+EmvkwV0hHGC3eZYy5QzLGLkDHvWbkUAxcK26Ou0QAKbYEve
	 rLowcCOZNw6qApEVBGaSxhMjJQLlMW4iJTG/69oa7SKnTXkii7xYHqJZ4x93RtuD6CBJ2
	 kyGgrM7tDhKrupZh1UbFZp6aG0786Th3EUyVk1xnUM9LQ2BAtQXSpapuNdIR2zKxRjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jh3Bo6Bc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BA7606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22BA7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jh3Bo6Bc
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b7d25a7276so31721977b3.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:30:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798327857; cv=none;
        d=google.com; s=arc-20260327;
        b=QJwJUkB1kwz2hP2sQ5FL2jM+aDwi9YshIgu28uz65+JiMbhRWh8n5iyZ3unaS2+BjS
         NNCWjC+V9hZIIndDHlRa4vdXcScZoFEG1Kra62OUcGD46UQTpMnp9lGm9kpniueMNnyc
         YWgpJx4mCWw2kY9Q0t/txBoZj7y6WAh1N5fEIOf1TrUjZgY5w9qPEWQPA8hEQ2jo8NcZ
         Tzryg9diBwm+YRlGnYVkqMjruWZc7O9ero7X4x0BVtiwzsQiq29VkCAlg77uF8QkPqCP
         B2gFkgPMWeUjOLXFSztHE8BUsa+7cog1ow0RuAaBWff5BqVWbsmJDUkaSbwqd2zKJ8Mo
         5CRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CJZjy/26sJqFzkXRewi0N0R2OA1LbLel/zhRDFXmYWE=;
        fh=jIKkubYa9lyQZTIcHw9WuqupNeID0UH1rXRqoRFnwJY=;
        b=SUuKbfqnQ+5TLIrwnlo8aC9zOBFiGm8JxieYKOt+LfWfirnsPnFXRK3sgYYvpMZR+F
         t9HzHxFvfOBcjOuFs2zhoYS3xJPfumLRuyTlBSQzy/yuFdU8g3I2k9raVjkXhG0j+zzI
         rBVHfWvGRmt7SA09qoCRazxpbxR2d8cUl0Cexp1BDRTN+OVm3pnqem8ojCbAVjHCWWqi
         6rpntgMvxJI9yyVhgpXvD18k6LDUvp6NgywYJjku/L6uQwfmVMIR6ImDjWHlxEA8eQzF
         dn/cZb7GbljdDnDHJfM0/1hLhB3m5bfStJby5Q46YfsRKIDPFqK8rQl/bGgCpFl7wvof
         cVNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798327857; x=1798932657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CJZjy/26sJqFzkXRewi0N0R2OA1LbLel/zhRDFXmYWE=;
        b=Jh3Bo6BcBRdBnCGIiEK9VHjYUXbbGLodglgQ3ZzO3/QqvxI6otNXHAg944r1taK+po
         pQ7Ddg+Wvgy2pnR7sRN/CxWYMEcyWYFjwR/fgu4TVkiUbdkl/GvNqY3h4F+YTYHlq1RA
         0qQHa+PHuO1WerjrD2+38xOor5NW2LcI4hUchfZRoAyWSoOB6Zl+Z2yAe+WcHqgJsLeV
         O/JE/fg404wzvCCF91P/f9P3NOJxj+ZdIILZox/g7aeJsyOnbbi1Na8Ppd9Jxhlr6uf8
         KH360jw7jfiiRwTEvn6gO3MU4fUD/ZWNO1c2/+Uga+YjA4yur80oU89pRbDNQN97pIAZ
         N5qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798327857; x=1798932657;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJZjy/26sJqFzkXRewi0N0R2OA1LbLel/zhRDFXmYWE=;
        b=U9Exk7asgl5WSalijpTrRzDejA27xEYkT7AhRUkBLJybg3pnp4DPKJyBvgi0gYGWN0
         OzEAhBZdutBZDFd63LeMXFZFGjPZmbid9DDjX9tIEsdM8EaK3Jncl9E6zkRMVTEPD5lw
         EVk1ThyMHZhFtXjGFbevyBq39YwqauzS4Svfvv5+sSpcdv1Hyu7Bqlny5scwbkEC/iMQ
         wL8t7OGE2+MObQUP3qD2vpRpRo8FBllyGaxBNcFY8Eqq8RbUTjb52Uv+Teux74IaUFD+
         NhkxZ8TKbzHtn3xvkHOfumWV84puRPFMK9xkpeZIi/GGzPJhrOMf2ILrd/rBjHfzM1Uq
         2dfQ==
X-Forwarded-Encrypted: i=1; AL+hErHN+4nemoNYGziRtcZ7KtXa+5NVJIMKFhl7VsvTVaD1NPCW5QGxEY8W4IZpNI6sSCu9h6fgHvlUYBjclN0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvJRFpbAT/tcWQbnx/Gx0k7MlCr3cHd0pNQ7prNlg2o1vMkMe4
	AIDRfWKHR6E5aFJZvBpLAZ0eUChFYXcKyNWzhFU4tXxGskzQA6/iusVbxQSWmMB5yd4kzpL/RV1
	KrOOFKtCnpvMoYMUre6zvVDw6awB3OEc=
X-Gm-Gg: AZFdTZdru7vcqu9v2UHzGn++jO5CPjlkUxMpjLWgWieca5vKGo3p4YtTXNa0nuQWWbX
	XL4BAFzeLHg9/Q3oj5KfYzuSWN2FwlaCkaNF7c3ReWW/nnGZAxtGjdg24bodePwdykjoKfaiHKA
	BHhY1j2k5SwKLCWC1mRgRgejYNFOMNwjwIf3r1Off+s0N7T0SFwmoI+enmf/De2yuTSqEpB0Y08
	31ROv2nyR3AbJvBgMdTrIdiRWDb+sRWad8Om8skL9z0fCCT+tkZmlSOKxsU0fObjym8Xpp2oCAS
	lmlr12mcOEOY5cdmKabitOo3Gls0OLUHTwb63dCyCBfR7lKBPmLnSnLC0tQl6Facc/SeqFdDde6
	6E9BRbKIl1PFC2AKRry9P1KSFgtGKcxV4SEkqAl/qYQalVWSRRCsMKyKcjhPsFeIOST4cRc0Dqc
	6Am1EMrl3sKriT35UlH9Pwu+R80KhrXE2VFA4vEh5OI4MQx9NaoOg4X6T/sYvQtOgcSvgfhQ==
X-Received: by 2002:a05:690c:3588:b0:8b9:3d8e:18fb with SMTP id
 00721157ae682-8b93d8e1aedmr21072017b3.47.1798327857053; Sat, 26 Dec 2026
 15:30:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
From: naor livne <naorlivne@gmail.com>
Date: Sun, 27 Dec 2026 01:30:45 +0200
X-Gm-Features: Aa3M54q3aMypW1C5FZU_5k2PyBZ_ySAHuWvC5b-oODrbQOme82gnxUwFPeTFqHM
Message-ID: <CA+zHp_aX1-z744wLd+6j7Rx2arAAy-SHN-M5KxVUZDf=+MMArg@mail.gmail.com>
Subject: Re: [PATCH 0/4] Input: synaptics-rmi4 - F01 doze and suspend fixes
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, lovekeshsolanki00@gmail.com, 
	=?UTF-8?Q?Istv=C3=A1n_Bosznai?= <istvan@bosznai.hu>, 
	Benjamin Tissoires <bentiss@kernel.org>, Andrew Duggan <aduggan@synaptics.com>, 
	Vincent Huang <vincent.huang@tw.synaptics.com>, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Dmitry Torokhov wrote:
> Naor, if you have time, I would appreciate it if you could give the
> full series a spin on your T490 as well.

The full series works here too.

I applied all four patches to 7.3.9 with nothing else changed, loaded
the driver 8 times and tapped six times on each load. All 8 loads were
good and all 48 taps registered as clicks. The TrackPoint setup was fast
every time (about 0.16 s), and there were no new kernel messages.

3 of the 48 taps were only a single frame long, against none of 48 in
the same test with patch 1 alone. My taps were a bit shorter overall
this time, so I think that's just me. On bad loads, some taps don't
register at all, and that didn't happen here.

What this covers on this laptop:

  patch 1    tested, now 20 of 20 loads good with it, counting the 12
             from my last mail
  patch 2    not tested beyond loading the driver: suspend doesn't work
             reliably on this machine, so I can't test it properly
  patch 3    not used here (no device tree)
  patch 4    tested, in these 8 loads

So for patch 4, please add:

Tested-by: Naor Livne <naorlivne@gmail.com>

As before, an AI assistant (Claude) helped with the test scripts and
analysis. I have manually reviewed all of the AI's work.

Appreciate the quick turnaround,
Naor Livne

=E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=99=D7=95=D7=9D =D7=90=D7=
=B3, 27 =D7=91=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-1:06 =D7=9E=D7=90=D7=AA =
=E2=80=AADmitry Torokhov=E2=80=AC=E2=80=8F
<=E2=80=AAdmitry.torokhov@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC
>
> This series fixes a missed-tap regression on ThinkPad T490 (LEN205b,
> TM3471-010) over RMI4/SMBus where writing 0 back to the F01 doze
> holdoff register overwrites firmware-internal holdoff state, along with
> related F01 suspend, DT property parsing, and doze configuration issues
> spotted while looking into it.
>
> Patch 1 is the minimal fix intended for stable and for-linus. The
> follow-up patches are intended for next: keeping cached ctrl0 unchanged
> across suspend so SMBus/HID resume does not write sleep mode during
> reset, fixing syna,doze-holdoff-ms scaling and u8 clamping in OF probe,
> and leaving unmodified F01 doze defaults untouched instead of reading
> and rewriting them.
>
> Naor, if you have time, I would appreciate it if you could give the
> full series a spin on your T490 as well.
>
> Thanks.
>
> Dmitry Torokhov (4):
>   Input: synaptics-rmi4 - do not write zero doze_holdoff in F01 config
>   Input: synaptics-rmi4 - keep F01 ctrl0 unchanged across suspend
>   Input: synaptics-rmi4 - fix F01 DT doze_holdoff scaling and clamping
>   Input: synaptics-rmi4 - only write configured F01 doze parameters
>
>  drivers/input/rmi4/rmi_f01.c | 152 ++++++++++++-------------------------=
------
>  1 file changed, 43 insertions(+), 109 deletions(-)
>
> --
> 2.98.0.rc2.307.g244b56dba8-goog
>
