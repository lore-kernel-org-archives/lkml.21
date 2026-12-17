Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498350;
	b=zPjEqPEfbHa65v5s2Ktlj0jzbcSjYOG/vzqb7ffxcbMr/teYt/U8j1N2dzmFG0AGjocO
	 P5l79UeM2uzLTiNG1yRfuta2Qu0KGBbWzgN75mMLu/oQiISZSo6+JadIDdtt7EVtzoJkW
	 FTXgdVUv4Qy1ZIEKnXMxbJ5zFOOYUHdF8O1qb83g+WfeqxgjgSs9MKvQx8kUWSgcf385X
	 Moy/73z8xa7IIXZpdSI08tJpEmnuDMCxHIaoNdaf8Cm/E/EjqGctWoKcFX5o+/acQhrmN
	 n33Z+TkKVNg609j7qnbzEAfVrSYROaoaafhHHPvBM6lvcL+ejppUgaeBBbvhpjCStFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=irzx0UIdvnHU2XPf3oH0znZuncs08koUo1p7FGoZBsw=;
	b=O7fOb2lew4dediK3GCX7aMaHYW8yNmPsXfkLwReG/B0wgj86l6APxObr58OhIo+XgGCZ
	 /FKgyQq2Jrjbow9BeDdyNdE6eLhdlVsjRy8eewS39H/WRJ1sP7OI0CsXS1mqqp8m83aeB
	 f5i04uY9EOZkFO/IKwglj8kvJneSeVLAv5tFdCQLSsmPqFZcCpKcrgI3P0W9h3LxVpqzX
	 xXiqkenFvXjq3iNydqKXlTZeOLxKdxAwl3aHx90Bj30WCz+TMBRuOyPACV5bj4h16IK6c
	 lLlfoSnBJ8CFOw4RJR9fyD5k4wA3cwrRn819yyIiNjJ06kZyUX4wXoE8DQis+l52FBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3vhwh8j;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6902C606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6902C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3vhwh8j
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso705880eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498348; x=1798103148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=irzx0UIdvnHU2XPf3oH0znZuncs08koUo1p7FGoZBsw=;
        b=m3vhwh8jN0AD7NVplaG/9swMMCIlZHG7aM+qFJ9VJY76k9s35ixFJ23XWegwKtpLnX
         r6OThmRKOoAdlzzOAUftTlOnd4Dhyh0A+ftgwVdXOJ9vdRQ+572JwgM8QqBZtihTLErq
         qHh25HJKah61nrXlSkOX/ZMR+Q5L8SylPreZmhBqMQR/E4OyugbNUJYLHBS0h87G37Qn
         f6QKpBYPL1qBnayMsCXf7xuZ/WwSrsqWq1k8YbjcFRkr+RIctYoE8xxmBTDqu7ulsFAH
         3HDtJIvU8CwwtBK2V/Wcc3jMYBPSTlX7G3rGYnp/dWhqBRAYMUZUPcuOcWNiU7/tkWNg
         1ETg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498348; x=1798103148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=irzx0UIdvnHU2XPf3oH0znZuncs08koUo1p7FGoZBsw=;
        b=06Ziz+zNDNsli9jJKASu0KEBrkLuLKbJ8yqqzgu8ITAPOZCHjA6RQXieC1t9mVI16o
         HyRDVVhIBnUElV+3vzjK9IRGxrxOM1YH+nKigMG8Jg7HaQ51QPscVUPdBUtNRbb9Rc/W
         LBp+1ZQvVzpuWrxulTIRSyuJ+60OvhNY7NHiVXmR/C0tc9FWw5aWsat6DhfyC8VUj/sX
         0ll+clipAVG77VuT8rzM9q9/TG1MD15uLiOj5lyS2586r/4SDq9gen7GRcMyk0G8381I
         T9HnH9gGbX47bvEfEtkzJaQpAlsrihoDBp7bpZT5G7ysCXwQSKvaIRZTVnHII9Df5RbR
         70qQ==
X-Forwarded-Encrypted: i=1; AL+hErHRXQYoCRQANM2LhsCgzCwBPWVDc7NWmolf8eI86yXsUMDLeFun0UoqB+/A6eDzlznsZknS3GElvC6iq+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtY+oAtREv0aNDI6sFbm3CkdesObjwyBDUw1qKQp6GT873RvQ/
	FAH8Ilz33g8ehBycFvZQKoiTFSlC5IEJXHfBB8Wit+Tnh8NZp74TeG4G
X-Gm-Gg: AZFdTZfiXyadr+t8ihrFE9DL7/sWkqMuUv83K1N2upaaL5Qco4UUptt4bidkkQ1QQTz
	luJ1o/bCKPvpAwN+epFTf2VdfxTXpWsoVAsr4/Gk7Ed8AHybDVKPy8YFGNmFtaPG9W/oblT0X1T
	eHIHo/812wADmuiwMOKrxPDImFzDIuwJcXW+LHZAS+K07OfnQh5HBDfYbRAndJvaA8Fx/9vMT8h
	Cj63tzoqc7Q3UnVLMS7+9PpPRJ6sEd4+Nh1w/0av3O7JHkoVjjH0JCU04xg4qS9iIN8V2GMmSpC
	td7y+0pCbYNuHdFtoDBjAJ6QJCuEVIHQNpSNaSb620BhMcnaMRLEILExJEh5x3vJu7c2oWPy0fv
	UJlXlhzx/GMRkzzP2/Xt/6mPB1skewQ0ydN7/U+fwNgWVdga4SKWqF91bUS1Sfc4Y+FydBE+kH9
	DDti02qElIVl7ojtxZ/7GhOl96uB9Vb9KbFF8dp7LFHQmeuRioZi5Cy/u6o/c/O1RkENTWeFptj
	VY/FBAsrzPIS4jbTPIfKk+ldDY395YGvWDbH6VJr/D4cLjS8inDjVNSmGwWzgn6vDbYgH4INWlV
	whiZcnTYrjHKVwgMPwN82dO7iQrCW2Q7ELRjbzMwZG0HhGiWL/aGv3aY9xEZAkCp875n58HNOko
	TzQ==
X-Received: by 2002:a05:7300:72c6:b0:377:678:2309 with SMTP id 5a478bee46e88-38a725c88b5mr1603464eec.15.1797498348421;
        Thu, 17 Dec 2026 01:05:48 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm6399718eec.23.2026.12.17.01.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:05:47 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Norbert Szetei <norbert@doyensec.com>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] ppp: serialize SIOCGPPPCSTATS with compressor changes
Date: Thu, 17 Dec 2026 09:05:27 +0000
Message-ID: <20261217090528.3993062-2-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217090528.3993062-1-zhangjiayi1014@gmail.com>
References: <20261217090528.3993062-1-zhangjiayi1014@gmail.com>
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

SIOCGPPPCSTATS reads the compressor statistics through ppp->xcomp and
ppp->xc_state, and through ppp->rcomp and ppp->rc_state for the
receive side. It holds only RTNL. PPPIOCSCOMPRESS and ppp_ccp_closed()
change these pointers and free the old state without RTNL, so both can
run at the same time.

This has two results. The stats ioctl can read a state that has just
been freed. It can also read the old ppp->xcomp before the change and
the new ppp->xc_state after it, and then call the stats function of one
compressor on the state of another. KASAN shows the second case, with
the Deflate stats function reading a BSD-Compress state:

  BUG: KASAN: slab-out-of-bounds in z_comp_stats+0x26/0x30
  Read of size 40 at addr ff11000026e292f8 by task racetest/4998
  Call Trace:
   z_comp_stats+0x26/0x30 drivers/net/ppp/ppp_deflate.c:269
   ppp_net_siocdevprivate+0x1ca/0x870 drivers/net/ppp/ppp_generic.c:1513
   dev_siocdevprivate net/core/dev_ioctl.c:505 [inline]
   dev_ifsioc+0xb6b/0x1330 net/core/dev_ioctl.c:619
   dev_ioctl+0x84c/0x1150 net/core/dev_ioctl.c:837
   sock_ioctl+0x75f/0x7f0 net/socket.c:1374
  Allocated by task 4997:
   bsd_alloc+0x1e1/0x470 drivers/net/ppp/bsd_comp.c:398
   ppp_set_compress+0x3d1/0x740 drivers/net/ppp/ppp_generic.c:3163
   ppp_ioctl+0x161f/0x1c00 drivers/net/ppp/ppp_generic.c:849

Norbert Szetei reported the use-after-free in June, with a patch that
takes ppp_lock() in the stats path [1]. Paolo Abeni did not want
statistics to block the transmit and receive paths, and suggested RCU
[2].

RCU does not fit this pair of pointers well. Both would have to move
into a new structure, and comp_free() and module_put() would have to
wait for a grace period.

ppp_mutex cannot be used either. The stats ioctl already holds RTNL,
and ppp_create_interface() takes ppp_mutex before RTNL.

Add a separate mutex. The stats ioctl takes it, and so do the two
places that replace or free the compressor state. The transmit and
receive paths do not take it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Norbert Szetei <norbert@doyensec.com>
Link: https://lore.kernel.org/all/CF6F0CC7-C448-406B-8E24-2025AD585D18@doyensec.com/ [1]
Link: https://lore.kernel.org/all/f81d25c6-4b14-4e48-a230-2d41a036a065@redhat.com/ [2]
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Tested in QEMU with syzbot's KASAN config, lockdep enabled, and a small
program: one thread switches the transmit and receive compressors
between Deflate and BSD-Compress with PPPIOCSCOMPRESS, another thread
reads SIOCGPPPCSTATS. A second run also closes CCP through
PPPIOCSFLAGS and keeps creating and closing a second unit.
  without this patch: KASAN report within seconds
  with this patch:    no KASAN or lockdep report in 300 s
                      (196,000 compressor changes, 1.9 million stats
                      reads, 24,000 CCP closes, 1,500 units closed)

The mutex is global, like ppp_mutex, under which PPPIOCSCOMPRESS
already runs. Only SIOCGPPPCSTATS and compressor setup and teardown
take it.

AI tools assisted with the analysis, the code and the changelog.

 drivers/net/ppp/ppp_generic.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index 29847dc4bb45..85115d9d3968 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -304,6 +304,8 @@ static const struct class ppp_class = {
 	.name = "ppp",
 };
 
+static DEFINE_MUTEX(ppp_comp_mutex);
+
 /* per net-namespace data */
 static inline struct ppp_net *ppp_pernet(struct net *net)
 {
@@ -1509,10 +1511,12 @@ ppp_net_siocdevprivate(struct net_device *dev, struct ifreq *ifr,
 
 	case SIOCGPPPCSTATS:
 		memset(&cstats, 0, sizeof(cstats));
+		mutex_lock(&ppp_comp_mutex);
 		if (ppp->xc_state)
 			ppp->xcomp->comp_stat(ppp->xc_state, &cstats.c);
 		if (ppp->rc_state)
 			ppp->rcomp->decomp_stat(ppp->rc_state, &cstats.d);
+		mutex_unlock(&ppp_comp_mutex);
 		if (copy_to_user(addr, &cstats, sizeof(cstats)))
 			break;
 		err = 0;
@@ -3162,6 +3166,7 @@ ppp_set_compress(struct ppp *ppp, struct ppp_option_data *data)
 	if (data->transmit) {
 		state = cp->comp_alloc(ccp_option, data->length);
 		if (state) {
+			mutex_lock(&ppp_comp_mutex);
 			ppp_xmit_lock(ppp);
 			ppp->xstate &= ~SC_COMP_RUN;
 			ocomp = ppp->xcomp;
@@ -3173,6 +3178,7 @@ ppp_set_compress(struct ppp *ppp, struct ppp_option_data *data)
 				ocomp->comp_free(ostate);
 				module_put(ocomp->owner);
 			}
+			mutex_unlock(&ppp_comp_mutex);
 			err = 0;
 		} else
 			module_put(cp->owner);
@@ -3180,6 +3186,7 @@ ppp_set_compress(struct ppp *ppp, struct ppp_option_data *data)
 	} else {
 		state = cp->decomp_alloc(ccp_option, data->length);
 		if (state) {
+			mutex_lock(&ppp_comp_mutex);
 			ppp_recv_lock(ppp);
 			ppp->rstate &= ~SC_DECOMP_RUN;
 			ocomp = ppp->rcomp;
@@ -3191,6 +3198,7 @@ ppp_set_compress(struct ppp *ppp, struct ppp_option_data *data)
 				ocomp->decomp_free(ostate);
 				module_put(ocomp->owner);
 			}
+			mutex_unlock(&ppp_comp_mutex);
 			err = 0;
 		} else
 			module_put(cp->owner);
@@ -3298,6 +3306,7 @@ ppp_ccp_closed(struct ppp *ppp)
 	void *xstate, *rstate;
 	struct compressor *xcomp, *rcomp;
 
+	mutex_lock(&ppp_comp_mutex);
 	ppp_lock(ppp);
 	ppp->flags &= ~(SC_CCP_OPEN | SC_CCP_UP);
 	ppp->xstate = 0;
@@ -3318,6 +3327,7 @@ ppp_ccp_closed(struct ppp *ppp)
 		rcomp->decomp_free(rstate);
 		module_put(rcomp->owner);
 	}
+	mutex_unlock(&ppp_comp_mutex);
 }
 
 /* List of compressors. */
-- 
2.53.0

