Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882749;
	b=0EkDd2YdMKnslEW31RoAxI54s4g/jm+TBRQT6BXKDTHsNYcFo+I2prr7/CJ8GWDQIGPT
	 PNFcZhRLHy/0FBAtEd1XHJnjReY2WovDnrFGjlliPlks/hVaXkC4fGhZ/IwOXZYtXkBSE
	 ak3Nzbbu+azupEZC5sFslSbSO+xlDtgjAo3Ijc+cunfLEmga5OHWGyI7X+V+70ap33VEh
	 xWdOAqTjeQHxI+qy+3U9fi5mcV5t+n2ma4MJ/vnHRISQFdI/FViLCmGIi9WxohD+/1OFS
	 gIa8A7BPk6wwcyGvYYGmd795jgoLu90dRk5cVOsH9BrwGuis+rrfikF6i8G47uD/SfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MNCkRNj9zJdlM/rfuBY3DzuVVAEqeKOS2+foU/sMds0=;
	b=JAv/IYYZPjHSnJuCDSrvE6SAisKmQZqmutoQnbOqjpzWmE6dysaZnIpYrAKHYWP7B9ii
	 GsUaS0xWbjh3lxOikf5PKrA+lQFQnNRtrcD5VhdXY0YDdZeshcQH81SdZSMzzcgGcwWLK
	 jekR1J0kneMOJn4XGnHHuFWLaRqZ5JcIH8W38j9eoJgsNFFASPw6hDfq55u61yQ30l0gL
	 jpNcuie7CaYlx0Yt64J/65QzW/BqlyzvV5blNLr9a4EdY/cxukAy5LmcsOBNsVEznnoS8
	 SrP9do4+biFRhIScJ9SfjYNi1ttLPV9fMdLjGMweEXgbUVh0aqccPlu4xIvtRE3uWww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqXbIMlE;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96E3606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B96E3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqXbIMlE
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f743644693so794355ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882748; x=1798487548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNCkRNj9zJdlM/rfuBY3DzuVVAEqeKOS2+foU/sMds0=;
        b=ZqXbIMlE+lwmLxu1xgI0+aE9xcX2J7AOdOMcRIIPq8tKadcjV89WX9JhvUCV375ZtL
         QRXHBFfGTBkpcoVYL1Fkfutk2A+n2W50f+DmhGDbjIRzlbg/m3pVG9HbvUfWzViBfvP1
         o60J2wfIXfaTGFhLsVl7eqix0mpcUA80atqak0LFILLOXZQqs7V3KZM7b6R9TlnzXg+F
         usTE5kz8iI1psCejH64R2s3JeGUbpj98Pm6xYX0g6o1K4+AaWTXYT1wsG4RljDlRBS0D
         xK4WtGqF39gwyOSSADfXYq9Oe/pbHfO4sl1g/Zo7C5NDy32b2OKOQtr6wptr0dJ0elmM
         7Q1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882748; x=1798487548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNCkRNj9zJdlM/rfuBY3DzuVVAEqeKOS2+foU/sMds0=;
        b=RqqMRU2s1LS1y3478f4h1FieVXFdVTgi9Wzfdh/PhADgTclsMqHQKg7QkAsoRlPl/1
         S22FKcLAeDF2CFvKpyU1HeNSg0w8V9jy44DyGUoiiWPMdWL9+cU8MTrauHMCC6dlcJVr
         RtWRcxyiHqxZ40kyeDavLKlQ7R7ZDzX4ADNjTUYKAgR1XW40PdpNiv3VreEnmtJbDFzH
         HGeWciElTzf9D2bqabv6M+ocuWNjUsxU/905Oti2S/CmAEnmh/yVzp29cLCHnCAm08sW
         oAS7St4sTMzNYyp1ZyldWKZuLOtI+vt11ns+29jsqpvVeTA1He5UsD/tHxQKivOPZjIU
         MVow==
X-Forwarded-Encrypted: i=1; AL+hErG9CsjvYQRB29/exx8A1VbGSnEEAEvldPNvXgS465TXzHaz1+veyfy3ip2acuN4utie61fV5xGO8bmJU2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFifQOzLTtzYrAczeUqL+kKyxXfc6qAGFN/SYeKvWrZS3AhnmUj
	wpu78g1L9ygYs7HsQrPu77krgeizbZQnO6EWUUhp1Lndsf4iXs1Sbdss
X-Gm-Gg: AZFdTZcXci2oZga6ES3jv1It9iZjWOtB4byFMGNMlkOtt1UWTkp5TzEMbN0PdzfPLUl
	NBurZguANz3xdmQLtxbLjI4BL4elp6rxhvcx1gzoMoy2eRZw7C71TVMSrcYtoeMNsAcXlglk/19
	UjrCSdij8tFiq85xqM3f7Vi2G0gq05ecEVi5UNzf3k/zxOn9IAc823lT1KQ07EBVq730Orn9Rsq
	CsDO3aqyK+kC5cPXTjF9ijcxYqSatNpPQ24u8aKJZPSTYtOvP+fAoAB49JFtsK9wlktz9ACVROV
	IzRIr4pTmFCThbM51EYCjM3OlbTbkdZyIqnw9/fH13Ul7b2z1PFVGyxruKjnjogVR/euEhHI0Ba
	o7we7PRTtiHzYQ5FAwMkxOwH44tW9be4CJi8Qt/tiNm9S20qPRJ0LulgNBsT1Rh31LeSyKVfnYd
	OaIfp1BlslsdM608hS8Xr9M1r3h51++xbAQ83t+OGRfZDIn8FDOYgw0iElMtUaJugzh8XHqokWd
	Pu7GkXfjhX6LjjP8mI673f0jQX+YlikariueHJdLPOrg2H9XRxKpzKq/HlCzXbGfEC33XIkSw8r
	h/SV1R/coEIIiKu9B1bCY4WlEH8gNeZYELSlAFgKzOFAAMRC7GWg8SQ=
X-Received: by 2002:a17:90b:1d49:b0:3bb:9904:9a5a with SMTP id 98e67ed59e1d1-3bb99049c70mr1945663a91.4.1797882748062;
        Mon, 21 Dec 2026 11:52:28 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:27 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC 02/10] powernv/memtrace: Fix cleanup order in memtrace_free_regions()
Date: Tue, 22 Dec 2026 01:21:12 +0530
Message-Id: <b5d13507234f6756299a4b9fc309f9a518933ac4.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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

The debugfs "trace" file only makes sense as long as it fully
represents trace memory which the user can read. So when the trace
memory is torn down, the "trace" file should be removed first, before
we unmap the io mapping and give the memory back to the kernel.

memtrace_free_regions() does it the other way round. It removes the
file last and only if the memory could be given back. If that fails,
the file is left behind without its io mapping and reading it can
dereference a NULL pointer.

Fix this by removing the debugfs files first.

Fixes: d3da701d3308 ("powerpc/powernv: Allow memory that has been hot-removed to be hot-added")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/powernv/memtrace.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/memtrace.c b/arch/powerpc/platforms/powernv/memtrace.c
index 18fd3f03114e..49413d1d7801 100644
--- a/arch/powerpc/platforms/powernv/memtrace.c
+++ b/arch/powerpc/platforms/powernv/memtrace.c
@@ -235,10 +235,14 @@ static int memtrace_free_regions(void)
 		if (ent->nid == NUMA_NO_NODE)
 			continue;
 
+		/* Remove the debugfs files first, they need the io mapping */
+		debugfs_remove_recursive(ent->dir);
+		ent->dir = NULL;
+
 		/* Remove from io mappings */
 		if (ent->mem) {
 			iounmap(ent->mem);
-			ent->mem = 0;
+			ent->mem = NULL;
 		}
 
 		if (memtrace_free(ent->nid, ent->start, ent->size)) {
@@ -248,11 +252,7 @@ static int memtrace_free_regions(void)
 			continue;
 		}
 
-		/*
-		 * Memory was freed successfully so clean up references to it
-		 * so on reentry we can tell that this chunk was freed.
-		 */
-		debugfs_remove_recursive(ent->dir);
+		/* Mark the chunk as freed so that a retry skips it */
 		pr_info("Freed trace memory back on node %d\n", ent->nid);
 		ent->size = ent->start = ent->nid = NUMA_NO_NODE;
 	}
-- 
2.39.5

