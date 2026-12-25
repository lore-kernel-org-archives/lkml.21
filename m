Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194748;
	b=fkZCAT+rSBb5XpIPVtncZx/Dqycp9gpO8Uix5iGKB9wsaTfauBwHThCYJ7DQszaHbPVz
	 45NScOez8EoXzJBRRprPqx7vlgr41haH+IobYB4VjEDpEJbFrBXqe2TA1MQnHU7VpQpj4
	 FMHuOqL2KJekc4YW+lMy3BGMM7eTU5knAzbopLLNWynD1mDXJjy1f84GOgOEzxQOfqTCd
	 NWZ/3jq/1m7q279VCBjyuVfj/906qm39jnyBIKHOzQrTp78lGSR02sIJCwFtIyU8IleB0
	 c5CJ3WrvBhimvard6TmupcBRYmqx0U+UGjpKy8GHPZId9R9ASwOjsnZhAM4FumCvqCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BgjbPGHD4mTZfD/5SlOPTFsgU9WGU6WpMueFiXiF4E0=;
	b=yWy7s3bVB/Bm9NN9c0c8p1zek+sp3Lnpyui+tfZwOS252Z/hx5+3VMA+bAVnsfkpKFbT
	 NItEYfd9rpB5biTid6p7tNLNzE//6s/cnR+yFfjWOictOixIJeByQ4yaDqqkj/eG/r2rd
	 6IvM22w2nGvpuNEhJl53K3PbcVA68/dfl2hR3ogazbtwH1yikdmNLMaSWSr0vWQXj4//1
	 E5d6z2bsyTLl7Z6U/YZ5pa1195b5NJDXS4amH762/QJNng+ToP/pqasmTK4k/7bYmLYMC
	 gixFuqbxXEwniePOzlNceVO6PBrx8RHozKSnHVtLh0wIWe10zAUk3FSiaSNJ+w6Yrjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+GR7w72;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787E2606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 787E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+GR7w72
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1c00498b961so1939283c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798194747; x=1798799547; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgjbPGHD4mTZfD/5SlOPTFsgU9WGU6WpMueFiXiF4E0=;
        b=m+GR7w72vPSgVPfVTZ3he7iOadtOqYlg5O/Lkx1214nMTvbKKOOs23etFQdFOb7HN9
         a8DgwtLb06ttFglBtaiZI6pdyK/baakKfem6/3kAfB2tzaaVT2a6/M/2KPUQZ8d4tplM
         d1HhGB/rD5QsPOLBvEf7LnVlRL4UHgHqvGtrlyzCbAQpA0CeQEG77iUObrGtdr9fUYMR
         7E0QgMSDVGCXBVyGcvRIfwPO6mwrL5+lBbcunlYJGinCczTcZnoJZRy5dWVygroRxwai
         3dnamSoaHUAfk1mDXtMqzAuZi4iaSLWRSk41EOfowtrQ/hWCxbqxzP9qu958qr2QwMI6
         G2vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194747; x=1798799547;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BgjbPGHD4mTZfD/5SlOPTFsgU9WGU6WpMueFiXiF4E0=;
        b=TFtGxy0HfO94yzDuV9tl/bjJknzAtprbABLwdxQFP+mW1Vj1SDViARD3LlO5/5B2au
         goIu04a9xGAGp6L9lSyIpkDDhP/SiN+YAbVxz+k2Ms32uRxxSp32E+XIsXJxMe+za0rv
         ewwQl9JmhxBpVDedetDd12MOpJOEB4iguxLariuS+clff8pCDQ+lXxMEZ0fHNLmQmcQr
         jGHXl0ikZaYves5i4JNpZP83Q3ED0xod14cOgW1hiBBA1UnvC1evgewermM1AIGQhsVC
         ujEvbJSaxikc3yHGnD7Dkghb+5xcC51+8H/7bKMiXoDiS0vDgJUri2UnbOQ9IoSdFyA2
         LghQ==
X-Forwarded-Encrypted: i=1; AL+hErEyzzC48JRKwojziuQVTs+TFxHvLZEs5vO/B4iVIfKzeFQ+qnb7EPUU2xctQQVKVBpL046RR112JeOPN/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGetPBVzFeXnyh6EtWnKa04I9DqMiUoAZlER8+u6B9gkzasJ3bX
	6pn5TDEz85pbmn6Te1OpoJzs3Fr1YsYj9G3Gu9gUAoZXCvWZFEnmQwVo
X-Gm-Gg: AZFdTZdwFB9y5133ZbeKCtKQ6oA/Y7vXsGNpr1Kn721ad/55NyTAGlgRSvzDIbSUnjV
	MfZqtbCpTWNSulKzYPAN1xYekP2oausiY/xB5CB+ORsxZ9g2eeiGTP5rT/UXkb9AeFXl3B7tBUy
	FoVQrqOicwyaMmzy7FlhLanMtc3+wIHtLbtr5nJe0li5vvtZNRSmUk7wO2H7lzTi2NY3fJdUP89
	YQTVhzxtNftuYlAW63dtxZGYDgT2dWaB+0ecVdTil+CcVzzUf72KSJvdJGLgcR8MAf/t5lCV8gw
	mmMisayCdtQNlF8k1rRg0/9qtVzUvmW14lqSjPrI/cI4DjVUgwPpFTY+xVvsU8cMn0PJMRcmQhZ
	DxfAdM+52sTd78GgzVCKrfLmzX79useufMr0X+I4hs4qD+4uLjjJaZj1aOEl1S7Jve/KDwYqXXj
	g7b3Fj8bEiM7A+DywZzX1gPnU1JCVMIyIxnTGG4NoPqrqzSUwga3b43yvIG+Jf6D8tvYGItHCfo
	2Xiw/MHSb5QQJDT4nrNVXNW7sx+RYWdmy5eu7t6otkgxgGphNb2/s7hWtSIhtjJJ/81cMSQ0JDw
	Y+tk2Q43GiM0Hc9/WoXCR8sfqzoCHsozNzPyFNslisWkSN7lI1UAg0XqWky45ns9Ub2eiIysqFa
	140Y0Eg7yT8vu5UEWVM6iKkIq8zzRZiv1WbNHN8M9Tl1BVruO5bgiGxJxIDo=
X-Received: by 2002:a05:7300:d0c:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38b181e7711mr16714157eec.4.1798194747381;
        Fri, 25 Dec 2026 02:32:27 -0800 (PST)
Received: from tmpuft6zc73.eml (209-87-93-164.client.dsl.net. [209.87.93.164])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm22938200eec.28.2026.12.25.02.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:32:26 -0800 (PST)
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Florian Fainelli <f.fainelli@gmail.com>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Luke Howard <lukeh@padl.com>
Subject: [PATCH net-next v5] net: dsa: mv88e6xxx: size ATU snapshot buffer and
 region by num_macs
Date: Fri, 25 Dec 2026 18:32:19 +0800
Message-ID: <179819473969.28596.9228144768098135270@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: Luke Howard <lukeh@padl.com>

The ATU devlink region and its snapshot buffer are both sized by the
number of forwarding databases, but the ATU can hold up to
mv88e6xxx_num_macs() entries (which is 8192 on the 6352 series).

Fixes: bfb255428966 ("net: dsa: mv88e6xxx: Add devlink regions")
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Luke Howard <lukeh@padl.com>
Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>
---
v5: resend; no code change.  v4 was submitted through the Gmail API,
    which re-wrapped plain-text bodies at 80 columns on delivery, so
    the copy patchwork stored has the diff lines split.  This revision
    is submitted over SMTP, which preserves the body; sorry for the
    noise.

v4: resend; no code change.  The copy that reached patchwork was
    line-wrapped at 80 columns: long diff lines were split and the
    blank context lines lost their leading space, so it could not
    apply.  Following Andrew's suggestion I sent this revision to
    myself, fetched the delivered copy and ran git apply; it is clean
    against the current net-next devlink.c.  The body is now
    base64-encoded, which survives the round trip byte for byte.

v3: regenerated so the patch survives mail transport intact (the v2 copy
    arrived with the leading space stripped from blank context lines, which
    is why it did not apply). The base blob is still 124f986 and the change
    is byte-identical to v2; there is no code change in this revision.
    Added the discovery/testing information requested by the patchwork bot.

v2: repost of patch 16/17 of the July 2026 series

    https://lists.openwall.net/netdev/2026/07/03/134

    Rebased; no functional change. Reposted with the original author's
    permission.

On discovery and testing (requested by netdev-bot):

 - How found: manual code inspection of the mv88e6xxx devlink region code
   while reviewing the July 2026 series. The fix was written by Luke
   Howard; I helped with the rebase and repost.
 - Triggered: no. I do not have mv88e6xxx hardware to test with, so this is
   a code-level fix. The mismatch is static: the region is created with
   num_databases * sizeof(entry) bytes and the snapshot buffer is allocated
   with the same count, while an ATU database can hold num_macs() entries,
   so a region access beyond the FDB count walks past the allocation.
 - No stack traces or kernel messages to include.

 drivers/net/dsa/mv88e6xxx/devlink.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/mv88e6xxx/devlink.c b/drivers/net/dsa/mv88e6xxx/devlink.c
index 124f986..add1811 100644
--- a/drivers/net/dsa/mv88e6xxx/devlink.c
+++ b/drivers/net/dsa/mv88e6xxx/devlink.c
@@ -380,7 +380,7 @@ static int mv88e6xxx_region_atu_snapshot(struct devlink *dl,
 	int fid = -1, err = 0, count = 0;
 
 	table = kzalloc_objs(struct mv88e6xxx_devlink_atu_entry,
-			     mv88e6xxx_num_databases(chip));
+			     mv88e6xxx_num_macs(chip));
 	if (!table)
 		return -ENOMEM;
 
@@ -776,7 +776,7 @@ int mv88e6xxx_setup_devlink_regions_global(struct dsa_switch *ds)
 
 		switch (i) {
 		case MV88E6XXX_REGION_ATU:
-			size = mv88e6xxx_num_databases(chip) *
+			size = mv88e6xxx_num_macs(chip) *
 				sizeof(struct mv88e6xxx_devlink_atu_entry);
 			break;
 		case MV88E6XXX_REGION_VTU:
