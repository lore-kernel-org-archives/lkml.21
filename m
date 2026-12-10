Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796940866;
	b=j4KXvs0mZtPrPk4+4YAfJg3BIowEl/HR8EhEgOTwylh9t5hxRQs75Ybu89qg6Yj+NNV9
	 z76H3Aetd4JPWT5M6ZnnRCL2NnPYN2MqgJOcHnprHaVDYggPVpF3rl5qXGBx8uXrYIBVk
	 c4A9v2ErPoN++m9tfaSE5dpY78H+CXaFg7+CuNJrPULRoAI1QpYWyLlsoHtpaBAVnBm2u
	 0dgqB317DP5fbvOISH1Lj3gHshiWC3hv+bG4avl+h7vChjKhoMmKEayTFhJLcgdIZWqDs
	 OcdGRprPSYjyDwlcYlTuR8jj7sAiVmcJPy1za13Ck1mG/fxVMQWcPLkP4BgPnCnX+jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QlOYCGeVf8ZWmJp8B1eTLy7Mtj2NFu2haDprncFcKoU=;
	b=AjjpEXaGEfaY6melNJEjzVXMUPmy7If7s5ZjX2/foKDdh63ygC1yTldC2N/zS2kMEo0r
	 ZZgHnfkibn3Uc7VGmtvKB/+Wuyhv9NdXYiJJD03+UKZ4NT9tJ+h6+hTE2deAV/C3/TS88
	 g6C6M9XnelU3m8By9sBAm/KjolHNxRY2u1jJsnac/r8678i5fapaIzXjh62uYtPH7eYJ0
	 QO+u8fEF0ZOfF0h/e8gO9/b0JQNxIoWjlyCs7QWrCtdzXwYcUMPNLu2yI7nr9BV+p2ZuH
	 Zy8g1fh1+1KpN3G7G9lrWI8TKG5sVYzPAUekBQtU0+ZLE30ONoD2ZefB86Lo0/xK5NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBppRqlk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2050D606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2050D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBppRqlk
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5e346b658so400887b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:14:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796940865; cv=none;
        d=google.com; s=arc-20260327;
        b=Y0FkncpxU5JZ56vwkvxxDQydsE8sng0HkQ0+dyhDOdirRmgRYL/GZk6zkNmgcq4I+E
         ltOzI2zPKeMllUWJ2gV9W1pwL5rsWHoW7EbV/WGOF2FGCu3N8IPAcDuQV1DgwsKaxqIS
         ObutujdPYcPZVxmgboytr9LHzo9y349SGN4CGEQfV1Aw4w8epupq7/kXR3x23L6yNz8G
         3s982kH3gLdxJqK2xeZeOfma+uHTLwgjzBRzLvfaxvrGDXSGhH9L500o7RdzV3hP2z+S
         wfrnIEt0Dhg8KTuXmxTjv6IiW2vyuMnp0RS4qSOALQfYG/FR9wriCWNqXD3Upnmc3Uu0
         luYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QlOYCGeVf8ZWmJp8B1eTLy7Mtj2NFu2haDprncFcKoU=;
        fh=JOjVn+mZEAWYcFe3UfTkfVwGFq9YUezZVhbOk77BfzU=;
        b=GQ6WbFo6sMWaLNdwYeyUUu59vQgkWtoLzBaqxpCn7t5D0ko9nEN8EZpZHMxEWd0hwn
         w2EK1WyAzfGufteU5FEuL0ghlZjnca3z5vLz1M2zA/h8HY7q4V/n6HgPLSxoMQuftWwq
         ur+yL8QZ/JrDzuqHn0ogzr27J71nC1fOop3/bAXz1V0ao+esJb6PiSa6hr+R/t0LQei+
         GxMbtYaHTjIvuH3hnC5kcB/icRUWsB8y9v1VESPi6dEl/KlZg4jICkrLgjGyEBbFtEdF
         NPSdBp5WSCk2ho6Nf+e65Q27hWwmRP52BdkwC5deLGyVnP1Pg3+5Z3a/Dqo2tO+9uSWE
         f6/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796940865; x=1797545665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QlOYCGeVf8ZWmJp8B1eTLy7Mtj2NFu2haDprncFcKoU=;
        b=lBppRqlk3JMIhRHSNtFhDoUzfxBszRnS/D6uHWKApYAE+9hlaIZ+evqpyPOjrSIj6N
         s63fK/qbBe7XeTe8hd0nHuFINeomjeBgpFpHZtPJFdCUVYU8GxzpLljQi0Y+6SM5SGDi
         oHs0+RI15bTc7OV+PkjBxU1lLYXl1vdEcanPtqrshzwiBMTrjlZXXajEzukWc91NdhNf
         aHqPb7uc6z6lPuR7SQcpdb3iTPoeevlJxAHjdWjjdiRplLCHwhZrEAT+UZqPK4GJCJ1K
         WPEFg/n+qtKxELxFi8xVSZ2fvyWUt0XtF9itb+w6RRWqBUSClEhl7FVcg6GiCUYmCO2J
         UiIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796940865; x=1797545665;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QlOYCGeVf8ZWmJp8B1eTLy7Mtj2NFu2haDprncFcKoU=;
        b=IT5VumXTkpqfup080cJNXtPBXa+6QcN2cz0t/NI/Mdghrm9zbdzFbP6n6/5bSD1IN7
         NB6xC07XHmj/Z+nU5tx8Mg1WofjQQwkfld4AedD7aB13+8LqXAwXEeG6MihpdiIGy0vg
         U6hSeFYhaQ7OAPDXC2aY5TfuBNMzB1sS+TRj5iHDCznH+mqteFQpkHY3RmpY74a+PIvB
         bB3zIsmsIrSMSrrVwHEn5ZzQRE7LImt00bhJkKKIXFsW3ql32J8hYDFAKl6z3ehARZXf
         6pQZPpyAJ4eZS7twi0p3E1MhNuX2A2BlRfCue8aqPBx++4rU6dmEYlo0/q+pPKwPyj8t
         EHaA==
X-Forwarded-Encrypted: i=1; AL+hErEmI+ZIMfCpjmTlzwTkn35qEMAG2h82mCu4XufvgxeXGiemI4rR41UP7H4FZwinHYHRSPk/TpvsXjjxJK0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PYHC+7QhGyhBpWnwLp17Ff+O4LtHd1sUjpLRJIUeRxSVIi4AX
	YT7RSF06BMGjmT9g9SLoyxzss/gBHzJezApSuAjd9fwzJG7zQO+gx6D4khl/9mRASLD65ltGBWU
	YTupXURcIwVCz0JShCx1uw2ovUV+/k+G2KNC5
X-Gm-Gg: AZFdTZeSMEWG+f7o1W2omQqp4mlG9QWSkK4om65nnfmXbpkhPfgFYymMXU094DQ0tyV
	G61AQZv9FlXcIUyo2YFXr08dO/W776X+baemAQdcIWxKnvMG1xQ0w6O7tCMoaJgrDdXChhaDzeu
	tEQYqNxlzxNE/FKNQ9E4YltsEi7nvrJgHqA9phkwOgLdbUprKTtt2lZvDRraP+Qj0XfvpaGytcs
	w7zPJ67rU1KINcPmJuz07byh4k0Ulq69l949PZqP9HD7UQgREb+nlhP+9w6Xxp78FnejS2niJaH
	Y7PJYMPQ1ISg2KW+U4HywYJe/U+rKtTOQLzXixScRdS5FDkk06GZhKNBrAEIe6nB2L4Gk5Qtmzk
	SlG1lwPlqX0Bb7l2LkkR6qdyvCJ/ecanBiIK4dwo/xTEhF4ehFAmJVO0+yr0wck5CoQ5pvC6LmL
	hwxERzeKM4NoliWVE+BJ5TqFo2FWjXqNAgF7atAyIPPB+VhGH/kdPN8m+YnLQ=
X-Received: by 2002:a05:690c:38b:b0:8b4:c8c5:6b11 with SMTP id
 00721157ae682-8b75ead1be9mr4319327b3.36.1796940865144; Thu, 10 Dec 2026
 14:14:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210215230.929887-1-cochcoder@proton.me>
In-Reply-To: <20261210215230.929887-1-cochcoder@proton.me>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 10 Dec 2026 17:14:13 -0500
X-Gm-Features: Aa3M54o_-O1JkQgA2u7FyqJlD2q9zkIu9owyTQH-QrxXFZ5fe3fKbzU9H0gKOuQ
Message-ID: <CABBYNZ+bJHLCgiVzNomSR2m0tO95HQ22KHu1kpv1MnhQ1NoW6w@mail.gmail.com>
Subject: Re: [RFC PATCH v6 0/2] Bluetooth: Load LE connection event length hints
To: Kyle Pepper <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, 
	linux-kernel@vger.kernel.org, artu72@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kyle,

On Thu, Dec 10, 2026 at 4:53=E2=80=AFPM Kyle Pepper <cochcoder@proton.me> w=
rote:
>
> This RFC lets userspace load per-peer LE connection event length hints
> before the first central connection or parameter update. Loading a hint
> does not schedule an extra HCI update or report that the controller has
> changed its schedule. Userspace can load or clear a hint while connected;
> the next ordinary command that carries the hint will use the new value.
>
> Andrea measured two Cochlear processors on an Intel AX210 at a 20 ms
> interval. With zero hints, one link often delivered about 25 packets/s
> instead of 50. A 3.75 ms hint on both links brought both to 50 packets/s
> in that setup. Applying it only in a second update cost 10=E2=80=9330 pac=
kets at
> stream start. When a processor rejoined a running stream, the joining
> hint alone did not prevent overlap. Reapplying the existing link's
> parameters from userspace restored its rate.
>
> For ASHA, Andrea estimates that one encrypted audio exchange takes about
> 1.7=E2=80=932.0 ms at LE 1M or about 1 ms at LE 2M, given his packet size=
 and
> link conditions. That gives userspace a starting point when choosing a
> hint from the interval, PHY, packet size, set size and expected retries.
> Android's 7.5 ms hint for a 20 ms interval is another example. Neither
> value is a kernel default or a guaranteed controller reservation.
>
> To address Luiz's portability concern, the interface exposes the hint
> without choosing it or retrying links in the kernel. Compare per-handle
> Number Of Completed Packets over steady playback, then check startup and
> rejoin separately. Completed packets can reveal a sustained throughput
> drop; they do not directly show the controller's event placement or
> when sound reaches the listener. Reapplying parameters to an existing
> member remains a separate userspace policy decision.

It is not only a portability concern; users may have other devices
connected alongside ASHA headsets, so we can't just assume a fixed
topology. This is probably why no other profile has attempted to use
CE Length and why ISO channels were invented=E2=80=94to have proper QoS
settings and synchronization with CIG. Now after a second look I think
the 'proper' way to handle this (apart from switching to LE Audio)
would be to set priority and affinity for the links. Priority is
normally a vendor specific command (some firmware handles this
internally with profiles like A2DP, but that requires intercepting the
traffic). Link affinity probably doesn't exist outside of CIG which is
where CE Length likely comes into play to force events not to collide.
Therefore, I think we will need A2DP like priority to make the CE
Length stick. Otherwise, we avoid collisions within the ASHA set but
when combined with other devices (or a scan) it may still be
deprioritized, causing audio hiccups.

> Changes since the sent v5:
> - Make Load a store operation, and use it in existing HCI commands.
> - Keep peer parameter replies on the ordinary HCI command queue and
>   leave existing asynchronous HCI request matching unchanged.
> - Match stored hints by identity, echo the MGMT address, and keep the
>   hint separate from ordinary timing and auto-connect configuration.
> - Handle opcode-zero credit-only events independently of completion.
>   This correction is also applicable without the MGMT change.
>
> Bluetooth W=3D1 subsystem builds pass with LE enabled and disabled.
> Source-based GCC and Clang ASan/UBSan fixtures pass 24 checks each, with
> five expected failures among 20 checks for the base credit handlers. This=
 RFC
> has not been run on vhci or hearing hardware. The earlier BlueZ CE
> RFC is separate; it does not validate the revised Load semantics.
>
> Previous v5 cover (Message-ID from the sender; archive not found at
> preparation time):
> https://lore.kernel.org/linux-bluetooth/20261210190849.254178-1-cochcoder=
@proton.me/
>
> Codex prepared the revised implementation, review text and tests from
> the v6 re-review and the supplied maintainer discussion. The earlier
> CE source design also received assistance from gpt-6.1-sol.
>
> AI assistance: gpt-6.2-sol
>
> base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
>


--=20
Luiz Augusto von Dentz
