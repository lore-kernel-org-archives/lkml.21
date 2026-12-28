Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798460729;
	b=awSljKfZtye5JjsiAZ1eLZjNEK5DDrn4kneJTUYROy1FJzG1akQ36Jo/7tgpyUwiRvUq
	 AxRLEjZfN1zXt8wClHYi1xCN9f7168395Yu4Hkl9jungWPAUQuiWq9ysVYdnTDbG7B9YT
	 FRMfEZ0XNRP8cm58c4ACPNE/DF8Bqf4WaCdOjo583FN3AEg1BUwLhhy+xdkIkGqElMmm9
	 5uRbxCoB9TlZpAr+p+2ERSw3GdLszpiLbsNce8ZOgElhsgQ9cogVVvXyBNencn8gosCrK
	 AmbOrZYbwX5CV++LZF511iOQbf7JtRepIOIiBOUs/4IAiLwq4FILQW81WoIz9Ga7E5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oZ5EJ1uoZgGPS/Vzzup9XP5fJBnyALlohw5LFUz07AA=;
	b=OLbjHJIJjnG/jH5Phl+kpARZptGCTyCdX3MnKIXTsEn65iJauXbK6bvvlRVJWSLrHNWv
	 Nc7NAl4XGPStUCkH9THQyyrvcXSuz8q0+l70uNyaIUxpdtbet5XPRhZ4c0xsrBix87Chw
	 A5qa8O4G4TYu/mUjYMRYF6cN8cC/ijArGzcs5+sc/Xdgs49mcJhonxwEn/ijVuk+RO/oZ
	 KrkMXj+SBvzGAYq2N4QFvz+9fJh2c3uVk6LEkzlt9UDMqEfJWBEOVvIWyU/D8MFaHcgJh
	 JD7EEQPdf/iEAfzDXLyf2EFDRHgMFcYtCVHxAb5JZmidpdbkePWZEXUCvcMF/I0/skw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6lY0OTj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F166606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F166606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6lY0OTj
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ca0025c1so816301966b.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:25:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798460727; cv=none;
        d=google.com; s=arc-20260327;
        b=blLngG7Lp3CD9Ab1EoNZTluepK66YE5OU3utLM/Fo8hSuBagpzGIe7x3ne3Y7D3wX5
         cTQOjCL4+4xga3KYwxKDWZhZV24oydfKH3fuH+XXI8yeU6nIzV+g969VfS8WvSrWWFj+
         XJnm00X5Xljg1HXBlrDVUiTD5JurqMhJ0dvfNe0ezMy93Exd0jDLQLGkDo/fA/YAk5sJ
         snzzd/QQDPXZYZzx9QMYrad83eovwGMfzdIxw14bmI2LjQVq2zAUPmAqYJf2xCw8jSFo
         dyNHTgbriJ+2fqSLKfL8cJYfrUHyA1vzAiW8V1NgHvaBYcq8lP0wwg7scXSxwSBSzcAj
         AsnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oZ5EJ1uoZgGPS/Vzzup9XP5fJBnyALlohw5LFUz07AA=;
        fh=8BURVsGftbKnr+lnWF/o2EOeE2UXW10FgcQeFg7Qtvk=;
        b=bHDMnwpkBwjENnBYBTsaqWtn9oC1u/f8v/gSsP8NSEYTc0AxuO3GnrKSC2DjWxeA8s
         y3ArCil3/eNDfrxVhDvdwU5PaceqABkKEp1cOvnjdDmEzxi60OGSF2mfjW4J+xJC4rks
         Q4xg5AjAfq29ljvl9Lgym/VG6+8UykZe5ftZL0QBeUWbgn0E1zroGs9CTilNccw2ve5i
         pce/00NeGHliwAdFW/YR1RXeIAc0KX6t40nupm9zhbtS6WIBVPCthYq12cZcLN4WWVIr
         fpuQOO7gRCg0EeNO3RtHm/AqlWNqAH19JVAYPM/E9wqhZ7KiZ6KNNhUKw42K5S/GtLpQ
         /6dA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460727; x=1799065527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oZ5EJ1uoZgGPS/Vzzup9XP5fJBnyALlohw5LFUz07AA=;
        b=Q6lY0OTjkfgYBgBvMet3OfTjgKz2Gi32tnTlYHDQ9OOGip8PAAOqrd6guA/nysAZWb
         6pajaUZGtcfZHb27YzbP0D0d+v8V0rfBIbpbZ6s2rGPeissrJNr/wq7uAW8sLfazQnF6
         XLz8vKZohBP/hW40MKf/JYoUl9iKs5CjxG7LshPi3I+CBge4NAgqZ8wvRwB60eoyOZ3D
         oKBowezefgnihH8ny+W4WpXVvcVJkun6fp5bxyIWQMwpVur/vwA9FFy6Qz2si3wvtgQM
         sm+JiVI/afFtrHIx/Bi9W2owklW7eif+jZrn18obeU/66ecjcZ5P/5daHQYvjJwYmrrA
         Fdyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460727; x=1799065527;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oZ5EJ1uoZgGPS/Vzzup9XP5fJBnyALlohw5LFUz07AA=;
        b=MAriAy9oNSAz3nyWhyyW3lPfwvCiQptWW0A+eOb/AO8ZeXzg7YQhuhPfZd9zysFVi1
         m5YIm2Hbo5r57iMaYNnHrq4irNq1WoJWpi7ZGAduhCD6GHcpNoODl+fp/p4aEUvpEwc8
         Y7xCKNAe6B9zz8AVlj6vDWRNbTP8eqKKI6z6af9yCxxp7DjuMNixFdxqCuVYKWCjFhWT
         rB+O26/WokM2iUOUdZFfc74cFeXvUV1ExoQ4O5+fUCRtk6OCCJAKIkun+6rGJRIvpc1S
         SorVYqPtElZEymAwtjXHXvLT83RYeXWb3QYDq4FCwwU6ZfxcHy9bTmrIInVXOWiiFRpm
         yz7g==
X-Forwarded-Encrypted: i=1; AL+hErFwCxQm1Ble60LA4Fj6dLiRc/CI+//KgT8AIFKRNqm+F5XnWGw+UHKRJZcH72ZAQCyYNdCOxld/HgoYTvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuwUQJOwWSxw0CK70Haw5mEQTjMRFYNSysYCoZwiVVJMsgV6dB
	fRhkq6QUV6+I+D+zm12brSupLM85lvidiT0Azk+L4lDRhffA6+SznllSxndp3hxsGJUAXk9wnW6
	aQCXwZ+EsCzzfFK0+CVn5Kz8CHzqxkIo=
X-Gm-Gg: AZFdTZcJQDqB26cCvEdRT/3yhqTFLInoMj3MjHDKn2fqZltjFGg6THBNL+1QmTVccsr
	5w0p78ZR6YzfN4HBbb4jpKuHqSsLfdn/uB54YCDAtrFn1H1ZzZNdHi4HIuHxZbhs8Vpp99Ae5pz
	Re3LtpS221LADcxR0gqk9Yk5iXOgyJBcut1EbDkqkXqdCW49v9LQt2yDWzNxdUENWudAyTCJ75i
	ImcaBVNPaYvK4IGBWdy/D6nvMghUA5ADE/6rMigZAK3YtZunl25sBm9Nsga14etB7IODX5j0WrT
	KILLby2WsoRpEMtSADQPLX+e/M7Q8DIkW1SAhdfTbULs4u1sEtQda+0zohD+q9juGGJdKHi/Exp
	vQiBcPgx4JofOCkHTrXbAI+zITPp1c8me1Te39eUOAnuK2FR9xoEzQL9jk2zRH6hDri3HcxpqhT
	Xv5aFUsgUD8EHBHu+8+6oy24hJEcOulyl3ySUisoLPW14L
X-Received: by 2002:a17:907:3f8d:b0:c4c:eb16:4014 with SMTP id
 a640c23a62f3a-c59ea5e3064mr1088621666b.1.1798460726691; Mon, 28 Dec 2026
 04:25:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222165040.276740-1-punnaysharma805@gmail.com>
In-Reply-To: <20261222165040.276740-1-punnaysharma805@gmail.com>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Mon, 28 Dec 2026 17:25:14 +0500
X-Gm-Features: Aa3M54qRfBoOU6QPMq-aBZAspHg0czD4io86vynTp-UNKmuWmct3Ez9a_KlkhKo
Message-ID: <CADqcGBntLeruJHDwDOSoZ02VTeSQgW9Z0ToqCuopkVmU=Zd7_g@mail.gmail.com>
Subject: Re: [PATCH 0/4] platform/x86: hp-bioscfg: Fix memory bugs and a hang
 on unload
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, endrigo.pinheiro@hp.com, 
	filipe.rodrigues@hp.com, zhenwenliang@google.com, linux@weissschuh.net, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 10:20:36PM +0530, Punnay Sharma wrote:
> It was not tested on HP hardware.

Tested on HP Laptop 15-fd0xxx with the driver built for 7.3.11. The
auth_token leak is gone, and unloading during writes does not hang.
Password, sk and kek writes were not tested.

For the series:

Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Tested-by: Muhammad Bilal <meatuni001@gmail.com>

Adding Jorge to Cc, please include him next time.

Muhammad

On Tue, Dec 22, 2026 at 9:51=E2=80=AFPM Punnay Sharma <punnaysharma805@gmai=
l.com> wrote:
>
> There are three memory bugs in the Secure Platform Management and passwor=
d
> attributes of hp-bioscfg. The auth token can leak or be used after it is
> freed, the password can overflow a buffer, and the sk and kek keys can be
> used after they are freed. Most of this happens when two writes run at th=
e
> same time. Module unload can also hang if a current_value file is being
> written. Only root can write these files.
>
> Patch 1 fixes the hang. It has to come first, because patch 2 takes the
> same mutex in more places.
>
> Patch 2 fixes the races on the auth token and the password.
>
> Patch 3 fixes the auth token leak.
>
> Patch 4 fixes sk and kek, which Zhenwen Liang reported.
>
> All of this was tested in QEMU with a fake ACPI device, KASAN, kmemleak
> and lockdep. Without the patches, the tests show every bug that they fix.
> With the patches, those bugs are gone. It was not tested on HP hardware.
>
> Report: https://lore.kernel.org/20261126023542.4161884-1-zhenwenliang@goo=
gle.com
>
> Punnay Sharma (4):
>   platform/x86: hp-bioscfg: Fix deadlock on module unload
>   platform/x86: hp-bioscfg: Fix races on auth token and password
>   platform/x86: hp-bioscfg: Fix auth token leak
>   platform/x86: hp-bioscfg: Fix use-after-free in sk_store() and
>     kek_store()
>
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  3 -
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  2 -
>  .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  6 ++
>  .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 61 +++++++------------
>  4 files changed, 28 insertions(+), 44 deletions(-)
>
>
> base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
> --
> 2.56.1
>
