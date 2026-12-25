Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798211515;
	b=N+50QIXdlybLBNSMZrOdvDsmYqpp4XnipDg4e6wUiZOo0EZ6HxlyTvjT0PW8l0JqoK+2
	 1QmfnPqSguf7279joT96DALd3O8q+X8lJ7NZ7XAdikxk4ysebETIWk+akR3bl3dnspzja
	 AgSwz12sgcv8fNa2V3ACLW4R9r12gyqBcKPpH2jY/pk2PS3fEfVL4JSRt2ebnZJxhCYV0
	 eatSABx0Q73MrmpeiSsypV4m3dvbun8W6bbgJrCXWKX243heb08L5P4seRQ0FhLe8iquE
	 rKC+cEpr59s52PwPaf4Svq5cmDjsQVpJ9B+Dy4vhVsmw8/kHunEXjnn7z92Ywd8on1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C+U2u8VmXDKdDBZ/DRSLC9WFOQqKZTKsVmXoAbq090o=;
	b=lU56MXSb4LSJ480sN1VpVe2D+UpByLISLV4hTK9etFlS7oTTvjhR2Zyco6Bn319xmQ3H
	 tTYTV0/+oUFkAuXX7DncGStb6wxO9ftco7GvCbQc/pddYfaEzNm3vjAxOF1bhNmoYHD9e
	 oytHT7yZj2vQcDA1walwdMvn/a3BP20Lsk8It5TkqOZGf1EcjA8k8/h1VXpXMX97hX9sk
	 b3xdRUhYwjYwNOHAObnqn8+ayfEd9HVDw3DwwrerklfWVYjZSigM+sl1cSVdG0wUMLOkM
	 squuPI6fnUuHmKSE00/P53wKf+C2poGj4LrAUKOX8qS4+EnfSoRYBZxdw7k26XJKRNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNX8Wanx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B2C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNX8Wanx
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-68093fbb824so2461642d50.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:11:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798211514; cv=none;
        d=google.com; s=arc-20260327;
        b=PQ+9S+mMl10mzGkjnodfg+M1XkVutjE3fMZbk7a6jKEeUirPIWLirlxXUeyE0O0kiU
         Mrebu4JiogsU8ZtCM56Rg8XlzcDxGsxm5hFDsm/HVcgs6cb2HiPu69TkJlUALXEcLMZu
         NBuMUh8D+DC3/Pvq1wHwPNxCjEoRH/rdYYeCaC0eePtIAWIxqRMTGbG6V7cDlBxgHkzY
         0YedhohmoIhkkaUdRfF+vyYIm19j6Gqpj2DjSf8gMC6fqFgJCSPFy+mkqath690gz+3v
         7udJaXs7rlQsuP+RSjzX/qukHKyqgwiY75igo+iX+GEjNLS6NImC1pnQmsiw0c/BvAZd
         LzyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C+U2u8VmXDKdDBZ/DRSLC9WFOQqKZTKsVmXoAbq090o=;
        fh=tQ46W8+f2OsP+YrGoJsP6B9bnWmUp3oMwJnqhVWvZC8=;
        b=TnkfbhJUmqFyIpUqXv0mOgmzfZZmgWVUUHnv5Zd8YA3p+IKHjeglNGVCtqj2UISgWU
         1EgzmM+RSNWfAW5hr3LqrwX7BhJju6vxf1AQ3sYXl3ktUkMb4kzoy8KhEW32j0gADg1m
         J2F8USetVnT9UFoN6ut3vFMA28CsMITu4tnp2WhHQix25dq3T42Wia9KHCdgMy4ShO7m
         rDq+K4xLpM595CHiv9wmmNc4YmKXTY4xg0YMKEly3L1A8GRiZ2lAn1iuDg53FzlmU5CH
         CHDMyVnTzdtqD467CKea4WX7sqUdljJRexScy9ytpfee/aKo1Q9sSwj7s1SUuK4SEmp9
         VkiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798211514; x=1798816314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C+U2u8VmXDKdDBZ/DRSLC9WFOQqKZTKsVmXoAbq090o=;
        b=FNX8WanxOuLxa7LqbqiygdODnbmsZkDRaSAWFntB+Yv9BWB1PgLaL+F1FuysJjyTrW
         JtjqcEJDpGnhM6PBCmtVsm7z+uwenoLo2zEC+lyAr9uDuUVsoH6wwqxJFFR4xe2JBZ+O
         IKRSL5kWrGicUT6eDVvoEO54oBWk9nFvHDdVAT06DeGKigmd0aEk+6ovW0xmp14RCVa/
         hG/t9/b6W4xHGvEKhUzquqc33FSS10lenrBfTilmgPYfJJ8vPPWrnZ7cc9ALLcwB/dut
         bVKy+XDN3Ik8WXObTRii9mS0eOuQNeixknFxrnxzKju02V62JjBthKDwBDXfTtL/sKQu
         1L3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211514; x=1798816314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+U2u8VmXDKdDBZ/DRSLC9WFOQqKZTKsVmXoAbq090o=;
        b=vcq6yEvM8Z9Ibj8mpXT/7+V2WwIrovYljirMqub28Sksn2UTj9c1Cp8++Y5pZenLt+
         84e8izE1KCmpBvhPBCnavajiwA7qgUYQVszlXdmtaBVc2J2OGwukvJR3WWE2oYOpiiHM
         UOdi0/Jjy6ahtUNAM5LxN2V5cZFCP/DmUw9dT0+t6n+cpXO2m3vpwhPDPRhX8XAu1WpR
         6utBV8p2wLtEt9T/3QaPZszLMAVm+PVY5eKoR4zNMEGWbDaUNCLlzU2T+booadn7Dm1O
         aXly+zknOs+xm/gTbSae4tOKOHWUFG8O0tCzZfez3azy8F68i6X/I7T5eKvmncbHwAIa
         Kdfg==
X-Forwarded-Encrypted: i=1; AL+hErFi78m2owdOLiXoN4oL/dbjkGNN7R8TveHL4I6KPVrcyPkFMQBQrLpcMZ3C254y9ITIJn2TOv3DuVa089g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbbemP1BEEqNTdXSmQnjLI/3BI3hItfYHX/T/4H1ExBSelMlsJ
	h/wZm4HFIxDG6/P/UZk/4b/4VYS7tdd3YhTmIHZPFlDu3vBQGUfH38pOpZtDIzDbOJL0KmBsyqD
	dP3rFcFJF+VBJmKUSuAJJXmMv/ZMaR/Y=
X-Gm-Gg: AZFdTZfw94VUabe1xmxGw3x/VypNZhOaIHk7Te2QQwdwJz3ve0BfP+IADx+qqb53f8f
	sIuZzEjxdIw07KwBcBhLPqcTiB7SBlz21bBn2PgP+MhKcBCiQN55lBMJiGZdT+kaWStXNk9XCBH
	aQVZT3hDczJRV3p/oMWSwhL5afiEds4DDO9BDl8RoUSmydiaodm/843hxWJscmDCJW1ioEBKJsO
	uU4pY9inZhCtlaTiKMxLI7nzf0WDlb6nBcbvDv6GDB0OASsePowzkO74h00AMhF5iqbwNiICMer
	pWs0HlgqmzQ7E24Np+JuClleT6uBE49exvROT2bMgG+gINccMJREYsqyDDyIOA3KF6DFELKieee
	fJFvV/dNkmb9j8x92pZrTaHEWKq0i5YJCDxU3UR8B22tcUSCELTWVA05jkZtul5Sm0LB4so31Af
	41GCf4a3yaROE+qyqkn8Oye/rv9VZc7TH5NWfL3YaMnbV9GvduYtcGsSirBmZOmrYfGIV15B2ny
	iWzWK6kKoAARFgvgXiQcQAI3DbwN7dISufFToDZSE8deqnkUaBuxsuF35iPDA==
X-Received: by 2002:a05:690e:140a:b0:677:cbe8:4fce with SMTP id
 956f58d0204a3-6820eb77223mr3003815d50.79.1798211514175; Fri, 25 Dec 2026
 07:11:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222124254.362678-1-kudzo51@gmail.com> <0beb4c83-edf2-4ee6-9ab2-fb5a384b70ed@broadcom.com>
In-Reply-To: <0beb4c83-edf2-4ee6-9ab2-fb5a384b70ed@broadcom.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Fri, 25 Dec 2026 16:11:42 +0100
X-Gm-Features: Aa3M54r8m21OuobBTmazN3Z5OVxaErv1q1Bz_nlxUVMA_aYY8q_-Rz5Xa5JuYEA
Message-ID: <CAOiHx=mqK0O3POsw+Ku4LMmz4zLM8QcaQjbMc65Pw-VU7dBiUg@mail.gmail.com>
Subject: Re: [PATCH net] net: dsa: bcm_sf2: enable assisted learning on the
 CPU port
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org, 
	Florian Fainelli <f.fainelli@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 6:10=E2=80=AFPM Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
> On 12/22/26 04:42, Kordian Chmielewski wrote:
> > The switch does not learn addresses from the frames that the CPU sends.
> > Their Broadcom tag has opcode 1, which names the port to send them out
> > of, and such frames bypass the address table.
> >
> > So when a station moves from a LAN port to an interface of the same
> > bridge that is outside the switch, for the switch it stays behind that
> > port, as long as the link of the port stays up. This is what happens to
> > a client that roams from an access point behind a LAN port to the Wi-Fi
> > of the router itself: the bridge knows where it is now, but frames from
> > the LAN do not reach it until the old entry ages out, which takes five
> > minutes by default. Commit d5f19486cee7 ("net: dsa: listen for
> > SWITCHDEV_{FDB,DEL}_ADD_TO_DEVICE on foreign bridge neighbors")
> > describes the same case.
> >
> > Let DSA put the addresses that the bridge learns on such interfaces int=
o
> > the address table, as static entries towards the CPU port. DSA removes
> > such an entry when the bridge sees the station on a LAN port again. Thi=
s
> > also stops the switch from flooding the frames for Wi-Fi clients to all
> > LAN ports, which it did because it did not know their addresses.
> >
> > Tested on a TP-Link Archer AX6000 v1 (BCM4908) with a station that move=
s
> > from a LAN port to the 2.4 GHz Wi-Fi of the router, with the same MAC
> > address, and is then pinged from the LAN port it left. Without this
> > patch none of 20 pings was answered, with it all 20 were. With it the
> > station also answers all 20 pings from another LAN port, on Wi-Fi as
> > well as after it has moved back to the first port. With a TAP interface
> > in the bridge in place of the Wi-Fi, and without this patch, the first
> > answer came about five minutes after the move.
> >
> > Fixes: 12f460f23423 ("net: dsa: bcm_sf2: add HW bridging support")
> > Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
>
> I will submit a fix for b53 separately, because it's clearly also
> affected, thanks!

Since learning is controlled by common b53 code, shouldn't this be set
globally/unconditionally by the common init code instead of requiring
both b53 and bcm_sf2 to set it? AFAIU only one fix should be needed.

Best regards,
Jonas
