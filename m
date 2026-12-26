Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316253;
	b=YrkIlubL3bnUj90NcMFgk9MEXAoqOWAJH7NN/VxnEeJDplUvTwJ4jujIdR4NW/OnHucY
	 tlvNqwRObjMoHz1ZW7qX9w43TzWd2ge4Cf4sVaJIVS47teYxY4JBOh7+YpsIJjOztkbmd
	 kej6Rvgkce25iSFqyif5xBJpChCr2CkbZp+O51mxViNWxZSXsYMve9mMEk1+1AcdNgJfC
	 EY0E3NYuLpx/e13lK78H/0yWIIOLIHWCIAFt2ciKCAAd6Im022v6udtPZeAqfzJpuRl8R
	 1NWf28zOa7b4QA+Gjc5l57YWK33oWN2S3mRdKBzhiF+zic0hIvSnS3KPLlmk27urVTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qCyNqeD2UuFhJk/yMf5VRt6ZYr8W4IkMMCj5lnhvtTQ=;
	b=aq74P4RwAa99iWWB69q2g+STOvg8Gznb9mYgQ8HV5TWddr6b6gwGTtjtthy2S8U98bOq
	 miuSxcw7xFk1KlV0nvLvCam3D3vLUsk+DxSw6VdZ2SVW7lmXgSPCaMt7ErN2OjjrHnkNk
	 PCj+m5XRcBHK39jjkHieNUaTrnExF40kcGpF65TTcn3tUMwafFvpUKZvM1e62CydYXkWW
	 nzAwLBnwRx2wXsKUklhZH2Dc07anIZsyFBeKnicC0jgjjmxrxRXlpC9eqQEL8v2CKZu0r
	 JZS7w16JyHUZiRm+XG94PkdtoKwT//dqXefE/LExLa8+n6oacGddfnIKiIOZpTjmpJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkRQEY2p;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F45606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkRQEY2p
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so4902119a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798316251; x=1798921051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCyNqeD2UuFhJk/yMf5VRt6ZYr8W4IkMMCj5lnhvtTQ=;
        b=NkRQEY2pQq7u162gnmK+x9rzUixy4YNSsJ+pE9Y+QHiLso1rE1rD51uM4TTNFZTjHF
         c8TyMwuZ5r2ORdKBbQpz6nM/dBfaUDPDEiog5f1VC27lhO69jBkN/jWeFTMBF7ZQl71p
         5gIFIqbZWXnUcIcyB+ouozQkU7pY5hyrB73jNXZIOnocsO2BRy6ALwr6yvbQOhrgN0kk
         W6xAxLECNqFg6EB/eEF2M9wJYhMnC06G9QB8Fk5mj3aC72/iXcpgyskFgkMlR1MmW/vJ
         vMLkCK6ieU6JEEyGb4PttGr3Q6AWY6KjbD/UT86qXblKN1mevQHPy9UQi3u7ioXCUUPY
         ZtBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316251; x=1798921051;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCyNqeD2UuFhJk/yMf5VRt6ZYr8W4IkMMCj5lnhvtTQ=;
        b=iqfTdfmFkSWPIsfY8xxP//xXyRT479ZbR7MEWmORggRIbtYV3OInsqMu4wE0WSaxDb
         wtpSkcxbmAsnEClVRXkQdjK9UbzE/f8pv2gASyf8l6roP+oCm7kpHAdJyqrS6FHqY8Qq
         /unvBVKl/atD1mkA1dzDa6mWUQmf6VnCMyFrROqe+KVZCdsUO3DRx+Q4jl060oCr4yAi
         7vfAmyWSL2L5Bhl1sUDAjDWIq0ggYlpTjNrvygWBENpOqoHORIU94Aso/zR+JSqiVsu1
         ULPd6G2/88WOGoYoQO4wsYoVKp6eadM/Tx+HTY/nCuz7QV3aA6asD1bsWGorYKQmVF/L
         oIvg==
X-Forwarded-Encrypted: i=1; AL+hErGsiQIRYJ7+BRHJ+MeVVjOTj/gqQ3LPb6h6jPRQbxsz/egzxKOeibs8w3TkhiZFpY/CQYEhdb7FYHzjkFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIo7ISC/uiXXnI/KYz9haS24xyMDVWnVNLIJtODZI1nnBgdHNi
	QV37sLGrJCDYmGsO3C5Jo2SL3sxlaMssnyHeAPIhwzyLMq8srNO5U/0a
X-Gm-Gg: AZFdTZeFoffcvQqaCqef5VEUTxAhVgeo/3HSEIp9LpqX2eSz02nUBLS5nuYlIqKzQTZ
	klDnwAZsLN9yVyqtY/mANYvBxNS26ekllDns8ja61piY45hMxnNNJYP/Ys4XH+h262nrlW16tYb
	1s9dGMaybsM8gvK+y8nX6XHDW6E7/HiCzi4Xhl7m1fZ1asdYJZs0vePbu4hT2HqAJn8KBUC6frx
	MvdmpOXEQXdRU7/om5t4GsWDeeGoFaS0tC05RSgYsz7h7tgHEv+IlMClaZQJycajUbo9QYfOfCj
	swt8PiG3O5bKFT2UnJlE3gutXWtiEqjRz8hahVXNc2xi8LnSeq09eSPhX6RMGtv69VtzP4K3bZf
	h3/3+mAItOcPgK/NBjqaFWHmg5uysBs/MBdfNhdGUMpG0wK5a4uP2k9oSbXXkJNvl6f+d6vMwfw
	o4E3pxaPaHJfQpykg9hJA+VLiELSkvNZ29VoUXs9YANXAOYFdaI+9SDY6tX8Xu3Xtv4q0qyZDL0
	/ai2iSnNc3sEeaUKhmplgjf7hBuxXhlbCleDd0k7yUuNkDgr6vfkL82MvaXvbOTuZzAzk1YYAyE
	TgaROUds3/5d/CKfJHdbH2nLLsUOUDi1cArRVhHjbLJs8yVL2tOt/yWweFm7mUiD568SM3xn37U
	A
X-Received: by 2002:a17:907:1c8d:b0:c49:cfcf:8d7f with SMTP id a640c23a62f3a-c59ea826451mr1002970566b.46.1798316250825;
        Sat, 26 Dec 2026 12:17:30 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43eb7dsm630488366b.9.2026.12.26.12.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:17:30 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net: dsa: b53: enable assisted learning on the CPU port
Date: Sat, 26 Dec 2026 21:17:28 +0100
Message-ID: <20261226201728.857489-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The switch does not learn addresses from the frames that the CPU sends.
b53_setup_port() turns learning off on the CPU port, except on the
BCM5325, and frames with Broadcom tag opcode 1, which names the egress
port, bypass the address table anyway.

So when a station moves from a LAN port to an interface of the same
bridge that is outside the switch, for the switch it stays behind that
port, as long as the link of the port stays up. This is what happens to
a client that roams from an access point behind a LAN port to the Wi-Fi
of the router itself: the bridge knows where it is now, but frames from
the LAN do not reach it until the old entry ages out, which takes five
minutes by default. Commit d5f19486cee7 ("net: dsa: listen for
SWITCHDEV_{FDB,DEL}_ADD_TO_DEVICE on foreign bridge neighbors")
describes the same case.

Let DSA put the addresses that the bridge learns on such interfaces into
the address table, as static entries towards the CPU port. DSA removes
such an entry when the bridge sees the station on a LAN port again. This
also stops the switch from flooding the frames for Wi-Fi clients to all
LAN ports, which it did because it did not know their addresses.

Set assisted_learning_on_cpu_port in b53_switch_alloc(), which bcm_sf2
uses as well, and clear it in b53_setup() for a switch without Broadcom
tags. In the bridge setup that Documentation/networking/dsa/b53.rst has
for such a switch, a VLAN interface on the conduit is a port of the
bridge, and the bridge learns the stations behind the LAN ports on it.
DSA would add them all as entries towards the CPU port, and they would
lose their connection. A switch without tags keeps the old behaviour,
including the problem above.

This was found by chance in the driver code, while working on OpenWrt
support for the TP-Link Archer AX6000 v1 and analysing the feedback of a
user on GitHub. It was then reproduced on that router, which has LAN
ports on a BCM4908 (bcm_sf2) and on a BCM53134 (b53). A station moves
from a LAN port to a TAP interface in the bridge, with the same MAC
address, and is then pinged from the port it left. Without this patch,
none of 15 pings was answered on the BCM53134, and on the BCM4908 the
first answer came about five minutes after the move. With it, all 15
were answered on both.

The kernel was Linux 6.18 with out-of-tree patches. One of them lets b53
use Broadcom tags on the BCM53134, which is behind a port of the
BCM4908; mainline does not use them there. With the tags off and the
bridge set up as in b53.rst, a station on the BCM53134 reached the
router with this patch (15 of 15 pings), but not with the flag set for
every switch (0 of 15). No selftests were run.

Fixes: 12f460f23423 ("net: dsa: bcm_sf2: add HW bridging support")
Fixes: 7edc58d614d4 ("net: dsa: b53: Turn on Broadcom tags")
Suggested-by: Jonas Gorski <jonas.gorski@gmail.com>
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---

Notes:
    v2:
     - set the flag in b53_switch_alloc(), which covers b53 and bcm_sf2,
       instead of in bcm_sf2 only (Jonas Gorski)
     - do not set it for a switch without Broadcom tags
     - tested on a BCM53134, too
     - dropped Florian's Reviewed-by, because this is a different patch
    v1: https://lore.kernel.org/netdev/20261222124254.362678-1-kudzo51@gmail.com/
    
    I could test only these two switches. On net this is compile-tested only.
    In the first test on the BCM53134, the kernel without this patch had v1,
    so the flag was set for the BCM4908 only.
    
    When the conduit is a port of another DSA switch and is in the bridge
    itself, without a VLAN interface, the flag did no harm in my test. It
    even solved the problem there: after the move, 15 of 15 pings were
    answered with the flag, and 0 of 15 with this patch. b53 cannot tell
    these setups apart, so it is off for all of them.
    
    For stable: up to 6.12, b53_fdb_add() returns -EOPNOTSUPP on the BCM5325
    and the BCM5365. With the flag, DSA would print an error there for every
    LAN port in the bridge each time the bridge learns or removes an address
    outside the switch. Nothing else would change.
    
    On the BCM63xx each hash bucket holds one entry. If another station is
    in it, b53_fdb_add() returns -ENOSPC, DSA prints an error and the switch
    keeps flooding, as before.

 drivers/net/dsa/b53/b53_common.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 686d5eaf0bbe..6b87ed81fdef 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1406,6 +1406,13 @@ static int b53_setup(struct dsa_switch *ds)
 	 */
 	ds->untag_bridge_pvid = dev->tag_protocol == DSA_TAG_PROTO_NONE;
 
+	/* Without tags, the conduit or a VLAN interface on it is a port of the
+	 * bridge, which learns the stations behind the user ports there. Do
+	 * not let DSA point them to the CPU port.
+	 */
+	if (dev->tag_protocol == DSA_TAG_PROTO_NONE)
+		ds->assisted_learning_on_cpu_port = false;
+
 	/* The switch does not tell us the original VLAN for untagged
 	 * packets, so keep the CPU port always tagged.
 	 */
@@ -3479,6 +3486,9 @@ struct b53_device *b53_switch_alloc(struct device *base,
 	 */
 	ds->vlan_filtering_is_global = true;
 
+	/* The switch does not learn addresses from the frames the CPU sends */
+	ds->assisted_learning_on_cpu_port = true;
+
 	mutex_init(&dev->reg_mutex);
 	mutex_init(&dev->stats_mutex);
 	mutex_init(&dev->arl_mutex);

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.98.0

