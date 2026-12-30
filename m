Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619651;
	b=n5HUAjv2MjA9E4Tff5OaUoGaU7abda8fF1Fnh6cAiPZh0lZpf5xOOQODDQJsCdD3laot
	 PBRDuaib/gf386MhCd2Rk9HkxSqSkHDt8Inq1yzrKJJ4VGodPSrtKa3gvlE4gbMpJVnay
	 gMPsXvwUCNlbXZYo8a8TjwFyByqo2/U+ioBLuy0Gp8ifRz6sn+8W/L493Bk0qtoBzQNX2
	 rIqV1FygstuuZW6QwnKtHfv3GkLZn8kp3RcSgsZnDD6CdWm5k4Or+DUtoWU7kn5j8ufPT
	 5iF7rpmdt39Qd7seAlYN97Yk1Vfp18oGYDft1ukwDDeuB9+QR+Wo2QfDW0P+088l65g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619651;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wJNyqxK+mxQiqMttjPpdc3UvHkPkBdCxCHhCFk2nGQU=;
	b=3v0R3AI+Op8OHnIO+riZt6tfcpGeUZQvHl8GuoJtb7aSOZroR4g7e4b2cfqPrdSkXgYQ
	 Yj3ftKhJjdFs6fXYbAoampbIrbgCMoaTS7Ng2jrvSdk8ZNDfthteTFPpfiR7HtSlQx9ek
	 azKTc4rYZOmT7PVmL3Hrk50GbSb5cOUzwnsIzCKFU89kJQ6lUNDDnxKqcwqJ7ejon13rR
	 9YfmmRrhH+b93B0bWpdpgk0cUto1yAzW71ydyYY5gLOctzBtnB38XIkPd09rB0GrqvC/x
	 z7MCoB8YR7t+pXMUo+CxSjvufYMQWa1IGSlhB4aPm89IUyp5dVX9Ri71O6pMlaJ3jpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=pATTp4kk;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299A1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 299A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=pATTp4kk
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 802A840229
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1798619648;
	bh=wJNyqxK+mxQiqMttjPpdc3UvHkPkBdCxCHhCFk2nGQU=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
	b=pATTp4kkwlWEtMiii7eULJTF7sBkhg+EQ6lJ9nZts6nr0UBPC2+RSrGeOkJl3+84W
	 y03CjJPeX+eo/OACOuLHPPXYGnGfmzDPpe7sC55N9NtpCbMxJfgrMLtduvo5m2C3ZL
	 i1w6t2oJ8pMkbn2L6KiM7cvYxvu+k+rBopFexCUnvjhe/zP2RcjJbYPKGmCpVEh8MO
	 UlyVX3R1PZeG41OYV0b3H8njXza6yIU+h5Jc9r9mSN4y8+QxP6AUBsLvwdHcaZz7ya
	 dMWRNPCcMLehqV+IhfD5cdlBX2dCl6Syep9TfwWTurzF8ht5jEWgoVYIkiEAGoeiW5
	 JWiOM1lDIhwYR2fk9iEcqLc5eRllWmJoB1+Rus6tmVZqgeLELYkyps0Bsng4a6bDOF
	 cP8+UpbR3B5+Vr+LwsucZPieDtMPtACP8oCkKS0yth4YZCO4Z5HvSgYUWMRc++hExt
	 rSXVkWWPYU1btxfC37l9Fy1Ux8zYN3OXGbXr9mWoU7NEqAHgBHVuuXvoDrssR1LJI7
	 Y9TA3+WFdzpBAN4jpJkKhHVT1GsN8lJK1Ut4cu26VuP6s1ChDBHI4O4QEnJtVV2c0F
	 bGx36EiXi3Xk2DRhESEcCbAbwQAznNN6iKcAGExYkEtdnEukN+4iCFtdTCj3W+qa8k
	 bpH63hucEH/DztP702WVIixw=
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f75afc0361so12357595ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:34:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619647; x=1799224447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wJNyqxK+mxQiqMttjPpdc3UvHkPkBdCxCHhCFk2nGQU=;
        b=WOzpnh/FPQ0ED2MCe34DIHfMJVE6gc3SHpN29D2/RX+slOcfO+1YCFcwX4Lupn4IiL
         4tgJJ2DnIaZZt7o2LW1k4KRIKybS7gFeGBdTP6taJDplODt7W/3zKipulWMfJTnIcJFZ
         B3/1WH4a1geLlQezwIJvfaiekkmB/RCJoMDKP/ICS2RNDXpef/wIaeym0R9wHUwhj3Hp
         66aawt+FYG65do6LDBNAXQu9pBODcBRlFhd3knljv+HM5tm1w2gvE1+fJnqVpmG48UhM
         Z1ocwQaLuhSTYL12QpTnD838ozWDgEoX3jyFzNrQD8Mn99Q+LsKqaolJ04UwAlQURLkM
         kgAg==
X-Forwarded-Encrypted: i=1; AL+hErG9Z80lNaWiOG2ads7SyTxm3gknVlMQEoyEifDE+8Vs7s5HXsVhpETHmuTPDLNw3R98QmFoi5xrQO9ijko=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKZgXQzF1oLYKjyLqBS/fdBVPFRM04rr61xIsfeZHkfH7Nxz4f
	lmnzVc98dijKLo2p2LkozsDVbazhl/ksgTZ/gTJiJAjbuEGTojz1Oz1nWyF5r5SmKrg4WiJjH7k
	iSdToNS6tAme4eJTGqsCydR751LhFAw5y7kpUDRAsNeuR6NDbWtxOXvZX+NdF2r8sRdMR4Rw2sP
	8ZFPDXEA==
X-Gm-Gg: AZFdTZdFLb7eKHxzyTyxlodEmzjSX6mHdAqvjDsK2lrKY9joS7gOFu4rzET2NObQGU3
	47BNEDof+BQDCMeuRkyDMPVDHRrFL6T5hgQbxPGIumoOwyh7glCqpN1piUs/NfdXjJuWeuxWIaj
	8rAxlXNwjLMfG40S15CaA1I5KaGj0oJZ2xOKLKDohXvefT2nH0AioEPdWQO4m+GIYlRHQkRGnHz
	ZClU9PTihmka03HEVkvmnVL4P7dwROsrd1kuj3WBOxftCqSg8h/2qvKzHYdE+qyDqBjtY8EsGXd
	ruHLxNX+b3EjnXM8zfRiWdPhlrT4R3i/0mEykFeLLDXD7JrCJnG03PxBCs5ThtNsDuNCIvvQ2CO
	TaeJqsBfiRtIaVs3NIMP7exBLKYf6sVx9v9CqP7nYtkG4adM6a1VYNkqojQELOJJz0KGqu97m+5
	RSbeu11cCIeh2sLhkxlk/cBPTDlMVAfRkQKRVbYBMwZnRqHkKyZgnb97Q2zPQL2hizZYTeDET8k
	0zwWUHdD9RJmfwMt8bAj4ND4Dm5e0/mIKLbzd+8i5JpG3YO64cYNDNUX4NjhoEkWR/23C6l/tKi
	EnELYg1ByVWAxtLvX4ZbXmztUA==
X-Received: by 2002:a17:903:230f:b0:2f7:2cbc:7532 with SMTP id d9443c01a7336-2f7722e55ebmr309064155ad.2.1798619646532;
        Wed, 30 Dec 2026 00:34:06 -0800 (PST)
X-Received: by 2002:a17:903:230f:b0:2f7:2cbc:7532 with SMTP id d9443c01a7336-2f7722e55ebmr309063935ad.2.1798619646108;
        Wed, 30 Dec 2026 00:34:06 -0800 (PST)
Received: from localhost.localdomain (2001-b011-2008-0239-9eea-6db7-f2f0-74b1.dynamic-ip6.hinet.net. [2001:b011:2008:239:9eea:6db7:f2f0:74b1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm224141905ad.59.2026.12.30.00.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:34:05 -0800 (PST)
From: ChunAn Wu <an.wu@canonical.com>
To: Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: Vitaly Lifshits <vitaly.lifshits@intel.com>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH iwl-net v2] e1000e: add more Dell Pro systems to disable K1 list
Date: Wed, 30 Dec 2026 16:33:23 +0800
Message-Id: <20261230083323.2324323-1-an.wu@canonical.com>
X-Mailer: git-send-email 2.34.1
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

Since commit 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout
and re-enable K1 on Meteor Lake"), the following Dell systems with an
I219-LM do not enter SLP_S0 during s2idle:

  Dell Pro 5 Tower P5T1270
  Dell Pro 5 Slim P5S1270
  Dell Pro 5 Micro P5M1270
  Dell Pro 7 AIO 27 P727270
  Dell Pro 5 AIO 24 P524270
  Dell Pro 5 AIO 27 P527271
  Dell Pro 5 14 P514270
  Dell Pro 7 14 2-in-1 P704270
  Dell Pro Precision 5 14S PW514270
  Dell Pro 5 16 P516270
  Dell Pro Precision 5 16S PW516270
  Dell Pro Precision 5 14 PW514271
  Dell Pro Precision 5 16 PW516271

The CPU cannot reach the deepest platform sleep state and the PMC
hardware sleep counters do not increase. Disabling K1 on these systems
restores SLP_S0:

  # ethtool --set-priv-flags <iface> disable-k1 on

Add the systems to disable_k1_list so that K1 is disabled by default.

This is a workaround until a proper fix for the underlying problem,
which appears to be a handshake issue between the driver and CSME on
I219-LM [1], is available.

[1] https://lore.kernel.org/intel-wired-lan/867b03c6-258a-4b0a-a79d-c67f35f60876@intel.com/

Cc: stable@vger.kernel.org
Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
Signed-off-by: ChunAn Wu <an.wu@canonical.com>
---

Notes:
    Changes in v2:
    - Add more systems: Dell Pro 5 16 P516270, Dell Pro Precision 5 16S
      PW516270, Dell Pro Precision 5 14 PW514271 and Dell Pro Precision 5 16
      PW516271
    - Rebase onto current net.git
    - Reword commit message
    
    v1: https://lore.kernel.org/lkml/20261230072124.2122449-1-an.wu@canonical.com

 drivers/net/ethernet/intel/e1000e/netdev.c | 91 ++++++++++++++++++++++
 1 file changed, 91 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 4a90caf62..212f28043 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -96,6 +96,97 @@ static const struct dmi_system_id disable_k1_list[] = {
 			DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad T14 Gen 6"),
 		},
 	},
+	{
+		.ident = "Dell Pro 5 Tower P5T1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Tower P5T1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 Slim P5S1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Slim P5S1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 Micro P5M1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Micro P5M1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 AIO 27 P727270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 AIO 27 P727270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 AIO 24 P524270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 AIO 24 P524270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 AIO 27 P527271",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 AIO 27 P527271"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 14 P514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 14 2-in-1 P704270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 14S PW514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 16 P516270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 16 P516270"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 16S PW516270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 16S PW516270"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 14 PW514271",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14 PW514271"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 16 PW516271",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 16 PW516271"),
+		},
+	},
 	{}
 };
 

base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.34.1

