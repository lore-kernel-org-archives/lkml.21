Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083986;
	b=QZEm33nG8xOaTvQIH2VyWfRlLOhRus5INf54xaiD7ZfbNG+4d8ziqdtJC32yinC08Hbc
	 44XQKeajetGcnjVQDtHPz3iDFpi7oLSaHqlFg4AJMqfvfXlpZ5PquY101KMs3RDKFdwN6
	 KkKqXrfI0Gtawg7bvj4POHMq/fOQwFGEbWzFEw7kPfT5oHmZRuQ5Bd4cXmkOE6Yo89NiY
	 xyk3fEQkUl+ntO8K+LjtkPvYdxCd49aIY2M5H2BBfOyE549stmpRbzFJs6rbOo+oxr32d
	 Kv8iegwEtE7qeJ2+MUOps3LYpMJg3Y73Q7MVMvAcS5oMGxuWjk2jj3nuNNyyH3TzPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083986;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=EWM3+p/eJ/WxG3g/CoqoSDlCyjo2zCGvTKcYMOgzcj0=;
	b=FkPZe1dqY/RDp4zIkNGhmM/ODBxxgYZ4yOIlcOspPQkXXHuz6toLkkaVhcALsStQI26z
	 fRHrQSa7PIbXUPR0Zkreky6vLCmf1lH8ywLBlKZ4c+BNqxrq266WYD9SzhYIpL6dqAlEi
	 HW2TrRzn4sdKFbK656sBpWCF79an2fvpRXwUs9rDaLji+pCHWgeFekaEkDcYSuSZRirBY
	 3RMAbzl3/VF06MOXVsaHU9ruzPtRFsXfIvWRJVFYo2kzEhD7jJPaBIfI/n/9qtQVvHBrq
	 ZfCUmmW/fprHUhcG4SG3QOzO5iB0kwOicKHTxD+MdBL6+Bp+ZeqK19WBAlq/K5E77Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42699606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42699606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-6798eb0d190so8959107d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:13:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083985; x=1796688785;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EWM3+p/eJ/WxG3g/CoqoSDlCyjo2zCGvTKcYMOgzcj0=;
        b=OtcAZDjey9R++B/3tXbjFoIH4v+xN1AoEcQl5rLgRQtuqLrcWHekiVD7+VGQCryPn9
         vZTydY8zVIKZ4sHxXp3oDStHLx1kQBaqt9+gv5qma14NijR1ZItpECUGzYqWa9ov6gcU
         UldJXj5CufP3WMfjNbKD5o2jCC/8FJyfScblxcopBXjRfOQx510o0XhhhiT9Ume25yQJ
         hh4yUPemuO0lK5e6ld7jp9bJMYXZbI8K5suXs1nPFg8OM+b1e/ND1XVut1eLc1hR2Aau
         y7wwQEY3gTtWbkmnWcuaMwO0ZwWmAxk2EIXwGPiFeyeT1JFAB3r3CeqzO72atE4RQS7K
         oBxg==
X-Forwarded-Encrypted: i=1; AL+hErEv+PBx1e4fEMzdNxv+h9sdLUH9+7M18nalND3eXATxxFLqYazZh3NhIho02geU1sdqMwTQsDiEvDKpBXk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dltUv1FV4MrtPvs4V1nbCOVGYx6tyuxn2b4zogr2DvnaGt7yN
	fwimMpnC+uV4CXcvVbHpMEaYelvoXibKh4bWb6w2pAwbbpCpeQ1ShQ3Z
X-Gm-Gg: AZFdTZc7+gXMtvCxcFBTJ7/3XqcYM67rHlfozyG5b+y3t7NmwuewNEs307EAJp7XKoZ
	m+ENDc91ztc8a2tH4ukncCme0UJ9vDraOssODNiTqGpFLEXuhKrBNdWjMUxJBXU+KIncYEl3HaL
	M03S79Wjtb82igUM+aeUBqQLP7/pzhUZB4HDznXSC+CR6mZeqBySM0FP2oGAjKGGdlyKvLp/+wv
	fkeGGm804TXSUGrmCqD95ZTpLJ9/KQZDeVhZ8L9rjiBoDANoeI6YXkW0qIaTUjO9rgEF5TluLwK
	mi3uaKTov6EogjtH1OxhK7nTH2eqw/RkN3C559JjJb1uX5wWBsd199Gyobn2jEMM8qbBUB7ouXD
	dhXGa1AkWx7TrRhxdbfl2p3ozO+7JD7AgVxa14/QNp2RRj3q5m1wnhUY9PK806f8tS3Ec3sWQzk
	h/SaEp4TMv/NPyLYxaiMOVawHy+nXs3JSDa5e8a3BmVO7dnnL6lNi9nceVhjT9Bemv0XEwVdLsF
	qFOoaghm/JSkuiog2H5E4v+LoIu2UYpwMImUV0gU2g+Uwjk9WlozVOrSSWHZofvMYcfuyb/Bxc3
	XNt82cf/ThK+69MUoACT5NOlm+AwSgZJ6owybIw5ZMWnIy74qzEVbq1NYr8HhdCfgQVx8zk61BF
	iXxrPuYAfy0rwk/Oqkv0JJ6wBsMHYEhwU/AEMJz61gs869i82lKCDrze1IQYO2XNOAJEJ/vig5+
	kUq9fJ2BxCqC+EwtP9hs5qlvCcgNt8zLnS+f6znDdEUY7ulQ==
X-Received: by 2002:a05:690e:1512:b0:67d:e867:89c5 with SMTP id 956f58d0204a3-67df447ea91mr12200553d50.92.1796083985084;
        Mon, 30 Nov 2026 16:13:05 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33105fesm15914920d50.7.2026.11.30.16.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:13:04 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 30 Nov 2026 19:13:02 -0500
Subject: [PATCH net-next v3] net: dsa: b53: mirror CPU-bound frames to port
 5 when port 8 is unused
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-b53-bpdu-mirror-v3-1-3d82c0e0571f@telaak.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNTQ6DIBAF4KuYWZdGoGrsqvdougAZKv1BA0hsj
 Hcv6qaNy5eZ970JPDqDHs7ZBA6j8aazKfBDBk0r7B2JUSkDy1lJaV4TWXAiezWQt3Guc0RxXZZ
 NJSqtGKRW71CbcRWvYDEQi2OA23bxg3xgExZw+W2ND537rOORro1th9LdTqSEEl1rzrBWrFDyE
 vAlxPOoMK58ZL9AuQdYAhpeC1mdiorn+g+Y5/kLtyCP7gwBAAA=
X-Change-ID: 20261109-b53-bpdu-mirror-d3f66c7a7fd2
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Jonas Gorski <jonas.gorski@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

With port 5 as the CPU port and Broadcom tags, b53_brcm_hdr_setup() puts
the switch in dual-IMP mode, in which frames for the CPU from the user
ports still go to port 8: BPDUs, the IGMP/MLD copies
b53_enable_mcast_snooping() enables, and most traffic of standalone
ports. On an external switch whose port 8 is not connected these are
lost, so STP never sees its peers and a loop between two user ports
takes the host off the network.

Mirror them to port 5: everything that leaves port 8, and frames to the
bridge group address as they enter a user port, which the port 8 mirror
does not deliver from a bridged port. Port 8 is enabled with its link
forced up, in the disabled STP state and without flood receive, so that
only frames for the CPU leave it; this relies on port 8 transmitting
with nothing attached, as it does on the test board. The switch has one
mirror, so tc mirror offload is refused. Frames to 01:80:c2:00:00:02, 03
and 0d still do not reach the CPU from a bridged port. The mirror is set
up only on the 531x5 switches: in a switch inside a SoC, port 8 is wired
to a SoC MAC, and the external 539x, which has the same mode, is
untested.

Observed on a BCM53125 board in real use, with both user ports cabled
into the same LAN. Tested there with a host sending test frames into a
user port: bridged, BPDUs, broadcast and flooded multicast reached the
CPU once each and forwarding kept working; standalone, all but EAPOL to
01:80:c2:00:00:03 did, once each. The IGMP/MLD copies were not tested,
as the test kernel lacks b53_enable_mcast_snooping(). No selftests were
run.

Fixes: 8fab459e69ab ("net: dsa: b53: Enable Broadcom tags for 531x5/539x families")
Fixes: 4227ea91e265 ("net: dsa: b53: prevent standalone from trying to forward to other ports")
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
Tested on a BCM53125 with this patch and Florian's mirror fixes on a
7.3-based kernel, which only lacks b53_enable_mcast_snooping(). Still
net-next despite Fixes:, as it enables port 8 and takes the switch's
only mirror, so tc mirror offload stops working on these boards; I can
resend to net if preferred.
---
Changes in v3:
- Only on 531x5: on 5301x and 58xx, port 8 is wired to a SoC MAC even
  when disabled in DT (Sashiko); 539x, untested, is left out
- Add Fixes: 4227ea91e265, where the standalone traffic loss comes from
  (Sashiko)
- Rebased onto net-next with Florian's mirror fixes: the setup checks
  every register write and fails b53_setup() on error, and selects the
  destination before enabling the sources, as b53_mirror_add() does
- Retested on the BCM53125 board on top of those fixes: frames to the
  bridge group address reach the CPU once each, bridged and standalone,
  and standalone all test frames but EAPOL do; tc mirroring is refused
- Link to v2: https://patch.msgid.link/20261116-b53-bpdu-mirror-v2-1-c39ab745730f@telaak.dev

Changes in v2:
- Also mirror what the switch sends to port 8 to port 5 (Jonas's egress
  mirror), with port 8 enabled, its link forced and in the disabled STP
  state, on all dual-IMP chips
- tc mirroring refused with -EOPNOTSUPP (not run on hardware: no clsact
  in the test image)
- Check that port 8 exists and is unused; add Fixes:
- A CFP redirect to port 8, where the chip has a CFP, is left for a
  follow-up
- Link to v1: https://patch.msgid.link/20261111-b53-bpdu-mirror-v1-1-f9f32e9d25db@telaak.dev
---
 drivers/net/dsa/b53/b53_common.c | 73 ++++++++++++++++++++++++++++++++++++++++
 drivers/net/dsa/b53/b53_priv.h   |  1 +
 2 files changed, 74 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c..2b51036d5675 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -745,6 +745,10 @@ void b53_disable_port(struct dsa_switch *ds, int port)
 	struct b53_device *dev = ds->priv;
 	u8 reg;
 
+	/* Port 8 carries frames for the CPU to the mirror */
+	if (port == B53_CPU_PORT && dev->cpu_mirror)
+		return;
+
 	/* Disable Tx/Rx for the port */
 	b53_read8(dev, B53_CTRL_PAGE, B53_PORT_CTRL(port), &reg);
 	reg |= PORT_CTRL_RX_DISABLE | PORT_CTRL_TX_DISABLE;
@@ -1326,6 +1330,65 @@ int b53_setup_devlink_resources(struct dsa_switch *ds)
 }
 EXPORT_SYMBOL(b53_setup_devlink_resources);
 
+/* With port 5 as the CPU port and port 8 unused, the switch runs in dual-IMP
+ * mode and still traps frames for the CPU from the user ports to port 8.
+ * Mirror them to port 5: frames to the bridge group address as they enter a
+ * user port, everything else as it leaves port 8, which needs Rx/Tx enabled
+ * and its link forced up for that, so b53_disable_port() leaves it alone.
+ * This takes the switch's only mirror.
+ */
+static int b53_setup_cpu_mirror(struct dsa_switch *ds)
+{
+	struct b53_device *dev = ds->priv;
+	int ret;
+
+	dev->cpu_mirror = false;
+	/* 531x5 only: SoC switches wire port 8 to a MAC, 539x is untested */
+	if (!is531x5(dev) || dev->tag_protocol == DSA_TAG_PROTO_NONE ||
+	    ds->num_ports <= B53_CPU_PORT ||
+	    !dsa_is_cpu_port(ds, B53_CPU_PORT_25) ||
+	    !dsa_is_unused_port(ds, B53_CPU_PORT))
+		return 0;
+
+	/* Rx/Tx on, STP disabled, no flood Rx: only trapped frames leave it */
+	ret = b53_write8(dev, B53_CTRL_PAGE, B53_PORT_CTRL(B53_CPU_PORT),
+			 PORT_CTRL_DIS_STATE);
+	if (ret)
+		return ret;
+
+	ret = b53_write8(dev, B53_CTRL_PAGE, B53_PORT_OVERRIDE_CTRL,
+			 PORT_OVERRIDE_EN | PORT_OVERRIDE_SPEED_1000M |
+			 PORT_OVERRIDE_FULL_DUPLEX | PORT_OVERRIDE_LINK);
+	if (ret)
+		return ret;
+
+	/* Select the destination before enabling the sources */
+	ret = b53_write16(dev, B53_MGMT_PAGE, B53_MIR_CAP_CTL,
+			  MIRROR_EN | B53_CPU_PORT_25);
+	if (ret)
+		return ret;
+
+	ret = b53_write48(dev, B53_MGMT_PAGE, B53_IG_MIR_MAC,
+			  ether_addr_to_u64(eth_stp_addr));
+	if (ret)
+		return ret;
+
+	ret = b53_write16(dev, B53_MGMT_PAGE, B53_IG_MIR_CTL,
+			  (MIRROR_DA << MIRROR_FILTER_SHIFT) |
+			  (dsa_user_ports(ds) & MIRROR_MASK));
+	if (ret)
+		return ret;
+
+	ret = b53_write16(dev, B53_MGMT_PAGE, B53_EG_MIR_CTL,
+			  BIT(B53_CPU_PORT));
+	if (ret)
+		return ret;
+
+	dev->cpu_mirror = true;
+
+	return 0;
+}
+
 static int b53_setup(struct dsa_switch *ds)
 {
 	struct b53_device *dev = ds->priv;
@@ -1391,6 +1454,10 @@ static int b53_setup(struct dsa_switch *ds)
 			b53_disable_port(ds, port);
 	}
 
+	ret = b53_setup_cpu_mirror(ds);
+	if (ret)
+		return ret;
+
 	ret = b53_enable_mcast_snooping(dev);
 	if (ret)
 		return ret;
@@ -2688,6 +2755,12 @@ int b53_mirror_add(struct dsa_switch *ds, int port,
 	u16 cap_port = b53_mirror_capture_port(dev, mirror->to_local_port);
 	int ret;
 
+	if (dev->cpu_mirror) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "The mirror carries CPU traffic to port 5");
+		return -EOPNOTSUPP;
+	}
+
 	loc = ingress ? B53_IG_MIR_CTL : B53_EG_MIR_CTL;
 	other_loc = ingress ? B53_EG_MIR_CTL : B53_IG_MIR_CTL;
 
diff --git a/drivers/net/dsa/b53/b53_priv.h b/drivers/net/dsa/b53/b53_priv.h
index df00a5ae46c9..82128f52b063 100644
--- a/drivers/net/dsa/b53/b53_priv.h
+++ b/drivers/net/dsa/b53/b53_priv.h
@@ -173,6 +173,7 @@ struct b53_device {
 	/* run time configuration */
 	bool enable_jumbo;
 	unsigned int mirror_port;
+	bool cpu_mirror;
 
 	unsigned int num_vlans;
 	struct b53_vlan *vlans;

---
base-commit: d35a725a7c96504f7deece4dfaa83bee6a98fe0e
change-id: 20261109-b53-bpdu-mirror-d3f66c7a7fd2

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

