Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361376;
	b=oJMS/q6LR55tkvMeKfgPmcQja0Ca5xlqUDoDI5+vNeCJN4ZNu+TFBl5IJv+GX7lPOLBk
	 e2yxBiePHyP3137G9MJGpDLIOo9wv0N02iGTl2F10bVauG2YwfNHLynFGGmB7JC6RUctC
	 RIdsZwLY+zt+h/pJh4zOgka0ynZT2GiaAO4HWqCIN/lcsUC+TQBqvqXSZuKGdzpMtLjq0
	 kOtiF9qfwWDRvXxaYeQI7OIZLns2k5M66v/Cfdad/7jma42dWK6N/fN0/+aE+xJhYmspB
	 KuITjBt/vuOenyUMWfIXLXWzo7HiNeuBXyNDzVqanA4pqbUO30v1/ouLI0Nh/jpKMrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DDz20MpDBfqMbUiywPbReNcL4c1i1k7YJs12J1TQcYs=;
	b=IR7MVbcbGYRGPv7gGzfEa6JKFIFKatnyDHyNT/XCIpmDs7NQmIq5KygrvpVX67FQYDip
	 46diaAfogO4eUpYa5IB6fL0QN/4zf8zIKLwO/cXdOraAhbzdQ7XUTn0fMMpo09i9qi9W5
	 8Od/7pJ6+IJEotiYvUZzr0oI7P+H4hpYV+3xkQLKBgnof7hUqgGeejedaQstnJPwkD7wD
	 2pGnW9voYUk+HeoN7UuKkszRfaJzKZIM8JtovV08DaBYwyhU0nnAS9q9TJBCb3YtUSrUl
	 noMfrN7UR9HRWCALiXx2FgpD/u7waodLxzfmTW4bBkl3f4GINAnXUq1yUB7v1QvZ4mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QdAMzMS/";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4C4606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdAMzMS/
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso708988a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361375; x=1797966175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DDz20MpDBfqMbUiywPbReNcL4c1i1k7YJs12J1TQcYs=;
        b=QdAMzMS/xe3P3NjrQHL8hUyPMpxUjM5GqrG2Iv+bLiQt4BwpzcGstKpi570VflO3lH
         3aWpoo7lEEtnx4it1bkSvS3oZ063j2kqD24ym5KD0rVPmvxgBSqWFrczM0U+7S6BAOk8
         OlnuGza2/SKFLuMY4HV5cVo2DZa2AijOIIc8oiuZuV6rTGn3SCh9Urlm3H+7l5sUJEKC
         l6C4GubM86alyMNOk5n44nLvhOA4jDjjrkIHx+fcuXBYM5YfsSb2jHcrQREMvl33uy1S
         BpFoFv0lsTtiXMyk3m03CQj0bhMPKAgmkimY1ZPjq9/Zm5MHjA0A8HVcgqCeAyvgvPeU
         sfZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361375; x=1797966175;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DDz20MpDBfqMbUiywPbReNcL4c1i1k7YJs12J1TQcYs=;
        b=KrlfPeCK7WJwORQBb2tx4QXHl55quFh03tXRa2ni1oSU8jWrTLNX+x5wIYULh2CkVh
         NNTA8NN3qEEjFzWUvIQWiypjXtxkvPzRUczPiORfM1Vt5Ep537xvJi1Pr+tunMKwr0Nc
         4kL9GBIH30Rw8YBGYag6ai19h6wBHjqKGy/USs3WRwYxpBPn3U1OyC6tpiGtf8SmVOOk
         magaIjW4CLXPLcnb5CTgUSia0Sf5OEDingUTOPHpB05iscrE0tFhigYMsoJ0DJLgkAoD
         QHfkNcR8pZSL9AS1HgQYWrSaUooWdGXGoyJ4QSdhZg6YEw8uNfZ2VCu3cky7yNP7I5xD
         RFhg==
X-Forwarded-Encrypted: i=1; AL+hErHrg3G3XP8571bgPRkfu8dLbz5Nrbs32HdaX782HaoNIGkjNQzBq6ivuaSLMoUmdIti45ebmgxUSv738SY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7AKkX49qR7QtrsTCvw+F5ztkpkpgEYe6vSs5Uf/+cUIG5m4WP
	rgGnVB77BdRtxQI3bk6Xoy+21eTK0obUybMrwioqrh0wZvdlCUlRbZnd
X-Gm-Gg: AZFdTZeKGuzdVddAkyvy1PTUJFFi9zf2nxTLUglCvle2OkBNdQyhL11YXnn0+A1AInk
	UI+a38dbDrJgNlxfL7S3IXRk3IkXi1YP8P7B72Y7mvzkVGYqP0Es/JzNr9xMz4hWKWNjYzoAtqU
	9HzqFqo0H1ke1Om7NPuUS3XFagCej270U5m+/6BaINJ46AS6F21JRs03BbGfFmAFk19fU5Atong
	quA38xU+ZAUA4wIlGueRJ7mB+dJkErxQ1oM4prO6bSu+8W5hLHkApDdPmMedgu6ThfXfrL4zbet
	3ae4Cn4QlFE2XodkvYpL8K6Zbac1eskhCkSC5HQ6q/g3d6wsfHn76s0RFodcbVWDOyyXbWU2PK+
	rs+PD+0JnG942Lcawpqz6dwNb6UjywODu36x/XSnk2opR3z7h6Rk5bd2vVRWgO6Pd+8xWyemvvH
	PUTrcYMcap1eVj0iu+C4CxZ8ffZOdyGSWCi6aP8VS10jtwWCGUUClHkuY3j8ObzQvDEmcoKws2m
	3DeBz7jnMD3dOwm7QuS9Ninl1RwKYMQwwiYaMgm98BcdIS4SlZr563uLZUvdCrQ1eMf8yBo0pn6
	3lpZLyYdAITIBPhOaQBOv3bfXqgvq8LEbdNjFkGtA5L4VBMSW0DUq8iBbjVch16rlN05ONlODlU
	64iKoTSnuzVNc3YLcSflWgPVqAP0=
X-Received: by 2002:a17:90b:5243:b0:3b9:31dd:333f with SMTP id 98e67ed59e1d1-3b9460463b1mr367131a91.28.1797361374930;
        Tue, 15 Dec 2026 11:02:54 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm5599847a91.13.2026.12.15.11.02.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:02:54 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: jiri@resnulli.us,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH iproute2-next v11 0/2] tc: fq_pie: add per-flow class statistics support
Date: Wed, 16 Dec 2026 00:32:41 +0530
Message-Id: <20261215190243.408192-1-hemendranaik@gmail.com>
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

FQ-PIE exposes no per-flow AQM state in userspace today. This series
adds tc support for printing per-flow statistics via
'tc -s class show', matching the kernel fq_pie class ops series.

The corresponding kernel series can be viewed here:
https://lore.kernel.org/netdev/20261215185434.389210-1-hemendranaik@gmail.com/

Both the kernel and iproute2 patches can also be found in GitHub:
- https://github.com/H-N41K/linux-net-next/tree/fq_pie_class_stats/
- https://github.com/H-N41K/iproute2-next/tree/fq_pie_class_stats/
---
Changelog:

v11: 
- No code changes since v10.
- Rebased and reposted patch since corresponding kernel series was reposted.

v10: https://lore.kernel.org/netdev/20261204190538.642275-1-hemendranaik@gmail.com/
- No code changes since v9.
- Rebased and reposted patch since corresponding kernel series was reposted.

v9: https://lore.kernel.org/netdev/20261109071748.438946-1-hemendranaik@gmail.com/
- No code changes since v8.
- Rebased and reposted patch since corresponding kernel series was reposted.

v8: https://lore.kernel.org/netdev/20260928044020.8304-1-hemendranaik@gmail.com/
- No code changes since v7.
- Rebased and reposted patch since corresponding kernel series was reposted.

v7: https://lore.kernel.org/all/20260922211139.38570-1-hemendranaik@gmail.com/
- Removed UAPI header changes. The series now contains 2 commits.

v6: https://lore.kernel.org/netdev/20260919061254.39678-1-hemendranaik@gmail.com/
- No code changes since v5.
- Rebased over the latest iproute2-next tree and re-submitted patch.

v5: https://lore.kernel.org/netdev/20260902040221.83734-1-hemendranaik@gmail.com/
- Addressed Sashiko review comments (folded into patch 1/3):
 - Dropped empty tc_fq_pie_xqd_stats placeholder; class_stats is now a direct
   struct member in the UAPI header.

v4: https://lore.kernel.org/netdev/20260727165028.106817-1-hemendranaik@gmail.com/
- Split into 3 patches: fq_pie class stats, pie avg_dq_rate
  formatting, and tc_pie_xstats comment fixes.

v3: https://lore.kernel.org/netdev/20260630184453.171410-1-hemendranaik@gmail.com/
- Moved print_nl() into each xstats type block to preserve output
  formatting.

v2: https://lore.kernel.org/netdev/20260614130729.10076-1-hemendranaik@gmail.com/
- Addressed ABI backward compatibility issue.

v1: https://lore.kernel.org/netdev/20260531131411.28213-1-hemendranaik@gmail.com/
- Initial submission


Hemendra M. Naik (2):
  tc: fq_pie: add support for printing per-flow PIE statistics
  tc: pie: print avg_dq_rate in human-readable format

 man/man8/tc-fq_pie.8 | 18 ++++++++++++++
 man/man8/tc-pie.8    |  2 +-
 tc/q_fq_pie.c        | 59 ++++++++++++++++++++++++++++++--------------
 tc/q_pie.c           |  4 +--
 4 files changed, 61 insertions(+), 22 deletions(-)

-- 
2.34.1

