Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676229;
	b=crU2aMxIHroc2FltTFdqfFbayim3Tjcl5OAq7wTvk2tqO3XNPJfRkGiDb/oRuwMw34+r
	 PhNsNZN338kzYbqbnjwPm8X+U2sgMetqcLBX5ukBd/1+3SC6oeUIvMK/4VIneCQ7Y5iZv
	 3g5ydp6ll5Sx1F0J2jYjrTkMaAOZksfuZupNee8DVSRw/HlnNxdMH7cAzfVoYi8IVZkpi
	 RR+4Adx/0FpYT40AWIigJzlkI72aGfairBMTRq+aKoT8U2NsOUyHBau9RvqSJS4I2s2tV
	 uZdf3zIUoYpmdn8XYPeeXUFUNPLcb7AG1Re6XfpPDJ3kDLiEYyewV+Fh9C7ZsCLBFtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676229;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=f2qSoN8WFN6c5LQV6wUTKwnjCCwnMk1+pweJAKg1Zvc=;
	b=H7S1jSykXe2KJ/UnbAa/8WmW9Wsy5ZkYahPzExC+4B85ijnw8j86NhziN1ERoRKH2um+
	 gfz1b0hFSGDJCr2QmgM5nW/YiEQPCylssFAX9Opj2V/3kyawJr7+WjdK73Bg8f0XIpQUM
	 3GBMJ5NDHiR8mZUMc/AalmEkKvNEILkOSHT3LZOn558e5GI6vhewBUq/E715b1xTZe+1i
	 rIXTwRjrYFWKMWvQqYYKt6uwwZLE6i7H9LPZPXmmc6YEYclWjbHRYUQBLFqQCVcxSMkv+
	 4sW0FuWA7GeVmeYRpm/GZvhgnZxOEN2X8gQANMhh8mHQIY6r4Lm/kB0YQlXacmzprTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=UfwuWOSX;
	arc=none smtp.remote-ip=66.163.189.83
Received: from sonic306-21.consmr.mail.ne1.yahoo.com (sonic306-21.consmr.mail.ne1.yahoo.com [66.163.189.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E71B606A687
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E71B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=UfwuWOSX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796676227; bh=f2qSoN8WFN6c5LQV6wUTKwnjCCwnMk1+pweJAKg1Zvc=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=UfwuWOSXKIoBKO+kcewpo9GBYMQryVPqHr8YLYL1z+Z9K4lj12WdMECcUZtmfWXPswUuYFuonLe
 ke+E40XyBRpNqIlxmIeNzJs1tnp8OvDfcewHsgD5iaS3voCNglYndkCgItqJPfqac+ENLUEXY5csh
 X1DZ8qyApUZeIFOS2iP+hbA9vd0A6U4PyLpUGYjelo8pkZhIWjnA42qv5NOPR6Vfl7/swE7tJ6Jw7
 v6rLXR6SUkG1HnKGogB8IeDljkGMrvSUMGxRvvcSdGuWrgyqFSHEgsuyfq8fP1l+nVRZ6+cRwZv3g
 7e8E3tTTEQmEfu+X88J7i8qCX+Ubr/nnb+cA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796676227; bh=m4jUcML6hk6G27FhFl9VJwgFUUZxacKekATsnY0kh5q=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Kr32K1HOy6fUD+3XYr+OPNnYmji
 ZSLM/mVQMG2zvR83XrATpiQJQTI4sdGvVJIDPdb28w5YmkHkyKFTdeYDcSsJ0altKS8dyaZWiR9x5
 AHWM6Xc9WJ4mWfcqA62/av4kW6KiAmeuH6Si9cpUVU4zlvhiC89hrY6iarsGUC207Y1H3DOnxJQoK
 RquuQhoohJ90f7ReT9T/Ayi6DsJnovziLjv0AKggjAJDkikLupJz2bJSPYbWXVsv2NoENGoXQ97pe
 FSb3RqMa3Bimlm+nKDa7NJ/gj9lcXlfkS4w6nfFOWVzOSSTHohwHsJsVsZwEXbn+tjMnXT2WMduwB
 gDfwB1w==
X-YMail-OSG: zdIw24AVM1n29w6FjG8uPqj7yn13VSJP_BkmiglCExPn3i_xa4PbDhSEUcO9TaD
 lwH53EbKImJGj32vaOEYwglWPVGbYSerBWk4hyWptBalf6luQYkCJXdgo37lJwx_mZk5N0FIQJya
 Qokc3DCc1Pfigx4o0Vs4xHHxX6l5Idc4UxU91Agznaa4NsPFt8OQ_Hu8WtGpYbr8e8kprAW2_K8A
 oxNC25YQ4CeBnfONmZ5u7aDT.B_6fcMTEIzxZRoxGTk1ioySCqgBoCMzWdx2TRqxlCWv6zpY7oED
 77bFoNR1CiZGp5t4GyNNvL9hY2RaS97ZRLQzG_fn2bG7iYjZ.R7a6KUZrQrXoeK0cT5ooTbBK9r8
 KoUIbhZUvRr5dbF654xF5zrxqFhczJBKe8zqi7aunGCkTCIA.Gt.LKZ1VTF7vvMOb_2YgK81xLVz
 4b5ynOk0AAH8Na7zvz5jbQ6Q8wDwOPjMrBJvZ6tkhQ1E5LyxOlUryuSR4HgFw54nnTvgkHg4LkhI
 aMqPY0eAfRGkvT3cM8PzqpQLSCP7ZT1YXUssvFrvPDvryD5tmuOB4I1nXUOY8J_5p0D_2tZiNUc_
 a6Q5uJBYcE_kJueMxsReEpuXVwNX5uGF5m2gdbuZxz5bD2KlKxW9TbIZRd5sdzwVNGdNkXNiLfCE
 2x9Wdqbg79wijqJ6UlqPml4s_dwwjev9M2.KDSNx4ucjng_.YDWmNPZhevHQpmeHwx1bts5P8zrg
 vGJrr0PqihIfGAd75EdQjgfx1rP4zXCgSQtBplohIIci.8x7fUgOGHdNraa.mHfo6_fI1V5r4VPq
 k9jm0hmG6Hy93VpG5OAuOuFKcN3Xe87mlN_p7pjmHDaGHoTIoStk1duL.vrLXWqDKWzxQ_6v.UZI
 V8BFtmwBeNUSZ89F4CbNZhqwRaGxyPxdDO9bjsDf8cQG1BnUwCuX6a5f5tyde77xoQdZw_nidU95
 v4hPkjNodohUlzrWudf_OWDqLhZwUukWGgP4wC4QGwwATYGGowLWNTvaAFMXfi.VC6Nc1pAcWNc4
 _zcyqpmo4kmtlzmLnuQGWB0ANGEathyPH.xeT6q.DrceAQxtVIvejnKD1dDb.cHqAdUSispydI87
 GR8nK9w1D3CJfw3vwQPBs6p1PB6iMd_sVil1UDpCmdzkX2Kdi9PUOHllr7M_kBUH9aiNn67sHor1
 Kz8b6.DOg63Njtj6cQuNQi.3lW99puze4HEYMFLC2h.VGUDTtD8urSKkNdyfOrqum.RvCIO7DdSJ
 .289FBGHgTTBkaSO_6nJ1PK343Snl8.JH8lxFvKOz3Dtp_ab.4zT4tPHzvEySiGCpQYhI6UrhikI
 Wyw5WrvFoY9XI5jwSzOMqiEw0.1QBvHenamP4Ac7RTcfZDYnZ9dntH2it9OQ1f_Us1MQQAiIQTnx
 yu8..gk30NCG2WZ_xMhp8jJu4Krlr1.S4nkHr2Kt6AXUpseuUul7iK09oIEFil2Tve4RsVTwCsbY
 X6zp6MYFR8jouEJIDCBnxBhFN.b3q.lV37DEpKvXcfQhcfSYSGBE.aXzu3LMVYmSBP4oDcBU7LtJ
 t7FtkpEXXVAtmJ5USJVqdFbY_umO6cFJaeSrDVzZGemR7eY89Vuqyq5WkH2WsILrexYA4R8hN6cx
 VNZRlp7m7HeQOTjn0rD0ZO3PbknkQoYG5ogp.FdMcWwYoill6szOYPZq6k0AEwA9e2VMQvbyJV3d
 p5oq9dmwmPx09W1Sas2rKX7zjfay0a.1zlCFZWmbab1UfwcXW08QGD_Qh1wzfizzkl_SRduYH..1
 zmQBgIyvfdQ.FxlT.hWbiPXthQDetI1cUfjhC7FEga7VvQWzcKI4kc4uTXCSGXdElIBr9Sz8CujO
 5sKhJhHSxPTI.HhO4I_MTbhHw5Ew83oKVVrQnjwoiwNiuJclhL9mATMlafZNVP1fnu5liBYXpE_z
 YLHstqP6kozU3R3YJPrbhEHm4tRISodx0E6AvRPjsicYYr3YqMBN4zbW33wUVYlGpOR5Rn.M4ZIV
 GghjueBF4QzBe4NAjK9d8UJA7QQMT0RctskNIW4dPC2LJRRabkjKDEfHXsQJ8trq294QL9oe4Jgw
 7rwQPXGnY.rToVQtvXTljIWiRh78_Kz5qekjxRbKbFpTONgRe3rFL7oILw4_RBuO2LkXfpMvYNeI
 J64e4bsBhtJEzmvpPYe2_EhMFjdsxLbZPAPRJO32xM_zzsljRFBAlpXER2MylVhWNhSUCMfcD0jn
 6I6OXqQ5gkixXdYr3KyZqPN7RUTahSTVbhVZsKhJUHB2cobDtCqJI8I.KaMwH_c7vDRhw9Kv3Dyx
 8LOusyHfzSkDsBKBC4C3vA9UKoAVE5OndWhW1MOVmClqDmw--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: abb05587-8879-4f19-b2e0-561b9a8c336b
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ne1.yahoo.com with HTTP; Mon, 7 Dec 2026 20:43:47 +0000
Received: by hermes--production-ir2-7c4859dc89-vw2vb (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID bd42447250855d9c7c2471cd5e879042;
          Mon, 07 Dec 2026 20:43:43 +0000 (UTC)
Message-ID: <aa360820-5fae-4292-8add-98c24d1f1018@yahoo.com>
Date: Mon, 7 Dec 2026 21:43:39 +0100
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
Subject: [PATCH net-next v21 06/15] net: dsa: realtek: rtl8365mb: refactor
 VLAN 4k handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <7e21a9eb-14f5-40b1-ab9b-c88434d294e9@yahoo.com>
Content-Language: pl
In-Reply-To: <7e21a9eb-14f5-40b1-ab9b-c88434d294e9@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Move the family-specific VLAN 4k table accessors behind struct
rtl8365mb_family_info, so that family D can provide its own versions
without is_d() checks in the shared code. The existing code becomes the
family C implementation and is otherwise unchanged: rename the
functions to rtl8365mb_c_vlan_4k_read() and rtl8365mb_c_vlan_4k_write(),
export them and call them through the family info.

No functional change.

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/rtl8365mb.h      |  5 +++++
 drivers/net/dsa/realtek/rtl8365mb_main.c |  2 ++
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 21 ++++++++++++---------
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |  7 +++++++
 4 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index a9bf4f2..be0f49e 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -10,6 +10,7 @@ enum rtl8365mb_family {
 };
 
 struct rtl8365mb_jam_tbl_entry;
+struct rtl8365mb_vlan4k;
 
 struct rtl8365mb_family_info {
 	enum rtl8365mb_family family;
@@ -18,6 +19,10 @@ struct rtl8365mb_family_info {
 	int (*ext_config_forcemode)(struct realtek_priv *priv, int port,
 				    bool link, int speed, int duplex,
 				    bool tx_pause, bool rx_pause);
+	int (*vlan_4k_read)(struct realtek_priv *priv, u16 vid,
+			    struct rtl8365mb_vlan4k *vlan4k);
+	int (*vlan_4k_write)(struct realtek_priv *priv,
+			     const struct rtl8365mb_vlan4k *vlan4k);
 };
 
 const struct rtl8365mb_family_info *
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index ccf20d4..2e35452 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -763,6 +763,8 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
 	.jam_table = rtl8365mb_c_init_jam,
 	.jam_size = ARRAY_SIZE(rtl8365mb_c_init_jam),
 	.ext_config_forcemode = rtl8365mb_c_ext_config_forcemode,
+	.vlan_4k_read = rtl8365mb_c_vlan_4k_read,
+	.vlan_4k_write = rtl8365mb_c_vlan_4k_write,
 };
 
 /**
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.c b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
index 8d49ffa..566c6bc 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
@@ -48,12 +48,13 @@
 
 #include "rtl8365mb_vlan.h"
 #include "rtl8365mb_table.h"
+#include "rtl8365mb.h"
 #include <linux/if_bridge.h>
 #include <linux/lockdep.h>
 #include <linux/regmap.h>
 
 /* CVLAN (i.e. VLAN4k) table entry layout, u16[3] */
-#define RTL8365MB_CVLAN_ENTRY_SIZE			3 /* 48-bits */
+#define RTL8365MB_C_CVLAN_ENTRY_SIZE			3 /* 48-bits */
 #define RTL8365MB_CVLAN_ENTRY_D0_MBR_MASK		GENMASK(7, 0)
 #define   RTL8365MB_CVLAN_MBR_LO_MASK			GENMASK(7, 0)
 #define RTL8365MB_CVLAN_ENTRY_D0_UNTAG_MASK		GENMASK(15, 8)
@@ -182,10 +183,10 @@ struct rtl8365mb_vlanmc {
 	u8 meteridx : 6;
 };
 
-static int rtl8365mb_vlan_4k_read(struct realtek_priv *priv, u16 vid,
-				  struct rtl8365mb_vlan4k *vlan4k)
+int rtl8365mb_c_vlan_4k_read(struct realtek_priv *priv, u16 vid,
+			     struct rtl8365mb_vlan4k *vlan4k)
 {
-	u16 data[RTL8365MB_CVLAN_ENTRY_SIZE];
+	u16 data[RTL8365MB_C_CVLAN_ENTRY_SIZE];
 	int val;
 	int ret;
 
@@ -230,10 +231,10 @@ static int rtl8365mb_vlan_4k_read(struct realtek_priv *priv, u16 vid,
 	return 0;
 }
 
-static int rtl8365mb_vlan_4k_write(struct realtek_priv *priv,
-				   const struct rtl8365mb_vlan4k *vlan4k)
+int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
+			      const struct rtl8365mb_vlan4k *vlan4k)
 {
-	u16 data[RTL8365MB_CVLAN_ENTRY_SIZE] = { 0 };
+	u16 data[RTL8365MB_C_CVLAN_ENTRY_SIZE] = { 0 };
 	u16 vid;
 	int val;
 
@@ -282,6 +283,7 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 			   struct netlink_ext_ack *extack,
 			   bool include)
 {
+	const struct rtl8365mb_family_info *fi;
 	struct realtek_priv *priv = ds->priv;
 	struct rtl8365mb_vlan4k vlan4k = {0};
 	int ret;
@@ -296,7 +298,8 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 		return -EINVAL;
 	}
 
-	ret = rtl8365mb_vlan_4k_read(priv, vlan->vid, &vlan4k);
+	fi = rtl8365mb_get_family_info(priv);
+	ret = fi->vlan_4k_read(priv, vlan->vid, &vlan4k);
 	if (ret) {
 		dev_err(priv->dev, "Failed to read VLAN 4k table\n");
 		return ret;
@@ -313,7 +316,7 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 		vlan4k.untag &= ~BIT(port);
 	vlan4k.ivl_en = true; /* always use Independent VLAN Learning */
 
-	ret = rtl8365mb_vlan_4k_write(priv, &vlan4k);
+	ret = fi->vlan_4k_write(priv, &vlan4k);
 	if (ret) {
 		dev_err(priv->dev, "Failed to write VLAN 4k table\n");
 		return ret;
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.h b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
index 27a526b..009b127 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
@@ -18,6 +18,13 @@ enum rtl8365mb_frame_ingress {
 	RTL8365MB_FRAME_TYPE_UNTAGGED_ONLY,
 };
 
+struct rtl8365mb_vlan4k;
+
+int rtl8365mb_c_vlan_4k_read(struct realtek_priv *priv, u16 vid,
+			     struct rtl8365mb_vlan4k *vlan4k);
+int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
+			      const struct rtl8365mb_vlan4k *vlan4k);
+
 int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port,
 				 u16 *pvid);
 int
--
2.53.0

