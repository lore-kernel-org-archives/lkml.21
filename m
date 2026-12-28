Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798449002;
	b=U5Vol5cKdFYzupSouh1uRil67eEjaFdIG6VkdOhBMizfAxKnlH3kBK4z7Wv0FkZ5JDfZ
	 nVKAEI5ai226KlZNgLN+scNKz4nAKwrTnKopaL40+UWook/pNjD7FRoMAQXcm8CojKMx0
	 c5+SDAYSGo1+DM1ZXB2GqtnC9EA78jod6VdUTalY7x4xBB/wWKFQ0lp9TC7QBTEGLpgXK
	 TfDGWn7fxRmbD4No0ajP24JAzeZ1WqD+ujkPXwybSt2eBGMJcyZ5BAIxxySI5k8Eos6em
	 NjN/O1dzF+g+F95JvCXMwr4qbDlnHaIzEAmFWnD1DiB/Gb6e02aXHeL71XVahxjlOwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ycUwu2evWZ7ySNTIlLwdXvKblT+ze7/WDLhdlRDog1s=;
	b=pV5Zu41wPUucN6aGwe1sBepLaXzmIXhsvDG0dLUHX+A4BLoSVl4JuZDm/vG/bDTUTJWR
	 9Vg1zbPcrdDQPuhDPNox9nMzvWtpMTjtEONkJE2z9YMRv5mhF/JzElXQmnz++mXcqvIYY
	 Ojp6lqlzAHzgPYeWvaDpDQffkaaXXcFVl2vwZ9STk6YYd5ecm3kghTB8sy2hanuO5ZYwl
	 /U17zrN4qntFX4v+ZthmvWHIxKoVHZGH4WXIe8uE9lK5hgJrLdz9RTX9NUvXlDeHQCu+F
	 4EwmmlP+iSA2DiCILKz0BJj8GtHyGT1jxySEv7w89JrkvP3YSUvEJImwvnbUb3bqTiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0oYvzYS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1C6606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0oYvzYS
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681ead3b7d8so4332009d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798449000; cv=none;
        d=google.com; s=arc-20260327;
        b=rXKr1ozgSizG7ZuVNvZS4XtDlQWFbkAvKLiX/bvYdHIFMLMyipJ/veiDSM+16bQ416
         iHjLRhJo/6cWm04nWiION5y3jKDja5M6BvfXJub08oINkfIk0vsjyRxXNZkruq9iMP9p
         c5O8T7Zn1VvHd9WPPobgkHHzPiVqF8GP+ree8OEaCCot8Ru99ehks9AHdgOj/I+12ZRL
         /U8yVMslOqxSTITkz7kxaUJQvm6TWpu0o8dgufH7FqwjRpyaFiyLk4/ielgpciYyQuZm
         VabRgTbaol/keGjoXVx8PLw6RHkH/q0t9656q2HkIkcNYq+o4fHEN+I1bYoF7g1T1g27
         VR2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ycUwu2evWZ7ySNTIlLwdXvKblT+ze7/WDLhdlRDog1s=;
        fh=FUIJ+/kh4KOYNVnwi9U+N90QILmz0bQBz9lB2Z8nq2M=;
        b=aMncIxycy5TJdP2+SFPRMEgWF9XdLd/ikKs4+PVVfwuU+2NgEn1GgN3eCK8x20yCXC
         BQDp90IJwh7nRNlSWUOmwfnnGtb1JYM99YZGMoh3aAocuK89fOFNIoX8hfCim2uQZ8I5
         cAc4zP10cqw3HOV8hmIjS2ZnyVruTN9TqQ0ih6ghokL/bL/kYzP9uB29FOnjAxlKKl25
         0mPAuMMvYB+vH+IbWCqbHUXftBsnGcbRMMMSUWHLi//HFKc3kdZYSZqpw3JoZBSbM9Ej
         oJR2F1I6LdUZYaNoSucY9olrxEhWVsZ2+P2eokJhnqMs8WY242bJGjmk6LgvPdCMMi5k
         GSjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798449000; x=1799053800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ycUwu2evWZ7ySNTIlLwdXvKblT+ze7/WDLhdlRDog1s=;
        b=K0oYvzYSog7WXGQFq4BUpxT0dd9Utjibh/LDiDaCDR5dDabLl1O/RoS2T7jlvV2sw6
         Zzn2gehkvk/EA2DETHZ1eaR8CuvF8yUS8BoqJQM1aZooU45mMqjKbXrfgCKMnfExqNF3
         GCSnJc42lp/+GYREsgXQ8ViuJ7EP3Cr/zTrA6Cp+IcVAGCbr/0fMYwJul9VsUyteYpyb
         SbagvJi5bPY/2Yj7Ub1lOt61WUxSl+rJs2lJ0S5YH3/Umt2o0A+LyX70+ZOmRVtz9gW4
         fJHSMEzeCAgeL3PX0QZ6rUqYHKY0920iL+4qov9ZDqt17DwcgZb4jkUcNpVfLarpg1ny
         aqGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798449000; x=1799053800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ycUwu2evWZ7ySNTIlLwdXvKblT+ze7/WDLhdlRDog1s=;
        b=bjvf+SHQIEHNvFMxTjL8Yfkpc0CPiFBr71/nm4SLyjN9skAdu6R/F43gNeoOJmwN2U
         zSM06xU4PFyGOjgAnD0KH1H7UBF7Cv0fJDubTVXT4HJLUImx7IXxl3Q7ZnurfoXxYONA
         q4rpern4U5ydY4zLoOtcaJ8ki8EOAM7EE+SRLn0HNxpl/a4Fodl4WDnJnm0oxfsR4iJx
         E06K21S3pmCTLRTMqMYxE28rWYjGvkV++r87A8WSPv3zxnVssUgsiFXhvyqB+UvqTDbv
         TFdFrGff+N9wyQBuyLMZ34SOaUJ7e5rGrBBCMfejhl7QqqqGcJGgSujsqziQapr+FbXm
         X9gQ==
X-Forwarded-Encrypted: i=1; AL+hErHC6OQDCQJjL7TAK/5IJdALaMuG6e84CiHeXC0Xv3g+L9xb64VA35cnVZOGoQ5q1kXup4aqNQJLn0K3fWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3tHVrMzflwlyVR49iRAjzAnjIA/osSUBqAPLgbb3ZRHrn/8bZ
	VmMWe+WXuanqM+Us8+OQ0/9nbGHwKt1OG3PX3rZjsDM5PqIql7qp5vFl9+L12cTRaveIdZIKGJZ
	JCf0wqZb67jLWXixu1if/i3b90WrBiLe2zw==
X-Gm-Gg: AZFdTZfsZ7ioWzWhp5UonIRuloMcOml1tlRjcTTB9SAHLa2jQ9s+VWdYgC4rUXMRwP0
	GZbLKWrzHGjxzW5t/vTbmgPhnAfs+AOj+efDURoymjSzFmy5ulaXNV2rKN4hSJ6Izkz4+6krd4G
	4C7MSRp1iVp26/9NbLB0pSXC0Oh7rJzg8SGxEEH1aLhQVU9KgpWwz+oCgUDHDoeYEcPDBSp1IEe
	bFz5QJ6EhLeYBOobpbjCL/5fxvSjgDjTpk2SzxLERop8Q4fkKzM3u2VCwRhJ4cHLD4DM8uGgh8z
	60OX7Un6W3O7gFrBOWBUCsb2yOQAl9VgVEbtTAGzr/lbONLeKOcCSRD4xHVQNnV1MX2Zkkt9vnR
	dFToj5Z2q6I1pnprlAAp81sBbKz/y7OI+vlm1U4YKq0pz6E5g5ejTQzGkVF4l/hj+c8OMDKq8Jb
	casA4HDnw10PrJ5Yi4Cw7Kctpc0sT1HjGFYjYSyeCNElXgw3EdLUZvZIuW417/dfyytY9Po8oEc
	wMSZ7xjQGq66Dvs6Z6A9cwGeBmCz3Fr5Agb3lRK6exb6LOIYf3kwt0cml0PlQ==
X-Received: by 2002:a05:690e:4513:20b0:682:a09:a26 with SMTP id
 956f58d0204a3-6820e999bf5mr2956665d50.2.1798449000341; Mon, 28 Dec 2026
 01:10:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226201728.857489-1-kudzo51@gmail.com>
In-Reply-To: <20261226201728.857489-1-kudzo51@gmail.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Mon, 28 Dec 2026 10:09:48 +0100
X-Gm-Features: Aa3M54qqrabo2G3hDuAcJuPX7SWGwSYbfhLcfTqayJpC86-pVZJ8M0Fsm01RD14
Message-ID: <CAOiHx=ngwdu6G9fPw_t9ihsaT2q5fvC0tBTH0MQ3NJyW8500Hg@mail.gmail.com>
Subject: Re: [PATCH net v2] net: dsa: b53: enable assisted learning on the CPU port
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: netdev@vger.kernel.org, Florian Fainelli <f.fainelli@gmail.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sat, Dec 26, 2026 at 9:17=E2=80=AFPM Kordian Chmielewski <kudzo51@gmail.=
com> wrote:
>
> The switch does not learn addresses from the frames that the CPU sends.
> b53_setup_port() turns learning off on the CPU port, except on the
> BCM5325, and frames with Broadcom tag opcode 1, which names the egress
> port, bypass the address table anyway.

Nitpick: sending frames with opcode 1 is unrelated, as they only
ingress on the CPU port, so the CPU port wouldn't be valid forwarding
destination anyway.

> So when a station moves from a LAN port to an interface of the same
> bridge that is outside the switch, for the switch it stays behind that
> port, as long as the link of the port stays up. This is what happens to
> a client that roams from an access point behind a LAN port to the Wi-Fi
> of the router itself: the bridge knows where it is now, but frames from
> the LAN do not reach it until the old entry ages out, which takes five
> minutes by default. Commit d5f19486cee7 ("net: dsa: listen for
> SWITCHDEV_{FDB,DEL}_ADD_TO_DEVICE on foreign bridge neighbors")
> describes the same case.
>
> Let DSA put the addresses that the bridge learns on such interfaces into
> the address table, as static entries towards the CPU port. DSA removes
> such an entry when the bridge sees the station on a LAN port again. This
> also stops the switch from flooding the frames for Wi-Fi clients to all
> LAN ports, which it did because it did not know their addresses.
>
> Set assisted_learning_on_cpu_port in b53_switch_alloc(), which bcm_sf2
> uses as well, and clear it in b53_setup() for a switch without Broadcom
> tags. In the bridge setup that Documentation/networking/dsa/b53.rst has
> for such a switch, a VLAN interface on the conduit is a port of the
> bridge, and the bridge learns the stations behind the LAN ports on it.
> DSA would add them all as entries towards the CPU port, and they would
> lose their connection. A switch without tags keeps the old behaviour,
> including the problem above.
>
> This was found by chance in the driver code, while working on OpenWrt
> support for the TP-Link Archer AX6000 v1 and analysing the feedback of a
> user on GitHub. It was then reproduced on that router, which has LAN
> ports on a BCM4908 (bcm_sf2) and on a BCM53134 (b53). A station moves
> from a LAN port to a TAP interface in the bridge, with the same MAC
> address, and is then pinged from the port it left. Without this patch,
> none of 15 pings was answered on the BCM53134, and on the BCM4908 the
> first answer came about five minutes after the move. With it, all 15
> were answered on both.
>
> The kernel was Linux 6.18 with out-of-tree patches. One of them lets b53
> use Broadcom tags on the BCM53134, which is behind a port of the
> BCM4908; mainline does not use them there. With the tags off and the
> bridge set up as in b53.rst, a station on the BCM53134 reached the
> router with this patch (15 of 15 pings), but not with the flag set for
> every switch (0 of 15). No selftests were run.
>
> Fixes: 12f460f23423 ("net: dsa: bcm_sf2: add HW bridging support")
> Fixes: 7edc58d614d4 ("net: dsa: b53: Turn on Broadcom tags")
> Suggested-by: Jonas Gorski <jonas.gorski@gmail.com>
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---
>
> Notes:
>     v2:
>      - set the flag in b53_switch_alloc(), which covers b53 and bcm_sf2,
>        instead of in bcm_sf2 only (Jonas Gorski)
>      - do not set it for a switch without Broadcom tags
>      - tested on a BCM53134, too
>      - dropped Florian's Reviewed-by, because this is a different patch
>     v1: https://lore.kernel.org/netdev/20261222124254.362678-1-kudzo51@gm=
ail.com/
>
>     I could test only these two switches. On net this is compile-tested o=
nly.
>     In the first test on the BCM53134, the kernel without this patch had =
v1,
>     so the flag was set for the BCM4908 only.
>
>     When the conduit is a port of another DSA switch and is in the bridge
>     itself, without a VLAN interface, the flag did no harm in my test. It
>     even solved the problem there: after the move, 15 of 15 pings were
>     answered with the flag, and 0 of 15 with this patch. b53 cannot tell
>     these setups apart, so it is off for all of them.
>
>     For stable: up to 6.12, b53_fdb_add() returns -EOPNOTSUPP on the BCM5=
325
>     and the BCM5365. With the flag, DSA would print an error there for ev=
ery
>     LAN port in the bridge each time the bridge learns or removes an addr=
ess
>     outside the switch. Nothing else would change.
>
>     On the BCM63xx each hash bucket holds one entry. If another station i=
s
>     in it, b53_fdb_add() returns -ENOSPC, DSA prints an error and the swi=
tch
>     keeps flooding, as before.
>
>  drivers/net/dsa/b53/b53_common.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_c=
ommon.c
> index 686d5eaf0bbe..6b87ed81fdef 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1406,6 +1406,13 @@ static int b53_setup(struct dsa_switch *ds)
>          */
>         ds->untag_bridge_pvid =3D dev->tag_protocol =3D=3D DSA_TAG_PROTO_=
NONE;
>
> +       /* Without tags, the conduit or a VLAN interface on it is a port =
of the
> +        * bridge, which learns the stations behind the user ports there.=
 Do
> +        * not let DSA point them to the CPU port.
> +        */
> +       if (dev->tag_protocol =3D=3D DSA_TAG_PROTO_NONE)
> +               ds->assisted_learning_on_cpu_port =3D false;
> +
>         /* The switch does not tell us the original VLAN for untagged
>          * packets, so keep the CPU port always tagged.
>          */
> @@ -3479,6 +3486,9 @@ struct b53_device *b53_switch_alloc(struct device *=
base,
>          */
>         ds->vlan_filtering_is_global =3D true;
>
> +       /* The switch does not learn addresses from the frames the CPU se=
nds */

It's not that the switch can't learn, but we explicitly disable
learning when b53_setup_port() is called for the CPU port(s) (as you
wrote in the commit message).

> +       ds->assisted_learning_on_cpu_port =3D true;

Neither BCM5325 nor BCM5365 support disabling learning, so their CPU
port is learning and thus they don't need this.

Best regards,
Jonas
