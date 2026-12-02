Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238519;
	b=iwD9w/AQf7IQfgEtJnshGaIb/fma/qvzZBxZWlXrf2w7KdIW3CCCbV1juEIDO9CWGUyN
	 Y3ldOWI3fWpF6NNBK+I4s869BMVo8MsaLk/KltD63NBY47YBtbm+1K60vNKPolwNHVwtZ
	 qUIXZSY7YGJFpQ16P24QGWxCCvXSqXUJJ22GS4pdIrlza+0zKQfH48ACH5z6DXfpPFxUy
	 XiFbS8HntlgfL8fCS9mBX7bh6K1Rtmax1ObGN+M0tilsrXsO74xv23gbx0SPHJF2dral+
	 jXotEyGDi9PiU1aOZePV7pL0O/kTuVhBSL7SLn2eEUdyazA/hbd5pQhlrqfp7sCK41g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GgN3i0m1d+w89OTviU+FnwYWwMz+Lhe4oYYgdIOP2S0=;
	b=XV9HhsKyVNJzFyvn+hBIS1vFYOMYvgcV8lzBNBgGQZt5DLr6NgulR/sEjVl/TLJohJou
	 jHqeSzpqh51yTzzJzSosjCpfIkRUy+0K7JeCKWK8o4ToWkeSs3czc/BAzxcUNgqqtpj8R
	 PQI8NIeX5zmRehk7ECBBh0E5Tpg4qeW3Mi1m7tf3qxFlrteYm8jYM3tnTfZde6T0aB5cN
	 X4dpZVnK4yf2g4pjOXi7q3TFn7q6S//vNKhqln1bqtV9Bjs3vTywE3RcHgia4q4YT4TID
	 mb4NR596/048Hsx3RJmBh0xt9s5zuPK+F0MggyzVMtO/6iUdWwYBrrIuxY/+wX19MFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="kOa8/rak";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90310606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90310606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kOa8/rak
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so8636290f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:08:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238518; cv=none;
        d=google.com; s=arc-20260327;
        b=sU3exKqnTBijGI/Ca59zROzG+UKZ6WdKMGP2hlfVV+ImZIHi3GPILJOSJ6jD/7Hjsy
         ags0xj7aflAY6wbSuTNUGbMDJ9+pLLTC3jS97T5PycSXce6F6WnjunBONuQ6OqtXCVAM
         ojHqgPf21tE0DWsBXSGrM4p4GK3gWSVYuyPTVmTnl2sz5rGJGjd7wF4l79JoACBB305C
         st9s4JLeHxfmzMv7efARLi32n60XiiQ2B2FV9NbDnlyETsCUCfcUc/XVXClNdFFD7tu9
         8EZOy0usuU5z6f35NDbs0HSy3epqahIUPu0RIMQ0XvynmgILwtN5Gy4tzs3P2NlVas3J
         +CRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GgN3i0m1d+w89OTviU+FnwYWwMz+Lhe4oYYgdIOP2S0=;
        fh=l9w2td5jvwOk+zeDmk9KDz3LgX+yqDXcieivO+6WT5E=;
        b=KpVQHPxkJSlJ3Coni/kfwXaRA1nCqPonKZZjwEZ6d9feFeTOILlaMQ0R8Ger0nuUGK
         VYM1Fm2ZUb1zaUNPDScQafplzioTfcy8zKZL+wNBcyPR/a+vNzPE3eGmR2edoZFiRnVh
         bER1AUj7PVeJdHl5I8bEA7cTVJYRwK9aC2HmLkItR3WEIwJGwPYMjCZOqMQQ1Gk21gYq
         M9crtLnxnA0GL7eGEIPGXxLcp39immkz4HFg+ujQIySC/+OcRnEA5YypxbsMjMu+FmHG
         LcUgHePifXDzD11DyhtYb5nY9BwI5qBylGl1/EG9TccBXyqP57i5nVudX0aXeXEJnwkb
         QeaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796238518; x=1796843318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GgN3i0m1d+w89OTviU+FnwYWwMz+Lhe4oYYgdIOP2S0=;
        b=kOa8/rakYSldHhUN9bVCA/EBkY+jKuwIi4dtlo+c/88B4btwlJKH/6QidMQMsv8ydD
         SsGfNKDUdXOqJwwSLnIjYkkaZvAhFUhHlRX2bUiU6MrgK19KLnNSNsH9o7Cy27HItuYP
         ZNg9xS/8GZQhqOJLZLvY07f7l2HJaXquERCduaaB4EPnhdfFMKKkWPr81qvG0CjqtV8l
         wgHXMuPRELGbK8M/0c+Kp7ntlntMymRMiPzmYMbjZB6WKlzxhsMmwHU8ijB/U29rnSJH
         UtzAXV76UdiM7E3WQJVbpLa1mS8eOLln+TSi+8d6cPwep5vHS2kbLUp6yWz0h3gDxADA
         syLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238518; x=1796843318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GgN3i0m1d+w89OTviU+FnwYWwMz+Lhe4oYYgdIOP2S0=;
        b=0mpEFiE0dZNCxjZrhMlg218mL09F9zcR/2aVNYRLzn57xqrFKqteXRAQW8f2Va/lgm
         J2lbWj+KlAez6Peafxo8vYGVMVJ27kTxMAAbP+P+IdlbMsij3MY7NbHEFDH9PrRDI/Wr
         cAT18HZ436wGmffuRfeGMTI+uVKmu9UY6N3i333bft2+M47Odmon+mDZL1INuIhKglCe
         qvd6clJhhF39vn6nWmKn1sjhPGs3ucI66GTtEgxHGKXzGBjz1+Gv+ZNmuL8q4pRmpZC8
         K7GaBfyQZIvgT2XFe460IaHoCkU7MZNvGe2tY6iKw/yEXrBQTeLR5GGmaQyy4+WssZED
         EReg==
X-Forwarded-Encrypted: i=1; AL+hErHV/G17CktPPak2+eDk6sYqxsOM10u7Y0mWna6xN5cVgjR7KSiDxMd6Xh4DC29IPRXcrJrttPca/9B6IlA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+j5h/hkdIcSCYpoH7FJwKK8s1f7Ykz0FB39g5L3ek/uYA2k3a9
	1SHOM/82yDtmlY7CfhGT855OLJ3T7wFL90No8QxPRkjzlUmxgSG/0+6x5p12vYEY9C82DUvOc3C
	9W1l9I4W77Ya+9PNDjYnIw0AmOj0PlCDAfk2v/eU=
X-Gm-Gg: AZFdTZc6VY0MSv16OnKpuzLMjTZ7AUckTSMC05tJYIIOVQ4/zafpc6ykuXgqCFq9CKX
	g7lSFazqQv8CQ2eh3gTyBCpV7LBaecwy3IGKXnhr0YS4a0GdI6wfkh3dqVdS7TzGdsaCh5CLRrl
	TAPV8Ie4g+vTtyCONO7PhVtrOFthHInXw+oQpy7qzE8NutoTrlXTJxGLLA1hW42Qj+BV5CHYPX4
	qcCGo17vHgX62poAKi/MmuvnD7T8Az30JJQrCVKBxPE8o/yBA1G6v1vO8acXQmAF1EPHmiVvwT8
	FhiWoznAXZlMpjCpPOjEjdRkUFnJMzxp2a7Nh9T0yn93Ucz4SkFaOIU0oxyFsp1uU5TzbAyOjGR
	A+WkccbQuuCYKcoPQm89YdsSq+le55PYJ8W8ydnYQGJhYQg1sS/ags8Uv+g0VtRc+j4WvtjfjUu
	AFXMKtrMB8T7FznF8WSAgDs5YpprJ04oa5XHuNhqEVBz1pnL2V4/sZulkTItmHPHzjBAl6cS4OP
	LwAOHjB+FKHP9r7LPrR1l+Qhnj291Pi1T3sPtBnoW9D5fGWxrhiTg==
X-Received: by 2002:a05:6000:4b1e:b0:48c:7143:610c with SMTP id
 ffacd0b85a97d-4abb2910b8fmr76628001f8f.36.1796238517499; Wed, 02 Dec 2026
 11:08:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com> <20261201061304.2825419-7-wusamuel@google.com>
In-Reply-To: <20261201061304.2825419-7-wusamuel@google.com>
From: John Stultz <jstultz@google.com>
Date: Wed, 2 Dec 2026 11:08:25 -0800
X-Gm-Features: Aa3M54pYh4egGgguOM-N81YrBiUBaMxTRFZCinUGUFBpImE97oZ0bxuyoPKMBYI
Message-ID: <CANDhNCqFZ=v=caa_czPjL7UTm7pTX=-uR2puKG2CeHdFKMQXLg@mail.gmail.com>
Subject: Re: [PATCH 1/4] alarmtimer: Bound wakeup source timeout on suspend abort
To: Samuel Wu <wusamuel@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, linux-pm@vger.kernel.org, rafael@kernel.org, 
	kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:13=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
>
> When an alarm is due within 2 seconds during suspend, alarmtimer_suspend(=
)
> returns -EBUSY and holds a wakeup source for a fixed 2 seconds. This fixe=
d
> 2 seconds is suboptimal, as the system is kept awake long after a
> soon-to-fire alarm fires, and a far off alarm (e.g. close to 2s) has no
> wakeup margin to process the alarm.
>
> Add a helper function, alarmtimer_wakeup_if_soon(), to hold the wakeup
> source for 100ms after the next alarm is due. This gives callers some
> margin to process the alarm, while minimizing unnecessary time holding a
> wakeup source.
>
> 100ms is chosen as the margin because it covers ktime_to_ms() truncation,
> jiffy timer rounding, while leaving ample headroom for userspace delivery
> (this was ~1-2ms on a low-powered wearable device) and for userspace to
> acquire a wakeup source.
>
> Signed-off-by: Samuel Wu <wusamuel@google.com>
> ---
>  kernel/time/alarmtimer.c | 21 ++++++++++++++++++---
>  1 file changed, 18 insertions(+), 3 deletions(-)
>
> diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
> index da6b3024406c..686fa12c0cfe 100644
> --- a/kernel/time/alarmtimer.c
> +++ b/kernel/time/alarmtimer.c
> @@ -197,6 +197,23 @@ ktime_t alarm_expires_remaining(const struct alarm *=
alarm)
>  EXPORT_SYMBOL_GPL(alarm_expires_remaining);
>
>  #ifdef CONFIG_RTC_CLASS
> +#define ALARMTIMER_MIN_SUSPEND_DELTA_NS        (2 * NSEC_PER_SEC)
> +#define ALARMTIMER_WAKEUP_MARGIN_MS    100U

I suspect the MARGIN may want some tuning on different types of
hardware, but it seems like a reasonable start.

> +static bool alarmtimer_wakeup_if_soon(struct device *dev, ktime_t delta)
> +{
> +       unsigned int timeout_ms =3D ALARMTIMER_WAKEUP_MARGIN_MS;
> +
> +       if (ktime_to_ns(delta) >=3D ALARMTIMER_MIN_SUSPEND_DELTA_NS)
> +               return false;
> +
> +       if (delta > 0)
> +               timeout_ms +=3D ktime_to_ms(delta);
> +
> +       pm_wakeup_event(dev, timeout_ms);
> +       return true;
> +}
> +
>  /**
>   * alarmtimer_suspend - Suspend time callback
>   * @dev: unused
> @@ -249,10 +266,8 @@ static int alarmtimer_suspend(struct device *dev)
>         if (min =3D=3D 0)
>                 return 0;
>
> -       if (ktime_to_ns(min) < 2 * NSEC_PER_SEC) {
> -               pm_wakeup_event(dev, 2 * MSEC_PER_SEC);
> +       if (alarmtimer_wakeup_if_soon(dev, min))
>                 return -EBUSY;
> -       }

Generally looks ok to me.

Acked-by: John Stultz <jstultz@google.com>
