Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916487;
	b=Xcpha88XVxNf/x7KeZlrt8xi/XGNzeEvNQNwfHmfbtJ0yB+FLs/WaZ21T7SId1hZmm2+
	 C+q3DxH2lb1/k1A3QRTHevCPcsxBtOKPrAmasX6G++Tj8V0ONV1QlsqSKTLl7W/G3bH8z
	 iEwRUSDaFx5A/vArcvjkC7gvqwh/MwlBdTpo669bPo+c98077YHVWMwAMKWs9rDJs0Qzf
	 5CT5FPdu3Hdq4z1nvUM+pqd3vuBmTGF6Gv8BsJ7SUeBm+3a3F5c6O5dBI0OwVVvelfSJm
	 TBGLW46smy/Y+rqFNh4bwKYzbsICeUmL28dBfKlGFnYn969RINbCEl6s8PKcpp+DjNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ChKJU/7Zg4pnTyIde2snYmQqgqsrup0Flm3eWi4Vvhs=;
	b=wEqu8D5btLxAqBe9WBjwXmAh4FS2FhMdfLeFStXhLzE1EY9Z3yM28fv/PC7qaQIBwxTL
	 C/xsvIOii+IIud7diyky6w1feJFIXwVB5Ho0jaXQNL7JClgStD+e64JTpqEZqNP1Qvwbq
	 70NWLyJdLmzRI5IUfenyI8gqjtEjSOzh3pNPUYBOgb+LhShMQf8AZWK57MqiG4W37ffhW
	 UI3Lev2TpqKFAf3xxAjXOnPD6fZsvPPzdu5J/3RJNAmFEd2RggY7RCwIdt5WWuwqx/LOz
	 7aWIhgSdpYeKEt/FOLeHipiKNcuPCMzkBA6GMprdbkv3wuI0G5LI90f05aWkmghbJmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vev8BM3d;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E380606A68F
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E380606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vev8BM3d
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94958650b09so887314485a.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916486; x=1796521286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ChKJU/7Zg4pnTyIde2snYmQqgqsrup0Flm3eWi4Vvhs=;
        b=vev8BM3dK9Gi38kFAFwIoQfv/hZyeYIlG2yZb/aqNRzpbnTKf0OOGKg7EaLuQyKZxn
         L9RvEHOJJ/kAFFQ7O51dkoA05nzPO9tAzPQoC45Rt6RNlnpZlYsTcHaeQQUGbuLe0/F6
         qZyubuqN2l71YV0znroPeypwuNNgc4Q1v7MHwiOzv2sT8DQzbLMbQ7f6Lqm1ik9EhaDl
         wRgB1wm7wlGoXMV6mr2GYW2lCl9P+iucWSyK7WkzriTS/oMTg96nlrv+1/1g57VHL/GD
         r0QEvMDSBgUqBm/OHpioHOcl2krGZci8abbariYEqk/ia5fFsjbKPxGlf+43YFZlEvNQ
         YGGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916486; x=1796521286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ChKJU/7Zg4pnTyIde2snYmQqgqsrup0Flm3eWi4Vvhs=;
        b=iHRSkaaP14TDFgDq0Utwcd780wE+6EIA2jsvF/kGW4bb72jfMuibsU929NwXcc/L3c
         OqnxpEZbLxPzODm9KOxY1BNuych0D314YxMAvmGJwqELjEAzPDj6WHhh58IS5IiuYRJ2
         rrs42cgV06kYlt0g+STlZne1hAqJmjJ+f95IlrZRDh4kRXNi1e1NdWlsfX0Mbz2hW5Bo
         +n4g+rzxk/WcTvK5bOzjLP81zOoKq3lyyxJb/CNaFSJxi6WnK9G0eKRxbsTzcAWERJiQ
         suvWNLonDqIqxUn9F4f4yUKk80LVkvPqlS8NOPLIpgVqJi+A9xToFCIfJyk/xiv59QKQ
         1ZpA==
X-Gm-Message-State: APuU4Z/OWA6Rgr8Z8Ys7C7mQi8A+6EghfKEsljs1eO8+B3t3ce6FgKAH
	gdlxqqXmn9jnp/B7l8k8saZ7w33/WLd8SCNk4udwtjgIJbULRYYCy9kH4o2u+Tl4G7w7yw==
X-Gm-Gg: AZFdTZe2AYr/pDn1t/iz/24Jtusjlnek74bceO+9OibWMlELhgNLCx/q1/K87Sud17b
	GaCIHmnYGj/EgI34DW8vOgGe0C+KvcmS8GY/tp5DjsYIIN5IyJt5urPUA82EpTGtChd+gTddikD
	qIu974gbx2xA+4IKNEA98iauL6DwQjkuHj650H8bVjVi5wX0zH3pv3AOFkfm5Y81cIH2fmdx0S5
	mSU3vsKlhY5PJ1JVLo2qbPwd0n714YvBLX8vZh8brbNkehEx+dHFt7tn8Bk3rx2FmrBFt7I5W+N
	peVicFD2PP296JaXJ4Xd47V2DkdsHSZadOdnowCqxGwK6EiUcIvAnZ67w05lrjWFcBiIihMZUdu
	1vZ/XIspdMp8Ee7bxKK+1mwdyhwbJZhI/6Fc+4ZINOg9V/69vj5EVN2D6cB/o/GdBLNTH0AizvG
	Fs+6/rMkErEi2RLqosZhYf1se8WdR96ZN6Qs40Q2jQk7CAQBaVCpK5BZM96ikC2g84LMYvK6Lfx
	VKSKWKvXGLLWStgimWlJ9o3cFFQ/0DEhO3klY1VJuquRCy54yNxB04RvmSDEetFjIuMdgaPpGEB
	Yv0vyGOQDFJ2NR1iDWvLNSo0X0WHrgYYm2ONnwLcQ/QWerBfNJMriHb7B+L2lFCkARRR7ZjiBHB
	qnTOO
X-Received: by 2002:a05:620a:460e:b0:949:7792:1106 with SMTP id af79cd13be357-949ba823b70mr5211154385a.1.1795916486036;
        Sat, 28 Nov 2026 17:41:26 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb4219c4sm2197453985a.41.2026.11.28.17.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:25 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] net: dcb: correct the enum values named in the dcbnl kernel-doc
Date: Sun, 29 Nov 2026 04:41:23 +0300
Message-ID: <20261129014123.57368-1-ndokutovich@gmail.com>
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

Two kernel-doc blocks name members that do not exist in the enums they
document:

- enum dcbnl_commands is documented with DCB_CMD_GBCN and DCB_CMD_SBCN.
  The enum has DCB_CMD_BCN_GCFG and DCB_CMD_BCN_SCFG, and the
  descriptions were swapped as well, "get" for the one and "set" for the
  other.
- enum dcb_general_attr_values is documented with DCB_ATTR_UNDEFINED.
  That name belongs to enum dcbnl_attrs; this enum's only member is
  DCB_ATTR_VALUE_UNDEFINED.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/dcbnl.h | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/include/uapi/linux/dcbnl.h b/include/uapi/linux/dcbnl.h
index 7e15214aa5dd..820cef1c1875 100644
--- a/include/uapi/linux/dcbnl.h
+++ b/include/uapi/linux/dcbnl.h
@@ -290,8 +290,9 @@ struct dcbmsg {
  * @DCB_CMD_GCAP: request the DCB capabilities of the device
  * @DCB_CMD_GNUMTCS: get the number of traffic classes currently supported
  * @DCB_CMD_SNUMTCS: set the number of traffic classes
- * @DCB_CMD_GBCN: set backward congestion notification configuration
- * @DCB_CMD_SBCN: get backward congestion notification configuration.
+ * @DCB_CMD_BCN_GCFG: request the backward congestion notification
+ *                     configuration
+ * @DCB_CMD_BCN_SCFG: set the backward congestion notification configuration
  * @DCB_CMD_GAPP: get application protocol configuration
  * @DCB_CMD_SAPP: set application protocol configuration
  * @DCB_CMD_IEEE_SET: set IEEE 802.1Qaz configuration
@@ -730,7 +731,7 @@ enum dcbnl_bcn_attrs{
 /**
  * enum dcb_general_attr_values - general DCB attribute values
  *
- * @DCB_ATTR_UNDEFINED: value used to indicate an attribute is not supported
+ * @DCB_ATTR_VALUE_UNDEFINED: value used to indicate an attribute is not supported
  *
  */
 enum dcb_general_attr_values {
-- 
2.43.0

