Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.154.215.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299111;
	b=0ReGsjZTXC8zKL8h5I+ilLBGjzoTqMaosYcQRX6P47cMmO0VOfBysM/pKM7m0NGx3y3h
	 BSqCFVdl6+YPqzcQW8UYwR8gL1WtLxg02YU95ye5r4RSOKboP6jvPw8MzK1nVBrOr4md1
	 4avAkz8oHINOhPugNF1VMWw+lNyi0S7fCOutSQOjCUq3vb2VUCQcHEZfy4aUt4ATiKyq6
	 xSBdwX9hIc1RZdChAu6iZgTn8+Esd8B5aqsK3lxWe3wCLi61jlbMox0LTV9ZuHWjYZRSL
	 3vUsdyyC6UTSQdcAr62Pe7kkd6/3rOnAUv8JfkWzw6u4tHbmM4YAw033azQOFomFKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299111;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer;
	bh=5glu0KfHzhY517hBbTj9NP6xCrWSdhJzEdqdqY+PcDA=;
	b=ch4lDZw2W9UlID9gWTnZkL0ubWhZfWbcYbWkUsv62cyEvXkJ53ZNcB3H9vbkKwkIiseJ
	 mgtSnGCJmafCupCkpbJc/6Jd0rtVGTyOq7grtJ5k5k38e1mSa7u/K6DBvXc++yNpq4tX3
	 ypULpd46DQbPtIEkm6ykYS6VOtrP7TLQ82gBbNGeSzpwal2GWqLfhq2Q7oeyMS88uQ1Hm
	 IzFIu5ZCmQuYTBQKGmY9D8b3OoiSB6S75wV3wgVVBlUeAPZYAsSSrfwARJuVfZoJ9yaJc
	 XS6BgRshYL5nYEj0aSqxZ7ddvBMy+ACnAWgueI44rJvoNLISSl2HiT94VI+ITXH0W4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=padl.com;
	spf=pass smtp.mailfrom=padl.com;
	dkim=pass header.d=padl.com header.i=@padl.com header.a=rsa-sha256 header.s=default header.b=eRLmy8b+;
	arc=none smtp.remote-ip=216.154.215.154
Received: from us.padl.com (us.padl.com [216.154.215.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88FD606A31D;
	Tue, 15 Dec 2026 01:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=padl.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=padl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=padl.com header.i=@padl.com header.a=rsa-sha256 header.s=default header.b=eRLmy8b+
Received: from smtpclient.apple (border.lukktone.com [139.130.100.52])
	by us.padl.com (Postfix) with ESMTPSA id 9A1C76072B;
	Mon, 14 Dec 2026 20:45:01 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=padl.com; s=default;
	t=1797299103; bh=5glu0KfHzhY517hBbTj9NP6xCrWSdhJzEdqdqY+PcDA=;
	h=Subject:From:In-Reply-To:Date:Cc:References:To:From;
	b=eRLmy8b+VoJFoeCj3cnRhq5aXiZqswSGOKT7bIjEXYO76zFY8QxOWrggp4EsAL1Si
	 R9vBElEWVYPUINQdixXzS6Lvfylh45a10Tw+jry+f5jr/AM+yWxTnQ16WSKGILUewE
	 gZUIZdWVDjMyBICvhWAltD9TNeAUkF3mQT4/t72MWQUIPCIgY3pJgpauzEOuJc6vk8
	 5HK+iyvzf9ROHxc1rw0loflnpXJuetSE93LBrOO2gzceQbt7lWECJSbGANzGHlEOP2
	 QjQcygytS8M1Hnrb/zNFm3rVH3h3llieVXK7JMNpNu4vEJft83Cj81v63374iw5KGX
	 xHOHLEmHa2PCA==
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: mv88e6xxx: ATU devlink region snapshot can write past its table
 (code-level, no hardware test)
From: Luke Howard <lukeh@padl.com>
In-Reply-To: <CA+TLk-5MrC+X3tWFv==HGMkd61uYSSTA4CXBCYBoJrXbpCUm_A@mail.gmail.com>
Date: Tue, 15 Dec 2026 12:44:48 +1100
Cc: netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Andrew Lunn <andrew@lunn.ch>,
 Florian Fainelli <f.fainelli@gmail.com>,
 Vladimir Oltean <olteanv@gmail.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <E1DDD85E-4029-4633-8837-8E87D177827C@padl.com>
References: <CA+TLk-5MrC+X3tWFv==HGMkd61uYSSTA4CXBCYBoJrXbpCUm_A@mail.gmail.com>
To: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

See also previously submitted patch:

https://lists.openwall.net/netdev/2026/07/03/134

> On 14 Dec 2026, at 4:41=E2=80=AFpm, Uphold Justice =
<justiceupholdyqm@gmail.com> wrote:
>=20
> Hi,
>=20
> mv88e6xxx_region_atu_snapshot() allocates the ATU devlink region table
> by the number of FID databases, but the FID walk writes one entry per
> ATU entry:
>=20
>    table =3D kzalloc_objs(struct mv88e6xxx_devlink_atu_entry,
>                         mv88e6xxx_num_databases(chip));
>    ...
>    table[*count].fid =3D fid;
>    ...
>    (*count)++;
>=20
> The region is declared with the same size. A FID database can contain
> multiple ATU entries; num_macs is the total ATU capacity and is larger
> than num_databases on most supported chips. Examples from the
> mv88e6xxx table:
>=20
>    88E6095/6131/6185:  256 databases, 8192 MACs
>    88E6141/6341:       256 databases, 2048 MACs
>    88E6085/6097/...:  4096 databases, 8192 MACs
>    88E6190/6390:      4096 databases, 16384 MACs
>=20
> The driver already registers num_macs as the "ATU" devlink resource,
> and the same driver enumerates every entry in one FID with getnext in
> mv88e6xxx_port_db_dump_fid(), so this is not a one-entry-per-FID
> operation.
>=20
> Trigger: a supported DSA switch; populate the FIDs in chip->fid_bitmap
> with more than num_databases ATU entries (learned or static FDB
> entries); issue DEVLINK_CMD_REGION_NEW for the "atu" region. The
> snapshot runs synchronously in the netlink handler and writes one
> 12-byte entry per ATU entry. For 88E6095, 342 entries cross a 4 KiB
> kmalloc object; for the 48 KiB case, 5462 entries cross a 64 KiB
> object.
>=20
> Required privilege: CAP_NET_ADMIN in the netns that owns the DSA
> devlink instance. This is a privileged local trigger, not an
> unprivileged one.
>=20
> Impact: kernel heap out-of-bounds write, 12 bytes per entry. The
> written fields come from ATU registers (FID, ATU op/data, MAC bytes);
> FDB MAC contents can be influenced by traffic or static entries. The
> observable consequence is slab corruption, a KASAN report, or a panic.
> I did not attempt exploitation.
>=20
> Verification level: code inspection and the driver's own ATU semantics
> only. I do not have the affected hardware and QEMU does not model =
these
> DSA switches, so I cannot provide a KASAN trace. I am reporting this
> so someone with a board can test it; I would rather be told the
> analysis is wrong than have it sit unused.
>=20
> Fix direction: size the table and the region by
> max(num_databases, num_macs), and fail the snapshot with -ENOSPC if =
the
> walk exceeds the allocation. This keeps the previous size for chips
> where num_macs < num_databases and converts a would-be overflow into a
> clean error for chips without num_macs. I have not compile-tested a
> patch, so I am not sending one as a [PATCH]; I can prepare and test =
one
> if you have hardware.
>=20
> I used AI assistance to identify this issue. I am not subscribed to
> the list, so please Cc me on replies.
>=20
> Thanks,
> Hanyang Zhou
>=20

