Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380313;
	b=3xxkGUptF/mWMcsRwxTKlO2v7dNQiPu1b5GLlYzDPYftb/9O2Ej+hSsGT3R8iZxSd1rO
	 Jp54Lwen/TYtbvlpFYF9mlu6Ln9JlhTFy9hJ88kJjbrAJ2Cr44iW/7vup3HQTHyIpC5QJ
	 S29hgPb5cyQoiBR92MsO1uZUv4A+6u/xnkz+KC7pwWpTH9h0km13u/X44E/g7qd8g8CC2
	 KD2piiWhd1nIJJ+VqkvqqTyISc1uc65AaRGtV+lpQfsJ5cfWVGAwABE7+tSqxhcXh1q3Y
	 TyLN+Nh68l7X5syHRXT3/TKDKj4EIIgLwqB3hEvOHvAiWNJIRlDAFvTsU/OIN7GP0mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=194NrUhossYNRvFC+Pwoj+8+0Wki4rK0hfd1mcEg/PM=;
	b=rQEcm65jdy+8dRNQJUytKjkf22x1263zHvUZK2nDuD2HuDyohk/Fqlmh+j8X//DmtvOD
	 nvDSLLrkfDeS0lSiS+de3HJ2Bi57dnkH7M2J9UGVrcTxCVgSwFC2KB2zMm2dJ35D2QxLX
	 Wd9YkqMKnk13G5MFvVcO9MyxBS+I8GGXTqCx2hjOphZCPZaWmyjjXBQu8gLlLpIGkp5fy
	 xUgE8JG32/WfjF7nAMiMcf38VO253Se75SYnr5fhwbUKsyujyKEiCp1iGCjz6T2lv2+Lq
	 MBxzjHN5mb+39sAyX9h6ocPFuwxLB8ZeirqrLjOWl6TotZ2zxXip5M/yKBqEanUOsuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=YrBFhT4q;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB74606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB74606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=YrBFhT4q
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38190551625so734747eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380312; x=1796985112; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=194NrUhossYNRvFC+Pwoj+8+0Wki4rK0hfd1mcEg/PM=;
        b=YrBFhT4qvET0YryTceVst2ZJDl8IKgURjHfkqWBS47wgWjuWPEhBf4j8pfK5PlOylp
         Jf23D2CuhCnoMrSRKYExyYjEsnvjZSRwqN2TFd8hcrcowcxhP21Yxq1a5Mpal7/9vBzt
         tHpRZqulq83DCi2apsQ5KGwSCmYncRoHMBaytILmmbibkKtOrEHRtzhP7kHxWxLZy/cL
         gAAfbMQv9Y62TskMN77hzKg6hcar784d7PMdnRB+VBds/dVv34GjRLEr7fISrkDOGrJ7
         iFXB0VFYLQLQsomm2LyANUMypl4sd2jThW9+WEwrjg8VhymEMj08Ak5lMibzuS2cLqkd
         g06Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380312; x=1796985112;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=194NrUhossYNRvFC+Pwoj+8+0Wki4rK0hfd1mcEg/PM=;
        b=mhmvAXmnQUnGtlfrjJDlK76+gQt59KDe3P0h+I0nM+HVw3mLVkU/qFRTnTOjuOQEQe
         ge6swLOKMeJG7DDOXciwmoBobU31cuPuaL4yBpO211VQ68p2Cq//fdh4qga0EsC/EbNZ
         Snb6KI1UHOWqoT38+oe/jyTdBbCN/OtkIh+lU2ciZw0X1vHqhT56GwPm2ItgUWe3bawi
         2P7M4za80mNTwMG8hM0ZC+8mJA8EQ7xV4mRUNQy9M2XlbXCcbmVQGYejlnR5k3CYojZY
         KRS83eG4KWX0Cx6QvZg7IwL9gtAxGhUyyj8CWbC8K2mkC4db9Lrk0BQB0wAxLGaHxcYc
         ht2A==
X-Forwarded-Encrypted: i=1; AL+hErGlV/I9oe3mLrTKi4WjA/r1w0qu4bNruti5r+nK8lWmhb3hgCt5TQXT9VDtUiadD/PbTNUUdT+wIpoekv4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UGEONewyFbFqLvrJLnUVPo7C4R2FBoTY4DLVNvGJDkLRUamTE
	XG3Uv3WNUb1pgNzS1I364/BrpgNlUDrwJdJqFFmhGHMp7BaurQQbHBOWdxygpRKgfw==
X-Gm-Gg: AZFdTZe7iMgJxbRH9OZUEQba1bnxC8WK9XYtUuCwIcv4baci2ehRaHJj+cSjcsfxCan
	8+q8WVvnwBrQ3hATPL9v/NywDCCHVfxE9i0PJaemlp6Dx8ARbalFhDGPSiKs42QzMXwbB6CKUfC
	WFsm4nrdLpjmbANLONchqdj4wcVVzM5CGDBvj6JYFRWFp3kRWwCIyhI4UBa/CXhqkTyKktKBKjN
	+TIbpbZ7vQf1gvkUy5fNpGIFVeepspXVp/BBkBgtIUh1FdZ1jS+J3Z6AeTBLqkYRa9ARBYtray7
	bY3LPcFJIARZ484CmSt6F0s5KutpTO49panH8NMVu+XQZiJU5+fPkMR/A4zTuE8x0A/enMKux5L
	RIF/QWaaayHRW9aoTY0wvSI8v1mKaXW/r0j7w6VWGRD25Hvk9UOZa5r5A6myWXrdLfphKaGJuRU
	zdGuO0ykWYeqkfn7TPqkFDgge3oj9ZTwNrdynfalRqRT6SDNGJNeFvJWBnsF4fbI1t3jqs1lGu4
	fM0dnwd01TjdMYzE9pm7ua98bhey3Ie97c+LXOmLGrRQo6KoNbes0emQYzD4UxtuSUQfL7e+AbH
	D0VIcR7Nd3H8HdLwBRLEeeh/lAh84DTQZb1EB0Fe
X-Received: by 2002:a05:7301:9c90:b0:376:b957:bfb with SMTP id 5a478bee46e88-3875218d7ecmr2485658eec.17.1796380312379;
        Fri, 04 Dec 2026 02:31:52 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:31:52 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Fri, 04 Dec 2026 16:00:49 +0530
Subject: [PATCH v6 4/9] greybus: connection: Add
 greybus_data_rcvd_by_intf()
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
Message-Id: <20261204-gb-uart-transport-v6-4-668b333ae71d@beagleboard.org>
References: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
In-Reply-To: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
To: Jason Kridner <jkridner@beagleboard.org>, robertcnelson@gmail.com, 
 Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Ayush Singh <ayush@beagleboard.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Markus Probst <markus.probst@posteo.de>
Cc: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-crypto@vger.kernel.org, 
 devicetree@vger.kernel.org, Ayush Singh <ayush@beagleboard.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3382; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=IDtlqLRmzDNGF/1ItdQFTmUnai/Fj3WsxyFamvmowGc=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZhZgVZ23OzauGouooB06VoWmH52UjVyN0P+
 Jrg28Bg1G2JAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYQAKCRAFzvXHieVa
 dKOVEADmYscU+nNizYrSI09dn1eYWQsoUirNr0t8ENDa6/QHSIIODQftlfvQN6uLWCP+mH6MqPm
 B3/ZYLRB9k8StS+CneNVeKW2iKJ1BRuauH62xs0lz59l0BKqThWo5wN3os0jjNCuwPQt4h/UO00
 qN1weiON3FvHOTrMmPCbBiAcJX5d1CHfoiKlXd3SOGbSSllHd1ClsYgXA/nLwUj73KMyzesdbFT
 3nw6QfZv+iAxGas0lHqVKUG1WJB9qxBr44pkiygf7bgVuH28A31QPP61d6k1JRrfNanDPnZDg7Y
 HNC730veJjjaWPO6uMhoruifB/gNCNx5QK2i5BwJ3g4uAMAU2svJADE6GBMAXq/ScG6sryd9MAi
 vGzU1uMVWnGEkJVyL6zH4K9lYXtC5y/KELGMSDGPew7poane0U7DK478v2r7/VAbMQqMaCAYQMx
 7yW25mJVQlGuaUPfl3DQUtuQHg6imRlb1J5uyt5KN4tQRN3HfJD3yhszUQ3nyz9K2tkJZ2I+Ugd
 Jxd6bGH5pUS/8MqGyNOMVwU1GV3dz3vQ3eb6OgOlmF/YMAGt8Mmno56JuE06FDBfv6GPuk0UYWN
 Q8QWtxdSlopJzaOM7m9zkddpfUr56Ii7fa7dDUQTsR82SQvy+8LHdPdOYkc6eCPandbUwmFo+eb
 XBH3tTcD73IWzcQ==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

greybus_data_rcvd() finds the receiving connection by its host-side
CPort id. A host driver such as a software SVC sees only the remote end
of a connection, the interface id and the interface CPort id, and cannot
deliver data that way.

Add greybus_data_rcvd_by_intf(), which looks the connection up by
interface id and interface CPort id and passes the data to it.
It returns -EINVAL if no such connection exists. The first user is the
gb-softsvc driver, added later in this series.

Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
 drivers/greybus/connection.c       | 47 ++++++++++++++++++++++++++++++++++++++
 include/linux/greybus/connection.h |  2 ++
 2 files changed, 49 insertions(+)

diff --git a/drivers/greybus/connection.c b/drivers/greybus/connection.c
index bd04485decb3..ce8646299ce8 100644
--- a/drivers/greybus/connection.c
+++ b/drivers/greybus/connection.c
@@ -69,6 +69,32 @@ gb_connection_hd_find(struct gb_host_device *hd, u16 cport_id)
 	return connection;
 }
 
+/*
+ * Returns a reference-counted pointer to the connection if found.
+ */
+static struct gb_connection *
+gb_connection_hd_find_by_intf(struct gb_host_device *hd, u8 intf_id,
+			      u16 intf_cport)
+{
+	struct gb_connection *connection;
+	unsigned long flags;
+
+	spin_lock_irqsave(&gb_connections_lock, flags);
+	list_for_each_entry(connection, &hd->connections, hd_links) {
+		if (connection->intf &&
+		    connection->intf->interface_id == intf_id &&
+		    connection->intf_cport_id == intf_cport) {
+			gb_connection_get(connection);
+			goto found;
+		}
+	}
+	connection = NULL;
+found:
+	spin_unlock_irqrestore(&gb_connections_lock, flags);
+
+	return connection;
+}
+
 /*
  * Callback from the host driver to let us know that data has been
  * received on the bundle.
@@ -91,6 +117,27 @@ void greybus_data_rcvd(struct gb_host_device *hd, u16 cport_id,
 }
 EXPORT_SYMBOL_GPL(greybus_data_rcvd);
 
+/*
+ * Callback from a host driver that only knows the remote end of a connection
+ * (interface id and interface CPort id), such as a software SVC.
+ */
+int greybus_data_rcvd_by_intf(struct gb_host_device *hd, u8 intf_id,
+			      u16 intf_cport, u8 *data, size_t length)
+{
+	struct gb_connection *connection;
+
+	trace_gb_hd_in(hd);
+
+	connection = gb_connection_hd_find_by_intf(hd, intf_id, intf_cport);
+	if (!connection)
+		return -EINVAL;
+	gb_connection_recv(connection, data, length);
+	gb_connection_put(connection);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(greybus_data_rcvd_by_intf);
+
 static void gb_connection_kref_release(struct kref *kref)
 {
 	struct gb_connection *connection;
diff --git a/include/linux/greybus/connection.h b/include/linux/greybus/connection.h
index d59b7fc1de3e..e8be67a936a6 100644
--- a/include/linux/greybus/connection.h
+++ b/include/linux/greybus/connection.h
@@ -92,6 +92,8 @@ void gb_connection_mode_switch_complete(struct gb_connection *connection);
 
 void greybus_data_rcvd(struct gb_host_device *hd, u16 cport_id,
 		       u8 *data, size_t length);
+int greybus_data_rcvd_by_intf(struct gb_host_device *hd, u8 intf_id,
+			      u16 intf_cport, u8 *data, size_t length);
 
 void gb_connection_latency_tag_enable(struct gb_connection *connection);
 void gb_connection_latency_tag_disable(struct gb_connection *connection);

-- 
2.56.1

