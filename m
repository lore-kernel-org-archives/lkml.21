Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797028945;
	b=ebYY5Zcu5WTVttyjWm5S8UGN0sIAj7hXtefgcRSynxQvFYYWl8BBMmcRl2eKVUY+ZoEq
	 N7V/rPT5Hq9/rPgE1OpUl9GwSOsCrNjakpVk7FdMl1+YhVGTCPwpdGpu3EpbkxtivCRW5
	 e6EBgcDr3py7ppOMX59m0WAkls3dRXJlPZ/HY6WS8J7i60Hu5ftfnfuf2vfQ3Qh4DiFrv
	 tOnAtlK7lTeDpZouhQeHKYRVay1ERL9XOKw901BKuXMxAFcp4ziHVAExN2AM4OjUUX7TN
	 KTo+WePYk6RPRilYY1elGPXiOUMdcJZyu9DUk2qoCm0ysPHivv3JPn14OJSrDQLib4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
	b=JeNPzYwm5hTTFxKq0tvMvN+SzcKCdldiQxDEn7wDNTCGTSzRafXYX0Cc4vnsVP/aLMFw
	 3CTpdCIPnCuJPFoNbi9mYvrlrell+oD8oXeiJpCs1OvpBhfCFe3xAEwoh9e44bGp0wWrS
	 3iolJNWwhH1uRz9Y+ifZFpf9yNiVyhso4zOlacC6JS+WCq2rVEHJGkFz2gAjGPgEXS7fy
	 qAvilUI0G18qrBKZdwW7P8FB9DufuWn/z84s9dWovEbnYCurhQjsVFxgOn505LjsqK2Yv
	 2MxBe6Bb0Q6DJscUiOB/Rv+Tk5JYkX7aWQXIZ0wvC8XxdF4Evb2dDMvuYPXdf4+rupA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6ApWp6G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3AF606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6ApWp6G
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db89857abso1710235d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:42:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797028944; cv=none;
        d=google.com; s=arc-20260327;
        b=S3XIVNTRNlt3Ew/C1j9qCkpYsKPeqdRv0vhv2imDj88SbazatorwiyAD1dz7LK40aw
         85jhPYaq13gly0DuwrT7lYwQulCKhNMPtdeRalyN13tx/fB3PHIB+w8xKI0TinR7Q9yh
         eI/I+2AGKLJT5dA+JwukySLaxg1wMQv1qB+SbSXKa0W7FNSl+iCi8JT0fTDpt2KSWOub
         39zDJ+QH4fPYfHoHs1FhJS8/j9X39c3QeZMIv856rT2suvsfxofVRrqNnfG8G0PvKJKD
         IjCe36m4lZOlsNGD/Q6dQ9GAVGB90ZegdFvqt37HtRSimYTlhbalUWed0Qe5CWDTMqro
         86lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        fh=EomN6e2WarANixdzC2A/zNP793vPUXUgzppPmOTQbT0=;
        b=POke0FKbtAWawbDzxLa+82WhJzLqnhwa00l0thnVb3uuYf2bjv0Ytu1hYRieMzB2Wb
         YWBW+6D/h8zJfvMAS/ZsJBUd0B2WZBZTMxNQ9EUBbgJ2QOnnbBpFXoWjkKm1ZNa9AVb0
         6bju9S1+hG2yuZpmscA1Inyxh6cqt4tiGSVq76MjtVWpn52pzLfeZV6o8CYyIDlw2uJJ
         FfM1XmJPKnvHHh5G+Ce6Omv0TnkVv5ol0H3QC2iSOLk0iFBZziOgdq/5+dui3nJ1IakC
         uvh6d1mfFh3RXDxbNLZz/j5tYu+6GPBeXzt5wgrjcfJlYsyAzXPUKCjhUNgxhzLERJEm
         bpDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028944; x=1797633744; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        b=E6ApWp6GLW8PNsmP+pq8qHIVUetyeF1NE5xJGkuMYUtri/PGo6G0kfJ5yssHA7KNoh
         5+Z2SZT0ETik/8yCqpA+g5Z5BVmlr/+FnZ4kOL3JcpzVsIYNwjhHlpOCUPsn6ndMB2FJ
         ZSlf3kkrJvOaE5BgfLok9ldlk4JY9J0FAqt+mI5T5SJk34rf05GBvymA2BZdO9ys9t1r
         9+sJ26e2i9XjT1P7frFag+o5WlykH+4XjJoLOcUUd8FrYpl1xcaSYEMyg/K9tYkB7f4F
         uCG0yOSJaR+tvtNFiKuDj1N6jDnvseFD9SYeIw2+tDHVPyq/DuHm6mK3u+MKv7gF2sWW
         SZmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028944; x=1797633744;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        b=nToZj9DKX4zdWgtZe7/dGt9tvHV69b3NQY4zAUmBT3y8UewcdtxLJZv7+WGViJIXAN
         IsnSG8CJEkHb67qnYXGfW2vpDmRZgthoxB+79HPF15oWU8sjd1qT/C8kWNmVkk00/gtK
         psyvdOXIDH7FVmxDWZTYMgFUJkVv5bidGhJglVjUA8FnskUjfWNy1KVw12rp06cthwJ8
         M8n0+k+3f2HHk6g+3ywUUDdfEw/6zOTgRHqct2gsRBWjttf9qJxYwCgw9JaGDIY8PJ1f
         nSaZ/DR71kxu1UczyiDWLA18SGIHh6IitAa15DQFiFRmMShEhxF9FgB+j5ZYm3kwtyjt
         HUXA==
X-Forwarded-Encrypted: i=1; AL+hErEqpHTb2rdmj3yEgLiD6FaWPkQMpjlfpCOuseGrXMA1C7W6juuN7BD95yn03Twodyi3Pl5Bck0hR5SD2yU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFieIBmnDNOY4xXydL+qFgkotTEF6ly/V6SvvcCIQP04KUHBRpu
	gwrQwG7LrlwUrDwyzNq9PN1gEDzUF25OI/VVIivf1sxKVzbE6OXCm91UMqrhw2EnvCi/pyyOXlR
	ESbEv4eXcHDwn2FOC52fhkIR8YxvVo0I=
X-Gm-Gg: AZFdTZe5GfaRN3zMSZ5IU4aRdRjjPNN7zIbYgpAXXmXWbq/bnattF1DF2wFNY+KXsOj
	B8tPUL0Ykq8b/XyWpz3F6kDseCi3BM10fDh/pskII/QXwefVuPa5CKZyF+Aj5HuLCVRMs+dO2yd
	0JYbsuXHzsAtab8Yr5Bx5tLLkPUpFUe6IJiTmP0Zb4H7FKXNMzkZlzgBXnId28GUJxuK5eJpfgH
	MP+aPn2rCswasT7vlWQv2RNDSQveZoBIKEHbZZKjkuQkmHRqW2/jHF1OQvaq9+FkzEwfugGq2qn
	8u2FfT/u1yYiql3uCGZKOY/v/Iv8Nj8KPoTiYAVS03c2x+mrZ7B1aH6jyiN/S7kSbaD6sq7ap4F
	cppwl3V1ISplrlGFZj1MCgLobxNV7IjXY5CAnswjJ7mGWdGZIXYmwNaeSrMeA7bZc50T0+efDlj
	ThiWyCoM8DzMB/u3JDeHDblh2BG9C8bxpoixUZjaFNIUzs0Q0lTrpBetAN1+nuq0CPxAYkJt3bW
	FFWiw2iLbmXvpGH0zLWtyYBHhPQvcXWrJW4h7tsIA==
X-Received: by 2002:a05:690e:4388:b0:677:cb43:4b3a with SMTP id
 956f58d0204a3-680501e6c22mr1195586d50.156.1797028944517; Fri, 11 Dec 2026
 14:42:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 16:42:23 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 14:42:17 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 11 Dec 2026 14:42:01 -0800
In-Reply-To: <179702839082.3307.10475762083942759217@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <179702839082.3307.10475762083942759217@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Fri, 11 Dec 2026 16:42:23 -0600
X-Gm-Features: Aa3M54pWaaJ6EFO8YKqyieEcsl763WxegkM0Y916SH77rD7mUcT941C91aXYfik
Message-ID: <CAKb52UT4dMsD2Vr9UiU0N1LN6j6OdWOkhLfJ0a939xL4foP8Eg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 0/5] net: ethernet: mtk_eth_soc: add
 support for the MT7620A/N frame engine
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Russell King <linux@armlinux.org.uk>, 
	Sean Wang <sean.wang@mediatek.com>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Ho Jie Feng <hjf3108@gmail.com>, 
	Alex Guo <alexguo1023@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime).

I found both issues by code inspection. I tested the fixes on a ZBT
WE826-T2 (MT7620A) with the board and DSA patches applied. I don't have
a pre-fix runtime trace for either issue.

For 1/5, mtk_poll_rx() used the descriptor's L4-valid bit to set
CHECKSUM_UNNECESSARY even with NETIF_F_RXCSUM cleared. With the patch
applied, I toggled RX checksumming on the conduit using ethtool. In
each mode the UDP socket received all three valid IPv4 datagrams and
none of the three with a bad checksum. That checks delivery. I didn't
trace skb->ip_summed before GRO or observe bad data reaching the socket.

For 2/5, mtk_remove() called mtk_stop() even for a down MAC. For an
up MAC, unregister_netdev() could then call it a second time through
ndo_stop. Each call decrements the shared DMA reference count. With
the switch driver unbound, I unbound and rebound the patched Ethernet
driver with the conduit up, then again with it down. There were no
refcount or phylink warnings. After rebinding the switch, all ten
pings through the WAN port succeeded.

I'll make the distinction explicit in the next revision.

Thanks,
Gleb
