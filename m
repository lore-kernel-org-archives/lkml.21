Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248801;
	b=TWFHazjUJmepZVtn1vUqkK2qaPaz21IUQlGMI5o6aHwRSAChfXhrUMY5N/PlHfzHaaTE
	 c4mUep8hsERCjnQHEcvkcfQM3N/tO24rT5GfPGhX/9gybQ+ejRvct6VBmVqlJKO9aBJ6f
	 uSxuy7AuJsWViPdPKIW1O6C2UYW/Q270TqHn+8bCDE0Gmr2STbWMP+kBH6kOThyqjE2lV
	 SKMUc5R2Z3v4plQDQIJdT2+PQTD9MIQfQJc2rvzZ43zV1AEeU+ZE2fg0KScSd+uczVAGz
	 jg0C2Q0eIdJKnM4HgbZrtTRskSaE4wZIcraN0yXMdk2CKTa9ecJ/XoRPEhTfKZ4ZPpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248801;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CygS1g8ZJISEWFtFl20MQ1pGtyPCxsTwTQJ77vsKqVY=;
	b=ZufQwlU03fb4X1yIAM5PmRr1mQAMxG6ELhDZsaUsNmuLoIANgI/whvgiFr5oPI+Ww8yO
	 s6BjdZ44GROWj10uSbRbELC+1xccYb+GeOkwenC8aU3jVZJ5BQNaszbxQXxWrcQK87Rc3
	 1EMA2GgIskQMkKSz0VRrjXxYYUJfUBUv3212Yc0GV79OUytET++VPOl6NYn4+hlodkqPx
	 UKBtET7vFzA2MXuRBch2T5izsbXMV4j6kbh0XbL2FXX4M7OlpXgoPH3PHQ3wGTjQWGZ8a
	 w1vs77RVzO0btN318aIqvkF0GtA3OPJFt0G7zFHoYXoOD4U3v+uUOm8I3Q0BQEiWnfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aGOMgFwi;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rzR+9Wtl;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F68606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F68606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aGOMgFwi;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rzR+9Wtl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797248799;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CygS1g8ZJISEWFtFl20MQ1pGtyPCxsTwTQJ77vsKqVY=;
	b=aGOMgFwi4ILqEIl5c+0vYZ+aE6A+pEQQOTIG4dq7OOAWPGwKfuSryDPK5nXDVJBlBE7M3G
	OmGTPfvB4N+8OefFGGxCT2sJ3uNSbDfd1WQqnakGm7HXAWdjQs4Pt5xLkFQQuDaTh673Kh
	MTKq0TSZxczDgJBbuwjY6XOVrzQ7mmA=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-42-wE44JhSmPsme06Fzy_vNSg-1; Mon, 14 Dec 2026 11:46:37 +0000
X-MC-Unique: wE44JhSmPsme06Fzy_vNSg-1
X-Mimecast-MFC-AGG-ID: wE44JhSmPsme06Fzy_vNSg_1797248796
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc0a182ed9so29796795e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797248796; x=1797853596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CygS1g8ZJISEWFtFl20MQ1pGtyPCxsTwTQJ77vsKqVY=;
        b=rzR+9Wtlb7ADERScN1LwLy10doIpXAcu1tIVU3HdSmJ/6J1hHPXTxpFAKXhb2/Bwm8
         vm36O4Dz+E/vIEeNSm/EHMNfta7SdS3Fmw/1FqYicDkvAnTqZyjg9M5KKYIfUnQPZNl2
         KaEJzJphjfPbz76NWj0rZYJ5Qzh+5RGsee5r5ostutALcKaHiB7w5VFt2WxYkCoOypG3
         3TQWNlqXYR0CckwyfGk06sgj5xeLNmjFkmdhPMX5eALnQzaMYqUoCiEenf5f8Cuc271g
         cXu8tJ9z5j5AqT2miAPmVsVfrHk5F4r+AWhdVYy4SZ6rw5A1pNbm52dtqnoLQem2Tf7E
         iYaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248796; x=1797853596;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CygS1g8ZJISEWFtFl20MQ1pGtyPCxsTwTQJ77vsKqVY=;
        b=UMgik+Hn8BmSW7gpXR+EE5hLieRGeqb1IFY25Cnccf9dsVy+dgICk1ot+SOALfVGNq
         dcAglvlthf6tpKFoCjqJXAVjXgvxLU+PuENeHDy1EyMTZq0gPWRopHsMm/AU4FoiwebG
         0sPkx0Ow8RIoJrocj8JW2E9lOWvxJFjl4MP/0d7vRTsk9nJtaLjyiaT2pViOnwhfCJ+2
         pQ9VximuDH1CDGzaMAVCZOfFzJKIhHg++8ltuTEf9bPViFG4I38IbzsfvMfrmReEh8WU
         Ad0/a9HjUlAL3dBfrUi1mMk8pxcSuh8n9l5p+4xkXhf5WgrhQDyHFCjN50IhZpuEKaST
         hj+g==
X-Forwarded-Encrypted: i=1; AL+hErEfnftVUWbHzzTu+3X9LqmwTviZhKOCp1ZV+PPz96iRdvGfMjQMkenNvlWYHyhKkBXsXD0icoHepbIqrL8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/X/+UCXMBnD8x2xHiszHyBJkux7n5sDSE3zhyREquYF1BpooO7
	4IBp1SIWPjgLTGiREbAMi3RTiQs4jD7bEb5VhxHgascyzFhp2SIjlTNk4KIHL9IKoMjywtOYG7N
	2o1o5YeNFN43YAzMqWegIWc/bhn5F27cApsM6lEmcC9o9cF/h7/pf0O0a6y3m1Phl9A==
X-Gm-Gg: AZFdTZfWrgeXRoAfXHyzYjKkoSZj3ugO7xddmUpBKdO6XF8niDO82kjD2JHjCKA5g4S
	mU1Ejohd1vFxEjZGjJahIlTswK/2W4k7slj8CKO6bO0yg53G9INt0/25HI63HNsaMdFMhuONGBt
	FKVGHsgfNLWHpIgZe9xy2+3bUPnnG2uVLYe5R2zbV++JfKRyGpldxShhXP/6ztVPnKSoqAvniva
	TQ+epZ+Kxs0q6rQIravWu+S6FNWDDdj2p6+wt/YGonLQGUdv0F8rWhEx/5i53yipOLSRYjquqn6
	Q8WfeaCaGyNXu9npW7/A5ZS+IRy8qq1wXjskfHezSLFGqeO9lS3PX4sFJvBlQxeZOrHOxsjYP2X
	LmWth/l3KO+vsHw3OyBOC+JCIBcZsi24+tYNzfpq4ugtGU5CvmQLo+CXS84+1mCaVOsjAC+s8oL
	uUWZJkv1YEYXHnjt7+3QMcfC9fNQ6HtlqJPwt/Zc3Pq53w
X-Received: by 2002:a05:600c:3488:b0:4bc:3509:a3b8 with SMTP id 5b1f17b1804b1-4bc368bb5e0mr98149725e9.22.1797248796002;
        Mon, 14 Dec 2026 03:46:36 -0800 (PST)
X-Received: by 2002:a05:600c:3488:b0:4bc:3509:a3b8 with SMTP id 5b1f17b1804b1-4bc368bb5e0mr98149055e9.22.1797248795404;
        Mon, 14 Dec 2026 03:46:35 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd83021f3bsm71483145e9.1.2026.12.14.03.46.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:46:34 -0800 (PST)
Message-ID: <b2e1c364-c5a5-4bc5-aa2f-21b223b5d9fa@redhat.com>
Date: Mon, 14 Dec 2026 12:46:33 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v25 00/15] net: dsa: realtek: rtl8365mb: add
 support for RTL8367S-VB
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>, linusw@kernel.org,
 andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, davem@davemloft.net,
 edumazet@google.com, linux@armlinux.org.uk, luizluca@gmail.com,
 maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com,
 kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com,
 contact@c127.dev, o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53.ref@yahoo.com>
 <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/13/26 17:21, Mieczyslaw Nalewaj wrote:
> This series adds support for the RTL8367S-VB (chip ID 0x6642) to the
> rtl8365mb driver. The chip belongs to a new "family D" that differs from
> the existing family C in its VLAN and L2 table layouts, speed/RGMII
> configuration, SerDes (SDS13) and untagged PCP handling.
> 
> Patch 1 documents the chip in the devicetree binding.
> Patch 2 adds the chip family infrastructure, with the per-family data
> (init jam table, with the common jam table folded into family C) in
> struct rtl8365mb_family_info (no functional change).
> Patch 3 moves the external interface force-mode configuration behind
> the family info (no functional change).
> Patches 4-5 add the port speed and RGMII mode configuration for family D.
> Patch 5 also programs the EXT1 RGMII pad controls explicitly, including
> the pin drive and slew controls, the DN=7 and DP=5 values prescribed by
> the RTL8367D port API, and SEL33_EXT1. The vendor headers name SEL33_EXT1
> but do not document its electrical meaning.
> Patch 6 moves the VLAN 4k table accessors behind the family info (no
> functional change).
> Patch 7 adds the VLAN 4k table access and tracks the last successfully
> programmed switch-wide IVL learning mode for family D. It makes L2 flush
> failures visible, rolls the VLAN table back after a failed transition and
> invalidates the cache so the next operation retries both the scan and the
> flush. Ordinary VLAN membership writes also restore the complete old entry
> if a reported write error may have reached the chip. If the IVL refresh
> fails, the previous VLAN egress mode is restored before unwinding the
> frame-filter and transparent-VLAN changes.
> Patch 8 refactors the PVID handling behind the family info (no functional
> change).
> Patch 9 adds the raw-VID PVID handling for family D, skips redundant
> PVID clears and uses a shared, vlan_lock-protected VLAN helper to verify
> membership before restoring the PVID after a failed deletion. It keeps
> the VLAN 4K entry representation private to the VLAN implementation,
> uses one raw-PVID write helper and reports rollback failures.
> Patch 10 adds SDS13 PCS support and shares the external-interface
> metadata scan between families C and D. It serializes each complete
> SDS_INDACS transaction so accesses to the shared data, address and command
> registers cannot interleave.
> Patch 11 refactors the family C L2 MAC handling by introducing shared
> pack/unpack helpers and reaching the family C serializers through
> function pointers in the family info (no functional change).
> Patch 12 makes the L2 (FDB/MDB) table access work on family D, which
> has a 5-word entry layout, narrower table access fields and no EFID,
> where a VLAN-unaware bridge (VID 0) is isolated in FID 1 using
> port-based FID, and where LUT hits outside the ingress isolation mask
> fall back to flooding within the isolation mask (0x0A10 bit 0) with
> each port included in its own mask.
> It also centralizes the ordered PBFID/PBFIDEN updates in a shared family
> D helper, checks the fast-age operation after a PBFID change, and restores
> the saved state and fast-ages the port again on error. Reported write
> errors in VLAN filtering and bridge join are treated as potentially
> committed: the current write is included in rollback, isolation updates are
> read back and retried, and rollback failures are reported. The identical
> isolation add and remove readback/retry sequences share one update helper.
> Patch 13 refactors the QoS priority handling: the conversion between
> the traffic types of the shared QoS layer and the chip's priorities, and
> the programming of the PCP of untagged frames, move behind hooks in the
> family info (no functional change).
> Patch 14 numbers the internal priorities like PCP values on family D, as
> the vendor API does, so that with the default priority untagged frames
> keep PCP 0 and the PCP, DSCP and port priority tables stay consistent
> with the traffic type numbering of the shared QoS layer. Family D has no
> separate untagged-PCP register (0x0851-0x0852), and its PVID registers
> contain only the VID.
> Consequently, PCP trust requests are rejected with -EOPNOTSUPP on
> family D, because untagged frames could not be assigned the requested
> PCP before 802.1Q priority classification. Port-based default priority
> and DSCP trust remain supported.
> Patch 15 adds the RTL8367S-VB chip table entry. It comes last, so that
> no intermediate commit exposes a family D chip with incomplete
> handling and the series stays bisectable.
> 
> Family C's functional behaviour is unchanged. The L2 table access and
> FDB/MDB code is shared; the family D handling is selected at runtime
> through the family info and rtl8365mb_is_d() (patch 12), and the QoS
> handling through family info hooks only (patches 13 and 14). The
> RTL8367S-VB exposes seven ports, numbered 0-4, 6 and 7, as described by
> port_mask in its chip info (patch 15). On family D, FDB/MDB offload is
> available, but there is no per-bridge EFID.
> Instead, port-based FID (FID 1) isolates the offloaded VLAN-unaware
> bridge from standalone and software-bridged ports in FID 0, and 0x0A10
> bit 0 (with self-bits in the port isolation masks) ensures tagged frames
> on standalone ports matching an IVL bridge VLAN flood to the CPU instead
> of dropping. max_num_bridges = 1 limits this switch to allocating one new
> bridge number, and rtl8365mb_port_set_efid() rejects any bridge number
> other than 1 with -EOPNOTSUPP so any other bridge falls back to software
> forwarding instead of sharing FID 1. Bridges that DSA cannot offload
> are isolated by the port isolation masks (patch 12).
> 
> Tested on a TP-Link Archer AX55 v1 (RTL8367S-VB, CPU port 6 over
> HSGMII (2500base-x) to an IPQ5018, with the UNIPHY mode sequence run
> at GMAC probe) with bridge VLAN filtering and per-port PVIDs, and in
> a reboot loop (16 boots, none broken, with traffic through the CPU
> port and no FCS or symbol errors), by Oleg Gavrilov.
> 
> Tested on family D by Gustavo Foletto Mora on a TP-Link EX511 v2
> (RTL8367S-VB, CPU port 6 over 1G SGMII to an IPQ5018) on a live network,
> with a VLAN-aware bridge (tagged trunk with VIDs 10-40, access ports on
> VIDs 10 and 20) and a VLAN-unaware one: VLAN table and PVIDs, tagged and
> untagged traffic through the CPU port, VLAN isolation, FDB and MDB
> entries, VLAN add/delete churn, moving a port to a second bridge,
> traffic in the switch and through the CPU port, a conduit down/up and
> reboots, with no FCS, symbol, drop, fragment or jabber errors on the
> checked ports. A further run of 66 tests passed without failures, with
> the same results as before, and the SerDes CPU port came up at 1G as
> before.
> 
> Gustavo Foletto Mora tested the L2/LUT handling with port-based FID
> isolation (register readback across live vlan_filtering toggles and
> bridge leave, unicast between standalone ports through a VLAN-unaware
> bridge) and the lookup-hit isolation fallback (0x0A10) with self-port
> isolation masks.
> 
> Gustavo Foletto Mora also tested the family D init without the jam
> table: 20 of the 26 jam registers read differently than on an image
> that still writes it, and everything passes the same. Reading back right
> after each VLAN filtering toggle showed no learned rows left under the
> old key (lan2:0 after off, lan2:100 after on).
> 
> Jumbo frames also passed at 1G on the EX511 v2 with the MTU at 8992, the
> largest that its conduit accepts. 0x088C reads 0x2336 (9014) while 0x0883
> (0) and 0x088D stay unchanged, and ping -s 8964 passed 20/20 between
> standalone ports, with VID 100 and through a VLAN-unaware bridge, with no
> drops in the counters. 0x03FA reads 0x0007 right after boot without the
> jam table.
> 
> Tested on family D by tutzulyk on a TP-Link Archer AX53 v1 (RTL8367S-VB,
> CPU port 6 over HSGMII to an IPQ5018) with a bridge (br-lan, with a
> VLAN 99 interface on top) over LAN ports 1 and 4, with several gigabytes
> of traffic through the CPU port and no RX/TX errors on the checked ports.
> 
> Regression-tested on family C by Stanislaw Pal on a TP-Link Archer AX55
> v1 (RTL8367S, CPU port 6 over a 2500base-x fixed link to an IPQ5018),
> on a tree that also carries an 802.1Q-based tagger for this switch:
> three boots (after sysupgrade, a reboot and a cold start), a further run
> of 23 boots (20 reboots, 3 power cycles, none broken, with the UNIPHY
> mode sequence run at GMAC probe), and traffic between a LAN client and
> an 802.11s mesh in both directions, with no FCS errors, drops or driver
> warnings. Family D paths are not exercised on that chip.
> 
> Not covered: the family D RGMII path on hardware, real Wi-Fi stations,
> flow control on the family D SerDes port, DCB DSCP trust on family D and
> the rejection of PCP trust on family D (the tested images have no
> CONFIG_DCB), which is intentional because the chip cannot assign a
> configurable PCP to untagged ingress frames. The EXT0 field of
> DIGITAL_INTERFACE_SELECT is not programmed for the SerDes on family D and
> keeps its power-on or strap default. The vendor RTL8367D API (TP-Link
> ER7212PC v2 GPL release 2.2.3) does not write it for the SerDes either,
> and the link came up on all tested boards.
> The error paths in 7/15, 9/15 and 12/15 (including VLAN-entry and PVID
> rollback, L2 flush failures, IVL_EN rollback, VLAN-filtering rollback,
> isolation retry, EFID and learning rollback on bridge join,
> PBFID/PBFIDEN restore and rollback fast-age), as well as
> rejecting a second offloaded bridge in 12/15, were not exercised either.
> The QoS refactor in 13/15 was retested on family D, but not on family C
> hardware. The successful data paths as of v23
> were retested on family D by Gustavo Foletto Mora (all 68 tests passed on
> the EX511 v2, with no regressions against v15:
> https://github.com/gusfm/ex511-hwtest). The SDS indirect-access
> serialization added in 10/15 was tested on family D by Gustavo Foletto
> Mora; it preserves the register sequence while holding the existing map
> lock across the complete transaction.
> 
> Throughput above 1 Gbps on the family D SerDes port was not tested; the
> HSGMII link was only verified to come up and carry traffic.
> 
> A cold boot without prior firmware/bootloader SerDes initialization has
> not been tested on family D.
> 
> Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
> ---
> v25:
>    - Resend with a fixed cover letter subject line prefix (PATCH instead
>      of [PATCH) so automated review and CI bots (Patchwork/Sashiko) properly
>      pick up the series. No code changes since v24.
Sadly you reposted this large series well within the 24h grace period, with
no maintainer nor reviewer asking for it.

This grossly violates the netdev policies:

https://elixir.bootlin.com/linux/v7.4-rc4/source/Documentation/process/maintainer-netdev.rst#L15

Additionally this series is threaded to some lore-unknown message. That in
turn has a good chance of breaking the nipa tools.

I'm setting this series to 'changes requested'. Do not repost before upcoming
merge window completes.

Paolo

