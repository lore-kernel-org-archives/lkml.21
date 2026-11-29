Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984466;
	b=pdRN+Kn+yZSOvs4tVan2irYSah1669T+UfE9CLX1NHZ705/0A7A+M4MA46VltaxfgXGQ
	 89/MhZyBBaPQAUNppAXZThIqCmPfSLstTpd445LdevGycOcXCN1yoUBUEdQQvPxg43S/x
	 k2k9HttsR5LA5Hp4oa2oCAc0dztzS3QXf5Am8iG8/dl9jDOUni/NKHt4RzmBirXcuBPrp
	 mVKFemyEd/CWbWNRoESxGX1Hzs2NfAH6x3P0RdqBZn1q59FhiVVwwf1aS1BqofhKtqwbV
	 F1mgfqU9pYQyKAhcKOxdClQM2Jteg9yYm+Cq+w/eLyIx5vQIO20x7BhlgSlVZotNV0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yFspi58N1GPS0rLd4rRw+vooWBlDA/OBdNszlqJ3BjQ=;
	b=GFQ2HzfHTBtnX1yHgr2lhy/c/ytJ0x0Dlo+AvmIyeHzgAqGNnhzHsan3+h0btXyP3t5d
	 064yNI7D+ji/prL4obU0gR5aGYv87HjmXQGzFX2LSSrSKOhmO9KOZWJ51yoB8C3FrhKOd
	 oY4Mr45b7/RqzDwwas315pCTIMysEjxR86124h4fqS5SHmTKs0fY+5P9NSFIALF1lQB0r
	 nhVI6SwpCFZ1yYdSXrtWunnNWGrsEkW3Em0pA8FXPVEtX8itIfj2A5y5u24/xRIawcpNN
	 XkTxHJbq/yN7XucsK8ARlxo7RgIMi43dduTVivwWc1oCkvIAQE7JfMzGWocXi2/4aQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=iZzwCZVY;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C2A606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C2A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=iZzwCZVY
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-38692f62b22so14299222eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795984465; x=1796589265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFspi58N1GPS0rLd4rRw+vooWBlDA/OBdNszlqJ3BjQ=;
        b=iZzwCZVYyDVGJ05tUSNN3J/XnPx29JdL9af0j5K30nBebojw7Fs2xnXGymMqyPjyvX
         NU7uQmrLQ7vvCVx9jMA2S26DYWTfA2pncyg2Gp7QipD9iPUlfxBF+Ao6IKVbVV1cBP2q
         buqs0b9CrZ3VdRoRIUMh/k7XS4WeWBc5iPxvOrla7QEQlLnl/qo0P4SkxhBFxGR+6nZy
         tJEqR8LLmdpcsc9S+V2nEVpnIU887FuciLa35ctNlp2oc7Mn3O6YuXxE2slvs5wR8Yp6
         WsfQxcmhPMvrm2RSdwoxqC0fylZRLaMJF5pF3GkUmHmVPRGFUrjaYtc+9L04wWBu4562
         B5EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984465; x=1796589265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFspi58N1GPS0rLd4rRw+vooWBlDA/OBdNszlqJ3BjQ=;
        b=Wz2gs0cT+TGHWjasiljaxHL8HSBpek9/4aFmolgsKfAr5nXLGKPgc47UiFXUSP5GWd
         m7TfEK86Ub5xZt9q3H2q+78wKr420eM/lDq+O+Df9mpRV6uD9ja4Ax38xfpyxCfZjoQ3
         EPOSbwQ+w9E2tOQ9NTl5WjGFWUJyJUMdf/xEqcATPBR0QP97C8MDGjsg7KfCMVXJ7kIw
         h23hhfYvJDWPTrGpCgdnbTnHqLODMT+NWR0YamsuAJolVbY0LHjvoG8HYx7gthml+1UO
         paeAo83xWDnvQpU75WXHQY9aj8dMSJxm9vwqVp8uP7TRiyktGlOuifsqPK6JcJlbjlLu
         ZXPA==
X-Forwarded-Encrypted: i=1; AL+hErHKHLxwaZnTayKbREIGJftFBK/C8jeBfuUn/aJ0h0Q/214d+WMimltR1KClYlq+GW8CRqSglIYJOM52uuk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+APU1Q6hJcxiH6DmuniJcS7TEriLpSR66CZXJomv6R1YEVVFEY
	XOELpZgvR/crZ6p0fD+EyPqoySzosMsJe2zMo/yFHqAMIRWDeAkH1tt7z5ZBJPKBXWuF9bEUP1K
	5cSLjlYpS2Du2jkcBz/UkHliYyvJBSOCzFmIIflltWJCkK9v7cdrL
X-Gm-Gg: AZFdTZdPPQE/qg8xcbJlzK44rj4C5m5kZVHlr9JybdwuTHCNjYqC/fDfsjMrxVHJG82
	CAepzfW6X8FHi4QdIY02N92QGw8ISxTAoEUE8BubuQ87OFp2DhlgAeg6nTLM8qBVsTcYwGLKER1
	WULYIudheOVOpd3TSbLzmw+q96YIgKgC2Q527OSDxISDF+AAk9yCVwFq230KkGFla//f37xrRC5
	d7SH1Aa1bt+/PWFaZUw0YBkGBoJJIxUju+dsPqRBrxv370Hb8a0vpMTEs+PWtHT6KWtnwQ41d5G
	bglf0Q6rSRytDQnzWWbDgYlcfRlhJAvsWg/HSpc6bWqbN8DKVLm/2gZ5Gh0SApJlSyn4Yn5Zft+
	ZdHMLWAutgXF6MNp4Ri8Zy5BiU0o=
X-Received: by 2002:a05:7301:fd06:b0:369:f05d:6c5c with SMTP id 5a478bee46e88-3856f549471mr30537328eec.28.1795984464677;
        Sun, 29 Nov 2026 12:34:24 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385667decddsm5163204eec.9.2026.11.29.12.34.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 12:34:24 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Dmitry Safonov <0x7f454c46@gmail.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm/compat: pass on the translated length of a socket policy
Date: Sun, 29 Nov 2026 13:34:21 -0700
Message-ID: <e1f89dcb-9236-4232-814e-7504205508b1@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <5249741d-fa84-4d54-bf77-45f48dbbb169@mid.andrii.net>
References: <5249741d-fa84-4d54-bf77-45f48dbbb169@mid.andrii.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

The netdev AI review [1] raised two older issues, outside this patch.
Adding Willem de Bruijn, whom I missed in the Cc.

Sashiko (netdev AI review) wrote:
> This is a pre-existing issue and was not introduced by this patch. Does
> this translation also run for x32 tasks, whose layout already matches the
> 64-bit one?
[...]
> Would compat_need_64bit_alignment_fixup() be the better gate here? On x86
> it is in_ia32_syscall, and net/ethtool/ioctl.c already uses it.

Yes, confirmed on ipsec master with X86_X32_ABI=y: x32 requests are
translated as i386 ones, so their SA and socket policy requests are
refused and a NEWPOLICY loses its template. Gating on
compat_need_64bit_alignment_fixup() fixes it.
x32 readers of dumps and notifications also get the i386 layout, through
af_netlink's compat copy; both fixes will come with the other xfrm
compat fixes.

Sashiko (netdev AI review) wrote:
> This is a pre-existing issue, but should this translation be limited to
> IP_XFRM_POLICY and IPV6_XFRM_POLICY?
[...]
> As a result, a compat task's PF_KEY socket policy shorter than 164 bytes
> is refused before any key manager sees it:
[...]
> The gap came in with 96392ee5a13b. That commit replaced the
> in_compat_syscall() -EOPNOTSUPP refusal for all optnames with the
> xfrm-format translator. Could an optname check be added to this fix?

Yes, it should. I have that fix ready as a separate patch, which runs
the translator only for IP_XFRM_POLICY and IPV6_XFRM_POLICY, and will
post it with the other xfrm compat fixes rather than fold it in here,
as it is a different bug.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/5249741d-fa84-4d54-bf77-45f48dbbb169%40mid.andrii.net

Andrii Tereshchenko
