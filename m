Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721054;
	b=vb7LcH7u+dKWLmLhUDGQh8azOaPAtOkY1FCtbja2ip23MTZc+o7V/cy/dTdjx/9rcSq6
	 m5jkIvwKTv6w6zAmj6DCqSZ2/z3C9u2aM3e1q5BZOzPDu/wml7aB04kIBGamNM3sCRbGC
	 5amnAOgVPuw7DsJF16roWG1Oq8IOd0kYtxjaelY38m2viyNQPBf0XwGQWnaXgjKNv9Not
	 Jqrulkbt/M/+uMMw16t92MwP05ViyU4t8cQYZzZaMPGlACTaalYkRzTKO0HMC6tR8z5rs
	 ubZ42iMBv+SHCRIHYfI+sJzv6n/HLRBNvX5kbZO6wqtH/wMPPbUopWBaaMAbYMG8QOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XfCxw0Puzz4Xo9veg3Q2nCq5Z+5HHKaShev0yxBW+o0=;
	b=Mlm8TEHdj+iZbFt5lexWHAhZsdcB9Lw9ZJStZOwzidzfK1GCDQI2k+ura8H54vW+TM1H
	 1qsrB2JPmrdfm6yPcIcevXFtRBETzTbIy0sr6W/h9X94+E6VO+iwMlqhX8v9uwt5WgwEC
	 Bv+JLp9FzxONUo6cMOIKUfxY0trjuG7FGGeHZgyGx5qnr5Czk7vWrwRK6bw/Es9+XXdk1
	 TC2X+/LwCgsWRkano+df4L5t7VfX3ZvQsC9tn4/CscNmg88vBYsDdb+UkO27AjezwXWkk
	 lgJ+TSsAgazne4DqZXhUHzhYGG1VDxgmhUBr8USPwsm56BEfMeFxucRhXMb7r1EWENg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/KES2+O";
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66ACE606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66ACE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/KES2+O
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f03f54a003so2156357e0c.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721053; x=1798325853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfCxw0Puzz4Xo9veg3Q2nCq5Z+5HHKaShev0yxBW+o0=;
        b=N/KES2+Oz5+ICVicjX31kj81L7gl4H8lvmu1S2GqMWmjItdCbjey42/EI4t1uokaAv
         0Ke7BlucSwoIDXLG8SG0qQynR0g9JSWATDBAmlxOyOF23L/nTGXd9r9Yg486aZXHYsyw
         lP0+Yt1cbAsMPgMc+54g29rl7UTSEFnlOj3m95gSREiTN1ArM5lTwvsEsuEwaVqCHeEo
         6NN38jUOWEOFsw/XRp/QmGtGDA5MjCiFLY5sBoCzE6ITRfwWgGMZRmavkCtOZ8CuTArs
         yJGc6YP5itZ5rqKoAeGuypRmQOFFMrP3AubJXSUi/dkssijIDfNpc2hP9YlEb8dB6gLq
         +l4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721053; x=1798325853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfCxw0Puzz4Xo9veg3Q2nCq5Z+5HHKaShev0yxBW+o0=;
        b=gw6x+a5dfdzqHoeYYIcJlCehjOssp6xiZXyjiMWS0W0vEPIi0bPU0Md63qMLMk5rOg
         TLAsvbFQqFFqSqoaE9upmvuXlUcUhvjzu5bK0xWIpBpMnnlud6UAdkZf0JqASgaZIINA
         NbdEOLz0tfEERbgxg2ztgY2s9/SSeiScNKep+LTom8I0CP1K0Bu2O4MgfhT+W9XrNjhe
         mjFKnBDcF4prWJO7lCWFZD79MLfM8wBWzEYZDPZKHZAK6T53KUqQUwx1EQbaMIK7JmNx
         boQ6lP+PWLwk/oZs233E3vgNWJdysTrxRWy37Z9yHPs5piIP2Gj1Z0v+kwnQaSsiJB2o
         XuHw==
X-Forwarded-Encrypted: i=1; AL+hErEpgKfZ8lPUpnmNHLg5T0Vg0mzT90ZXIUb5PvHsRXjPK5Kn1SY7L5G7Btvuat6UiNtUmb7dcXLIiDtNHMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uExgRu67nMrE+nDe4An/dOhmMDSmQ6pkklbwci9z/mgtbxeIQMV
	z/tJbqJb7QOnT9bAnLzKvhOi3M/SVvdL4/dkpRIkYKNNoMUl7t472MRR
X-Gm-Gg: AZFdTZfGYys1Ro8gSxZyrW5n61BMSl9zXPbyCvCygZJzgNygOEB77NkXnFCkYZ2a9Wn
	4xB4LxT8sKDeH6M+FK3OcyER5TVO4Y00Z0a3ac3BNSz1jDXdb0QZuWXWqel+g03m/FYu9OJUmaa
	djiir60Hvh/SUp0GY55v80GEuDmbcCpx45cReN+UetQ6X1eRxBAmc7yYe65hz7IvoU/hzdNxtYB
	eHtBl2b1HESZdMTP3/fMAhfptzvCeAbPjBBI4oqK76y9hyDeta/o8W/hXjrZakkrs0eTaN5lIyC
	h+WoWHrnN1jCaPOe7gmWKIpRHJU3Ic3AaSISwhFr1G8spTPcgMQJcdBBVWuU+ssa+1JyIPPzMgy
	RuLKTLn1aDt+rsjSDrDlneqZf3wSyG8J/DCcYXbEj/Z3l9F3tF9sKxirp3GzHXytu1EUHA/2tmS
	3PZfHYgEfhxBz4O09e2fS1teiIfF01TA5+j6t+IDcdvuafjFaiFEjHRKZM9vNlqE/J5M2iMU1VZ
	3/oqyySxCfRorJXzVkiMUvtPbh6sm1ra+ZrAzI8/OGlKCzu7KJ8CSGG/rfeLGcf+wpnml0ORwvh
	LXbwyX7WPcIqNDW3jxyv/cZMSj0pPIfS0zdlxvIKdJxLSM8P0/MZDo9z5AyBQsFWAd1AL+2pgAC
	rmmF5SVnlQOMAdRmlIfhfTmn7gkso0T7G/8DGPzZjPtVpinDDxtgU4fg6SPtTfcp3581UtjfAom
	wlkA==
X-Received: by 2002:a05:6123:49:b0:5f0:ff6:683 with SMTP id 71dfb90a1353d-5f1d89ef3e8mr908901e0c.20.1797721053167;
        Sat, 19 Dec 2026 14:57:33 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8e6543esm777351e0c.0.2026.12.19.14.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:57:32 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] net: dpaa2-switch: fix error-path port cleanup and NAPI deletion in dpaa2_switch_probe()
Date: Sat, 19 Dec 2026 22:57:29 +0000
Message-ID: <20261219225729.31587-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In dpaa2_switch_probe(), the loop variable 'i' is reused across the port
probe loop, the NAPI setup loop, and the netdev registration loop, which
breaks error-path cleanup in two ways:

1. If dpaa2_switch_setup_irqs() fails and jumps to err_stop, 'i' holds
   DPAA2_SWITCH_RX_NUM_FQS rather than ethsw->sw_attr.num_ifs. Falling
   through to err_free_netdev either leaks ports (when num_ifs >
   DPAA2_SWITCH_RX_NUM_FQS) or accesses ethsw->ports[] out of bounds
   (when num_ifs < DPAA2_SWITCH_RX_NUM_FQS).
2. If register_netdev() fails and jumps to err_unregister_ports, the
   unregister loop decrements 'i' down to -1, so the fall-through loop at
   err_free_netdev never executes and leaks all probed ports.

In addition, err_stop does not delete the NAPI instances added with
netif_napi_add() before removing the ports, unlike dpaa2_switch_remove().

Delete the NAPI instances in err_stop and reset 'i' to
ethsw->sw_attr.num_ifs before falling through to err_free_netdev.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 3 +++
 1 file changed, 3 insertions(+), 0 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -4188,6 +4188,9 @@
 	dpaa2_switch_teardown_irqs(sw_dev);
 err_stop:
 	dpsw_disable(ethsw->mc_io, 0, ethsw->dpsw_handle);
+	for (i = 0; i < DPAA2_SWITCH_RX_NUM_FQS; i++)
+		netif_napi_del(&ethsw->fq[i].napi);
+	i = ethsw->sw_attr.num_ifs;
 err_free_netdev:
 	for (i--; i >= 0; i--)
 		dpaa2_switch_remove_port(ethsw, i);
-- 
2.43.0
