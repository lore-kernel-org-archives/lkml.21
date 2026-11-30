Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046121;
	b=zKAxVurb6dIvauWuSMgGTG8HFtkGQvbreC/MhQvuqqewH4vvcAqHuHElffPVPkzpHaL+
	 X6Xmyv7yAaIitfi6H3YxctHJsX2yOMyzkKpxFh3VAEkXqLQNymq2QJoCItPUDRgLYUvxA
	 4rqA6O1AvBSUEcLBOpXWd63KJerXgV2L+lMCZGHVgb+rqdF8Ms6na2aJiiue8+H9he1og
	 WXWDdSTGEmUF70YeVieUcz1wSLucCWwjShDcYHSIAyPA/POS3MT4NpvcxDn+h6DpNvPzK
	 9f9GapZFq/z+4VPa5YUfB9ADvypoRw4sSH63JRWQcrCh6Qbs3qmv33/G39ejdbcPVPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=JsOMKqBNNXpqIm1ubcMzLyf2vTF4n07eMweNBfHDf/4=;
	b=4vxWuEs7PS6ImtqV3YYWEubhBjC6Z9f6HFuWMMgZ6MQC/pdhb1cIyDK1yh+MxmD8Um+b
	 QHgAuAfqbDZ1DkXQT31FTcFI2gSg/rnyfFeBJrxHuh1upDWFUTkC72G9lxpecPVWZuzne
	 /wwWA+6MLnMeLmSxNyXN0W+2vKW+JH1qkyol8rRs8OFlOpLaXYLtnrvPapszO4Hjcwepo
	 7pKfSS6ve7wp3nXgQLR70xYzpQj1droS0pvk6pNWvY4/UnWpdSNuXdYc20Pl4c/1jSfhw
	 Xgm80XZZkECuxSpumFZtRUyZCM5J3Mhp8tWW52d6FOM3psjEnRJ9wiPEobs+EkXi1pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTz8VYOG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F68606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F68606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTz8VYOG
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6b1afdf5196so4023581eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:42:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796046119; cv=none;
        d=google.com; s=arc-20260327;
        b=EFupB9+ykuSOghxFlrCuS6WruJlJzuo71ogDTQ1CLDz1v2etVYtu8oV67pyvd5jL1S
         6P7sX4lQgxKzC21Tj1/sHHXP+cXpRU94YZMFDEPFaHHaDDfvq8Q/L3ECmfDmyOZW/rxf
         PUECT4gVclx4fUFSgMeN3/1Mi2m/QhdXrSR7/4iIbW9KCbri3qPrI+fiPoTulf9Mb7+X
         uY21qrS/sr+h/6pjK0R2KVv1BPIsUuhRUHvGAbYMjh88VtUioP9qH4f4Oj4Cfc0jkpfV
         z3Ucdl/S4i5VNtXzEFczJXDzUk05cEh3UiGTDNEtiF8Vwlj+a3Tj6yLVnLdWSC5pJ08u
         irLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=JsOMKqBNNXpqIm1ubcMzLyf2vTF4n07eMweNBfHDf/4=;
        fh=KdarJB1/vMYPxjY1hT4RO8mWsaSwjaMysgythBtT6c4=;
        b=PBYhsTh1A9tO4SaaB+onTD1GtK0cviXnAdd4C4lm9mJyxSewdq97Uh32U+Rm1/DdhM
         zE/0eUlW3jXtQTZTYlXXp5408udVEh3GHUgE6Zq1stgNh649KX8X1XZacOvNXfK3OorU
         gDAYNCujGlTm3jv4n75FdWyQDp29iId4yOQ4NEx/mYuiwKaSmTWRbGXnZlp9iUVgPYDH
         G0kSKpzAoUtvlKH7JFDQFY290pY9Z6Gd5Nr/MM5kOpGg3JtC8B4g4ZCzrEuj9kJJpn8k
         GoWKxIwSWsPk8/+8Eon9cWdo4+zAh5aFeRpXwdBWO0V0WR+j1RPGcFb2NGi02VHwtbEf
         im6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046119; x=1796650919; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JsOMKqBNNXpqIm1ubcMzLyf2vTF4n07eMweNBfHDf/4=;
        b=DTz8VYOGWeO/QWFHP9+8mwyiZocybRnd8aMLoPrf3HidkA3skNhnfmX+f5uJppfqrw
         4nc4WTLh4bmtvVjjdYVlbBLSHvoa4MQW+DgS362q1ueJnGbdeS7urC1rl1LB+UTPDtiA
         nvpJp5fHxWNTJEGYemB4u6XnxG72zULwuv1i4Cqe5P9mmrhjBQv3lV4RFlBp4lTlEOUV
         /ZBG14hX5NANEx5EJIRqc0Av9CrfTqL2u9joJ842vzylqPENM/5EBobuWabLFl4vxAdu
         +RAsD3cW80aChyK+va5d0joJyxHyU5/dk8cQrgQxxhmulH7vMEsdQx9fhNvEdDPoOwxv
         31vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046119; x=1796650919;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JsOMKqBNNXpqIm1ubcMzLyf2vTF4n07eMweNBfHDf/4=;
        b=Zv4qED/TKEkKazMPtcAQ2aOFOnjbivtMrDMLfjCVY3fYhfNzNmHuW7h+ecTW509gm1
         KmXD5eK8uyIjqHMjd9F+ffP1XPDl9SazKymbFBnWcqZxh9P4TGnFnVLm+XkFL0VJWH2U
         YaoKlRYajH4yzHanO8f8gFO/CrDVb4MP58gGk5Wo3sk7rNghhiPb55A9BRv3JI86ZMlp
         uUUQWa8iuJVUP2Pv9gDBLlYMRTT2DP96gyUJhCZZBZ9ltneca8d1CAeb5aiBd17Ga4R8
         OV3Srqc5VWuFSuADG0iOaQMyBwnEE3pdg+e8vRlTwVr4dzyLwH+ZSHD+qdAITGDYk9xj
         uymQ==
X-Forwarded-Encrypted: i=1; AL+hErG69t9D/QL0DR4U9g9eaf2R17d59SJLwZ3xA/lm8T3h0UCx3UJB+2UDthqiuTle6NoKDk5iE9O/0tzNSTE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0EsXKGTqRPdi7s1iQiLKzMIk0pghYpKZMUniY27cimMITX22t
	dW8qz72h5oFahMAn2qOoV6KXOiWZXSU8qAuy8H1oP8wAUGpoomMI7l6InsQ1Sis0fZ/U32zSKuG
	a4q55YeRCsXFhAnDqITL2OhkI4/5oorI=
X-Gm-Gg: AZFdTZeM+lDx1OgaMcumg153ShsjbvmVWD/3JqtVq30vDy2C39/Xotlwv9dxYQ1eFoC
	2FBvh8df8nIwwce50p5AM6ZS/oxq8qJAJftugRGe7k0I4TrH3RgquUG5XEnM+j4M/FE65xamXtl
	emhJh1wsU7Z0AuU0h3Iy5vDVrXEfpDW++t77sOfvi6n5NFu2QEC4QsAnTgJppCUieeIYRhvVaFW
	tjkKY0mcmrzD6gtsyjbbFdp4ARKmPoo3YvyiGssWi2TpvJjcpYruTMFF6wi7gpQa18cRHvxSxv3
	6nqpPPnGvvsWwGkM59uOhjAWk9lcCf9uZQzZGPjQYTaG2YNoG/aS9Ys+aIShxD7oJBagz846Q6e
	8R0LA6k6THcGc+tiFBTC5ZOu/CMHPbtARNsu7etz/35h+tURtFntYVK0c3O3EbDYYcg==
X-Received: by 2002:a05:6820:1628:b0:71b:5db3:f1ce with SMTP id
 006d021491bc7-71b5db3f416mr20191139eaf.67.1796046119351; Mon, 30 Nov 2026
 05:41:59 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 07:41:58 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: getfeus@gmail.com
Date: Mon, 30 Nov 2026 07:41:58 -0600
X-Gm-Features: Aa3M54qy0O82WvEAo9YXa8CickOmmGjEjqZu_WKFIbAGUwrdVD739xvDd1fJo90
Message-ID: <CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com>
Subject: [PATCH v2 0/2] usb: typec: ucsi: gaokun: Validate and defer port updates
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Changes in v2:
- Add Cc: stable@vger.kernel.org to both patches, as requested by
  Heikki Krogerus. No code changes.


On the Huawei MateBook E Go the EC reports UCSI connector changes (0x21)
and USB port updates (0x22) on the same threaded IRQ. The connector
callback currently waits up to two seconds for an event that this IRQ
thread would dispatch. Also, a failed port-register read is handled like
a valid empty mask and can generate a PAN acknowledgment.

Patch 1 validates the EC reply before selecting a port or sending an
acknowledgment. Patch 2 moves the missing-event recheck to per-connector
delayed work. A real USB update retires only the matching recheck. The
existing two-second interval and the first-set-bit policy for a real USB
event are preserved.

The IRQ wait and the mutable port-count bound were also raised in this
earlier review:
https://lore.kernel.org/r/20260607214621.9586A1F00893@smtp.kernel.org

Testing was done against usb-next, building an arm64 Image and modules
at each commit. To exercise the firmware-facing behavior without moving
cables, substitute the D3 register reply at gaokun_ec_ucsi_get_reg()
and capture the connector argument to gaokun_ec_ucsi_pan_ack(). For a
two-port reply, use update mask 01 and port data 04 00 02 00. Queue a
right-port connector change and let the timeout expire: there should be
one D3 read and no D2 write. Next deliver a real 0x22 with update mask
02 and port data 04 00 09 19: the driver should process the right port
and request an ACK for port index 1. A valid zero mask on a real 0x22
retains the no-port ACK. These cases replay EC outputs on the host and
observe the resulting firmware inputs. They do not emulate the EC's
decision to generate a new interrupt.

The two patches use the existing EC API. The separate EC transport fix
is needed for the parent to report all short I2C transfers reliably.
This series does not add speculative firmware ACKs or change DP training.
The isolated series has been tested in host-side replay. System suspend
and resume on hardware remain unverified.

OpenAI Codex assisted with source inspection, the fixes, regression tests
and drafting this series.

Thanks,
Lee Youngjoon

Lee Youngjoon (2):
  usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
  usb: typec: ucsi: gaokun: Defer missing USB events per connector

 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 138 ++++++++++++--------
 1 file changed, 85 insertions(+), 53 deletions(-)


base-commit: 90d6263e867be7089b3d3323bef8d2accd327c77
