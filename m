Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796894266;
	b=N8SKMq31nPU5KRtrm9K65/bebubQyb0dGxRuTjF64T4GDlW5h+PBs3xgGvSNh2UX89Xa
	 A4LgH3t2c6TpuIwdbkF3XWviivQvTKq+VTYye9dQfKgP0QAB5TrDtwjBAQlnZY/JF9A/+
	 0cYBKziVO2nQpaUjVJ4d1/0MFqWEOdBQLOyyH2kRTE908vQF5AD4tne6ACxKHajmbY2Kh
	 6F/x6Z+RVbi9WldM8DOzcKCMJQnrknpcJxWFIWbJTUaIiIEgG0Mn9IJ9ygeUiSNwUcwxI
	 Dbn2g9Y5B7gW2gUJS9+cy2NJnMhG9Z4VszAGPslUZgL+obQb3p2yJPP9nNKUApXfd+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Px9QudVZst1gdPjJboEbuwX2/cAvjuq6HZt3XP4xvr0=;
	b=fwAY2dxPAdf4lBj0nqBNLFbO3F3r4quLXJTK7vu7xRyHmO/gvEdCCnPJxAdECIA3Nqul
	 0qqfUlfJY/oWIRsup3Bt4dFiS9p6csP/DoSnlmsAb3kKa8y1j1ZX+msN9GZceS6Uy24+5
	 mNuSitB/MEEfY02asOtW+bGSD83VNMv/VyU0OIW3zfZv4zrz+2WulYcEZkOLsiqf3auf1
	 sQlQKGCrENC4tsxCPr53N9VqV+0UMRyyBXWkbtAoBnwaWvNrnF3YuU+XxzNd9jYFN9bpg
	 iFM1TqDgMiswh98BsipM348Yqc9hChR0ODXk7pg2Wx2T25Naahmum7HGbYtFRDhqacg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukl+sVA5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C427F606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C427F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukl+sVA5
Received: by mail-yx2-f9.google.com with SMTP id 956f58d0204a3-67c23293d12so731052d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:17:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796894265; cv=none;
        d=google.com; s=arc-20260327;
        b=hSzP/blITaX77TpL3ZVebnyA9RLviFeBe1/kjz99U6qkxT0jnmh/fYTslUwgrHVrQY
         2Xcs59WsjkKybIOk6ffMIKrGgLOtztVqp4EbaIU3DgsJUC+mwTkMnR8S24v+SYicotck
         mOoOq9KQdBhJKuRgCjfB0/ZhLU5m1al+hXckeQZBrm1GpCwBaq+pHo2uVdqvY1hVxEjF
         dHINdwwiisBHNhUIvR7QaROaF1629VqVpixmnmE8X2/TMs+o9SZhjieIrjq0GuixvvGF
         IuQiRS0OdO9RGNEyGnGpwB5+GvueEiO1bl2sbq+I2TypwvFrWzSORN/Y+2kUVCir1qNE
         tmlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Px9QudVZst1gdPjJboEbuwX2/cAvjuq6HZt3XP4xvr0=;
        fh=1LmtQpEabduz83CPc0lMFJuYzRhV1sLtAWGajYwaxME=;
        b=p99ccQFPbM1DciO+7HDWx+Ho15kqL5KHPQ2yVxIAY6Lknw9XowSS6G2U6ZyBLNgnj3
         lRmfVMcSuoDcpecTlGq9JlIbviIIcrUmbsoDiETkh6RUmNuFvj8rE3FBcGn26DAjGuhR
         Ia/raASBnz3b6Yw6+x0qJhhA9nV/EFSi5r0TIjCa+EPpRnhqvZD4lk+YZwXd7e6zYCsq
         vrPjCPIxEYX9t3MqAgWoPBvdVT2OPls6aABBZYfvvrMZSMNNGDkYQPLV8KZI4qkWq8+F
         vrdj/YUYMFr9ejK3I0u+JSDH6mC3Q4VUQm209+Ezw+UuXgGHKHaNZnFrrJiz8EooblMu
         IfFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894265; x=1797499065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Px9QudVZst1gdPjJboEbuwX2/cAvjuq6HZt3XP4xvr0=;
        b=ukl+sVA5IwM06tmYVWfp88QkpgSUrwbH5FbguyDYjGd3kSD+rRcLl9t/FlLMG9JOxB
         WvFAT/sAKW0p7anZ+cmAC9BRNEPau4C44aHmhAZJn1711SeFJ8bf/ZjM0i8pXI83CB5X
         rvnhsAdCzD6tjwDimWOarweZBTaJhkO4CcSHqtao3zKlmr815P0VCtiscW+JYNlWGcUm
         D/+GnW0cAXTAwrlnKJ1ftKT4sDVUcPjHmKIOkgAF0oWb3nwka+2fBrflCf33/XDFNmlA
         ZRdubDVqSnwrJS+IzSniCNROXlXbEeTgNvxxwggB3i+olsTc8KfxKCgzjyLG/87YF9hk
         mIhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894265; x=1797499065;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Px9QudVZst1gdPjJboEbuwX2/cAvjuq6HZt3XP4xvr0=;
        b=PNlBHmM4AOUEuuCrXxDPigfy6+QrqEfwiIhtZRoFUQaB0qv9PCXv5qfT+C6ETTCkfc
         +fei3omcBNUucMTKjwL4BLl7LZbcMxU2JwI8h8LGiMQQeDZkcP9LnNO9Jc+OjD1ltDnA
         F51XdzYPzgmUyCwUHvn+xHcBLDeI2W4JccHwPF906Ve84/xNwB/Iw3G1Lv+r3IjzQwDb
         G0d7V90q/xyKWgDo3eYUXdVj88dZVqpB1ciRU7sDXT4anpndB+bRUsRO+SsaMfKsDA5c
         gZQV2mI86vHMH45TwbMGn3BWj1/gLMSN5YBGeL1JgL/im4wLsJxof5OW8lSdjBNaYfQu
         2F0g==
X-Forwarded-Encrypted: i=1; AL+hErE7SDAhE1pgHbrMynoN2b1skH+IPLmYr71rL6YUpP8wYWW0acF4Lz32kp15Es4BcORwSK8SQ2QyudgCy60=@vger.kernel.org
X-Gm-Message-State: APuU4Z//A1PGsnoAKJeINs0V36yQu3wjyxcOmUv35YGj2MQnVVJ3AEQF
	K+sk/9zjuXK1WDE+DfZkpY0pRk2vjLexz2xM3o2t7xDNRQPi099D8GU97/OIk/MoHRwvYldbNqh
	eeuAZ19ywoxD0Tzc93O9FyWoWVQafjRE=
X-Gm-Gg: AZFdTZdiX9a/MyaHcW0wOubuTMpAAOFDLbClDxBFaGCQ2DdSOCYs2ZhO3p7bDtNQCXb
	e6DH1jjfq86tdxe+5csZzIfQdXV4sWujSF4x0790Hqc4VV8rrPqB76F87NvueODLMfwcyU6MG8z
	kGXdTG63nGuZP2snG/hsRevRrx0xl9t/ymBMOzuU/tfpuNFEYIMG//TAPAG19XkzaIMBPqeqN5C
	PNP2zpc2Sioz1mdOevgbRV4txyll7SdeEeQH67CParx6We+hixCmLWvlllNGQ5NrWLK2eHKOUiB
	MfSTOfyqiMQJjKPC7/OAnETHkA0JAj4PdWnPoKTufMLruFJbyw+bdUXL/fxzk/AaeW0Y2Saxgtq
	+LkvpRj6QP8Uqd4SUbLiDWhMda/0G2dgMRtL1
X-Received: by 2002:a05:690e:4188:b0:67e:98f7:212 with SMTP id
 956f58d0204a3-6802db33410mr2317430d50.64.1796894264837; Thu, 10 Dec 2026
 01:17:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210025131.3401706-1-l1za0.sec@gmail.com> <kkiubixoelbfcwdtx3eufrjqax55xdg4xtfqjsi6ntcuesu6du@pc7ilg4cusd7>
In-Reply-To: <kkiubixoelbfcwdtx3eufrjqax55xdg4xtfqjsi6ntcuesu6du@pc7ilg4cusd7>
From: Li Zao <l1za0.sec@gmail.com>
Date: Thu, 10 Dec 2026 17:17:32 +0800
X-Gm-Features: Aa3M54odccZiMc8nB1yjWUmT-Gf-s7MSH8Z0zrw-Cfm4xmDw16Ks47MQxvBWnKE
Message-ID: <CAAwbnpc9HbX9uh8AVpnBg44ARwavfEqeGpwfxMmF1pKsz2p=pQ@mail.gmail.com>
Subject: Re: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>, Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:30=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.or=
g> wrote:
> As per my b4 response: I already applied it. When resending: either bump
> the patch version and include the changelog or use the [PATCH RESEND]
> tag.
>
> Thanks,
> Bartosz

Thanks for the clarification. I'll keep that in mind for future resends.

Best regards,
Haocheng
