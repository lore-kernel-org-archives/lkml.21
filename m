Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935133;
	b=cQSTu3UzNJKcZsz+ucdS2w04woxyBEhA43K3kwQoduwaUaRBDY1ru+dzb9Lj3Bfm8bfe
	 //kXyUWRTq+NgglUT0qbZ3E7YvLUy4oig6jKK15gF7vFOaFsBbgIPojz2QM3hbcWcQIoc
	 BMJbZ/DLK+HJeIfOCxveCC9wGFw8S8Bse2bgXquNSgDKyFo+VnmvlMu5IyIfySquuHmQm
	 9R32iG6HWKIDiG34zFU4LSjn3fiBQqfD8XDsVCjq7/xlO23dVK0DjVTW1lCiJ7FpKlcTf
	 +QTb2Cpm9ujDIAd5EPNJWKee3JkWdlgqsrmk3tecEdEUTUotR69TLTfXtF9oFy/B7gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=grBXh75pw18ppX1st2mxEcrUEs5MeY6r1/IAefm7WcY=;
	b=3blpahqqjnzqZ2yBXBlgNRAIjGZcmMY4GMTsyHqfDET0+0SgIJrl/dWyFHgKthYghhlN
	 fk7cK9m3oEm2YC88LaFJQ+frN+0xJCiRnV2J/xA/+PwMlqmbFfT+7tigwSWd9FQknDM6V
	 8l/+zpb1Tuo4KAS/TmhGqNXwwDGEaeqMtEXIXjmcL2qdD8C2IKqBPoKRBX62OseXA1vDJ
	 +Imc+7+M6VD6+iWksGZDoZHbyBWPWbeQ4GYlT4T+1NKX3+Ldjk/8/lOQWdutiRbAtppmg
	 PhPhIgFOUUrTC61LPMzKGCaMYUq4TL3ZIrGpJtAn+1jY0AqxE7qbfgWfsUMn7ddH8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv57wCJM;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C355F606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C355F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv57wCJM
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e647b688a3so601539b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935132; x=1798539932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grBXh75pw18ppX1st2mxEcrUEs5MeY6r1/IAefm7WcY=;
        b=lv57wCJMZz9G6Rp2tS6KUa8cQFW9jH1rjpV5K7Y5qoWxdYiCmJ3GY0539usBkoQNaG
         OTSD0raWCfPZLxOoIq/ZcYZoTddNH0Li3uD87M9Qu9ufwveyBOi4TXgonYk+NqITJHUP
         iN0fxgKEKhk6yaG/mozBr+EQ6i9165oA+/bE77lqZvNpBnbFOsRX1rb9RzJVIBCZVN3+
         GW1q+DVNyqiU8lMhY2fZA7PTMnP5/Cbd8dN8XXbWBpF0M4H57cYi1r2QhrTVkSsi3IVD
         zrZVVYPdXfPjIEsVQ3qYuj5v1orQ/5h5HPCWpWjNp9u0nJqhaSlqPgg6BigSz7sZ1kRa
         c5tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935132; x=1798539932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=grBXh75pw18ppX1st2mxEcrUEs5MeY6r1/IAefm7WcY=;
        b=fkowwbNhuUC/GkcsoTRK1lZSHeoqkBXJbzXFK1tfqe6esiRQRId1whbSYMm4V4Mhlk
         /3TiP3TJGeyBlwmKw52THsdbUCxW26xhQ/3vRkx/Jn4B5zxN2V/LRvlZAqAzyLdnWcn+
         Pi2kDgegmO9xBkW+CQagofB8jNOXBcca8VyXfhsYXfdHFkt3e9z60ZqQo1bYKksSG2Pb
         XW0qmzhsJAUImL8MVTPDDXbcM6OtawkDkU88n+BVufoQScGOVZL8cT+6C7GyYabpQKb4
         mhX1m41h1s+fRhQGPvIMz+cmcvoUHTVcMWFSVsA+uaXH3I0RvinOVKQHYHeNl2/8uPk5
         QCSw==
X-Forwarded-Encrypted: i=1; AL+hErHg93PvyyX6P5JwwU/A9Pk+RA/GHiETjyNvQrUselwKPzfKGW0OpHhkXopnYouVVH1RQhiOeYOjivVbWNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvFUbpx69QtMannUSgtcBm8pZfC24NvAAnGQahCffwL2X8aGFj
	u118c9wHL1F5rN78maKv+vgo2bA9ww0DerI5t2TMntpdnqDA2vqBYF0d2Jsa+g==
X-Gm-Gg: AZFdTZcpcfqaAzZADL7ZNoyDxqXaLWwTzMUZBe8i5EAqD8ZHV3trEcCn4FcLQCkw9hX
	Isr0RRJq0CYrh+P8RZVQw8VKkAmxYNLKLMjFeznFUjbd/ea7GXZDmeTXEs4uW01IC134I1xlVwJ
	4rLln6PfDO7IbE1ErKBq++gw13eCNn2OoPwQBbn7iXP3Iqhok2xpEgm+dV/PpBuRDskad/JIkIM
	2TZaimJ27yB0jcLYj+/Z6pGf2ulWett/5GHje3JAfnsgxsxtDkwQRSyN2xxOMewEZ/yvZNQrKbB
	5rwp+/yq8VLAGU+5219QwIv+A7sqP/mJEAaG6Kv3MKukT14hRsOCBNVGgEPYHXCQN4g6xRCBwZ1
	+KPzKPP4FPY/fURcOk+wU/kscEBK0cA/hLYU++eclq/tVfqBNGdno8xc9fxjzZSw27PI9mIxpDA
	aRriV5uYrv6Q+b7Yaq3xs3hTbf/sHmi2eCWSENHu90qXyYIqzlctp/jdJYaT7hdgWFu7xODHtEN
	6W8eSxt0a3Fa9uqNqSx5R1PeAX2H9YKL92D8LwSkCNsHW8tqGuI5ETYwGFlpXzYZXNkV2zo4cux
	v2dXcvHqDeLO4AKQbhYpwLGQvoPXROnUT7CbImNFvay9x8LRHMRdRiSWplIv2DkRyM6qLSqOLvC
	3
X-Received: by 2002:a17:90b:4f44:b0:3bb:6668:32b1 with SMTP id 98e67ed59e1d1-3bbbaeabc73mr938343a91.5.1797935132060;
        Tue, 22 Dec 2026 02:25:32 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:31 -0800 (PST)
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
Subject: [RFC v2 14/15] pseries/papr_scm: Drop the lockless list_empty() from the MCE handler
Date: Tue, 22 Dec 2026 15:54:01 +0530
Message-Id: <c51cadbf6f14b57a0ac427542796e27e367fadf6.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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

handle_mce_ue() checks list_empty(&papr_nd_regions) before it takes
papr_ndr_lock and walks the list of nvdimm regions.

Since the walk which follows handles an empty list anyway, we may as
well drop the list_empty() check. All it saves is taking an uncontended
mutex on a path which only runs on a memory error. So it should not
cause us any performance problems either.

This also means that the list is now always looked at with papr_ndr_lock
held.

Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr_scm.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr_scm.c b/arch/powerpc/platforms/pseries/papr_scm.c
index 0bebc7e90081..b9efdb667740 100644
--- a/arch/powerpc/platforms/pseries/papr_scm.c
+++ b/arch/powerpc/platforms/pseries/papr_scm.c
@@ -1332,9 +1332,6 @@ static int handle_mce_ue(struct notifier_block *nb, unsigned long val,
 	if (evt->error_type != MCE_ERROR_TYPE_UE)
 		return NOTIFY_DONE;

-	if (list_empty(&papr_nd_regions))
-		return NOTIFY_DONE;
-
 	/*
 	 * The physical address obtained here is PAGE_SIZE aligned, so get the
 	 * exact address from the effective address
--
2.39.5

