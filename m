Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797019627;
	b=3y3bkUghzOeFGVLMhso4pIU9zXDUNaeihqXc5TNATVU6ArUHBQEHVvmYPtrrCnMCGLSk
	 QnAQvOQ8VHYA9Qgpfu5aMw7AjL9zhuNcJuLASF4ZibqwdkjTWaJaPwem0vZ/tI6Jyc9gY
	 /ABsY8nKU32HTndUoNQHRvnnI09PBuCYjxcBpjIdnR8gnIdxOxgWpSeGKqCmF8Jt+KKtz
	 0jhdL3ZRXC658/JHIRXOZqkZNTRiY54zgxnuzeXaRGUqhuzwVCryh51r24Tap469+VQeo
	 /1XcIQatPtu2pZ70p/lin6GO/G2Xxs/0ekUoiOBpVSNump5di35sHYymIMG6KOywBWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019627;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=0yHTRuP/GkB75aS3QKlC8GkgaSytZiL5d27KSyp9Z1c=;
	b=kfTLK5dD/DiLYW+svTYE/gxfLtAeUEapuwi/+JtWK9fAUiUuJUhYbyKgYnfQTE0vKDR1
	 HaswxSGJnPD98xYucYtqA97W4m0lcsIQnjljb3wtY91NO/WEQB9NjpYKltT3ViIuVxevr
	 AlGlWeBvIEaO6pDUTfAmwDmATY+r+QiDmmImGyolOabxldh9oUGGlwKW+HPmZX+VNqTYj
	 b53TFyO6rYGKVhC8SfODo/OsuWl5LCyzEvoUlfaJreI143KUpqFtiCFSsKWSldZTElbws
	 2EyeZs5A0D5e+hqEIcS408ZNZ8rZasR+t80KLBZyqHwTVomSuDwqKNrvZIfaD7aThRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQMPWAXK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RFa7maFJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D13606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQMPWAXK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RFa7maFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797019625;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0yHTRuP/GkB75aS3QKlC8GkgaSytZiL5d27KSyp9Z1c=;
	b=YQMPWAXKghJ4Hne5ockFOvRo0lCipB9fRRkRFoPNjZEZsg8qy4yp3O9dQGnqiY+DZFz5OO
	CJCbQ1dE5w1foqF9Os9I81cPFcyTChJSVzU2xRN0EFqGZKXujFhDmRWe0hrWPGFHKa9MUx
	+ZNDk+uNX2FAdnGsI8KA7EC6yfdh6iw=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-611-9olxwuyZPV6z0lsN8siLZg-1; Fri, 11 Dec 2026 20:07:03 +0000
X-MC-Unique: 9olxwuyZPV6z0lsN8siLZg-1
X-Mimecast-MFC-AGG-ID: 9olxwuyZPV6z0lsN8siLZg_1797019622
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so2036956eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:07:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797019622; cv=none;
        d=google.com; s=arc-20260327;
        b=EpQeKrmPXs1Kg6eqNGfFMzqU9YyKG9p8WWiiaeiIKOGeMTCpJ4ZQKNE5hcg7zEWfxM
         DEJBQ1naM1M1OOBGRiVLlo6MfpZyuPOCu5AEcmMnJQSsmMZG2K1uW4HFlc7JHBzxaukA
         PQoaIuUGJHQnnRYpYaghAeZ8jsIwKfZ2xd/dLhazGVHaC/ltqLBwgKxHoip1gPhlpcNn
         IcyfG6eGttAjyCQK63YCzoYAeA0ynUqXHW/fXStRNUUO5VW+m9Y2XM/t/sDWl6tgaxwQ
         V1FrJmGYlud7xHFMvXkJaqtgc4VFPfmt4xrGZDYGaO9Ie8ETcJF4qfvIiAhRP+3hWjpa
         atdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0yHTRuP/GkB75aS3QKlC8GkgaSytZiL5d27KSyp9Z1c=;
        fh=nTk6BsG71iQZF3hY6QXjp5S/fXNm98YiHr3QjMd2HwU=;
        b=kdq8XWkz6pSLQR8W5YUS23PrBZ4S/ELJj6rK1HVr/1rInUGlF7u96UH/senvbe3xr8
         9HoFo4SLFJTk7UwlwKc4Li9NTEj9nZFvur7cDWNVe0ahNyx90aWGBcn80pSiu44A8y8a
         vIQubmwo22LM1LSZ8y8FRwZuonlZygS0T6A1DqIbwtgqg6y2vmohbD2LGcJUUqLg2gCq
         hUeLe2x8CmQv3dbdNKRcWM1g7auVShLkqO6LLv1ODpzUp0+LioxFxtHsuyglCAlTRJl3
         A3QgE/PwuVyq/6qmph6awswB7Q4/VS8mdrMY/NJvi4aw8ZGPrT6stRLktt2VGwmZT7Om
         hNaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797019622; x=1797624422; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0yHTRuP/GkB75aS3QKlC8GkgaSytZiL5d27KSyp9Z1c=;
        b=RFa7maFJc/+hH7hx10gEBV+PRNOmVajsQu/PjPoELn85MC7yi7tDFjex24GpGU1aBl
         9wDXiO/cpQrkN9+GDirgKYb9ZScx8IX/x7FVPpNf+x+fUppeacScGcvWMpWTmUAQt82Y
         IeERZFWrfk/YDSP9Bj8r0SdiFp+wOmghxeW7dMvx97tedLF7kX+Xyr4ZxKxDBokWPHNT
         TykS/FbCfboLOMed2/fwxBJm62J7Yg5MEOui8PwvtF+NtjWE+FbDzjMzMBkbe6FYiKbb
         PdGZ4ee2ifaDXAwBs1cQRRROAlxNsWpqIM/ajbuDjQitOzQnbKOSofChvtO1bYka0396
         BKbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019622; x=1797624422;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0yHTRuP/GkB75aS3QKlC8GkgaSytZiL5d27KSyp9Z1c=;
        b=ScObsqdbvTEJhPB2Ve7NlC//EGw8+zArq3P9YfUwXwwPi7SJkxm9LQJ9D5tJgspsHk
         kstUY4fW4OR8oyR3xPssmnlz1e7t+dBnoEfCohcHHPItOxJjLlhlRq6sU2cGKOujT5LP
         fY202cZSjeO3NlNuMtZn0fEF2IFTrmd8EX95MDj9e318vttMyvJB8rrY5w6goCREerHX
         iqbZb3aP37jjNrFVtQ2uBK1KsEmyWllmKMcTpG4L+jOyNDuJa2SGaxdCeqEtlJ4yGd5U
         ZCbj06popLbDBJm6OVxsbnimjSmbLUU2DV95nR2fK+M6l0kYedqzZPkvqUW0FLGyWKdV
         ZR7A==
X-Forwarded-Encrypted: i=1; AL+hErGbRGQ08eyjsbzq9eTc7gTc2iEMt9IeFxe+dsiiRRoRBG22bLIDzLhVFE93duf76BvC3mhyzgsLTLMpx/I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNRHy9FgUQKGGWA6C2lBjZo4U0p+/0JqINuNrieCBWyO5ir7xW
	gXQ20n6YFYWK34q7semSpN7QJPEbYae6Wq3cpAl96CPgIIUmR7Zqe6/eDpHkRaPtCQex2S2WyWz
	zQptQj2HsGlJm/Zy1XqtmU0AouC45cPcq6WWNfaKB6bHKquxEIvXZATxuVKUa53o7esLi0DJ6LP
	uIYZNkrG0Q5eiWy84f/4Dn2lTioT7tY3Di1HA9rZ5SSf3ijwJKnF0=
X-Gm-Gg: AZFdTZeP9GHqNYIUHOhF8qamk3z7sKZP407CWOYfQzv7FVQwgKi2JyG1A4KCoHNXeBy
	YxokaVjzueE/kLQoT7LzP7T6yt0b7WHbH1I/q3hgyEhRqcnPgUbZFKtKsNOvop0d55z4/HFSpkN
	GF4wl5oEyaZYsk88XZBIp8FaCXdy4GkcnlFCFfZHA3Hkx8lXLqJHQ4/Bnm
X-Received: by 2002:a05:7300:4355:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389e35d918cmr4458824eec.16.1797019621577;
        Fri, 11 Dec 2026 12:07:01 -0800 (PST)
X-Received: by 2002:a05:7300:4355:b0:386:c6f9:b56d with SMTP id
 5a478bee46e88-389e35d918cmr4458792eec.16.1797019620916; Fri, 11 Dec 2026
 12:07:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DxEeQKDWrzNCkaCZiHwuriIndO4KvFQlKqnb@talkjune.com> <M1b2AVfimC8OSBbYpkNVSsTW3sntu2Gu3Umd@talkjune.com>
In-Reply-To: <M1b2AVfimC8OSBbYpkNVSsTW3sntu2Gu3Umd@talkjune.com>
From: Alexander Aring <aahringo@redhat.com>
Date: Fri, 11 Dec 2026 15:06:47 -0500
X-Gm-Features: Aa3M54oGx0tukrPiaLFmqwI6X9Nx6_Fe5G31zK-DU1JOU2uNxpZhUcSFNC7-h94
Message-ID: <CAK-6q+hpU10ufBFtpVYdD_mqkb-s2AcUDk09FQqsZM0ggs_tiw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dlm: check the slot count of a status reply
 against its length
To: Mar Dominguez <mar@talkjune.com>
Cc: David Teigland <teigland@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 9, 2026 at 6:50=E2=80=AFAM Mar Dominguez <mar@talkjune.com> wro=
te:
>
> dlm_slots_copy_in() takes rf_num_slots from the low nodeid's status
> reply, which receive_sync_reply() copied into ls_recover_buf, and walks
> that many struct rcom_slot entries after the rcom_config without
> checking them against the reply's h_length.  rf_num_slots is a 16-bit
> value from the wire, while ls_recover_buf is DLM_MAX_SOCKET_BUFSIZE
> (4096) bytes, room for 251 slots.  When no listed slot matches a member,
> the search for that member reads every entry: a reply that claims more
> slots than it carries reads past the message, and one that claims more
> than 251 reads past the end of ls_recover_buf, up to about 1 MiB with
> 65535.  If an entry there holds a member's nodeid, the 16 bits after it
> become that member's slot.
>
> In addition, dlm_slots_copy_in() previously read rf_generation and
> updated ls->ls_generation before checking that h_length covers struct
> rcom_config or validating num_slots and the slot array length.  Because
> dlm_recover_members_wait() ignores the -1 return value of
> dlm_slots_copy_in(), a truncated or malformed reply could overwrite or
> zero ls->ls_generation even when rejected.
>
> receive_rcom_status() sends a struct rcom_config and as many slots as it
> counts in rf_num_slots, so a reply from a correct node always carries
> them.  Check that h_length covers struct dlm_rcom + struct rcom_config
> before reading rf fields, and validate num_slots and the full slot-array
> length before updating ls->ls_generation.  h_length itself was checked
> against DLM_MAX_SOCKET_BUFSIZE when the message was received.
>
> Found and written with an LLM coding assistant.  Tested with KUnit
> tests on UML with KASAN that pass crafted status replies to
> dlm_receive_rcom() and then call dlm_slots_copy_in() as
> dlm_recover_members_wait() does.  On the unpatched tree a reply that
> claims 252 slots triggers:
>
>   BUG: KASAN: slab-out-of-bounds in dlm_slots_copy_in+0x39f/0x680
>   Read of size 4 at addr 0000000080417000 by task kunit_try_catch/28
>   ...
>   The buggy address belongs to the object at 0000000080416000
>    which belongs to the cache kmalloc-4k of size 4096
>   The buggy address is located 0 bytes to the right of
>    allocated 4096-byte region [0000000080416000, 0000000080417000)
>
> With this patch that reply is rejected, as are replies truncated before
> struct rcom_config, replies with zero slots, and replies that claim a
> slot more than they carry, leaving ls->ls_generation unchanged; replies
> that carry their slots, up to the 251 that fill ls_recover_buf, give
> each member its slot as before.  Not tested on a running cluster.
>
> Fixes: 757a42719635 ("dlm: add node slots and generation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mar Dominguez <mar@talkjune.com>

Acked-by: Alexander Aring <aahringo@redhat.com>

Thanks!

- Alex
