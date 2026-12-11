Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958021;
	b=ieuRwGfqpIE9+T9qK15HbzfgiCoCTefnVOS44h9tObxsQ6zMNdaew6OX9m0DlGtgLuRC
	 vVEFEOgCToxbH07kNuWRmNjUBZs4d0PmhgrJjT9jCWKbSC8dkEUZI1AaxzdJqMwpIo399
	 OFhq+JTSFi++x1pzbN5EM8xmEOo1R9aKBFxJqKTqZLpu5Youhg7wRD66pj3/t3x8jZaVE
	 SMZmrX4qT9QoRkW99IRpud1qhBVpfiIFsEbsG2MZVfKe6BsuLiCGrftFOtxhbisi/X+47
	 ZLG8J2AsXH8LV9z1e17LAcFa35ia0tbjbM2VSipiU9KpCwNEjiKr2z+qoQnMrgTqhyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958021;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=/HBAkJIIWYyVilsUY8uv/w/NcoI+9xWTfnyfDCzK3rA=;
	b=lyR+LVQkMgatCbywxgoISomcVoOKhNwJnXq3nAxSv1P2mhFzLZRvNdX5877znUEreCTZ
	 AZLv0zRuVk6ywvqZEeOQMgXJxyhqID+OznB4+FNZUBoSXxk1XPKaUphkSS34y/Ix1ccFE
	 ByAuONB+SttSQ8YeJY7zeTa7SCSSNJmZQC8Q3/mIOmfVMEUjEG3EiGIcwtq3pS7hHcTuQ
	 Ho4qIVWIY0NVb6GDwD67IrLbJH0GHTYJpq2uXsAmeG6EJ3Zw4shdY/ud1b4P8kKtFUBYE
	 YFLZlFm0av5yPaP1Z0fs7YbWqkuGHQnGvswRoD6aGCzENZ1vZJSrnOcBoZRabLqC14A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253E2606C28F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253E2606C28F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b6fc6923f7so2392367b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958019; x=1797562819;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/HBAkJIIWYyVilsUY8uv/w/NcoI+9xWTfnyfDCzK3rA=;
        b=mBQvwrOUr/6O2ICB/vMHjXez+p9Y0D2CbMuUtPqmxStulXYw0+Ph80rTWrcghJ35yT
         usJ3Rlu5x9TLEPhTN43rG9Y4YoIHqFzSbwOlJUxkLGDYSBVw1kGBbFHVr3S3bJFagus8
         XzTaxjSZtEnwO8zO7E7FWAjaxLw9c+Isu+s8znASGZaF9If3Bl+CyjmCnXag4RIuEq/w
         XHAdN4Visj43/CfgZw0TW1rpgkddqFeovdt0IRslP+EDFm/ONXusLpZ8HzbEjBSvMX0N
         z2J3Qbv8DgDUyDil0/gtglFUfiUEtAN/cwhZMK96551ulro0q7dm+wG1/yHOnYW+Tz7O
         kX7A==
X-Forwarded-Encrypted: i=1; AL+hErHs22J07JKg+BMFGiiTtnFXQIceAtj15T3iEcmeRiNmNIuKW5t/Nzr1UufiKvNU15VJEzJmgS4rsP2h++c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BVvJHmVo2fGQyPOthztjDWmBf/nvXej+vyFc+xROH+pS4Itz+
	X8A9yNinqgF/zfOu3mKoVfLXbA2hD0ksyJrUtJSHs7AW/8KcrFJNTXxj
X-Gm-Gg: AZFdTZfgSSyzSdq+BK3L+h1TMFt3KydDljzG3BVeuS4sc51j6MaNynLVILDjcVbR0JD
	aGbGl9JEOXyJ4czLpaY0+O4hSDA4m9kbY287+MgXqH+6GJmE62+E4Yw23yeVha9hO6qoNLrmrBR
	SGABJqWh34nRh3ewvYUTeV/ChNqo3u3MOoroGPGGm9xyAwwTduE/G7/uMHa2i0HkVllLDu1xIXg
	5By0KjZUbLL4gXvcEpgjmmL85W8eOBz3kWtN27y3qmc52d4dKMXPPuGcrFbMOQ4qbksW/880ZN7
	15/M1ilwbdeW8QjfzaSytNrWk5Tao5LmGPG5ySgrTGYk0cDuaVvNMKAdv34C4bDnyD72Urs+uE4
	OghP5kgOUY19DpqhULtv+7or6CoVB4qRrPjUCxkMOGL/2ISFzhsGUbZnYd3f0DWfGFliyYX6yqp
	MgHpHTTfP0MpUvu/Tci4KKChi6TihCNdZjWOfbxaGX+xzoPbYwCEQjoes/e0/hNEke5haSa5zy9
	Mmt9GVcoWkEn4rHMu4qBSELPViZycRfz3n9y8p+ifbJAdhloFWnhiJqC28PDoEekvgS4xbeS6xd
	vhnKOtEWNsGZIsv1bpOckBsVDzVtk+gHDTTDARRZEZNRdQb0x8R12KsvfbC3xPHN0KGSehn7dyO
	iAlwkyrQsd5xd8/XxfqUyaskoutQ+Tm/tqZlrFBXQ3i/eozMHA12Ri66LZljJ2zFxAnQEn9KIZ4
	qHfAPiACCz1uJMOyLIA7c1zX28/XZYf0bqdwTn227I3aNE
X-Received: by 2002:a05:690c:660d:b0:8b3:416:b198 with SMTP id 00721157ae682-8b75ea805f2mr7511057b3.21.1796958018932;
        Thu, 10 Dec 2026 19:00:18 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb82eb7sm4946397b3.17.2026.12.10.19.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:18 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 10 Dec 2026 22:00:14 -0500
Subject: [PATCH net-next v4] net: dsa: b53: mirror CPU-bound frames to port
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
Message-Id: <20261210-b53-bpdu-mirror-v4-1-5ee022627b10@telaak.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNyw7CIBAF0F8xrMUA0xbryv8wLngMio+2ASSap
 v8u1o2my5uZe+5IIgaPkexWIwmYffR9V0K1XhFzVt0JqbclE8FEwzlrqa6B6sE+6N2H0AdqwTW
 NkUo6K0hpDQGdf87igXSYaIfPRI7fS3zoC5r0AT+/Zx9TH17zeOZz47vD+WInc8qpax0IbK2or
 d4nvCl13VjMM5/FL9AsAVEAA63SsqolMLcA4AcAtgSgAGC3wjBkteT/wDRNbyfFLzxNAQAA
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
does not deliver from a bridged port. Port 8 transmits with its link
forced up at 1000 Mbps, in the disabled STP state and without flood
receive, so that only frames for the CPU leave it, and its receiver
stays disabled. The switch has one mirror, so tc mirror offload is
refused. Frames to 01:80:c2:00:00:02, 03 and 0d still do not reach the
CPU from a bridged port.

This relies on port 8 transmitting with nothing attached. In MII mode
its transmit clock comes from the other side, so an unconnected port 8
can't send; in RGMII, and in GMII at 1000 Mbps, the switch drives it.
The mirror is set up only on the 531x5 switches: in a switch inside a
SoC, port 8 is wired to a SoC MAC, and the 539x, which has the same
mode, is untested. Per their data sheets, the BCM53115 and BCM53125
straps default to GMII, port 8 of the BCM53134 is RGMII only, and the
BCM53128 has no second IMP port. Port 8 of the BCM53101 defaults to MII,
so it is left out. A BCM53115 or BCM53125 board that straps port 8 to
MII or RvMII and leaves it out of the device tree is not handled, as no
documented register reports the straps.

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
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Tested on a BCM53125 with this patch and Florian's mirror fixes on a
7.3-based kernel, which only lacks b53_enable_mcast_snooping(). Still
net-next despite Fixes:, as it enables port 8 and takes the switch's
only mirror, so tc mirror offload stops working on these boards; I can
resend to net if preferred.

Florian, Jonas: the BCM53101 data sheet documents a Strap Pin Status
register at page 01h, 0x70, and b53 used to read that offset on the
BCM53115, though the BCM53115 and BCM53125 data sheets list it as
reserved. If they report IMP_MODE there, a follow-up can skip the
mirror when port 8 is strapped to MII.
---
Changes in v4:
- Exclude the BCM53101, whose port 8 defaults to MII; the message says
  from the data sheets why port 8 transmits unattached on the other
  531x5 switches unless strapped to MII or RvMII (Sashiko)
- Keep port 8's receiver disabled, so a MAC wired to it but left out
  of the DT can't send into the switch (Sashiko)
- Retested on the BCM53125 board: bridged, frames to the bridge group
  address, broadcast and flooded multicast reach the CPU once each and
  02 and 03 don't; standalone, all test frames but EAPOL do; tc mirror
  offload is refused. Frames to 0d did not get past the sender's LAN
  this time
- Link to v3: https://patch.msgid.link/20261130-b53-bpdu-mirror-v3-1-3d82c0e0571f@telaak.dev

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
 drivers/net/dsa/b53/b53_common.c | 76 ++++++++++++++++++++++++++++++++++++++++
 drivers/net/dsa/b53/b53_priv.h   |  1 +
 2 files changed, 77 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c..c341f86da97a 100644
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
@@ -1326,6 +1330,68 @@ int b53_setup_devlink_resources(struct dsa_switch *ds)
 }
 EXPORT_SYMBOL(b53_setup_devlink_resources);
 
+/* With port 5 as the CPU port and port 8 unused, the switch runs in dual-IMP
+ * mode and still traps frames for the CPU from the user ports to port 8.
+ * Mirror them to port 5: frames to the bridge group address as they enter a
+ * user port, everything else as it leaves port 8, which needs Tx enabled and
+ * its link forced up for that, so b53_disable_port() leaves it alone.
+ * This takes the switch's only mirror.
+ */
+static int b53_setup_cpu_mirror(struct dsa_switch *ds)
+{
+	struct b53_device *dev = ds->priv;
+	int ret;
+
+	dev->cpu_mirror = false;
+	/* 531x5 only: SoC switches wire port 8 to a MAC, 539x is untested.
+	 * Port 8 of the BCM53101 defaults to MII, so it can't send unattached.
+	 */
+	if (!is531x5(dev) || dev->chip_id == BCM53101_DEVICE_ID ||
+	    dev->tag_protocol == DSA_TAG_PROTO_NONE ||
+	    ds->num_ports <= B53_CPU_PORT ||
+	    !dsa_is_cpu_port(ds, B53_CPU_PORT_25) ||
+	    !dsa_is_unused_port(ds, B53_CPU_PORT))
+		return 0;
+
+	/* Tx only, STP disabled, nothing flooded to it: only trapped frames */
+	ret = b53_write8(dev, B53_CTRL_PAGE, B53_PORT_CTRL(B53_CPU_PORT),
+			 PORT_CTRL_RX_DISABLE | PORT_CTRL_DIS_STATE);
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
@@ -1391,6 +1457,10 @@ static int b53_setup(struct dsa_switch *ds)
 			b53_disable_port(ds, port);
 	}
 
+	ret = b53_setup_cpu_mirror(ds);
+	if (ret)
+		return ret;
+
 	ret = b53_enable_mcast_snooping(dev);
 	if (ret)
 		return ret;
@@ -2688,6 +2758,12 @@ int b53_mirror_add(struct dsa_switch *ds, int port,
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
base-commit: 71a58f7ebc7cdd7a9aa4de60749280058e1044a7
change-id: 20261109-b53-bpdu-mirror-d3f66c7a7fd2

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

