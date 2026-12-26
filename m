Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798312450;
	b=bkd0TzJsBsKev0oUc3JMjTbUBVF37V26lMM7iuAAM9DKWNQ6kjjWFlWQgn7b/kZXpDIw
	 ZMIaGc1MEoOXQ8LNrC5eBanJx86MgpqcyRHATsnnr6GLGrE2vLI92aWo1jfZ35iw0J0Rg
	 EZopP0TA+wRGAjs35I6QW+4+sdtxY+aN/Dw/Dif4WJMYnwWdFYzVDhgyFogPhmKdH8fjV
	 9M4NaT1HSmK62WBXKQJvSi3AHI8Ma8iDqYRvKl4QvyLLxgx1ojOJAV+T4VqC9b+vfaQk4
	 t8hsQuIAxIsY7RzoWSbjG2/wA+VaD6uRP4BjarcOVwsJOXVvv5itK4sCYfUd2G1U69A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pKq0weN2bbGD2tsHdA6uu29ZxbeEwezZ+muUSJ5Y+OI=;
	b=sl0CIyJ1vgZgfWYEY8JUDYfnGgac+meUtNbXaVDINkIKMyQmHUKnoEjG8rZugnYov67o
	 OOhD906BAkHGJw8tZ7AHIRfxho2Uq98KYxPacWhd4CMmSwcu5BIHVFKbrkHexFMBKC3PN
	 2uuHk2u5/p2HFdkxxI/EMDpI8ungMV+QzgJFY2EgFQ9FyRZZHkTcPpSl+sO2X+zlD4zo5
	 HoCTHxVoGkyTPY0dz+ZNzEUstmgPkw3WVGNzB0cvqhE8BtxM95LcgB6xHoFbPRXcLc07E
	 hOxkYki+4EVGz+noZWhpKPhplhdl6FBEwqY6WC1mgui3cXM0pRfZ+hV+Qf9vo1aq+6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VjWdWID3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16997606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 19:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16997606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VjWdWID3
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-681ead3b7d8so3597354d50.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:14:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798312449; cv=none;
        d=google.com; s=arc-20260327;
        b=LvOT3SUsrktfyTXB8LApQ0i9FcZ2NP5tyF4D/tiYL2ZVCLI2XvtvvTW07MZ59Nz+ZN
         FK/n1+JJ9ki+aPSBWiFh57+2/EnjMFsp0PXFV9FLv806+6QYaSjaiTh2pCxmc977Er16
         kQb9JByjXTkKQWrN+pWzghJR5SkXwXi6quUIQzam9jtDkQV1eqxtIoMyHYxtnO6NyOZ7
         8w8ZO8RRP+7Tn+D+YJJYaErM0oN0hc69W991Ort0dzh2PqE0EqTPq9pIpo74CNbUWHgI
         6ehShYUR+2ym+U+TDU2RjiImIVPChx4LnjoQy8HlC1weq0sIOM5ZzT7b3hafn++IoV/G
         xxRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pKq0weN2bbGD2tsHdA6uu29ZxbeEwezZ+muUSJ5Y+OI=;
        fh=93KhDBZT6KG0hQDkYlk3OeQ0+bX2NjIpG7r0zmn/efY=;
        b=AhfVl0USUxJIrA11q+YlsQkfgq+WK2ProT+/+2myLxHqeDMqAZGIL7ZIipuZv0aH8u
         Gkilm93iLGkL1+d5J3TMCy8OI4k9Yo5ChJ1l8Pefx2fZD4Iu3CJgSs7VelV5Q9zS0gah
         sapgV/GuMRCWeoaifGLOQV96CMHXe5nvOtF+0cffjd7YIlsCz/myTulcvKTiWOaWhRIn
         XpPFFOy7S8UCoj0oZn05/sJIYHx3Pm+ZPFMjsSv1aDQDM/ESDM21wJLsy/co145btXqg
         iYpz65PtVBfgLzKERddTWLSJZ4ay7scwP7EwWLlq0Csob4Q81qL07FZgwZjzvjemDbXp
         RzVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798312449; x=1798917249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pKq0weN2bbGD2tsHdA6uu29ZxbeEwezZ+muUSJ5Y+OI=;
        b=VjWdWID3fQKUwQnJIzMB6kZeMtv+jhfzbEyTGpvNY25PD+fsyBWhWiBWkJ6weEryBz
         HADKh9Z9Cm3cgZIKEQjqMw3qKCAnrYbCRFJo7y0Mp0868gwmZjPFaCqsB9PtkHqT/TsR
         gUoafwpZhEoxwy+9v4JDOqW2UPMYAqIfrPpf0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312449; x=1798917249;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pKq0weN2bbGD2tsHdA6uu29ZxbeEwezZ+muUSJ5Y+OI=;
        b=PVN0KTFdm5VaERPZnqQiEc8yhrMPhqUROtqdFmxGSFMgEXTnlU1pjjQRevuHO9Z5Cn
         +Fy6NmgJCfW+OyRuBNnBx0QMaeavDShbY3rPp9CadJreDa2Wt73R3ReCBQ2rBwHuLEup
         pgSacW6B2PpaBzyZTA/5CMLl8uw2NmXm3mOHnXmXZ44zPuE0Qb8bnsoEGoPxCzr78i7j
         IooABgCw6VFRFwkMNeyD2z4C8m9QH79jVfwHEiPAL1WMrGNpytRUjJ0AeDHokWr3ahw9
         bzig7m83o7W386SgXCaFvADIDH1+/nCg+QJceU4i1RmkaTbcgVdht8oyA8oDh38UECE7
         jyHg==
X-Forwarded-Encrypted: i=1; AL+hErEffACbXLDxRV5q/uJfM7QMqzHur/kyuMiLcpG107o1v6uwdsQFIYSZ5ySKqzp5TmRdVkWOl+FVpa52/mE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7Q6iZCR9NJ64nyQnsL7VqoQex49GMITFvjtzHtn4muyNZsxTn
	3id5aeZyKQNGvr7KbjaA41SrwvIlSRiizllUQFgXVsE8VLxbCn4wzZFWrXsMwA0rj6r4cdnGOJL
	O9BSCKXNoIj2eEvS7QS3BF1yy3SYCSYzW58BBNtKK
X-Gm-Gg: AZFdTZdPqLmU3MeZmyVGFuVvQm2NwkiMw7DG3atTNPZpHDs7fip9iNZorbC00Z0+2je
	xuhdtVTKov+KfpQpdZarNThhKRGcbopE7rgTMxt4jpyvWCIzJdzwSOsCI34Rg9P0LNxchs0lYjO
	uj8WV1t5QTDcS+4kukJuyjNX3aG/yggjO3kztLgiHeGg+wEj3BtRdPUXNXy8YkIpZqG27Xna02i
	QJN1X3M0RTJ05dCAOeUugALM4HmeFSMbvuOpkPcJqoTlaJf9XMXmMgC36D15aQ/qNLMz5S5pDZw
	GGlYqJQZrwXpsKs7HGUpZ3Nlw+dCTn40DOru3AtpmOtNPigSHcwEXGJqknipXIYi1UxNJZNh7wl
	MVUG++sbTIqI5O0h4BrUjRDO890+RoN9nEfz+b8r/IFmqOKRyZpljbDMLmjB4/JCeqXtbY5XXNA
	==
X-Received: by 2002:a05:690e:408c:b0:682:2cd0:7b83 with SMTP id
 956f58d0204a3-6822cd086b4mr2031711d50.133.1798312449174; Sat, 26 Dec 2026
 11:14:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com> <tencent_A2C759C88A03DCDEEED7A82AAC5E69794E0A@qq.com>
In-Reply-To: <tencent_A2C759C88A03DCDEEED7A82AAC5E69794E0A@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Sat, 26 Dec 2026 16:13:57 -0300
X-Gm-Features: Aa3M54ocAYdf6EB_eKiYwOrjMeGTsLfQ2vecDrxkm9PrKon8Vu_1NT1WrwW0CB8
Message-ID: <CA+NMeC9OD9XDSc+7p+ipYiVomom-PpJNfseHhOooQr_sbnr7bQ@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] selftests: tc-testing: add qfq reentrant
 qlen_notify tests
To: pikaball <pikaball@foxmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 10:33=E2=80=AFAM pikaball <pikaball@foxmail.com> wr=
ote:
>
> Add two tdc regression tests (7e31 and 7e32) to qfq.json covering
> synchronous reentrant qfq_qlen_notify() triggered when a child qdisc
> (netem delay feeding a zero-limit pfifo) drops its last packet during
> qfq_peek_skb():
>
> - 7e31: one remaining active aggregate (triggers NULL pointer
>   dereference in qfq_dequeue() on unpatched kernels).
> - 7e32: multiple remaining active aggregates (strands an unlinked
>   aggregate and triggers a LIST_POISON2 GPF in qfq_deactivate_agg()
>   when deleting the stranded class's child qdisc on unpatched kernels).
>
> Verified in QEMU (KASAN + CONFIG_DEBUG_NET) with tdc.py: both cases
> reproduce their respective panics before patch 1/2 and pass alongside
> the existing non-scapy qfq.json tests after patch 1/2.
>
> Signed-off-by: pikaball <pikaball@foxmail.com>

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
