Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109126;
	b=Z5tlOQ7xFjE4J24RyJCT2I98iH3Ii0vUTxcZg3qTRtGydyUb9dwh/FvRFpqRPf3IiUaR
	 PKofpoaIo4FW5Ke3s9zykJTUr0zfDQVRTsO+ZGCyFqXkY+S9jIPLcNA8x4MWg58+WqHY6
	 DhlozFdtncK0wQDwKQR4ILfzrwzouWeyCgziqfP/JEkkQ4utv8eYfp7EKZOz69NMVxemJ
	 R4PXPJcv7xX8JfFDagwgneiIFhmGT/OvFDTtMRTHsvPjXPuhT5SJcTFTzsK3aa2T39fCm
	 UMxkBdGVu2TDAhGErHUmIyJgY41O0MbwZYBslAEsbxpra3ONYiLZSN/rBOzc8SQfK/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9+XmlqVDuFE9RdSMVoYh+H9tkNMkfzXPEeR2n1TlKos=;
	b=5sUwozevho8nGE9+tH3zGkyYr80+fES9HylnizAz9qA3etOFLe1QK95KTEd2a4oXL1+G
	 EBVAvUijhocGWcdXdMmp2idK6SsvAtF5QV33R6+5fmDbb0u3giPOynnOrw9wce3ONQUQW
	 nfm4xWoMTBfMUUSIDhlnn6ETrUu+z28etreq/+tbQlEiI0y0GbKSPkX4Cl7oHp2vEgWpJ
	 9YjzEWw/IVDgNo1Gfp66iGamb/0zKflgBHtOnHlyjMCRsc88R6ksPEfFpcZFRABlOS3Kl
	 E4mI+RpdoYAjP+Mqr+x7gNJepylmR9yGaBwRtX0sKaTtVeDhOtbgwrDAAInN3rfryiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bk4Gu0of;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB5D606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB5D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bk4Gu0of
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1941538c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109125; x=1798713925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9+XmlqVDuFE9RdSMVoYh+H9tkNMkfzXPEeR2n1TlKos=;
        b=bk4Gu0ofhroIppVZEfxSe+BT0r5/CRZ+8gS1YY6pBprdmLzwJWJqkWzu3KJ5tWKNfP
         bmqTWiECn7yLdTk+zzZDxYTHoLB4BeJbyDPLUuPh0gF5+p7VjdBIg46uFbxJqZOPMrt3
         ud/5XoSQAzN2DgYg89eCSzykGz/Nc+uYO3+uWN4XUeCu8uufelR8qlNI6ZLB4kt9iATa
         s657eVIzEeJ7SuSHGMp+PB6pEepTwOyXFgtKRDgIeVLn/mxieNashjgwhmRZAY+ddjOL
         eFeD88Rl/XPdEj8lWY8Md4HDdGzW5YWrv75B5bHW52ok+Gmc94plD5SGq4guuUU6julK
         O8vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109125; x=1798713925;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9+XmlqVDuFE9RdSMVoYh+H9tkNMkfzXPEeR2n1TlKos=;
        b=pqTZNoQoLhfJd6l4v4xfl6xHzK7RhkE+DxQlKd58pOvj1F9FUiVEVCMQHBZllFLOy+
         fyxGdO9cg8HLy8r0hHHfwKca2ofzZcq7CsBHH+XBsMksSSv6InWedNUs53NjpOQJV6v9
         YvEE1k1zfIkk1DOfx8iSs7sMBzfWtjEe/2DQOR9bhV6RUIJtPFPgsYON6AtHpxQC5Iz2
         Sl0T0BRzGUmUk7L9eAEjLKt7siBFL4BwePF8ns7aSaTECZWScA6xoD3XCmL4sifr8KnP
         L1tC31vuJVUEiQPmjDzT3iDY/jgD6w0Bz5+bF0wDJJn0753QwMZgTzrjhu75em8q3yVc
         hGwQ==
X-Forwarded-Encrypted: i=1; AL+hErEslTGL0t7rIREqli7cD18x3P/nKNHSZbIoyGS8JgA37OvNTUK8hYYtF+MMGSCpSUu0RfgPk/tDmunRhl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2N52uS/2Jfd+RsU8ks9oSvZPtlLDDCJ7EBSFDjwaIEHfMY3g/
	tMmHXekr9zRuzSbCeIx2JIoSIWIaGz3McGQrmoBBBtEW20BkSo+mOBE=
X-Gm-Gg: AZFdTZdLCjl1/Ih9ZIdKNsDTWYxXSA5Xbi0h2Hxn8wO8dl8qHolLTjOpUVc8bLfX8uD
	9i8YhogU/YpD9YtenV8wROFBL7LZnVf3XsD33PI/J07jBNGvNdwmqHOAok7jCR1X9DzjB6BM7aV
	JmUiXdk7cEKo5TI63Rh97w7UsslWsB5eJBiGdlIOu/pT86euhJMPN6ZYF/HFYKlfNKyO+r9d4fW
	5Lfn/ch7bkFIV4vRWBV0glUdPZ/YQ9QkHyejIyt1fRpVlgyDBOKKL3cx1rpQOWy/yAIo+KGEll7
	vd80A1MmtRysKpZWPQtv8981iuLRiZxe90NxXFa43OTJg1xh4hQ5lNjMpYKAC97CNWfOwicbt6X
	DgXRWkcAdioL8SzPwOX5g5V9sIg6DVQm3NUTqKuMxYusudngZH8rSKgTgUG31y00mF85fk1f4e1
	BPQIZUslXFRcXRcpi5L5zNUWrssfSJH8hE9cKU+STQ80XAupnvY3WR81+UPhCLfvDACYpJlw3S/
	euvMwbONBI65ypEDXabbXVBju9TZ6WnAZQVPwmICdXXH7eCJC7c+pj7r9wHQY5rgbmmKhmqM//m
	K6StwG4tJO9AUvwLYmOgpDNB2EgwVBXS2ZLcNIA22wNaOtsBg735WkBVVYRQGzTQTnUrRdve/zk
	1IPSQdEMSYDAP
X-Received: by 2002:a05:7022:283:10b0:1b6:1e04:6f2 with SMTP id a92af1059eb24-1c9b383220cmr8164343c88.3.1798109124969;
        Thu, 24 Dec 2026 02:45:24 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm50037500c88.5.2026.12.24.02.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:45:24 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	netdev@vger.kernel.org
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] xfrm: interface: make the skb head writable before transforming
Date: Thu, 24 Dec 2026 19:45:19 +0900
Message-ID: <20261224104519.868666-1-malhyuk97@gmail.com>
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

xfrmi_xmit() hands the skb to the transform, which rewrites and can move
the network header. When the skb is a clone (for example a tc mirred
redirect into the xfrm interface) its head is shared, so the rewrite
writes into memory another reference owns. Cow the head before the
transform, matching commit a45dbf182137 ("ipvlan: make outbound skb
headers writable").

Reproduced on v6.12.123 with KASAN by redirecting a cloned frame into an
xfrm interface with a transport-mode SA behind a delaying qdisc; KASAN
reports an out-of-bounds write on the output path. Reachable without
privilege on kernels with unprivileged user namespaces, admin only
otherwise. I only observed a crash.
Fixes: f203b76d7809 ("xfrm: Add virtual xfrm interfaces")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 net/xfrm/xfrm_interface_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 52c0dc28ea749..92edf890abbbd 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -587,6 +587,9 @@ static netdev_tx_t xfrmi_xmit(struct sk_buff *skb, struct net_device *dev)
 
 	fl.flowi_oif = xi->p.link;
 
+	if (skb_cow_head(skb, 0))
+		goto tx_err;
+
 	ret = xfrmi_xmit2(skb, dev, &fl);
 	if (ret < 0)
 		goto tx_err;
-- 
2.43.0

