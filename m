Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384093;
	b=vVb36Zk/+6Mkmd7WsXGrsMAk8ZU0OVnSKQuuPcON9LG1MTzjMOFOxWcy3pWFFUriD/cd
	 mY7yZHaRAn4byft4Wrn0SIImJ4n6N9Ha6vshM2ZWgmwKeZPh+p5EgHmGDEXm9EjwWhI70
	 4CY0z32doSnDACvQ4JWlqZ08hUByVkHXsJ3A90JaKHo5TzzKrKNKBk2//HAu/HxBWsmCm
	 RGnJRtC6CUulEjCkFiCtWM9smnfppXLdCMimmNnYWm2HqQJMnz2kGEa4vT6bjtDWmQ/Fz
	 fHR59Un0Uscu5Dl0o1M4tQBhPfy54pjgk8l5VTz8HqV+ZHZckNTO+XlMIgBic07QKyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d9RlYA84oTUZoT6vOLJVdejYSFWlYg9ql/sERHb8sas=;
	b=M0PSotdFKB4Yde4IEZVH3JLvW++b3q7dqa2lX990tVBrpM5OGSCmeZlGoiLqzNgSl9YP
	 P3/7hEkJt8p/r64MQ3E5AlMGAjqRC3WCono7KMmN2zGtdn6BdNULZwDVI9T7jRj4+IRNa
	 CEmitDo1TupF+FYCwE2v9FlRJOHx+O/YWC2+VcVYzdNX9KUauKmm42sg8EEURZJuqng4Y
	 9wEqp4svvgBMkEKY/by3e3/OSLH4bZVTB5Zaf6R/JBEES62qrSP3g3t708EyDTmZuuTGO
	 Srq7vtPguHVKwtAPV5zOSQc7YyJL0ii+AOqz8emburusWcZeI8rMK6O5lEeD8wGHPmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSab12r2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8075D606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8075D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSab12r2
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b92245c36dso33210647b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:08:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798384092; cv=none;
        d=google.com; s=arc-20260327;
        b=i1NtCdZxkwdNygFpzpCxdGNHMDAQPyNG13/sS5vvc3xybnxXmEYtEHw7DRBUntOWhQ
         UzQOHfVtTE/MsrP45dLe/QrzO1a3eXmvGJPAN7LoQcoqm4CpWLUZRqMXHPPMUgDWnw+l
         H8PiiudlAE3yFW2rLLyNaypxSAWO8n6sIH+ycUTmJm0qmkcuM6cAACRziyg+tKyNcho8
         0Mo3jRoZw8xAgx+hjk9r5D0OtizsFQlAC8KG4BFBgba89mHMSRUXjQKLNrn35X0FYnrk
         OdwSGg8bAnzo5mTWUuNX0wO6EK0mj1t9QDf0WskMLhcOSjgR9h8HirvmImq//XxHIIL7
         k5tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d9RlYA84oTUZoT6vOLJVdejYSFWlYg9ql/sERHb8sas=;
        fh=d+YsqrbME2fFVoYjhxnC1mvr2wlB6wVR2Ny7/L17Aq4=;
        b=mvrCnkScV8hbZqd5321sq9MpWY/EHoknkEzg2S/ZJxoqbj8ola4NoTOKQhI9j0BpRi
         /GMCHFUYfcrfj0W7AAwCNbIvaBWb1bk8/jqhS9b42rP6gL7qnpcS6NpcEyEooh4hVPS+
         eeeCW23wOZU0Q6gujZ7kk+28XwcUksllAb7BO4gVj3QeP+63hW50kXkbtlSXxQmbflOB
         YinYQxOVsrAuwiu3B6CjdYwcoF0WdE6slfUvunQ6fRytygXvx4GfjfeG+ezIqhXaGmkC
         fkMtqJxIPR8FKUwBoRfIPQMRH4tUXmRSOLmDLiKxGYCuGEXBlWpSkbwAEBrIJojyBLeE
         rZ5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384092; x=1798988892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d9RlYA84oTUZoT6vOLJVdejYSFWlYg9ql/sERHb8sas=;
        b=hSab12r2rVQszC9I2K40X3NO2hIIcwBaIW00aH8Wi8uWdUCxM+dv6kVXSTt2fWPFwq
         C9x2Emv4/hI2NkdR+yCPsxEj+ELr3/GqrLAXORVURoZT+Q9lWIG69IAi8PwPFLEeIo2Q
         UQrLUgoaug79U5VsW8PwaJLsWRCxhgXBWCDisJOOxVH81eORgWLKWH3jgrx8p3tUfkma
         QAgcRt9qaE2prqbW6EjRWvUuRvnU2cqhjMjggf6Wc6GS8UsHjYbPEKuqHpCy9bx5SDwo
         fwm6ituwmAE4gZ4xNyaOzsAMHvS6ZAb27+/bXufd8DCEolOivD/K35mRB48G6nhIAyto
         P5DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384092; x=1798988892;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9RlYA84oTUZoT6vOLJVdejYSFWlYg9ql/sERHb8sas=;
        b=Dsi7X7UxMV08bN1905S1bLmQnncoxM2BjGzukppQuIMQBFxyZUCQNS6gKlNoGfSazl
         z+xwyqYTgdU7APgLaZEPvVIrKnCsDO0cwthZaXQguZ6ALaWkLfwodo6vSf2zgd1SoQB1
         t4qzhcs5Ct0tyLiTVYaohULHcadFlzVZI6I1CPRMcI+pvykYdDxKSXmL2vajNhBr5P4M
         2FNynTFfx4jVaH8tP3i+f85+6Ehrw5nCSIvKe2PMiXyF2vBHWfSfqmoTwMZrHeKAGRBE
         eWSe7IhQUsrEaLEe6KQUCk+lpP0NKkkwPDgVQRZkeUoD965YsQTnuW2Yd8h6fdf60gtf
         Mo8g==
X-Forwarded-Encrypted: i=1; AL+hErHAHh09cevGoM+jELy3Y9PV2c1pIo/ZJCx0F3WGDLteFkeE/RwYto4x7LaAO7tLH9O6FWoopm2E4WVw0rM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJzYz+CLu0KCX3l5Zn72a5cPefnLOGTWQ9ORzJPY5NiGKOQeH8
	APVHKtinD/PNzBGJi7OFx0kkCR0Omate9AsbJ843WEkxvEdXO3jctAvO6CLruJaTN7gAOXKjMpV
	nhtd4sNHjtmHtB6m20SjRbFR+gQ2D9Wo=
X-Gm-Gg: AZFdTZeW9HIJT5hXGkY9ahhfZJNGsreB4sGEW8XPDTwel+bFnvcxutVgfkWnYpwdzhq
	qShOMVV/haYjMWIjLLEDRY+C+RnqOSnsjjIh7D8tXN5RPa1F17CJ20BY414cWFYgorKQwERpwQ8
	g7oCzgOBD0QUJ8D1pE9ael3q/6HUpVtE8Dook6+ru5fzLRU6hLyK6W70dD4yfvbhhRBk0M2HpNY
	5XdFv4zg2uDUgPULwM1Seu8oquo2Eo6Uc7cP0p2P9l+LIYcVNL6Y4GUlzscZR3prEct9+d4QXQ+
	xtzNkbsSi8zVXytPgJM+93nHZL9Lcw2MxtVcUVvDV3/6NMzxIdOTXcTtNL7iy2pDFTZ3d52TueV
	wHmzULW5qSPhCJQm3ZmQHleWdA4+xo9a1fTFAHxyz85yesnotKSXsNLERb7PR
X-Received: by 2002:a05:690c:e147:20b0:8b9:318f:b0aa with SMTP id
 00721157ae682-8b9318fb84amr26863627b3.46.1798384092365; Sun, 27 Dec 2026
 07:08:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227082229.4072512-1-congnt264@gmail.com> <179835988453.3287.15715701097308518776@kernel.org>
In-Reply-To: <179835988453.3287.15715701097308518776@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Sun, 27 Dec 2026 22:08:00 +0700
X-Gm-Features: Aa3M54rmGqclefxYYccVQZOr99kEAbzOW9fYdspWVgMpCp1K_gJ8Cg4ZU43Rkgo
Message-ID: <CAJpJ=GsYH=6qY9W4AJm6fzZ4FQq_VbBreC+ScStP=qQF1DWgOQ@mail.gmail.com>
Subject: Re: [PATCH net 1/2] nfc: nci: validate payload length in core
 response handlers
To: netdev-bot+sinfo@kernel.org
Cc: David Heidelberg <david@ixit.cz>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 3:24=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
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

Both issues were found by manual/LLM-assisted code inspection of
net/nfc/nci/rsp.c.

- Patch 1/2 was reproduced at runtime in QEMU with CONFIG_KMSAN=3Dy and
  CONFIG_NFC_VIRTUAL_NCI=3Dy by sending a truncated 2-byte CORE_RESET_RSP
  (40 00 02 00 10) over /dev/virtual_nci with dynamic debug enabled on
  net/nfc/nci/rsp.c:

  BUG: KMSAN: uninit-value in nci_rsp_packet+0x3d90/0x3ec0
   nci_rsp_packet+0x3d90/0x3ec0
   nci_rx_work+0x21f/0x540
   process_scheduled_works+0x8c8/0x13a0
   worker_thread+0xb92/0x10b0
   kthread+0x318/0x450
   ret_from_fork+0x19d/0x480
   ret_from_fork_asm+0x11/0x20

  Uninit was created at:
   kmem_cache_alloc_node_noprof+0x403/0x830
   kmalloc_reserve+0x1af/0x340
   __alloc_skb+0x445/0xb40
   virtual_ncidev_write+0x65/0x210
   vfs_write+0x2ee/0x8f0

  With Patch 1/2 applied, NFC_CMD_DEV_UP fails cleanly with -EPROTO and
  no KMSAN report is produced.

- Patch 2/2 was found by code inspection and compile-tested (W=3D1); it
  was not triggered at runtime.

Thanks,
Cong
