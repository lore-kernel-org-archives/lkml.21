Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797793910;
	b=29SIqQ4KqTQW6I7H6378Tc4AES/partgpnxoLlyyrf6YHlT7wQybh3BTmZ+amyPyGBfQ
	 TP6zxXwx2MM1KL1dNKFr580Ve5rKonJeoZmyDG7NU/ODL1PLeimYEutcZ/zWLJDUNqSwZ
	 tgYZTr3QtbWBPnF3NhLkx0WGTaTkWlT6b+329GcjiShYQg5N1se6zQWWN2yuBRE4m6Zsg
	 AT3WS5l5IHxiLMpBqL+7s6sXkfpHL5ot06UN2D+K+pyN9cszJr5EqK+ERHLuErXc1iJLx
	 QEcCsamRYzONTD1wPlenv4D+EBJ/oyHZ4Q/FhPJ/3zvbQThpl5ix5FOv86vzC/nK4Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oqjz4IKq9hXghDt7GgrU4bQSi6vxaiYLfWBIIUzB2MY=;
	b=qdc77jMKqxYkVZTj0JfVYX/qMSSwCpGPG+FUQ75QydxUzk7mWA3uPO+7Nmv2EsxNcXmU
	 3mq4gYU+2+snC/AYBif1UPLsmt+P4DHDMwU84lBYKnfRQegKucy1a2QnXwMbXj3Gxi6th
	 lHwmk3uYb0JYRQf8YqKQapXHnIb/0Ew1mEbUKFXgC9GokIlm532AYREfYEGItBK/TwkD2
	 DFpmYzyfbShL/ieo2T8z20zZbLvJHNraFS4aNTs/rF55mbe0cN4Nj+YJzgjzT964G6J43
	 jWHbF7nDhegjOFsVMXQhsiQKDNgNkTQ7d3QX3/sJ9j08sBSFuQ6HgFA2QQX7y/ifenA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g77MxyEC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451BC606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 451BC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g77MxyEC
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-680b7e35fc3so3125241d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:11:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797793909; cv=none;
        d=google.com; s=arc-20260327;
        b=fQEYk/de/VaJBijqs0udYoAjPCxSN40bi/Cd745xWtvoXIU054jNf/DDY0NHbBEVdR
         Uuf3D13spPjuiGt4dWgiQsfsFwUqWgmb1r2PATT1UbSOC/azvfNexI7yhs4WFybLg9qC
         BMg9xWfnrTON530sd9MeccyMRlsU26oaSwev9BO6w5uxHoFXgZD4Jqdf2mtIr5xYudaE
         8FPn9sZLw888iYZCsDe4UZVdhRu0MzdCLODrz6PsnIcZGSN/pG8YYFCHPh6BX2FyzeG+
         igswYAPjW3xwxLjLoh5TN/kroHIPcGXf3nl1TUkCubmsL6yZTeDH1zIz9d8HHQIdkRgN
         ml6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=oqjz4IKq9hXghDt7GgrU4bQSi6vxaiYLfWBIIUzB2MY=;
        fh=y0BzwL9TSMpKIho+uQk/9lZgF5cP4ht61amGP617dYI=;
        b=qu0sWERpx4xQD9dkzyy97cs8LdeAyeBQpW8X9EieThoo9NF+Xs/m7riiKvTFeNjXKd
         pF6TdfehpdLvA3MMieV1UEoMJ28Vfnp4UEkAlNE2D1QsQW6BFl4ao4GDlgInuQDa1STG
         XtXF0ElL7gF9A3jMeppo+0kGDYYQ6rs1GSRKpTDZOadGK3bNs9qFwwwKdW0xKChnd7Xd
         iRopmUEzKVRYmdIM0jKviRsfcj1WjCEBZ37II6xB5xYKoZPSyieOwXwFgrp/wF/uW+z8
         f7Y3CH3OjUBMcNY7zuXfbQKZqR+kWgazpNTjZCKAmIIGVw6bdqE85G7QNqFFxdRQcVxf
         /G7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797793909; x=1798398709; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqjz4IKq9hXghDt7GgrU4bQSi6vxaiYLfWBIIUzB2MY=;
        b=g77MxyECeRJ5QX/Cnrg82T3bPmrAm0ZB3bJiqg0bUEaL9bd86fO9vZ/ymAOmSBkpzW
         ztippYJttLmdyoefz/lSHyJ2Q6goSdMxJ0pXNSh44ivUWCOl5TuCLAQ4pcF4V51AtQOL
         SkeIucQfDEC5AwHpbfpeAO3fkeDePE5wU6SQn68S0wtzi0/qJgKmLHoqA0FWk3JspGmQ
         e0alFY7S3XAoL0MWWrDWFkEitxEeMrlPmQ4gXt182ihgbxvQgcqQsR/3Bc2UbmlRmns8
         Q53755R8Qr4pCV0FtNf0ThD+eeZ06x7JyQzLwTTYc+qPZrrfjDxV02fP2PSyBfkGKI/n
         2HAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797793909; x=1798398709;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oqjz4IKq9hXghDt7GgrU4bQSi6vxaiYLfWBIIUzB2MY=;
        b=XQLP1PctBbRJepwMyPUpTo+xOYvRIYTIfFYoKN8yV+FjdtPQjMET0aIzLMTK+0f/IP
         oPrH3J6iwMXF8saztPJrp2RzxW3Pxk+UiAOcr6T+IvR0DKEiKXboqB3qDkez3taer5dQ
         lcgKS3WaZPuiIcLthY2znApCqfokMus7AM/YPNkex2nYFMTdrPnpT/+FXAYOwAVOnnvT
         Ie2vbrkS/hAZqqqXu0T/NKJGWsEcNyLO9fsqHvhfvNEhyifs3w8jJWfmoNzb2idTOO9E
         LBdHBKiYUH7MdnukBNKARWhCD+d+M/vpBmJNm8NqwI2x4q+QPChSKsHO597XdDiYjvTA
         uQig==
X-Forwarded-Encrypted: i=1; AL+hErEuS0bSaemmaZHoV/rYY5rPWjuqu2E1HWZdbgpEv2QuvHVMLehTPoyBxv9rWA3unx1JIyXpC/GJDDCum7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZI3JUgjOOOO8aXDBFi0TZH8tvUiMPc+2BgAkMK3CXK/Aqq6KH
	zzM42wJvc+uUhp6mxxvBRvkr/edaVyIe5h4cq9XBsboszzgQ664YBAi1xwybxRmSnc3hFRb8RSF
	JBc/JTuMi7qIr+hm3dPYJhN9HOX5/2sk=
X-Gm-Gg: AZFdTZdbWN9zZhY1YBR29JJV6y0zB+NKCVl8L7AyaDh4WgJ6OlskEmGLAHT8Wq+PBFH
	Ip5kB9b+SS+wQun+UmXeHpR8dA+q1weZ0PwkxBaK4XvLsYSydq95QQ15Towa7GhnHaEOQgHUrLV
	BYyL67H+hGyym2iMDVBXIV+qHlpgK1MiHTUOCoi/yjjG/e1okuTUM4tkYwj6g2E0txzgymIMOVc
	SriZhMj4MdxC4y4gcqIRCY7PAuIx5E/VEowuKhCCS4TIQFVfZZFgUaoqa5+uup4LKD4/E70RFyC
	8HZnDD5STaCoE4iSF4Ek20s8eecYSpI5VcVLkDWffHW1ncxaI7AQ3Q/KTdYEuz1ELYnwyYJxWvE
	K3wZ1w8WZUolmua2tJE5iClZek69yfrrDXCk8bp1VUkgwnt/GtEUabPaTPhOqQS2sUpWHBrTlqg
	wb+zTlpnVNo8O/YPg4DluboCuB4Q3GQeQNQXaQ7D1kHYkBN8bzuUk5cjbo
X-Received: by 2002:a05:690e:4386:b0:67d:e6f2:bcec with SMTP id
 956f58d0204a3-681d9ea7646mr1015782d50.103.1797793909290; Sun, 20 Dec 2026
 11:11:49 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 20:11:48 +0100
In-Reply-To: <awqdYlGwS7SHDiII@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <awqdYlGwS7SHDiII@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: No Thanks <lord.xidious@gmail.com>
Date: Sun, 20 Dec 2026 20:11:48 +0100
X-Gm-Features: Aa3M54r9jSehD48jYtZHii3SeRqzHdrQxsoOWIyAtYRoEmm8cNzJu9_5yr-f4zk
Message-ID: <CAJiLh+3sAdrJoy6f-hJPGN-hLOALiu-wTVJtTNhC2oxbeRLpBw@mail.gmail.com>
Subject: Re: [REGRESSION] ext4: silent data loss when a split at I/O
 completion gets ENOSPC
To: Zhang Yi <yi.zhang@huaweicloud.com>, Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Jose Fernandez <jose.fernandez@linux.dev>, guolingxing <guolingxing@tju.edu.cn>, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-ext4@vger.kernel.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Content-Type: multipart/mixed; boundary="0000000000005820c10663158315"

--0000000000005820c10663158315
Content-Type: text/plain; charset="UTF-8"

Hi Yi, Ojaswin,

Follow-up to my build/boot-test report: I built a parameterized fuzzer
around the same near-full ENOSPC-pressure setup (concurrent O_DIRECT
writers plus a background grow/shrink filler churning the allocator)
and ran it across a randomized sweep of file counts, file sizes,
filler counts and filler sizes, on the unpatched v7.4-rc7 tree.

To avoid a false positive, each writer records whether its own write
and fsync calls reported success before the image is remounted and
checked, so a corrupted file can be told apart from the two different
cases:

- "expected" corruption: write or fsync itself returned an error, and
  the data is correspondingly short or wrong. Not interesting, and
  not what this report is about.
- "silent" corruption: write and fsync both reported success, but the
  data still reads back wrong. This is the actual bug.

The fuzzer reliably reproduces heavy "expected" corruption once the
image is pushed into real ENOSPC (for example one trial lost 65 of 80
files outright when writes themselves started failing). It has not
reproduced "silent" corruption in any trial.

I then redesigned the writer to run several threads per file, each
racing interleaved stripes of the same inode, instead of one thread
per file writing sequentially, on the theory that genuine intra-inode
write concurrency is closer to what the fix's retry/commit-coordination
logic is addressing. Across 32 total trials now (17 with one thread
per file, 15 with 2-8 racing threads per file), still zero silent
corruption, with explicit ENOSPC corruption continuing to reproduce
reliably in both designs.

I don't have a theory left that doesn't involve either a reproducer
design I haven't tried, or needing the exact allocation/journal timing
your own report and traces capture. If either of you can share your
actual reproducer or a trace of the race window, I'll run it directly
against both trees.

--0000000000005820c10663158315
Content-Type: text/plain; charset="US-ASCII"; 
	name="0009-reply-ext4-enospc-fuzzing-followup.txt"
Content-Disposition: attachment; 
	filename="0009-reply-ext4-enospc-fuzzing-followup.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: 3675527164826220_0.1

U0VORCBUTzogWmhhbmcgWWkgPHlpLnpoYW5nQGh1YXdlaWNsb3VkLmNvbT4sIE9qYXN3aW4gTXVq
b28gPG9qYXN3aW5AbGludXguaWJtLmNvbT4KQ0M6IFRoZW9kb3JlIFRzJ28gPHR5dHNvQG1pdC5l
ZHU+LCBKYW4gS2FyYSA8amFja0BzdXNlLmN6PiwgQmFva3VuIExpIDxsaWJhb2t1bkBsaW51eC5h
bGliYWJhLmNvbT4sIEFuZHJlYXMgRGlsZ2VyIDxhZGlsZ2VyLmtlcm5lbEBkaWxnZXIuY2E+LCBS
aXRlc2ggSGFyamFuaSAoSUJNKSA8cml0ZXNoLmxpc3RAZ21haWwuY29tPiwgSm9zZSBGZXJuYW5k
ZXogKEFudGhyb3BpYykgPGpvc2UuZmVybmFuZGV6QGxpbnV4LmRldj4sIGd1b2xpbmd4aW5nIDxn
dW9saW5neGluZ0B0anUuZWR1LmNuPiwgSm9zZWYgQmFjaWsgPGpvc2VmQHRveGljcGFuZGEuY29t
PiwgQ2hyaXMgTWFzb24gPG1hc29uQGtlcm5lbC5vcmc+LCBsaW51eC1leHQ0QHZnZXIua2VybmVs
Lm9yZywgbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZywgcmVncmVzc2lvbnNAbGlzdHMubGlu
dXguZGV2CklOLVJFUExZLVRPOiA8YXdxZFlsR3dTN1NIRGlJSUBsaS1kYzBjMjU0Yy0yNTdjLTEx
YjItYTg1Yy05OGI2YzEzMjI0NDQuaWJtLmNvbT4KU1VCSkVDVCBMSU5FOiBSZTogW1JFR1JFU1NJ
T05dIGV4dDQ6IHNpbGVudCBkYXRhIGxvc3Mgd2hlbiBhIHNwbGl0IGF0IEkvTyBjb21wbGV0aW9u
IGdldHMgRU5PU1BDCgpCT0RZIFNUQVJUCkhpIFlpLCBPamFzd2luLAoKRm9sbG93LXVwIHRvIG15
IGJ1aWxkL2Jvb3QtdGVzdCByZXBvcnQ6IEkgYnVpbHQgYSBwYXJhbWV0ZXJpemVkIGZ1enplcgph
cm91bmQgdGhlIHNhbWUgbmVhci1mdWxsIEVOT1NQQy1wcmVzc3VyZSBzZXR1cCAoY29uY3VycmVu
dCBPX0RJUkVDVAp3cml0ZXJzIHBsdXMgYSBiYWNrZ3JvdW5kIGdyb3cvc2hyaW5rIGZpbGxlciBj
aHVybmluZyB0aGUgYWxsb2NhdG9yKQphbmQgcmFuIGl0IGFjcm9zcyBhIHJhbmRvbWl6ZWQgc3dl
ZXAgb2YgZmlsZSBjb3VudHMsIGZpbGUgc2l6ZXMsCmZpbGxlciBjb3VudHMgYW5kIGZpbGxlciBz
aXplcywgb24gdGhlIHVucGF0Y2hlZCB2Ny40LXJjNyB0cmVlLgoKVG8gYXZvaWQgYSBmYWxzZSBw
b3NpdGl2ZSwgZWFjaCB3cml0ZXIgcmVjb3JkcyB3aGV0aGVyIGl0cyBvd24gd3JpdGUKYW5kIGZz
eW5jIGNhbGxzIHJlcG9ydGVkIHN1Y2Nlc3MgYmVmb3JlIHRoZSBpbWFnZSBpcyByZW1vdW50ZWQg
YW5kCmNoZWNrZWQsIHNvIGEgY29ycnVwdGVkIGZpbGUgY2FuIGJlIHRvbGQgYXBhcnQgZnJvbSB0
aGUgdHdvIGRpZmZlcmVudApjYXNlczoKCi0gImV4cGVjdGVkIiBjb3JydXB0aW9uOiB3cml0ZSBv
ciBmc3luYyBpdHNlbGYgcmV0dXJuZWQgYW4gZXJyb3IsIGFuZAogIHRoZSBkYXRhIGlzIGNvcnJl
c3BvbmRpbmdseSBzaG9ydCBvciB3cm9uZy4gTm90IGludGVyZXN0aW5nLCBhbmQKICBub3Qgd2hh
dCB0aGlzIHJlcG9ydCBpcyBhYm91dC4KLSAic2lsZW50IiBjb3JydXB0aW9uOiB3cml0ZSBhbmQg
ZnN5bmMgYm90aCByZXBvcnRlZCBzdWNjZXNzLCBidXQgdGhlCiAgZGF0YSBzdGlsbCByZWFkcyBi
YWNrIHdyb25nLiBUaGlzIGlzIHRoZSBhY3R1YWwgYnVnLgoKVGhlIGZ1enplciByZWxpYWJseSBy
ZXByb2R1Y2VzIGhlYXZ5ICJleHBlY3RlZCIgY29ycnVwdGlvbiBvbmNlIHRoZQppbWFnZSBpcyBw
dXNoZWQgaW50byByZWFsIEVOT1NQQyAoZm9yIGV4YW1wbGUgb25lIHRyaWFsIGxvc3QgNjUgb2Yg
ODAKZmlsZXMgb3V0cmlnaHQgd2hlbiB3cml0ZXMgdGhlbXNlbHZlcyBzdGFydGVkIGZhaWxpbmcp
LiBJdCBoYXMgbm90CnJlcHJvZHVjZWQgInNpbGVudCIgY29ycnVwdGlvbiBpbiBhbnkgdHJpYWwu
CgpJIHRoZW4gcmVkZXNpZ25lZCB0aGUgd3JpdGVyIHRvIHJ1biBzZXZlcmFsIHRocmVhZHMgcGVy
IGZpbGUsIGVhY2gKcmFjaW5nIGludGVybGVhdmVkIHN0cmlwZXMgb2YgdGhlIHNhbWUgaW5vZGUs
IGluc3RlYWQgb2Ygb25lIHRocmVhZApwZXIgZmlsZSB3cml0aW5nIHNlcXVlbnRpYWxseSwgb24g
dGhlIHRoZW9yeSB0aGF0IGdlbnVpbmUgaW50cmEtaW5vZGUKd3JpdGUgY29uY3VycmVuY3kgaXMg
Y2xvc2VyIHRvIHdoYXQgdGhlIGZpeCdzIHJldHJ5L2NvbW1pdC1jb29yZGluYXRpb24KbG9naWMg
aXMgYWRkcmVzc2luZy4gQWNyb3NzIDMyIHRvdGFsIHRyaWFscyBub3cgKDE3IHdpdGggb25lIHRo
cmVhZApwZXIgZmlsZSwgMTUgd2l0aCAyLTggcmFjaW5nIHRocmVhZHMgcGVyIGZpbGUpLCBzdGls
bCB6ZXJvIHNpbGVudApjb3JydXB0aW9uLCB3aXRoIGV4cGxpY2l0IEVOT1NQQyBjb3JydXB0aW9u
IGNvbnRpbnVpbmcgdG8gcmVwcm9kdWNlCnJlbGlhYmx5IGluIGJvdGggZGVzaWducy4KCkkgZG9u
J3QgaGF2ZSBhIHRoZW9yeSBsZWZ0IHRoYXQgZG9lc24ndCBpbnZvbHZlIGVpdGhlciBhIHJlcHJv
ZHVjZXIKZGVzaWduIEkgaGF2ZW4ndCB0cmllZCwgb3IgbmVlZGluZyB0aGUgZXhhY3QgYWxsb2Nh
dGlvbi9qb3VybmFsIHRpbWluZwp5b3VyIG93biByZXBvcnQgYW5kIHRyYWNlcyBjYXB0dXJlLiBJ
ZiBlaXRoZXIgb2YgeW91IGNhbiBzaGFyZSB5b3VyCmFjdHVhbCByZXByb2R1Y2VyIG9yIGEgdHJh
Y2Ugb2YgdGhlIHJhY2Ugd2luZG93LCBJJ2xsIHJ1biBpdCBkaXJlY3RseQphZ2FpbnN0IGJvdGgg
dHJlZXMuCkJPRFkgRU5ECg==
--0000000000005820c10663158315--
