Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797226892;
	b=YaYkha3RoAAl7QoL3HfLdxYfXaD78x7e8m91xDnXocrIGmX37S+T/X2qpWpo9GMZCcDx
	 scjmALeLUqeonXVe7W6GYbqG2QCN+WZsqF4EkPKMnTD0cSmw5zJjTpsgp0yhwUNS6HRWr
	 9fUVSMQVBQ4Qihr4ia68AGg2g20RyFYYroRR4ERdgqIxLMP+dDop1bmobB8FUUZPmZI0U
	 7x4YRAFAwgboKrqza7iGUsA3TedT6j7LeDslMMCtVRAX82RgG2BoqgZ6qaDkvaUqDB8u2
	 IOzDS4t6pEjR1ivkLFEw1+kSwjpC34qi7Fjo05ePVt/B7BI6ZWZY90gjps89o5zZ+vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=3ElF6qcecXfBbziQe+qAPsjAJdI7aDOVyQQ/1QxJUWI=;
	b=vebk1h0y0mHTYLEYdRVqvokdx41rQakjMT1rgtwta5WjaHKWbhvIA34uE15uLkoZNi7L
	 0RhaElyUnVYieoC5MbZT064f5B84bvyWFhRQEol5LVN00Vcbzk5msdStDI9hwCTeLhJiL
	 g7W3OqZtgquglzkgK8EfG2q4uUjC9O+J5MGw2SHri8ULRkIQM1hdcJD9y9n3oA+ZZK9EH
	 47oMe+Wt3HwX0Y05iEHRjhdoxl+iypGJC6Xr+9CyIz6Mm2To4EnJUcb0UQuzSmZ5Tw7xV
	 HaJp2fX8Ve3bcQoK3fwWK8Vi4KCqSbDK2gOGQRi2xt9yOp0x9Cbac1oJZ81TCbnVCSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUJFiFAj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B87606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B87606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUJFiFAj
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so3992833c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:41:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797226891; cv=none;
        d=google.com; s=arc-20260327;
        b=g9Hh+AeDDMHLs6KKa+5GCFzAFx1GqCNND04K7skqonHpyu/ZmT8BfRCbiaV2vePW9D
         bepFoxh03Xdb4DpXvMT0RJSuMRcKCDf3rCytp1MfAGR0DeDTTutpKGOMNzkL3nhnoshi
         ZZp3jtJJGMRO+sYI2Qa7IGRmQQ72Fx8teCdYiBYDnnRvJCoLncyMmG2aiNQgmVua+R1Q
         CoMD8qZ+dicJtlDSAURzSVXcs1/ld+M1bnz5SbMHKb12igALGq6hJQRsZbx2W0BRCqd5
         xsghYJ7tCf5Bfhy+hRdpTREyy2ekHG9iiYWUN6yutHiGEBlVio52NsOuqn3/1cfckBKZ
         4D7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=3ElF6qcecXfBbziQe+qAPsjAJdI7aDOVyQQ/1QxJUWI=;
        fh=NQ/Z3KifU6vG59ZrtNjPMVzIZVvFuRlSXsDHF0rlPZ8=;
        b=hCTpcS2oFCqQ8f7NWpXAhQP2ztks423oCGnkdepc9/0wmu4gcqNllw3DTa9rg7flcR
         zxaD5ek8aT2QRzXkT7COipia4cqdCGVkVx3mIXxv7WSDMQVKfsdqR19/ciUkvZv7SCG/
         LTpRnIOqJaY9Cf9fhxVJfneEtX596OXuG3xNZbZXJjXHxUYOnZsP2Q0JtBjU8VO1gKuO
         0/2E2fJyeetRut2+kUfmwym/8/FdY3USG6sMChCA/fVG4Pllwssu+ZaSdlUBBklarMPX
         HVjCtrzYg6iv1g6hYaqHBF1I10j+G1g4Yc/w2BgFNU53hrsjskTs+yx/McpnUXmyFlHU
         PaFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797226891; x=1797831691; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ElF6qcecXfBbziQe+qAPsjAJdI7aDOVyQQ/1QxJUWI=;
        b=fUJFiFAjcwmWYkj4lkPoAzEOfmZbYprtJ+G8PSXzKIzUqRSJTLlkTg6f7vNw2DALSv
         LOzSYzf0s8UCvEAgFs5s3VVoIojQNTuYxfgSgwCWSPOfRL57Rs58PEaf5u3RwI+K3A1g
         z2jAHhUmBulIgTfYw3ltJAemntCSYutgiKieqHJScTcBNABad+ksD1XqSJKDAiYvU5M0
         3GZNNHAXdWno7vxrcumrHIbR+Zwrp//vYjvj04dhqRsT7YUVUJ32c0hkznidKbkkcmMp
         88wxySmNkTHldzhnEr+PVXaXGSz3/Dd8OnrHlSQ3IJo1XJpJ467yCmkqfqaeEDjwwj13
         2gPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226891; x=1797831691;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3ElF6qcecXfBbziQe+qAPsjAJdI7aDOVyQQ/1QxJUWI=;
        b=nD1IUMDpFxkXkGFtSVO1rj2cHDn8kTRbmcD+e6c2qFaor4pfdXA/ea9yedFpeXa1F+
         gXT4zCqA68qG3Kc/p5qockrjIzQjSqdmw5sxGMCP5TqIFhLe1kbhbMZmhbBF841d1REw
         iErj8y9xfVUrjCBVwqxz1xd2ymX3iSQr/4EcSiDfiq+2JqfYoOrI/ofTA6GyAO6qKGWm
         glZJDW6chnp06woQqtVYkblpm5QdfPu/wN1JiWuVzz1siWAjS0k3AuTlzTic5EusZZis
         S97ZPW3PB7ron0/a2TslERfchK/zXX/JGR41XlTvl2eloITnOaxBoeFjZOkfDODfIwSa
         gTfg==
X-Gm-Message-State: APuU4Z++vEgSptCVkBIKcDjUEsr8cXurpvmBTpxGHBxlrw5ZutRnkRf8
	IUWx7OVeRb8uWeH5vEkQ5ylUWRF8DaLDFKmmk9NdEOjQmZQeE0il0mMPgB5IczigdYejMlKasA+
	ScIxIRuqs4FsTVVE6ZuNeY3xB1VAqhA8=
X-Gm-Gg: AZFdTZfMeOOQRhxOshArnK8tkHvlNotLCgIxeCQg7TJ9dzwCbGK2PUCJ4GBcyUbuphu
	fxZoS9haVL6Ss2UJrs8HMO9lYOr7EAdJl9aeFX0jeHCUib/7uxTjCxJX8lx0LWZtC5b27W2bNKm
	ZnONznyvknOFbdABLN6/FhpX+McNNEvl1SLctDeUx36Kx/MtqVYsmfjcu1ASlVp+fiSkocLs7fY
	XLQeH6UJph25LL9S2mTRv0RdPSrlH/ku+F7/Bckhg3SmVKMpBmbmotbF/DX82s0mlLeWv9LytnN
	0U+quZd8L5iRQt05TmdrN7spRDUeJMPqWVw1gx/sXUbsYC+h8fN0s4DJN6ld0sUdqJdpMZHFM3I
	NTR6o1WYgsrlwBYR9NIQ19AFPXyGIAVQnv9Jf38iASbyRHEmNAqYzVcxO4t5sZ1JjhP/IaZQl8i
	JVPKgaS4E=
X-Received: by 2002:a05:701a:cc8c:10b0:1b7:7a07:a1e5 with SMTP id
 a92af1059eb24-1b77a07a5b7mr214514c88.7.1797226891385; Sun, 13 Dec 2026
 21:41:31 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 21:41:30 -0800
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:41:30 -0800
X-Gm-Features: Aa3M54q1sg3mEe4PYL80DZXK7hbcDOpW5cXvk7kfhjv2VCiCrOkO7BLbL_UGGME
Message-ID: <CA+TLk-5MrC+X3tWFv==HGMkd61uYSSTA4CXBCYBoJrXbpCUm_A@mail.gmail.com>
Subject: mv88e6xxx: ATU devlink region snapshot can write past its table
 (code-level, no hardware test)
To: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Florian Fainelli <f.fainelli@gmail.com>, Vladimir Oltean <olteanv@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

mv88e6xxx_region_atu_snapshot() allocates the ATU devlink region table
by the number of FID databases, but the FID walk writes one entry per
ATU entry:

    table = kzalloc_objs(struct mv88e6xxx_devlink_atu_entry,
                         mv88e6xxx_num_databases(chip));
    ...
    table[*count].fid = fid;
    ...
    (*count)++;

The region is declared with the same size. A FID database can contain
multiple ATU entries; num_macs is the total ATU capacity and is larger
than num_databases on most supported chips. Examples from the
mv88e6xxx table:

    88E6095/6131/6185:  256 databases, 8192 MACs
    88E6141/6341:       256 databases, 2048 MACs
    88E6085/6097/...:  4096 databases, 8192 MACs
    88E6190/6390:      4096 databases, 16384 MACs

The driver already registers num_macs as the "ATU" devlink resource,
and the same driver enumerates every entry in one FID with getnext in
mv88e6xxx_port_db_dump_fid(), so this is not a one-entry-per-FID
operation.

Trigger: a supported DSA switch; populate the FIDs in chip->fid_bitmap
with more than num_databases ATU entries (learned or static FDB
entries); issue DEVLINK_CMD_REGION_NEW for the "atu" region. The
snapshot runs synchronously in the netlink handler and writes one
12-byte entry per ATU entry. For 88E6095, 342 entries cross a 4 KiB
kmalloc object; for the 48 KiB case, 5462 entries cross a 64 KiB
object.

Required privilege: CAP_NET_ADMIN in the netns that owns the DSA
devlink instance. This is a privileged local trigger, not an
unprivileged one.

Impact: kernel heap out-of-bounds write, 12 bytes per entry. The
written fields come from ATU registers (FID, ATU op/data, MAC bytes);
FDB MAC contents can be influenced by traffic or static entries. The
observable consequence is slab corruption, a KASAN report, or a panic.
I did not attempt exploitation.

Verification level: code inspection and the driver's own ATU semantics
only. I do not have the affected hardware and QEMU does not model these
DSA switches, so I cannot provide a KASAN trace. I am reporting this
so someone with a board can test it; I would rather be told the
analysis is wrong than have it sit unused.

Fix direction: size the table and the region by
max(num_databases, num_macs), and fail the snapshot with -ENOSPC if the
walk exceeds the allocation. This keeps the previous size for chips
where num_macs < num_databases and converts a would-be overflow into a
clean error for chips without num_macs. I have not compile-tested a
patch, so I am not sending one as a [PATCH]; I can prepare and test one
if you have hardware.

I used AI assistance to identify this issue. I am not subscribed to
the list, so please Cc me on replies.

Thanks,
Hanyang Zhou
