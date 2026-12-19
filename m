Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671834;
	b=A5tV9O5Tq7fL0Z0oJWn0JHS6K4FHkxm4s9tX9vmB4djH9Ks1zJTU93t2N8HTTXyn+OZz
	 LPpIZ1zuT2JHuTXApo2EYFOFoBRjQMhdp9nu7VJkOpZz12yU7ZhVDDeHpogowKkLX6oI1
	 9baTOj9FW3DaqtKdPhfbPFDnkuWXfke4RqToD0ByBTugM3VHJIVmseWqSJziiJ92LuqgU
	 SfuEYvI1oI4iyBOrvdEPL4KvW2E8Ay6rnu1XYCUdOlMY/e9hX4JllH3MlPg6oyGMm5AZy
	 4Itx9QK71JL8114ibJdwtTtXcOhmKQxerUNCsE0DSuhn1TgAS68A9WuN7/QqwhKBNJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
	b=B8Po8cfVZ+CinY5ufR6qeT1SV1vbcRH8WkFonElLGdgdZRf8zgMPeE7bg9Djt5cBySmA
	 tRPpFi5gZxh30W7vVEqvPDZ0TXlYOjEJZx1CfTk92ciM3wnqPIs8hkKoGyrdfxHAmQxYB
	 z3v+kIVuyf+e1wjt+XNy7TwMjNJ+rv8pM33NJZGRwZz7MNuY7hZiPJRbahaLNlc8zxK8f
	 lmdaH2lIg4mfJ5YFPnEHDz69XjpPnhlQARJZMJ6hWkhWa9T0IpGVDyoNv2f9gwcpM1Sy8
	 rkBTGLkFXt3mM+VQqwPRQb3p02G77xKCfJEZTd6wr0PIXKIlFOPIKsGMFSOS2b/5+ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKJVcbqP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1D9606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC1D9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKJVcbqP
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681ddeef490so50653d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671833; cv=none;
        d=google.com; s=arc-20260327;
        b=gjr0ey3EvzoVptt5BdRI7aiYpbYMF3rrx1i9tiamAkSWtKSrnXHv/eIzOt0avZOyJi
         Vf7qc2h/HWLTdEXdx2/rfuuKyM09JFnJVPIglHoBDzJDpkz7dptGwBvJ9JsjqKjOPR6+
         xTD1LdFanY5fj0gVVBoeHUIGf+g9/OLz9sUXrCY0shKkeFm1TiTdzR7P66x0vSo3rAzI
         CEr72ijIvoyQg61zPTna5lrywj4vb2fdbpJiZlIXtB+J0LgmE7u7SK9ojMkZ2CzlmoOX
         0Z/JpDYeiWCQ9ETAV8McscTpX60510arBnXulpR1015wrfUN0Wn04w4EQLjdVmWYBsvV
         kEaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
        fh=wW0cch2gl3kRR7x0yALeI8ydemjMYh262rqRu0X81U0=;
        b=L3xBR2T0LQYfjZb+BlXTWOEmj8RUytoQj0gSbR/9XUAy9r+iWzmqdhKpzqNveho2eA
         1U05oG65VJJUPJPaNd4ZuuUO/1wJckuEaNIY+JzG7s/VkPEKCFfI1gc4JLAW+IgENXcn
         tfEx3hbglqEeUwgwF8azl+kdC3A6TJbD/yjupgXbbpN4QTbaFNHuT3a0PvbS0bMnIJQZ
         cXA3DWo47x4o1PHExZk2bsRhkfP3lehM0hkeb/nYPY1I2PVyytQRia/oVDxToudpEDCF
         v5R0KO6HENHI5vMD8qiMmyuM4CPdsUAfdh7iUZXScYrXmNsZ+w7oP7wySc0s/Rv1Gqq+
         5PDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671833; x=1798276633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
        b=aKJVcbqP7NUNe1UMb/lnDtZ+wm5t595gWWd5fi1HosN9vQC7oAe3suLinGxxGdOpVU
         2NYPdidexh4jEO7XeBnwA+qPUXdIekVVKxdKscHqba2oWlt2a/YsAf1o4Ujw2aOWGUYZ
         dgck+Ht3zndjtZPwv10dwhPI/YZSBbcxu2yJEMAMthLq7xlwV1KPb0rRgNOLwYxzCfbX
         zCOT2fL4WBzv0P6vc4HGZkfiCDBp0dUrL1UW2RKS8ZzZwMp+GpmSv50iqkJTOs+WOuI1
         JbzohK/MDoSBQCUtFXB9BnQjOklAbVGLLZQHJh+xGhHoetraZVWuBEIZSealu1hbeGuV
         kjdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671833; x=1798276633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
        b=SuBEX2vGe6KdLX1DfORXFWL7oQYnRBIA9KvMIq4xvr66KRTR7z1YRK/YByi3Q5Wh5b
         Z9d3gB+qOVZXuDb+crNqZFm/+PnIShoMjxFuMiMuK0lmkotKqjzo+tVnaImp2eWB87PY
         mxFV1qIEOnZvfRNrY1twQJvu9c/ygkFMzIM9x5oztPGMR9cRiCa71tUT9Rm/4V7sIFoF
         jipxPioGueyOuzfmzvFwyW7QUy6PsNxkVxjcRxsD1zGvAyyVs/4QzCsXS9aV6yuJUkYn
         Itq6jRTAiWZolMK2DvPdmjoqgUdrqTwvCXXQGsM2EEoX424MsJVGckva/DqChtA/99FO
         /NdA==
X-Forwarded-Encrypted: i=1; AL+hErHM1HNsDerYPM1yL6WOOW9Ej3kmMee2ZbpSiIchAhhLoon3PnTKxCrPtVDzF+wDU2u4qZWv/pWZO/bmR48=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkdSU+cqVVd72NUwmM8LLtHj89J+SQ123/lJv2O8eKq3a/UQjY
	tX8KUmzpJtzBdfU59/yMLAA/YGDOcwAjVWb74TrymxrqCqiWNzWAQOTz+LquR1MZvR6V5V2Krgo
	/CqDj2UDugw8pUbt2Y4DFNer113YGliY=
X-Gm-Gg: AZFdTZcOOMsJ2e3MFwmU7SGnZhMYCQK/fgKJg3rKCZqEXlh3+oIDNz9jOjuWBFQXB+Q
	IrYaSGvonzlxgBpy6O6vQ0v+dwUkF6n4vV3HRbrPR5Wm6bGyTQ6MyBSt9E6D1KQumorlboaga/X
	ebEA8jpsqkUO4Gt+3dkIlgP4m3Hi756lwn1jtcinFxmm4bMoO/9tUnDsKVga0c/F2CtxjhFsk1q
	WtTapMvfSERURko1lZGqq+5vunTPDcY9ovpVgYLy9zeAaXewK4pMDIong4a8K/Pbm0VVXwGQS0O
	J9U/eSaMNMY1nWzr+IedCocIRflPisuKiIl2qa6NEqtY/vQzkRtLOztRXtIUBYxW2c+1OjgBnxO
	UdY5BAbl88w3P3lPpoH+ymfINiSgUMm8Z5qlL3yYAEiL80ajFFKjLb40SWUR+
X-Received: by 2002:a05:690c:e1c9:10b0:8b5:94b8:a17 with SMTP id
 00721157ae682-8b8e338d19amr3239297b3.37.1797671832926; Sat, 19 Dec 2026
 01:17:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044818.3929348-1-l1za0.sec@gmail.com> <179765608625.382735.7220328433113036104@kernel.org>
In-Reply-To: <179765608625.382735.7220328433113036104@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:16:59 +0800
X-Gm-Features: Aa3M54qoUBmiehQVWoWWWRwpyLvxRfCZa3aud1hTcXVxjv-SXlKNpOQ68TZHeZo
Message-ID: <CAAwbnpd9COXBYisYfpnFnqJvby3j6CMQv7iHLUbccbn3m7q7tA@mail.gmail.com>
Subject: Re: [PATCH] svcrdma: allow initialization when sysctl is disabled
To: netdev-bot+sinfo@kernel.org
Cc: cel@kernel.org, jlayton@kernel.org, trondmy@kernel.org, anna@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, 
	horms@kernel.org, yebin10@huawei.com, linux-nfs@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:54=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
