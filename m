Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545904;
	b=RCg5Nn9bM0d5H7/m5TMjTbraA0/lTw//fgOkYggEE/AC8DpvUgh+QeDn4WTv6FJM4640
	 5gELGzntzqaCEW2HuAoyv8FfRtqvP6n9hqTpaVOqXhN9apM6Z/Tu7wLHvdP9n4b+BEHBi
	 OHDAB1atNvvQsCpqXyzgDtHz32JIqul1NRBzdvpIvIKUcJEhwM+/tJRH1EScou3etS+YU
	 kgv8kXf3oIrksX71Ny0cEkF+Ikh/SgTRiclSIAzhIphXtUTkozmAmYeQhu+GL4xVS4EDV
	 vi/oaGtgVF6iLVAjplRVVmG77WiDTOcOCl2Y8UA7svwyl4ro6jJvor9U44J8RE89uXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u/y/MAmEFNcNKrR2/f1egK9AWJwaOcx++yUTQjRUUsY=;
	b=1T3qHWj0uBHAdzoTHdOLjS2WyvRj/1TPnS+TOJpmYzIDMpqZRtRyL+FsChj1kjYSt3Kz
	 uDAFUbRheaP8jarP5RMow73LpK2jNzUcShYCuvCeTabhQyOc+B3NnLoVyaqThviVUmhZa
	 Gfm5xkmhcllc6Rmj4fULCkW6QjfEVJ4iNKrbuIIrFtEjo+kUWtkpXRQh1VhUdpwsPdK5M
	 qbcxryYZLh/lnp8eMGizQHBudg9y/VHq5dVPYceomTu6IPfdFKGz9cGa8NXcX/Vdwxp/9
	 /+/4Z87hJCF2kHXQnLQCY08RahezvRa4nL9sPr0uKgzJ2F6Ns2iLkSQyZvjPuQGToVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="xEN4AX/u";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F63D606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F63D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xEN4AX/u
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2941717a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796545903; x=1797150703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u/y/MAmEFNcNKrR2/f1egK9AWJwaOcx++yUTQjRUUsY=;
        b=xEN4AX/udjD4U97wOpNHlaj+MKTV+cJa5jM87FO1qj53kVp7bZFPwr3cRMxQKCsNRA
         Qh3d66+8P7z7Fu4SEo/ystS9iqFZsg9yUgtS4zUcdIM7ET6YF/QBfS0/9qKcwhM47bd5
         C2wPr0dVSDBt0hPgBrTu6ursX+7m4tOvwrZzdTftwVII7cpt9+ZiauK+mUQAMdf9Nb6T
         Q8lnE5vks0agVhPpCcmMbXVAwAPtlp7mrCXdBqrXw/lZyCd/eFwPbcvUKNTDVcrCKu3K
         iXSuSbqKI4Z+4tKzOsFDRhvgmNxRh0qvrzof58rbEXnX3LYmaUh/9Z1Qxa7sbXe7rBsS
         tUOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545903; x=1797150703;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u/y/MAmEFNcNKrR2/f1egK9AWJwaOcx++yUTQjRUUsY=;
        b=gk1A108F1KStM8ysL28SxrAGlZ6Eu45x/L8tj/emmcp82eCgBuo62TZZOo1cRMBDHw
         eZxuR7R2VsD26YmRYTs/3a5AA1r2AJQfhIgd4dTZG9UAFu2adyxs0WEvcIzzjNvTFG7d
         x5e/ceoIN/IqGEzP7v3N3Rpplak9p7O1VSlR620s1ioSEif5OSG+5L51/DsEHn8ehqhK
         1la3vNhnvw96KIpQ7uDUQ7XIEAFEzwkBvPJfvFP/kEMvzjldp9+L2ie79pzuDAysJkCT
         hTFmOU6c2D5t51T9np5VdjhgmRZvIE/EN6SWfBJr/P+FsSt1wsrbU8hSlcap+6v8Ofrm
         bY5A==
X-Forwarded-Encrypted: i=1; AL+hErHNFqVzGVrau2YrryJwSD4L9kMZSo5SOTfwW32iG2VNeBzZveEBE5CXGTkipbdOUSmlk22hjrAyPGkR/hs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGta03aCqT+Hjq2HYVWTyWHvrcX3Z0cBCNgWlJsQIOKweEE6xr/
	X4YxyhMeSInOLuxi9lju80aPnByum5R/vw+9gWgk1LOccE1gGftPZH3Y/t5+J641PQ==
X-Gm-Gg: AZFdTZefse/4fJNNXLAGxsb7/WUdBU11HrdwpdRCnluzS2q0x/okdCDKmRPpPym3mMx
	dM4a37L0vNYAeQdcuJZXK//WLL4eRUnNKFlUu8rPitL/FO3KqAUwTDJlmxtcNG6M7mNKKbRStYs
	Cw+9lfZfavmw/9TYVsIn5p8qAhrCkh7RsLAQyjiYKqrvZEPMolRdcnA/rRUh7oghV3dgIP7loSb
	fqdzVbeRQTH1LYJU3mfNjt7zOxJo6GQIq7Y9Py3xSNKMrGMriXvvwKiC0P8SDq2HGMy3dcLsv1n
	M+HrFZ1D0zDkcgFRifJ0LYuH9v1NIIEECjHLS7cStX0FfQlmfckEPBjqi0+TdiGAIJ8nnnPpJKe
	hnE09AHqeEicPfPuYHlrX/Bs0XM26TLbYCrluN5sO+53dP0uSM7BXamBZmsK3uoAJE1DmiiITKy
	i6F33aYG/u7J1dR8nfvvKmnkid71CyYOhVDnBPrkMVxkmkZfnnTJyFTnxK0X0m/zmlK9B88zbEc
	54NssZUm/6YVsu1ImNA4UvbCRgavG9xZv996gZnRaLVv7eeBxKIe25CG9b5jIH554RoB+sCgQk4
	NZdoIetw1Vza/MK+8T7/nU8plPrTxhWvj99PZTLcTHhOfJuVBEs3XYNIUkdtMyYgXj4Cg3wfLO2
	Y6lNAW9+mFvtS/uB/m5BKp45YwdbipxLGmR24SMQlNm3gRcw1Jthg3PvgTuWO6up6+3gsFpbMGc
	yIvV1CWbHeshsmpaL3+8kRnS9l6MZHYEV3fAFHLfvgFmyntQet49j5XvLitli9U4eMrIlUJNt5O
	aqp7D3IKPLrmTpEL/IILyGyy3iU6tKvKl//G3myyt+5c5Akha2qZCAU5OwKx2wCSTwQYtBEkFth
	bMGcu+XFP5203vgSKchrj2i8dxxw/n6rNtJVvlGFCjc=
X-Received: by 2002:a05:6402:371a:b0:6ba:9b7c:d897 with SMTP id 4fb4d7f45d1cf-6bcc1d0a519mr4016736a12.33.1796545902785;
        Sun, 06 Dec 2026 00:31:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00924asm2483793a12.31.2026.12.06.00.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:31:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] net: dsa: tag_8021q: undo failed VLAN adds and a failed register
Date: Sun,  6 Dec 2026 09:31:37 +0100
Message-ID: <20261206083139.1730290-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dsa_tag_8021q_register() leaves ds->tag_8021q_ctx pointing at a freed
context when setting up a port fails, and keeps the VLANs of the ports
set up before that one. Patch 2 fixes this; it was v1.

Sashiko's review and Willem de Bruijn's review of v1 found that the
failing port is not cleaned up either: dsa_switch_tag_8021q_vlan_add()
returns on the first error without undoing the ports of the switch it
already programmed. That is a bug of its own, also hit when a bridge
join fails, so patch 1 fixes it in the notifier handler for every
caller, and patch 2 relies on it.

The register bug was found by an LLM review (Claude). Both were
reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q ops
and test-only error injection, one run per case on net 6902a2bb708:

- setup of port 2 fails: without the series an oops in
  dsa_switch_tag_8021q_vlan_del(), with v1 or v2 clean;
- register fails at the CPU-port add for user port 1: without the
  series the same oops, with v1 VLAN 3073 stays on port 1, with v2
  every added VLAN is deleted;
- a bridge join fails at the CPU-port add of the bridge VLAN: without
  the series and with v1 VLAN 3088 stays on port 0, with v2 it is
  deleted.

Changes in v2:
- New patch 1: undo the partial add in dsa_switch_tag_8021q_vlan_add()
  (Sashiko, Willem de Bruijn).
- Patch 2: err_free comment corrected, mt7628 named (Sashiko).
- v1: https://lore.kernel.org/netdev/20261128185520.852955-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch
  net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register()
    fails

 net/dsa/tag_8021q.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)


base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.53.0

