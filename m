Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797689425;
	b=S6Vlo/Vmp9Lxx/GJAVPy0DG9nQjvnRJyp0eqK0z6VuGS06w4nsBBqMr118rz7ZBWj+9F
	 sv207dhV93Mtw+lGrykowRVh4hQ2QOEctHHgaOpc9ASyBG6p7JcmR9LfXr3L09uWIPM3O
	 ND6qQ1hDQd+wslhpDLq/hoZQcvPWqLPWOApXQOmZpJy8IyFu800WzHoi4ZKxW2KSNKevr
	 P+w5ez3yOKbSsg0djLYSb/UIe/arq0HIP+db2hq3FciQloXVxQM+WoiaQU6MOHSQmxOHu
	 Tiu1aqiIOZabM1wnNF9flTRKwxUXypRHdTrSYiegjcxH2m3v0DODfRTWExgq1Sbjlmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
	b=QHdYYfUb3rwGBgiC52RFJrxz5vtpu5Ue6XtbK5mXZO7xlJzVwTr/RFLLo3+xdLXKxxB5
	 zvqdI12txVn0Uk1nV0npd/wsx8z1kKZB9Vc0AYvodwo9L1r8Mk90Q+vwJdFc0ylU6OnAv
	 Gy7uU76h8t+5oYAVPS4hEYrrDGjsUft1RiuzFyy9wCS9cl58Teag/bnc1UP/rOvMelG49
	 FU7PANq2oja6l3npGVvespfFBwG4nqVesygJeBsotdvJnDDmUAQgWw5xT8NRkgZsVC1qO
	 uDCr3stOfQoUyYAVTJqGtZPPYhybwGC7di20YDJnYG3CW2mdJJuJeXReRt9VvPI6XOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrLmjrHh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C792606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C792606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrLmjrHh
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c00c727a26so81641e87.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:10:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797689423; cv=none;
        d=google.com; s=arc-20260327;
        b=Sa60vuE8OuJQIq3i1mZaT9AYp1zVhlLFG9O9IF1zxDjoWxNLHKZDtO4nQi+FGWufF5
         yPG7ziYvTUTjK9v5XX7r+mC8I8JcY8R8RqUv3Yzk7oTZOVd4h5IWus58svcPQVU0PJpm
         wNb8LlwV2ih+c9QKxfHxqSmdnHqmN0sLE+BzggJfYpKrviKUcuVtXcdEm357D0nyb3IX
         8WtoDd5yKg/mtJQjI5lbwtkI72xGOP6o2016aJ3Ytxjf/GQHp+ecAiwG7eKh2z84nsNY
         EMrFEeb6+iQbZqhedk+OQiKD5nWeGq1Jp3MeZM41x0UA3zOaP/12uUTzqcVC5GX4ux6w
         u31g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
        fh=jW1cqK4/0ZdkRAJmk3pHthvFGC/cidTfVkCFqNI+aJI=;
        b=o+ZnJQu6L151ItN05FhdNLJk0wlr2k4NH6uQteoqWElSObLUeI+u27XjtJwhRUq4hd
         o7VbBL3x4gdWYf37ji0ANtQwh+3NuYkUbAl0iDkJqNpHonR8q3Z9kNVwr3wn0dnmiVEX
         QXgTKZ1Wu2h/4PkcsYckGMNZUNqSLscIczEZMUWpAkyUYCvOxQYVTaNPs3GGSzI5H/Iv
         awPwjUNclvpWZoVQaieCgKyzJiVFBUGCErrIpqKCZgwLbMulbeMuUXcQPB1vIKzTIcMA
         ePwA0i5o+48izQvdF49Xj51CYHFxqzPXNq9v7+4pr0Urk/EzINNKqL1Yly1klVFFmXK0
         JQ4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797689423; x=1798294223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
        b=BrLmjrHhB80/JiutDg+ZdrvZSJOz0QwihqL12L8YeYZCRuRtNP8iYMCYPDbcHc7fNt
         KxJ4RvZWcUWKgIvnk59nF67PTQXph5GVZlH8MRiagKhGnZjEeKMVMUWutHQJ5WzD07QB
         UvhHWWpxdPazl1ukL1EsY4l5hajulOj7aRORDKBJ9DBfLapHAwIWwvKmCe1tb0or02s5
         IM2f05vK2aMf1wBbaeYaX5v3z+NVBN/cxprb3CNUF0cxE9nPcsFvL8OBHZMiZ8ZeImzP
         Tgxg7gSE9QS4fCR2khkaVBp+Bam+90tyY1RG6U1Wl92kSm2fw23kti/VafUD+hY6a3lc
         XbHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797689423; x=1798294223;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
        b=XK4sQKsGQgs/1C3dsh9M7QdJIKG/Cz2S0HlV3eKZUX/mBbTgNRuPQiTBQKevA0UMWJ
         IASqQt1shurc7zIGHx3eLNyTI5+mdW6gYbHo77FJrqZMzbMioV/TnQiWxkHDX2LpVkxf
         twnnn/g+MqZPZ9GgvJrbrZc0Nc1FEwvIZMRD6R4HAYvLIhoiDKbKpdcdjkjeszKPHdll
         AvAVovhIs468oNf3lNJ3ow4dac3YuY6E1ApKSlU+Z2vAVwsXb7rDEPej7I9FqTeYl1HS
         rjgK9hMx4jKZh8d5tqlJDAVCGgLEb9L1s4mPasg082coNKw3OIxPp2ic6ux8tblIurLQ
         5ErA==
X-Forwarded-Encrypted: i=1; AL+hErFNL/3YfAKM1i/xjpItex112PKCPxcE+ONnl9DUdevWaQixTtm0WYWALd8AQOc2ENlt2fPRSZfj3sWwkk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt2GJ9uYweCb1MSlBhQdjGNUcVPbtQHJoB2s+8lRqS6iSHgc/Q
	21wi4vm3YtqIHA8jJM2VESu5gJ7uq46wSF/HNEO80rkYJDcZxiwVCijkZMLHz39kuxOfp1b8/8i
	gK1drKxOM32ajCM1EQpbPxqqOaKN2qNk=
X-Gm-Gg: AZFdTZdbIvLhY0Tn8Eqn62552bkXHDI9wNsjQjlKh1UQrgRtZSEDhfOKcb0G5h8BDXi
	XKyIyOHlnX8+pem9sl5Se6VSmZLSpn49C3bRoXP8+n3VjsWAYZVv4cNpo+uogsvvidessBOdJri
	dadlpoR9xsAau+wZGovAAqNLXTvUmgqFQ2Iw9iQm70/Wzxt0GCtlmUvDG5mgkyctGC/HEs4pA4l
	3eVTAHNWzKjA4PHOkltN2bx97YT8/6/3DxYuHfZiWqwLClLPaJHG6Nsr0f7xb1QCG15MqAzL92v
	3fPFS/0dL3IWk3j7Rs2RXjOwI1qz8l034xwRod4XWAovZYgkORn3DBxtgvG26XBrNosOOFHkhnL
	ukoQoSbruXdZbqn1j2NTnWEif/P6A6dSaicvd4Az6xInr7zEPRiG8LnQCy3kSJ9TOtc2mQJTJbz
	kmMWru/Ljv717z3/hjOCgCQiVX+L3n2et25cEsZvjlKiMF2JgV0n4LSKplJE+uAOCFb0hUiE0eV
	uhxEqCHJJM0iIVudHalsZicZGkfmWFS0Gj3qlk8KG0lVAOd+nDOiamsqewUzZ3KgqdCQhYyT7tV
	Y2eCUEWqWtEtqIf0mK4jmhfsFT3nBLAMpkZr7t6a
X-Received: by 2002:a05:6512:6d1:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c580aaa3famr400657e87.4.1797689423110; Sat, 19 Dec 2026
 06:10:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6f87c233351595358fddba11d42171be464f0a65.1778309595.git.mchehab+huawei@kernel.org>
 <20261218231904.92344-1-ojeda@kernel.org> <20261219143723.1b5d49f6@foz.lan>
In-Reply-To: <20261219143723.1b5d49f6@foz.lan>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 19 Dec 2026 15:10:11 +0100
X-Gm-Features: Aa3M54pOaZKQtMqxlMf5XmjCNnfmoC3JgOkhpCdgMAzdKf-3r_Yd2U0gdQo78t4
Message-ID: <CANiq72=AkgJ9pO3cYSODAz-4uXhfzz1253jr5hsSfCXxP045-g@mail.gmail.com>
Subject: Re: [PATCH v3 08/13] docs: maintainers_include: add a filtering javascript
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, corbet@lwn.net, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mchehab@kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, patches@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, skhan@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:37=E2=80=AFPM Mauro Carvalho Chehab
<mchehab+huawei@kernel.org> wrote:
>
> Why are you replying today to a patch wrote back in May? You should proba=
bly
> just send this as a separate patch mentioning the previous commit.

Because I didn't know if the change here was intentional or not, so I
replied here and if it was an intentional change, then the patch
wouldn't matter (which is also why I marked it as RFC).

> Please ask it to generate a spartan concise description... Otherwise
> I'll need to ask my LLM to read it ;-)

We can definitely move the alternatives out below the `---` line, but
to clarify: I wanted to keep them in the email at least because it is
a bit subtle why the others do not work (it actually picked one of the
others first which didn't work well in certain cases; e.g. the other
renderers).

> Otherwise, adding a reference for each maintainer's entry makes sense to
> me. It used to be like that, so if this is now broken, it is likely a
> regression, so a fixes tag may make sense.

Since it seems it wasn't intentional, then indeed:

Fixes: 11bb115dd5b0 ("docs: maintainers_include: add a filtering javascript=
")

I guess Cc: stable doesn't matter much since probably there aren't
links out there to the anchors of stable docs, but up to you of
course.

Thanks!

Cheers,
Miguel
