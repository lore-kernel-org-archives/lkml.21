Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796867808;
	b=iQJ9MVs/1vJ9sM+5+p6iTcfpiW92bMOjcsYzffGtGBXFhAJQAXY63Uf33MV7H6Sutpoo
	 WvUBUULEWI2Y8SQyFrF+qpRl3H9a0rQ8dzt4Li1WLRwFo8w8mmq0VkNryzf/+wV9xQQRq
	 IQw9uIGDaYJFogxq8Hc5CWnn6BZ1BRJm24GS4vGS3p/6d1TdmRLTMseHYCpSt9dSZkXFS
	 EMKRf90AKfDvZJvmeRiw6mG7daI+DnUYW/OfWYBiX/Qm2rgjnhGhk2Xa1vgCs1EyF3S4u
	 Y038RM9oDMyTudJNScGiO0Azi9TMUmUcZpVS4zdM8usH9bOZRqll+yoZxdA+VM5AiPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
	b=2kY4SculifXdBBXzNPPH5amINyKVUiyxsWIClDfQ2glhhDy90eXC93QWYnMkRU2IzdaC
	 sw4W9pUeEy0L40QZn1y0WwE/V2lNhAcQRh2lE901cbmAsGuBMRGi32ryiqGR24D1DrP7Q
	 gO908rVMIhzTQpZTcg/AB2bHIwIyi8+sFy3NX4UdTvobgZs5vTMHhKHfR8DIkaBP+xqYn
	 tOkx6hrQEcEbPGL3OT1JU/tA5pXYFedpRW9ryxfSf7oN2F2K3BQBR+NEyT+kRB/X45vrY
	 /IPiajnEeeOh27xY5sh5kc0s6yC3RzKe5Dbh7gNbyxwPLTRM3jqzpX5GxrS5+ABhNtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hfxHeNWE;
	arc=fail smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E175606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E175606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hfxHeNWE
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c521de65d01so245662966b.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:56:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867807; cv=none;
        d=google.com; s=arc-20260327;
        b=daiLO/JKbA4mmK6S/FbhEt+ooZI1GkY2reVhLyU6S/7NZGHvCbmQDwFJH40CeYWiBa
         DXJBnBK248mjAlDQJFMUTpk6hNeVI8ONNLtiX6Zu2m5sbhAvPjqiPdJqnRFKXbwJdS2p
         jNajKEKLBZ5O/TM+4a/VMa3HirH8UHSskGK7V1DyxYBF+I0KgnV0uNqEccWIXk9PuaEC
         763EiYZ4EVdHsZJhL0l6kZgoR1xCFiIs0Sm1/YQb9rAQgXmXJEaZB7tvJUOnphMcui36
         T5C/BVon3hUOeS9/7OYRUGbwT2KJVRo9N7B/0jUoOz3KQlXx9FfJigcLACVfVmBrze96
         N77Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        fh=rEq+UE8vPVSj0kPxBxURx4KQPY72vzSLor1NaJ4JE2M=;
        b=aPxr89krjVzzu3c+Aa815sPy3BPI+3XS+05uKFNWIsDRY8DVXNXmTG5OLKQt7ANKRN
         nZnoXPukHDHMzlMLQNhUkCZHWgwGJepCIFpFRGYBPRLF0Wzcs4h1vY0g6XR+/zT7C2bZ
         oU565Hlthw4o9U2WcT1jTm/dmB1yk3Kow6EnzJEZnzvybh3k+LBQi++QjJ7i7Iu6s3p0
         Jn51IEKwNAn5JDD3onDCOV9rEZe1vP7ZLTHgf4m/+F8LIBYOQ54vwi3cJ0+HEYsFvo8t
         NU1ZM1e4h3hwbiv+Rj5XGheUqg3ZhRLhCcK+jJwS2A2kd/yAFd8FZDh0Y++c2ERfD2FO
         YmRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796867807; x=1797472607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=hfxHeNWExUs4PCfCEU2TuCarmRZ3R6efmFd1kvI5Szh4Y+xmd/IGwEgDF9/nJTYivN
         D6QDsQjqk0Q21dzdj/XHDPQysBRbouvgtt2mqm2fGaQ8aZCVRRYFcf9VMlKRwiChriQI
         sFrMYUmH/d5frPlM0huBSztkXdzY/RdbvYwgntKDb2stcCi/LuXYt6+pFdzerWWGKbyR
         p87zBk6x+UcGWCeUaE8QpR7vIv2XHzbe1A1Ecea5b0fTZ0OpVZWCq4c/5bIQGY0K/V1J
         TmswIp/e0PmWMbzuQaeHxJX2VLNyResO1Z0We5dCQtAbW3tYEugyedytk56EQC0Phrvx
         aHnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867807; x=1797472607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=fLiw+d+5RA4PnS3ljry5dMerAqYjnHK2UnMxGJW5nqfwApemNAv1UW4o655c7C45XJ
         l/gLcYWWjfpbFVe236jIpfohvGIc456OGH+jZOfxKwibknDycsyD3Wg024H3fB4l5z53
         yf7oe/LPGP4yYwzFh+QxT6lHsJ/BBI18/ozmtS3aerdf6FUAp9wpwJsUkas39Aae1saA
         u/SZ4HN7rBebW7aDTPrpHlz9iAiPpAZy6AhPAahUlrK/XETk3Ccz5cQG/Y9dTSFjxKT2
         s2eKMKxmENT73JgLR1p5mbZRmpxX0ZrK2Wks7cJLz0ZHKuvKmc5oFwMLob6PYaHqYJgi
         z4cw==
X-Forwarded-Encrypted: i=1; AL+hErFI4GJ6x5xVD/6/H84QmuAf26WUVCCxI9ypoUxNZyEn4LXWdOroRGYyUO938s59N9KHYPBcplfq7DfcfZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjQ+sQVzcEaU4+9B5gGJsF9hQw3ouDxNc89V+DYLGDuE/4oJ7R
	fQtpeBj21zldyvGdTKaR76gPFntRbnDJjqdXDgZsWd/eau9grxVjmEKP7VwfunxLsaCtXwwKu9z
	ELo2vT7VtBFZ/8wAQLITyCKTjaiMmGnjncfPt3SdO
X-Gm-Gg: AZFdTZe/c/3bO8ncUD3anQ2w7qt3C74rXkx8J1A4lveRrI57//WefpvrNxrxqkQTMPd
	I7dqaNQCuSUUQ0OH2l31wtTjNPukL7x4G3yqVsDeYkuVmbgGilRsSz4jCqBe08u4ImZEO5fGxkU
	VlFCYgWsYx1/Wr/z/XqxaXZ+KCOzWtP2vjr/Qjx/33HeYxm6dNPnqQPSbU4eYHUyx8meOufC/GE
	9+HdK26uSCe9OO784rAxmtptl/tl255crrQmAYiW54vtqtxv0pfjkPFx+lYUQnrj9qKH8XNougJ
	EjPgEdgdPXcwrYByl8hkMZQiLj6h30bhHG4LpCNILyYkso5gcLQa4WPoStK71FntWRgkB1K/cSP
	+idY83zlw1ydr5mCujN46lpwkDxCvyt/ZiIBFi4ixfGxqkNY9I8RkMryiHIBCjNNpemQgD0GJq+
	6C/lXLKSIp/GvQ4Ptx
X-Received: by 2002:a17:907:7f88:b0:c55:8f9e:ad15 with SMTP id
 a640c23a62f3a-c5596609b62mr337813266b.43.1796867806625; Wed, 09 Dec 2026
 17:56:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com> <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
In-Reply-To: <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Wed, 9 Dec 2026 17:56:35 -0800
X-Gm-Features: Aa3M54o03mR4tWuSfpG35gf3DM_U-cTnHbvEXzLuVekVhkqQiK8C0sYTxmyKBnI
Message-ID: <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:59=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Tue, Dec 1, 2026 at 4:15=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
> > 1. libbpf typeless ksym (8CPU Cuttlefish VM, BPF):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -----------=
-
> >    Resolve 11 typeless ksyms   152.6 ms    4.41 ms          ~35x
> >
> > 2. Perfetto symbolization (8CPU x86-64 VM, 175k-line):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -------
> >    Init                        131.0 ms    0.04 ms          ~3000x
> >    50k symbolizations          28.6 ms     3.5 ms           ~8x
> >    traced_probes VmRSS         15.0 MB     4.5 MB           -70%
> >    traced_probes VmHWM         23.7 MB     4.5 MB           -81%
> >
>
> The series looks good to me and numbers are pretty great, looking
> forward to be able to use this everywhere.
>
> Not sure which tree this ought to go through, though?
>
> Either way, for the series:
>
> Acked-by: Andrii Nakryiko <andrii@kernel.org>

Thanks Andrii!

Since patches 3, 7, 9, and 10 touch bpf, routing them through bpf-next
seems natural.

Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
patch 2, would you be okay with the remaining non-bpf patches (patches
4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
your ack?

--Sam
