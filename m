Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405723;
	b=O1ixrqcZlX7p5OrSNx80R0J6AnsGY+kWwx85/CvN+H4DZrPH7tkjK1+sSYi4+jVaiekf
	 /wAQCNVCECeVN8XvGqeBxWZPpj96LJlYMvt2Pq5qYwR8HjGAzuYnGWUUktFNZ1sblkl61
	 EEp+ArTu6tQtPRidpwNlHE1YBGr2kj04gpU1LGjrpTakYmwHlwev6AvBPdsww006ql4UF
	 G+ldjfdYXiNrfQ23v/tuw8E2dGEM8Y27QYa+qU9XydMKXRBNxkUJOTSlufK7/bpZNck+S
	 Tk4D0QPQqXL8U4eZmefY6ShN253HG50+x+Bca4vDtMD6Ah1cKZfz5JOu/zMOHQXgQIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405723;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=5CjpslmXJG1Jqze/38byI0rWNC6CKBBprRETgk8FeaQ=;
	b=PVMmgxDMlq6JU4LqFITT8Wa8pQB0pwq4hFZWgQnH9PPXjBSHuucEjx0GYgaf2kQUbpH7
	 jhH4eajl/IWTVOSu9CPjv7Ul2Eh2xQqmIc8IxERCbmeXygfd69bliMcNz2wpOZV1lrOs3
	 k3x/sKtQ4CxRnsPIhB1pCQxZ3mtU2S2o2YnbxJcm356U1E+zcwc/CbMc3qQ/9TXu50++m
	 sGauxjezY9OJp6JQGb5X9fsTyI/W/O5Fh2Tb1E9HMs6w5bl+Mw0qSrRmLyYg+Io2MLgWa
	 CLGhA8e9SbXHt912nxIiB6awOwdQTynB+zx/ViUI52zgTE71xlq0FzwVPF+XyAmUJgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1FB606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF1FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55eb0cae896so14329481cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:22:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405722; x=1798010522;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5CjpslmXJG1Jqze/38byI0rWNC6CKBBprRETgk8FeaQ=;
        b=ofPxg2p8W5RHyTgfUwLrTuBEieO8f6ylCpkDVKfXkP/A+TF+aDoGlsTB7iONV2aGNB
         FEmH6fpdTMgVKfSBNEjCmcEGzNIfoAf+kBJJ+2SNAKSuIgctrSpIW23ygVTIvqgU6msA
         41d+paNXzBvjR4u1rK+m8cYCx7wmQcYf50TxWGit2OHRqwygVVM1t5868QlMR4WuFpqO
         d3NuDAhwwyFag8oOTKRRnYdpKCo4w758sWh8OzeJytYX3Gl+ryGOYrfPB88kwjUbPevB
         qTF13ReSGUnqlQzNEo0SduugIgv2co1RffIJYzcaDiKZOxwg7eTRSbtW46W58pScl/Db
         8sLw==
X-Forwarded-Encrypted: i=1; AL+hErGDfooO+i14uARLTliFW4m0qZsHr2YUJeHZy4lQtxQM1CMpKp3KJft+zpwlwfe/sXRxLAJQ8P/1nZvcI5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZCDCcnxqGtgk1gXBkVnnKwJf2Awx6+T8FljI7ODaMmedHz5vb
	6aUqikt6WzXJEPOo0eXmVlgEZ2Ikhgwysq2HWqFd2AAPDKoVgk7GRT+n
X-Gm-Gg: AZFdTZeQ047+vfXOqa6ovLFSCWHbl58mV6Eng3cv5B8jiQLjuj27B3wc4DINtY8NHJM
	Fbrh1GyTvV+9SLTqPxEC5YumVi9VII9yE1l5K33p7P3xkOCx5BRc+boZnpHWLU7Tv0Cbg47LSeQ
	0CtH7ymdjEkSS5i1cZ0XDdeUIgNmuNtSAXl5O3OYf7Ap9JLiwAJUDauM0LspWfHqD3ypsncEU0s
	ZpVHdYw2MbkDZLHH7GFEsJgXplwQri9gDyPRu2aerIhf8k8Xy9ZBjynYEmh6e8H43AnD+hyS48T
	HISQK4ZK4vM5U8aat5P97JvDdpQeVHdAoamWSwRx+ju/CEM4TZgXVqAYaUefD2lQTm6JYgOqZ+4
	WH4qiR8QqndtS5s+bX+tYLY5ytOViMkbUEcabjUYJ8LT+mknFHI5rfwooz+H6H4vFDpmNKGPcR4
	X8pPPavYjEAU2bLK7siep5B5U58r/tfB59f6VkiUWS52MBfxQT1hlOiy2oCoWhoXxFgvT/PK2qP
	KM8p1B7Br4s47lDUH55fmuLLUL6m0VGKOa1iiy5GZYkAOCjyuiOzhDJuPVp7ywBHYXtAtG+jI9j
	RhwN9c3JJeszqHjVbsuEfb7arqoyyyW5VTe1Tw6ouV+p5KVB/OFEe+PHaJbAIsgJstHLMPsWskY
	6+CCh/XbFTU/fF5dR5CakBaY+SsdD0l2iKQAsATd2eh2MescawbTP0WyARi2OoWX/rc4tF63sAL
	F4hPbvL6smnarUkSLa0yHuIQ6qrOVXAv0ETfAvTcLtxc3kPHJ3HjGR
X-Received: by 2002:ac8:59d2:0:b0:55c:d707:5994 with SMTP id d75a77b69052e-5603ffe67b7mr21518521cf.32.1797405721450;
        Tue, 15 Dec 2026 23:22:01 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm13394381cf.10.2026.12.15.23.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:22:01 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 16 Dec 2026 02:21:58 -0500
Subject: [PATCH net-next v5] net: dsa: b53: mirror CPU-bound frames to port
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
Message-Id: <20261216-b53-bpdu-mirror-v5-1-16f673c331fa@telaak.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23NTU7DMBAF4KtUXmPkGcc2YcU9EAv/jKmBJpXtW
 kVV7o6bLigKy6eZ970LK5QTFfa8u7BMLZU0Tz2ohx3zezu9E0+hZ4YCNYAYuVOSu2M48UPKec4
 8yKi1N9bEgKy3jpliOq/iK5uo8onOlb3dLuXkPsjXK3j93adS5/y9jjdYG7cdgM1OAw48jlEij
 QFVcC+Vvqz9fAzUVr7hPaC3AHbAy9E6MygjRdwA8g6QYgvIDsjwhF6QUAa2wPALIPwDDB1QRAJ
 Ro3Eg/gDLsvwAvWShUo4BAAA=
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

This relies on nothing being wired to port 8 when the device tree leaves
it out, as port 8 now transmits the frames for the CPU, and on port 8
transmitting with nothing attached. In MII mode its transmit clock comes
from the other side, so an unconnected port 8 can't send; in RGMII, and
in GMII at 1000 Mbps, the switch drives it. The mirror is set up only on
the 531x5 switches: in a switch inside a SoC, port 8 is wired to a SoC
MAC, and the 539x, which has the same mode, is untested. Per their data
sheets, the BCM53115 and BCM53125 straps default to GMII, port 8 of the
BCM53134 is RGMII only, and the BCM53128 has no second IMP port. Port 8
of the BCM53101 defaults to MII, so it is left out. A BCM53115 or
BCM53125 board that straps port 8 to MII or RvMII and leaves it out of
the device tree is not handled, as no documented register reports the
straps.

Observed on a BCM53125 board in real use, with both user ports cabled
into the same LAN. Tested there with a host sending test frames into a
user port: bridged, BPDUs, broadcast and flooded multicast reached the
CPU once each and forwarding kept working; standalone, all but EAPOL to
01:80:c2:00:00:03 did, once each. The IGMP/MLD copies were not tested,
as the test kernel lacks b53_enable_mcast_snooping(), and from a bridged
port they may not reach the CPU either: port 8 is in no bridge VLAN. No
selftests were run.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Tested on a BCM53125 with this patch and Florian's mirror fixes on a
7.3-based kernel, which only lacks b53_enable_mcast_snooping().

Florian, Jonas: the BCM53101 data sheet documents a Strap Pin Status
register at page 01h, 0x70, and b53 used to read that offset on the
BCM53115, though the BCM53115 and BCM53125 data sheets list it as
reserved. If they report IMP_MODE there, a follow-up can skip the
mirror when port 8 is strapped to MII.
---
Changes in v5:
- Fix the comment above b53_setup_cpu_mirror(): from a bridged port the
  port 8 mirror doesn't deliver BPDUs, hence the ingress mirror (Sashiko)
- Say that nothing may be wired to port 8 when the DT leaves it out, as
  it now transmits, and that IGMP/MLD copies from a bridged port may not
  reach the CPU, as port 8 is in no bridge VLAN (Sashiko)
- Drop the Fixes: tags, as this takes the switch's only mirror and
  shouldn't go to stable (Sashiko)
- Comment and message changes only, so Florian's Reviewed-by is kept
- Link to v4: https://patch.msgid.link/20261210-b53-bpdu-mirror-v4-1-5ee022627b10@telaak.dev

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
 drivers/net/dsa/b53/b53_common.c | 77 ++++++++++++++++++++++++++++++++++++++++
 drivers/net/dsa/b53/b53_priv.h   |  1 +
 2 files changed, 78 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c8..a8ea832e446df 100644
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
@@ -1326,6 +1330,69 @@ int b53_setup_devlink_resources(struct dsa_switch *ds)
 }
 EXPORT_SYMBOL(b53_setup_devlink_resources);
 
+/* With port 5 as the CPU port and port 8 unused, the switch runs in dual-IMP
+ * mode and still traps frames for the CPU from the user ports to port 8.
+ * Mirror what leaves port 8 to port 5, which needs Tx enabled and its link
+ * forced up for that, so b53_disable_port() leaves it alone. From a bridged
+ * port that does not deliver BPDUs, so frames to the bridge group address
+ * are also mirrored as they enter a user port. This takes the switch's only
+ * mirror.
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
@@ -1391,6 +1458,10 @@ static int b53_setup(struct dsa_switch *ds)
 			b53_disable_port(ds, port);
 	}
 
+	ret = b53_setup_cpu_mirror(ds);
+	if (ret)
+		return ret;
+
 	ret = b53_enable_mcast_snooping(dev);
 	if (ret)
 		return ret;
@@ -2688,6 +2759,12 @@ int b53_mirror_add(struct dsa_switch *ds, int port,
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
index df00a5ae46c9d..82128f52b063c 100644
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
base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
change-id: 20261109-b53-bpdu-mirror-d3f66c7a7fd2

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

