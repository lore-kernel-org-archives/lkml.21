Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710213;
	b=1jJmta/WfHJ3pTfbXm+wNuz48fys5gQ9kDTu37MGl3VZrF9f88ePTAZ5tZMaj0STEsez
	 05ffZmHCP3SkTRnEhTYnWj7HXotyfTLiefD8HTXz39d5Gt5tXyCdnsnGkcZsMgzlsrL99
	 84iPXFyiAtobYIzk98KFwhgnnwVV0Y8aJ//mHXPSWvn8zysD91QFuWilFAxw2gPt8A+rd
	 hn43J72hNR/I9vovabZsRkUHQG0n4B8oKRisiaAK8cMZ0zBXF3Cu112VWlNIyU/4Mv8fw
	 jSaZW1gwiGmn3tItqYgu1vwrUnYhof7qgQsFayIpTSqnOPO6IORbIxPziEV4Kc2kV+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PFJw930ec1V8BHWjukt69iJ0MoIya87kQrnW7c4pntQ=;
	b=q/b1FPxIetT65ku3c3/LaIjj9EIMFxgERATcWHTo6vPy0sa4mctn1gDF4KBOJOrx1JTG
	 bVuC+kBGtVuWRUKTO5/ibTkZMZKHYw+I8h8PIo6z0eZ6RSj9dt8HDvn4CdPqWzX/EosD2
	 V1DoIv//FIsxRufObgz1DbrJSD9I89WAT6aqj7oBZPaAuSqbBHXrRW3pCilmRKXGQK6rq
	 wMpeI4BZFELQYKu5yYv2CyRAE1PbWQi8jikGiivwZuKuLLhYbYJMn53dwtZnW022hedQH
	 KdyY1JcRrlTxdJxdVqdCzf5HxUjqvcw5rAO3kh+u5HBH1jx4ORJJpQWo2nsxtVL1ZqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKTnJ9jp;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF790606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF790606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKTnJ9jp
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eff4679153so6777109f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798710211; x=1799315011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PFJw930ec1V8BHWjukt69iJ0MoIya87kQrnW7c4pntQ=;
        b=yKTnJ9jplBrao15obibsmjLNDoTh7r2c2f6Z8vb6S4Y9OZdee1vZGl2Z2XXP9IETgK
         N376ZzxKj8/QCUqXLfd5eBJs+ffSSJnG2LAKQHMajWJE/L6m0sCIzn1PEXy8micFshY1
         bntJaLSsO5g3/ugyciA+4Xi9UBMNSL0yr+SdeB+8iH634b1ctU2kuW59apb5dDI+lqU/
         j/wxZe48EBQYBAAItVXapBusHEgJrZ74VZz0Ppyjx/0ASEVoqQSaqYhbLRxx3e3cCwIW
         VY2oq+mhuTgZ6ur8r3fcUDlSffZgS9NpB1Gw89fWxYQI0CZOmxym135FU3dh/PTOA2Ji
         mH4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710211; x=1799315011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PFJw930ec1V8BHWjukt69iJ0MoIya87kQrnW7c4pntQ=;
        b=uzfx5gpkC54IAguVee7/yE45qoBTlh56x8SqAltCEdoUfDL6PvwlkVF8AIe1z00vE3
         bcBNcWWwk1DBYVZXiAo+UYHb4dir17Er1bm+dk3z+BPM6j2SistcEuHyz1/08oh6eXz/
         5lgqfK8scroNM8y8qe6zmRZnLm8vRhySxFCC2migdJeZ2X1cpD+3re3W0LdiQpiJxTAr
         uQ156HDknFnShm77DMmlcvl+CuszdZNDNjlVj0xHzQKP5kv07plfxq0dtgx27UqJ3NGw
         3FVGsKaNIrd6T7p7F5hybKuVAUVBzqEqCNrWjE6KGNrdPCnKS8c/Uk1ZaUXxB3g92Ilh
         TFeQ==
X-Forwarded-Encrypted: i=1; AL+hErEtaupnWH2PbyYY06kZsoNyW9nTyEXd1F/Nd9/wZszlu05gOZJpsNLfxqtGJYLLDubkW87snKR7d+NRG9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4kCX2Tf6DT3NyKh8mJdh2VXfUoPeU4YHtsCVcTnwvEp/rz7N+
	tUYXdwStHOE+wq7gLDlMW3huP1sUtwWw5jLlUL6F4KsdUgBJXS6dYpziOsj2jvW8
X-Gm-Gg: AZFdTZdWtbtrk3XWQ5OM/FMbNNHBJOI4XACsRxPrHwoNP3cbr1RN2PuP96T3aIlNRoX
	JBhub3yoykGUDsMbbOMlejuPU293i+23n1eIbI9MUjR1hv2YPSClgdKjFLv8ny7AdBVb3cRL7n2
	UntdG0TdxVK0VN5Y/UkzGnsAi+CWpq7Z9B3M8d+99/bzVpHVQc24Vfr35g/EeT7u044AAkwp02O
	CrX0+A50/y57QDMNuzWtZLeZ2Fq43ZrlxWGPcfVMqozB3IsZnGJeq5f1K98+qgT2+zYYK3ydZ8n
	QBM6/vU6Un2b76kifLPj9u82yAfecjxbHEuEV7asFWKw/svWhEu2Q/Qjw+poknFLvW9fL7j6ixg
	RRDEiTy5IYg42F7dNtLpEgWcR4tyNND3M/ZcvVeSm7IhI4fj/D4/UQi8AXL4aHjYb2i68JSpebD
	iurcwFbvTDLkX10ufVwJGOWHCjQ5vHEnqSAspgI+rPgovG/y1XIaewOQKlyGc5RtalYGpI6eD+V
	abarhJ7lEgl4R7mJBv/6oIPoMgWmBmVWxNLYsk1bJeFdp52Xay3NSrnPWmalxfWIj8MgjJzjb1w
	kyYgqFt2T4ITyCw6L5IhoPCToXF0PN9KjKy0r0gq+l3xEb9HGdtPgCPs/O21u6QIN54ytmAnVA2
	xoMK2IkoTN+KGKAFDJSgYHg==
X-Received: by 2002:a05:6000:613:b0:4f1:5205:1b86 with SMTP id ffacd0b85a97d-4f152051cbbmr34384504f8f.27.1798710211068;
        Thu, 31 Dec 2026 01:43:31 -0800 (PST)
Received: from ideapad-amd-linux ([80.117.238.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm59492168f8f.13.2026.12.31.01.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:43:30 -0800 (PST)
From: Jacopo Labardi <jacopolabardi@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Bluetooth: hci_conn: Stop retrying exhausted eSCO settings
Date: Thu, 31 Dec 2026 10:43:22 +0100
Message-ID: <20261231094322.145804-1-jacopolabardi@gmail.com>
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

A controller may report Unsupported LMP Parameter Value for both
transparent eSCO settings. The synchronous connection complete handler
asks hci_setup_sync() for another setting and leaves the connection
pending if a retry was queued.

For enhanced setup we only discover that the list is exhausted inside
the queued work. No HCI command is sent and the destroy callback only
drops the reference. The waiting socket has to time out. Legacy setup
already returns false on exhaustion.

Check the number of attempts against the selected table before
queueing another enhanced setup. Return false on exhaustion so the
event handler completes the failed connection. Leave parameter
selection and the legacy setup path unchanged.

With vhci, reject T2 and T1 with completion status 0x20. A blocking
SCO connect with a two-second send timeout previously waited for that
timeout. It now fails with EOPNOTSUPP after the second completion, as
it does on the legacy path. This is reproducible with
BT_VOICE_TRANSPARENT and the standard mSBC settings.

On both bluetooth and bluetooth-next, 21 of 79 virtual controller
cases exceeded 1.15 seconds before the change and none did afterwards.

The change, virtual controller reproducer and changelog were
generated with automated assistance to investigate retry exhaustion
and compare both setup paths in QEMU.

Fixes: e07a06b4eb41 ("Bluetooth: Convert SCO configure_datapath to hci_sync")
Signed-off-by: Jacopo Labardi <jacopolabardi@gmail.com>
---
 net/bluetooth/hci_conn.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 3b172e8f1..8c0aae51b 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -480,6 +480,21 @@ bool hci_setup_sync(struct hci_conn *conn, __u16 handle)
 	struct conn_handle_t *conn_handle;
 
 	if (enhanced_sync_conn_capable(conn->hdev)) {
+		unsigned int count;
+
+		/* Queuing work tells the caller to wait for another HCI
+		 * completion. There won't be one if the table is exhausted.
+		 */
+		if (conn->codec.id != BT_CODEC_CVSD)
+			count = ARRAY_SIZE(esco_param_msbc);
+		else if (conn->parent && lmp_esco_capable(conn->parent))
+			count = ARRAY_SIZE(esco_param_cvsd);
+		else
+			count = ARRAY_SIZE(sco_param_cvsd);
+
+		if (conn->attempt >= count)
+			return false;
+
 		conn_handle = kzalloc_obj(*conn_handle);
 
 		if (!conn_handle)
