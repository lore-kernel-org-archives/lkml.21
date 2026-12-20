Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797742116;
	b=niRALb73EHM3d7S7lNh0EmHVerbGxSd9tKMx1xapCQjhMriD6D0YduVs+rUd6in9mzz1
	 /J/WV8/kh2x0CqJEZR7An+Tlw3R3Ryy3m2rx66NLoWZ0uwIsz+95UTKNo76X9+yPDGuaY
	 7Ack0ikJ514NKNXkk3Egdp9HoN2PPMh9r4CyAbqv7wSRYlOgXTjdVlvtsP7hn5/VDzeDG
	 qYUpv+iuQUiB+KWY98W1sR2C3esGbMUtLmdP4Uj9hgIKKW2AEBwyejGeQ3PvzA3PKtzXG
	 iVpjhDCEPB7jrzHKb5hZVt7/4zUhit1MNLea5oWhx9qusq74AsLJVoXvPslGnR9GKQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mYXMoLx2ArENo9348hfL8k/5Fz+p43UwZatnmlH5ofI=;
	b=lXhzsREqsv89uWJXVNoY6TH0bMayKmvL2bgpTnsn1+yE0AllL27qyWfQPvd1EvXj4x/g
	 X9/OLH+EXDgPVnerZEsoLl50HKJ//BIWSpmif75qwxooLUnnXa5oIRmAn+8mBrhBEXiyQ
	 uB6pGiIuO1wiNvjYywmoBY3dxIQpnIUl+opiexNiPSAXnpDTxzTcw7WTLYwVbeh/Ifnw/
	 lev++80fA4vjhaU6kzw4v5IR3uNi/n9I2eQcMbYHTAXqFo+X14GOG6rI0az+mYLw/FGVH
	 wDimUSq+oH4wDg7pm98RJGms2ak8XFjibeHL2f62LIP+RDgiFtzjGs7T+6zJcEdx0Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IOURroa/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5252C606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5252C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOURroa/
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab5b0184aso197604eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:48:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797742114; cv=none;
        d=google.com; s=arc-20260327;
        b=r7Tjjbz6tAws2EdWI7e1QSjNNxeVd4WD2L2YTlcE8W4TaswmQMNsPbRBmc23gTTu0J
         XyINP+zQz8jNKWJ6ygsr5T8rl3C6TdrSrv2lgXx/h5Vg1+W/f8fPzQ0Da+JP+SnyDP6w
         eXw0bgalk7fPnv7IY3S5Yqoxbo4vDnMXonWq38pmDnjgJGudKvkwYTYY9DOrk9WbkPA5
         P2BUVJoi0E+DC2OzMk+j/peObfcbsHctPtuIVKyUY8x3fNhVZ1mSB7v9HmfsAt1rALls
         RChOImUeXNdDPEYDYNa9dghwvpCIlA6NyVqR+wdu/hQAEZMGp6vuyqnWngcny++r0Fp9
         m0uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=mYXMoLx2ArENo9348hfL8k/5Fz+p43UwZatnmlH5ofI=;
        fh=n70hygrf/urLpkA2hzw6AuwpGRebCeZUTt1Sd6h7Psw=;
        b=gCadEB8ssP5+0XwnCyMc7q07eWQrQLtrs5A0yXR63ryqW0K+EoxBHMa2yiMFZ17o/s
         /ZjaYubaYbbuyiI2DofK3A3P7u/vYWp5lndAKPudhQO7/JxSn38D7oupLAR+kLIULFM+
         vfrSMitR84ZsMsBsXEZC/n4ub7+C4defT8BAeCeWloRqL3suKNDmpciF+ccLRakiSaGU
         sFxaPYLYrpRpj6EfSHnrieDQE48xSfVl3o+tFhHyaZ8z20oLdBiPcRAQHnEfOoL4noNk
         JMAPC9O9KC3A9RPLvzdXBFKTkBc9RJBNoXHwfTuYnYoVLbhAyRc6D1yvKGykhR8agD2m
         IzGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797742114; x=1798346914; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mYXMoLx2ArENo9348hfL8k/5Fz+p43UwZatnmlH5ofI=;
        b=IOURroa/Q4tp+V+aSHpo9hAV3LPwKDMnaKk+YH9nRk81psy2sThMcl1kk9+f8xNA87
         zpzXQL/vtVIzlfDdsob2l+3/2RU9+bSV/q3ZtAg1zhpzae0lWFOO312gXsdMgf5y1hHF
         l9e2qAgO0YCmKj3hdVOJbjSLwzvv0CER54ongCxQgskdJY7OpXjERSxDC2FYYvyXE6E3
         kRahxkmAqC244bQqCrzkmsUxihZT34cUSeH1B3IFqh6LQB6yvEVSSshx2+Cp2rHHredg
         HfiuVW/yvhO1bC+xZOT+HLS7dv/V7vYxMKZH/ZgRfarA4Pmk6JFd2BaUIDNJdJ63dYkD
         nt4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797742114; x=1798346914;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mYXMoLx2ArENo9348hfL8k/5Fz+p43UwZatnmlH5ofI=;
        b=dWprHs8Qc7Lf41+nm8tEcKb+u+j+M6/Ubl5cydZAidj6WTofajc3VBDW51UmJMblq3
         QOhO5icMDkFRSWIV1/LvdFlWIAhb03vYbsy1n4QK0jYDXLg8u6PmlFeoJ/f+7DrjlAOP
         jccSAbbnfakQ2/I38JaTI0ThJ0I2rDNe2XosZBK1apyEhskITEQx7b8qa2WqDfaP2uix
         HdRFWuiD6xCKqNr9WUIDgE0JunM501Cqd3iqhWx+3MgKc6+4oG1kNT8ezU9B16OczoHM
         LkcHFNhHhldDD66+RI8i8Wn64vK9j/XIuLHTVP3aDHwFldYRip4x17pUIgvJv3uRZc9I
         wbxg==
X-Forwarded-Encrypted: i=1; AL+hErECG48VCTS8DuaekmjDHP1PN7WYMBGKQz2keh9CI+9ByEGxSQuO1yPaYDm9IIhQqdu52IhoZZrBFErTAG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQLFx0zAqIIjxVBkEP19T1yEcy+kMhcWk02WDUEqTdyxENrLUu
	d4Vwc+CwiWwc686JBBOel7sHbsivMu56KC/TR/XwgBRs8mcV7kzWJA97fr2W4u6jteAlGXWCJxR
	PPFKVkcaOjwDwFO4zTxGjz6tNr2AVVpI=
X-Gm-Gg: AZFdTZdUGdmuZo4QZQ4e0KOErBbuJ74Rc+zBZeZSRA+MYRry4rQ8Ga0WZfnB4K3IkRC
	qGZ+MGxzuPOVlpU6efoBOcKkQKGs1OcfvCSRgxsvQNltBhRSKpC7sz0TMBsa7vG28KX1RFl8sg4
	Ny8dAmSwF9LORqeCI9koZ7G4IMVZzsfwXdb5THbWjr3+JQCUbDxXbjlLCpFR9TDcdVgdiO5kqvb
	9F/Mbqvq+5e0FxNT9ow1IvPW9D9GOYZDEY8cyHa8f2yqqx6xQmxGKWbscI1r1tmmMSDtatzSbE6
	7gHPlKzcwHKGS4WcTdggdn1ZQ4IbxWsM64FqMBzT0oK1XT4c2hWyGLGmhc7ruFhAVZe6uijxtsy
	nh9/5VuDj+jPPReakU4aGKtef4O6+J4F91mee4OOTVLJNP5PdDeLOjcoSDyA4/ljaROMxszZl5z
	2Zf8ls
X-Received: by 2002:a05:7301:2f9b:b0:387:1be3:2c1b with SMTP id
 5a478bee46e88-38a9a04596dmr5149339eec.15.1797742114213; Sat, 19 Dec 2026
 20:48:34 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 22:48:33 -0600
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 22:48:33 -0600
X-Gm-Features: Aa3M54pTFUa24UFCIUz_gwT_Uf_41KPMzTe-ttqFGmqhjXDrTk1lSVF3htkMy6I
Message-ID: <CA+TLk-4gFjSZEWAb9qhrpc9G=eio+-io-CD+PCgdzU3AHe=k3Q@mail.gmail.com>
Subject: [PATCH net-next v3] net: dsa: mv88e6xxx: size ATU snapshot buffer and
 region by num_macs
To: Andrew Lunn <andrew@lunn.ch>, Florian Fainelli <f.fainelli@gmail.com>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Luke Howard <lukeh@padl.com>
Content-Type: text/plain; charset="UTF-8"

From: Luke Howard <lukeh@padl.com>

The ATU devlink region and its snapshot buffer are both sized by the
number of forwarding databases, but the ATU can hold up to
mv88e6xxx_num_macs() entries (which is 8192 on the 6352 series).

Fixes: bfb255428966 ("net: dsa: mv88e6xxx: Add devlink regions")
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Luke Howard <lukeh@padl.com>
Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>
---
v3: regenerated so the patch survives mail transport intact (the v2 copy
    arrived with the leading space stripped from blank context lines, which
    is why it did not apply). The base blob is still 124f986 and the change
    is byte-identical to v2; there is no code change in this revision.
    Added the discovery/testing information requested by the patchwork bot.

v2: repost of patch 16/17 of the July 2026 series

    https://lists.openwall.net/netdev/2026/07/03/134

    Rebased; no functional change. Reposted with the original author's
    permission.

On discovery and testing (requested by netdev-bot):

 - How found: manual code inspection of the mv88e6xxx devlink region code
   while reviewing the July 2026 series. The fix was written by Luke
   Howard; I helped with the rebase and repost.
 - Triggered: no. I do not have mv88e6xxx hardware to test with, so this is
   a code-level fix. The mismatch is static: the region is created with
   num_databases * sizeof(entry) bytes and the snapshot buffer is allocated
   with the same count, while an ATU database can hold num_macs() entries,
   so a region access beyond the FDB count walks past the allocation.
 - No stack traces or kernel messages to include.

 drivers/net/dsa/mv88e6xxx/devlink.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/mv88e6xxx/devlink.c
b/drivers/net/dsa/mv88e6xxx/devlink.c
index 124f986..add1811 100644
--- a/drivers/net/dsa/mv88e6xxx/devlink.c
+++ b/drivers/net/dsa/mv88e6xxx/devlink.c
@@ -380,7 +380,7 @@ static int mv88e6xxx_region_atu_snapshot(struct devlink *dl,
 	int fid = -1, err = 0, count = 0;

 	table = kzalloc_objs(struct mv88e6xxx_devlink_atu_entry,
-			     mv88e6xxx_num_databases(chip));
+			     mv88e6xxx_num_macs(chip));
 	if (!table)
 		return -ENOMEM;

@@ -776,7 +776,7 @@ int mv88e6xxx_setup_devlink_regions_global(struct
dsa_switch *ds)

 		switch (i) {
 		case MV88E6XXX_REGION_ATU:
-			size = mv88e6xxx_num_databases(chip) *
+			size = mv88e6xxx_num_macs(chip) *
 				sizeof(struct mv88e6xxx_devlink_atu_entry);
 			break;
 		case MV88E6XXX_REGION_VTU:
