Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848483;
	b=2K+chUwqynLqYP0+WiRECs6GXnsPEH/Ns2GaLq7Z69UEK2/r/DZ/WtInwcwcwrkvPk71
	 QzoxtnqkEbyCID/bhzP45kD/Age5WLhyIQ1eCbgydOjL+Mky0yux1yaX0CJOJsHLSo8fV
	 z2wgoxJ3d8COw163zE1KuU+QSh8AgNegESYB2ejTq995rR56gpl3gYgIX2u4CO0zOjPhg
	 0ZXo3XDgOjuDbcj20RFNLycAbsDTLf+VnMV/VeGnZH6nsYnX//3VE2ZsSRH/XEVXtFVuK
	 55lQBAmtMWm8pSC0UbhlZLTI1/F0vEB76UZSJP2vr0ca4U49ggO3FuRJbVs5V9bH7gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848483;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
	b=nYiIh0sZmDoH9FR/Nj1U3ciBIA0Ty9TVCtM4GJJBs+rpus7GAWpUnFnl97Z313H9a9C2
	 +Xnw+q4NGXKswltyqyMyqzxN36sYXBx/Y6h6j8U4YskdZnHkw27tH2a9EIwUup6NZnKbk
	 yweMmzC//I5rdzlMu0Tth2zsDPS0PxlPYPtW6lOkt5qyAnNvD/ZOhQD0cvVNs16ohZfPB
	 VBWCa4G30W54IXwbxoyUy2Hvh8mpwL59A1GzpDPYG750kz5TTLcaQYeCSyRIXkMaslws3
	 YqCEjl3pTxB685IDH69cNi7kND6HEYl/7v0B9Aw77oqsArJmgHgyNhWnUqsnJx19r3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TNFd6oK2;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A40606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A40606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TNFd6oK2
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so785913b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:34:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848482; x=1797453282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
        b=KT0wA5VgM8qh4IVRy0m2cyqpImbFxbRYN9bHmwy4zaEo3DP1lXwxB+ISuN1NStu+aH
         JTqL7I4/Hnm9+M9T5H7r5uUKJwwa8B3uHMvrr8SXjZfLoSW+K6iQ6uCKc0zTefdTgrm/
         BtfpV3ENk2Sfnfv1NNExEnjk+AAOpA+4TJ/nGZJj212557jgrplh5aLkgtaNx+aowbiy
         Q1fsQ5+d/HWSsglkdctyteR8wDH+9A20bTHqyXUmlPzfLtXKQk/8dGRABePXgzMTWyfl
         ioYHyRyVhOG+3eCUxUSHZgYqUGTNQr6AYaSRvtAAlzxOEh4vbcdlHUf7FJdiWefyJ9FZ
         mMDA==
X-Forwarded-Encrypted: i=1; AL+hErHsccHz0liwQwyxRRJ68Nyxb63m1Z3N157w0LWqVHi6PqtS1Qa67GA23ElW5ChA+lu0KmxVzk+he/+BI70=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeJziwAx1lTN8ayERe/0aLcmabm0xz3Qd2l0Sq4co93I+e51gU
	HO1/l2ELQVMLhP2pEgZy97giA9P1oOvTITyC85pgA3j5Org4ii4qLlOs/TAjWjDilrjJEtuZzbV
	G0A9E8Xk+h62tKXGehSHmgcp3LtY+Q8RFe9qBGCT2i1hSbmByo24y9Wdf/4RvdYrhQ4iHBRa+8E
	WGUN0f0m2wSslBtKARBtskn0iPwpmWBQkipdK9oDrbMGd+0bH+l++y0Jz//tsyOKNc9k56VMU44
	W8Rx8s7z4KpwEiarurmPeS8
X-Gm-Gg: AZFdTZeVQNq2nolbPjMewVjmiw8SzGQcnud3xuQ42O49TIg4fofOMHyoNWqoGTVVmht
	4H6XhmqnDyls8R6Vk+/I8qIbMwMJZAjswS77STL+cCCwI5P9+Ox0jbt8KHOCjLx8DGzjJCUqPlo
	sAY7Uysf06Cvv2936lzmRmKmcxDEklZa3pGeqlE48n+oyA+RonpjrtufCswyIXEbB8zi5HShnxf
	/0m3foCEMU7LjdnuQ060jWSiadUi1nHWIOHgB3dzJytYa8QfgXrrnpJ7nk3rFs9K+4LC5KSRbdc
	UrI0qsIFzrYab8w5rupL2MUlzoMO7DlIXRPhd15U2khjAFsuFhlUD6K6TZ897ECA7v4ewWn+8hU
	LRdKizrQNqJ1E1yccaTt3X2p6g8/P5heqTw6+VqzmNUmnAMzeHKUBmIMOIiEaT4wUCey7AAXw9x
	/LHiKE51J3OrgYoPGWi+YrGP0hxoSFDlZUSuHFrlxFXUM=
X-Received: by 2002:a17:90b:5688:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b86f310e2emr3640609a91.27.1796848481916;
        Wed, 09 Dec 2026 12:34:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f743408sm65719a91.1.2026.12.09.12.34.41
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:34:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d846fd50aso33577051cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848481; x=1797453281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
        b=TNFd6oK2e2AVEjT1dvhu1TjAXDXENjWngIbHf/Wl4t+w52ox4VXyEytjcz9gUViIqb
         qEycOWol9+7vyyChs71bQd/yRFILRMZQHQsSsDAVPwxiWcjk4gSa6RYv7lg9398kyoxY
         77N6deu+gAzckQjBZ5BCtM33BbdJG+0hHqI/8=
X-Forwarded-Encrypted: i=1; AL+hErHSzUSPEn/mnbxjJDgoGCLLvDYmXhOjA0YitNLDWQvQxt+6A5kb41RjRDLtMeHeuQwtuyQO20dB/hHT09Q=@vger.kernel.org
X-Received: by 2002:a05:622a:30d:b0:53e:35dc:9be6 with SMTP id d75a77b69052e-55e7da85bf9mr57654061cf.62.1796848480796;
        Wed, 09 Dec 2026 12:34:40 -0800 (PST)
X-Received: by 2002:a05:622a:30d:b0:53e:35dc:9be6 with SMTP id d75a77b69052e-55e7da85bf9mr57653571cf.62.1796848480248;
        Wed, 09 Dec 2026 12:34:40 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:39 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	pabeni@redhat.com,
	razor@blackwall.org,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	devicetree@vger.kernel.org,
	fw@strlen.de,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v3 5/8] net: bridge: allow RCU readers of the port STP state
Date: Wed,  9 Dec 2026 12:34:08 -0800
Message-ID: <20261209203411.1103378-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The FA flowtable worker inspects bridge port state under RCU rather than
RTNL. Prepare the bridge accessor before introducing that caller.

Use br_port_get_rtnl_rcu() to accept either lock, read the state with
READ_ONCE(), and pair that read with WRITE_ONCE() in br_set_state().
Keep existing RTNL callers working and avoid taking RTNL from the
asynchronous flowtable offload worker.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v3:
  - Split the RCU STP accessor preparation out of v2 patch 3 and place it
    before its FA caller. Pair READ_ONCE() with WRITE_ONCE() in
    br_set_state(), as requested by Nikolay Aleksandrov.

 net/bridge/br_stp.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/net/bridge/br_stp.c b/net/bridge/br_stp.c
index c7e7e924f1557..e704d74e4f2b0 100644
--- a/net/bridge/br_stp.c
+++ b/net/bridge/br_stp.c
@@ -42,7 +42,7 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	if (test_bit(BR_MRP_AWARE_BIT, &p->flags))
 		return;
 
-	p->state = state;
+	WRITE_ONCE(p->state, state);
 	if (br_opt_get(p->br, BROPT_MST_ENABLED)) {
 		err = br_mst_set_state(p, 0, state, NULL);
 		if (err)
@@ -70,17 +70,16 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	}
 }
 
+/* Caller holds RTNL or RCU. */
 u8 br_port_get_stp_state(const struct net_device *dev)
 {
 	struct net_bridge_port *p;
 
-	ASSERT_RTNL();
-
-	p = br_port_get_rtnl(dev);
+	p = br_port_get_rtnl_rcu(dev);
 	if (!p)
 		return BR_STATE_DISABLED;
 
-	return p->state;
+	return READ_ONCE(p->state);
 }
 EXPORT_SYMBOL_GPL(br_port_get_stp_state);
 
