Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798564736;
	b=5f5vNMBqhgQ2OJmMogCUtEnCzvvtMrdVDDPQ/qNsbaLVM9WLXkXDEFJe2MXZ39OXupFW
	 bJseAwCV8LNWjUgxDJGsuGRFW6rccEWdexy26Zvzf0z7xcWRbN4X2W8aTMw9VudCEr0xX
	 e8znC/LaxF2Mx69nO9XMgUfJLK1CfIP/lXSy5IVT84G/gUr+u2TEHNi8Ka8/1tu0UPUHp
	 n8zZJC5HMPViKgk+aMadfkuUlmOrknQJkGFtGeIQEsRKECvPEQNXgynQP3SuIn9cBzaNL
	 jm4ToQ7LZ6/l2+o10bYB2suqwx+zRBvrRiOQ1pkwBFNqkN02jzcPBPNMpz4it+/BfxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
	b=qkNf7PSGC9ZYHsXlYfOxEPU1QhKcU/xeloQsaeRfTvUS2+nRDwrhN+zvOySRMGZf5adX
	 uUcpoZ8AF54CzCxoWUs2KPdTzhgkYhs/9/OzPZROwZPpF8imG7HyAlhLQEb4mZroyq4sv
	 QQwP7UTy32QocCInW6QvuzzuKUwo9rooY3I89Je78AUStrLWmRngu2tldyC1EDZFn1tak
	 8PKDEF1RIfLnrGMMEmZMhOy47w62VRg8IsWGG6AUkV9PgtYbumFOBVkBjOp/nXDcOLexe
	 cMlvawyEt+4XZ5aynsy8mIhOWeDMfYPPlVgGeSb31umRhpu7NLcTpEHW/oaBZCIDqpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiEDyxfU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BDA606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiEDyxfU
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681f48a0295so4505233d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798564735; cv=none;
        d=google.com; s=arc-20260327;
        b=dXAxbaumq8oboxyeoE6Y+LhFisTmG3OVtCEfcitfb+7mMsDATwjtCDDwkf9r88hcQ/
         iGflpLeEDznRlujP0sUle413UAavMdgchudEx1ihpEzQGZeEJz+mooZEE/NmiCZ29UJK
         TUIuwg1GGXDLLpGDgsw+t4Q2TaByJtGLo9Fnbjl4HQk9KAyT6MNCkwAwzF6c8SEKUQEy
         tWlQMoQXZOoS8poooTKXYiOqc4ACAwPBBlaqLZuLBXSptd2iKZcYnuunp5UTydeNpHIm
         iqtarZLJpYiyNyRzT39MRpAyT+diDHUQyotppRZyLSpSvCBXi1omOqcJOwvc9rNChSiX
         BV8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
        fh=TWhzOpNqD4RVeWmYu+9Gy5eMizjLL8bMdzM6EK43yW0=;
        b=sZdktTxaCdIQ9otCyKf1Fvmf7lrdO2fUzJrjQC8HeFmxMgjgdrMNm4RoDEqGpNTlQr
         OmkVa5AfHUsBctLgYYO01iaiP4RThSsM/RUWa1WlElRJNoYQjGfCgwUmoyn/hOTzxT8E
         sePzVtQSjgeyRMt/lBcYGxZUIoLHu0gSoCez5Shfj0lgjkaMQ1KTMgE3GFlvgVrBsyhO
         2mKb9qWNig0PnietBrxbbx/PoYYpFc7jAI4fpdJ6gLv1hDAFlapF8hTqZnpdebOvmiIi
         bZyML8Oh/8+cGtLmNRK+tZ+aSZ0T8LqRRF/uGifV6cQH0U21kXE7JEVqxQVu80AHuvt/
         BJOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798564735; x=1799169535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
        b=BiEDyxfUl/mST1q1lLglLKWmUCZiGKLeWjJUzYdBtSJBPjRjvVPAfvTVygycvUBfho
         I5nbf6sW/CKDcPLYyYCMdHG2vhY2PoPrF4YtN5/0DSeuIcorFmYLuM9gQjN+SKaY7FoT
         pEp/4KKeQdpR85xNkUoiOVo+G/ScWmpSnQVJqItLHvtBIDUyhY869vI267o/RBCfFbb3
         tv/r3ywLA2qdeqGGYk2T6QMhdVfmmhZ7DztDhB+GGnrzvKPs5mWhgUt9w01+buow/vYv
         gnjh521PXDhRAGazHncJ2pCtPxKEM/6VEJtsRdiW+FNFZ7UfNQPUBPbC4xBc2mS8s/DX
         qztQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798564735; x=1799169535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
        b=tSnlSuBh5DAopv9nYH670//NFdPf2+Y+EhChqwcrIXZvqTe6ANl3wbl5td1Pie/Mr0
         8wTqUK5jwAQpm8pOy6aPKK75u2LZl58WAC2Y8bdOAV9PV8zUgvoJLKBOHRcrQR+YO9Wr
         xRQ1hhDC6AifiCuhCTQGsRHOfRa9CAYfHkuw5tEFTB+DcrK67Zke6HPLZYFVIVvhf8o/
         Q4/OgXzHPaqXKHhg3NhfQyZZvioHRfH7L0ZMqPmu2wXaL2IWBYRda+WMMunrvrZ69wdt
         YTg3CPTx1jeg+ZeUrMHirmy3GHX0yZqTu9Bl04HP6B7zxfsUvCr9CA2sNRVnfht78N3R
         h3eg==
X-Forwarded-Encrypted: i=1; AL+hErHF5x7966gV23gaUzn87fi3HU1kmJrv2FXriCMU9/zOPepVKd+Hio36bBc3WaegKeKiBLA685hXOjzXfRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/1Yq0n4hMFCS/2ozoXkVEZxBayqJJMdV/aZg+cyR7bhjzKxIr
	lAkiw4jmpoCqFiCLJWxV60ispanoLJNH0jo/KsDvFqduwzFNJ5NyJDHzYqdZOahkmlCe5CjKOr2
	DRMzQwbbO4cB4McGoz9sXTzSQIOIEGY4=
X-Gm-Gg: AZFdTZfsbTJF0Mchuphw8n48gQebW146W3S/q7YFsfzRdaHo/cEnsPSYukiTpsqJg59
	Gna1oh0PXpnAwvwsldBz7cZjSDOI524At37zA5Bl+CKyWWGyedsj8a5LSl1u/SLyFiWMGl//Fgb
	oA3cAzR3GvD9m2RWPSUPr8ccsHIt3WLqIofpzBHvSYXD3I3sWePA+Jd3zzjD0zCBBFypBa392Sx
	YDZwtzoXWEkn9NiYdWz4EDe3TJ9q4Nc4r0G04T4IJfTwBaY6qxXFo1o79B6G63Z5+H+QKUTPRsT
	Rmnbh89skKo8kzSf/9TefTgy0btj7ik+6Ua9dNqb4r+oevtbQk9Q5qEuTKE+2rwqgeagRMpWRSH
	PbEo6JyiTLj/w0kpQpX0PO0Tp2R1i1FWMJuJF0Ag/Rq3x1Yam3fbAeQaX5UDyR0b6wiMIReU1J+
	9z5ThDpK8G0XDz+APz9StLFjYe5nEzKwlepjZl
X-Received: by 2002:a05:690e:4812:b0:681:f5a4:c278 with SMTP id
 956f58d0204a3-6820eb78772mr3558778d50.80.1798564735487; Tue, 29 Dec 2026
 09:18:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227092827.19088-2-bestswngs@gmail.com> <179855814569.2435140.6550107355122681933@kernel.org>
In-Reply-To: <179855814569.2435140.6550107355122681933@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 30 Dec 2026 01:18:19 +0800
X-Gm-Features: Aa3M54rBjAbUEy5WnmOlOtx2SHj5P0cLwNJFNmx3feNyzJC3DYiSBK4sN5VI_No
Message-ID: <CANgPUi1Rb66FPFFonvAAuf1Y78BPBBZgGhHiDcBHHVuX1iZojQ@mail.gmail.com>
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
To: netdev-bot+sashiko@kernel.org
Cc: daniel@iogearbox.net, razor@blackwall.org, idosch@nvidia.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, bpf@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu, 
	stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:29=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> New issues:
> - [High] The fix caps headroom only when it is supplied through
>   IFLA_NETKIT_HEADROOM at device creation.

The bridge/vxlan ratchet is a separate, pre-existing issue that also
affects veth. This patch only fixes the unbounded
IFLA_NETKIT_{HEAD,TAIL}ROOM policy from b9ed315d3c4c.


> - [Low] The commit message says an unbounded tailroom "forces up to 64
>   KiB of tailroom reservation on every locally generated skb".
> - [Low] netkit_policy now rejects IFLA_NETKIT_HEADROOM and
>   IFLA_NETKIT_TAILROOM values above 1024, but the netlink spec was not=E2=
=80=A6
>

Daniel, Nikolay, and Ido, would you prefer the rt-link.yaml
"checks: max:" update in a separate net-next patch, since this targets
net with Cc: stable?

Best,
Weiming Shi
