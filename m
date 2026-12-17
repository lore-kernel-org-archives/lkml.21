Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470308;
	b=17swPWtgsU951J5624cGj6HsvE5EBRNtt+gpH11E93x/fGv3K253VPdJDDCsgCMds3fR
	 vA5eNzxGsJUVrDf7AXuk25HZoFwCaFFMxg5yXOzEbzerpaits2skrU8XsHP5jOwwrGC59
	 1aPacyKmsWJDlsdGX+1UzIOR1FRhWs1UfHhjdT/qZCcRBCxqY3pO7DjzuN6F4ht6B7qAy
	 doMKAIMpoQYA8R2EZcBzyKlVxgX/kRQuvOqsumG6JxXa/mXm5XlFa/oNiDeuujqcuiH3Q
	 ywmVZuW97FwCydoB2DXV0hZvEFRD17xZPskpVoAmN+kQKQfgkthvv7AgCvOBC7rwITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470308;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=1l8d3+JfhzSnW2KZFmjdALr63UUU9LMFbHQIFSzGkgs=;
	b=eJI2JuLV1WZJxZn4m8Fk9cO/MusMBFPa3eWgdtX3RPk5Dyq2V+FSMYL5RMfvG8SE49Ki
	 HYYUIlT1sfR1Z+VZ5kV7yXNiw8obshk8dK8eP6pwOdj1euOn6I5CdxVATPy92OmD8fa4x
	 1nqt8phiGpXH6p/fjgfqIgO7b19J4KqgHNGLz9pznkqvFmBqCkjWH/WdgNlbdQfO5Kds5
	 RVeZtc3F4qO3pEh/lvU1S/wn1KM1OdjbC1H5AaH08So67nWPQWSevyq7gwy48sJJQXVDF
	 B+JJ54mqD0KwRlqisOIQI+F9LjR+MXWu6A5o5DzbgJ2W3z/s3KWBQy7rtxSOY6GS6Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ElGo7QHQ;
	arc=none smtp.remote-ip=209.85.128.226
Received: from mail-yw1-f226.google.com (mail-yw1-f226.google.com [209.85.128.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EE1606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3EE1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ElGo7QHQ
Received: by mail-yw1-f226.google.com with SMTP id 00721157ae682-8b4ea3c5afaso1298377b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470306; x=1798075106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1l8d3+JfhzSnW2KZFmjdALr63UUU9LMFbHQIFSzGkgs=;
        b=05PPgvP9DfFwAb8c8U5RvbRawa1s6f91JjYeNpkjbdk4bZfyFrGcpEJ64aV8+WBY+J
         7IphpQYEknxS+AhgdXI0wjIyZW7NeFS5IMdEpFZhPHpF6msAJgghcNXUgff2Nm/LvAsr
         ZcmpC8uLegQFHcpHHLtASX0OcTtJd9Zbpe0Fsiq7uhzSEIGsVmLpanoy+prBAJ6Q+tR8
         h/jsVe2O8B2BGKGREi2ed/dHonMJvhd0Qitxjv7DQ16VE1iw9Lev9plH3s+mqYd3y+X9
         EYk+Gkcn+adpVhJO/WbFKbMAFocC+acp2tbU+edAXdNA73kv9aNeE7yNLCQe73tgm7rI
         G87w==
X-Forwarded-Encrypted: i=1; AL+hErFnIL95l9h9IIpNHGYZ4xRSNbHbQQFT9tKwkdTVTIUS11LRqX9daGsLoiiSrMRyrJjl4qsWBVYR+hLXQhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkgIDnzemBlVbs6v7BeHHpD6ZaIUaip6qxUS6HrawKuQKlQ7dA
	LYJfMTeAD5Uu/aYACltF21pHnNNinsmUA12lS6K4RFDu4DJQGXY2Sg9YJIZ/nim6Oc0Gjh4PJsL
	I2+kXUlEr6Mx5Wpg2RRjLzNjh3/4QlH9c0ml4MEM7dgTidlFjN6W+BN3H6Ng3MzkNCha4B/XQB/
	77PJn2gjkLItb+r5kdRwkR6wk2RY8p/mKdybFPocIfSzo8L2gTKn7iE8sCz+t3rNQDGPk7My6EY
	VDa2a5j5TVsDKenVvBoPDbr
X-Gm-Gg: AZFdTZdoGuhLEZWf7e3GFr7rkLE2ZBs4N/TJNHtENIb8Vln3A2mO416W6XrRT546CFy
	D6WPjZkzQhBfAi37j1UovsASUshhjv/m1dAUR66dkqoajVNSwLv6v87UxnkqaS6k2YYy86gACX3
	RK9Sg0ZNmSJFsrnCeyLubs/ek5HccfTRqfjWoR0YGDOhRg0Legt9uANG76nqMJVRXiWAbu4DDzU
	D32dlmzDSiyu35Bt6TQJnXDBncFoivkzzCB/gBDby4X6RSdLAybBjbOrRL8QTCQlFnvae8A4A+r
	Rv0iN9L1+00wmvgkXmgrslb/kf27/omva9vhX4bFBe4pMON/e0bK05OP1GBpsfPEBJViKjFP2gT
	z6ru6AsewY9+/suGXke5/70jXEM4tfSuUwRT0MNsNMNrasdggXEMWwItD7DNylVZ7eVUtC/20SN
	EuPtOqkAtGgZY+jWUd6owdGNOXHy4hST/Uy1pP8IJcudETdr2T
X-Received: by 2002:a05:690c:e197:20b0:8b4:c223:50ea with SMTP id 00721157ae682-8b7d8a31120mr174307b3.95.1797470305664;
        Wed, 16 Dec 2026 17:18:25 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b7a84646a2sm1755507b3.38.2026.12.16.17.18.24
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:25 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5363763b556so4632591cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470304; x=1798075104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1l8d3+JfhzSnW2KZFmjdALr63UUU9LMFbHQIFSzGkgs=;
        b=ElGo7QHQ77kPIA0lx/emFFKYQ0esm77udVQqAapYCJauAxwjU1HajvCY60FUf8v2Nf
         QgOZnMZeajOpluuuyIpktoKmUBGxYxh9wdemqOX6hiXOjRQ1VJmA7/EFWPPBepQnM0Hw
         VlNgyqZIg2R81R3tsWGFYv4znQpRSSeK1qknY=
X-Forwarded-Encrypted: i=1; AL+hErF+uuA+ocxsnviT4ZfOj+SYlgr7kPNKg9hOSyJlpeG8AldddoY+j7RRUQvK/lWg7s4UcXncCR11BUMvRs8=@vger.kernel.org
X-Received: by 2002:a05:622a:489b:b0:533:9381:7603 with SMTP id d75a77b69052e-56050ab2b8cmr1149291cf.12.1797470303811;
        Wed, 16 Dec 2026 17:18:23 -0800 (PST)
X-Received: by 2002:a05:622a:489b:b0:533:9381:7603 with SMTP id d75a77b69052e-56050ab2b8cmr1148821cf.12.1797470303257;
        Wed, 16 Dec 2026 17:18:23 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm33078501cf.2.2026.12.16.17.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:22 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.12 1/3] tcp: Remove stale locking comment for TFO.
Date: Wed, 16 Dec 2026 17:18:15 -0800
Message-ID: <20261217011817.3157695-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
References: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

commit dc1dea796b197aba2c3cae25bfef45f4b3ad46fe upstream.

The listener -> child locking no longer exists in the fast path
since commit e994b2f0fb92 ("tcp: do not lock listener to process
SYN packets").

Let's remove the stale comment for reqsk_fastopen_remove().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20250923005441.4131554-1-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 net/core/request_sock.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/net/core/request_sock.c b/net/core/request_sock.c
index 9832f4490d2b..31389f875b19 100644
--- a/net/core/request_sock.c
+++ b/net/core/request_sock.c
@@ -53,9 +53,7 @@
  * a simple spin lock - one must consider sock_owned_by_user() and arrange
  * to use sk_add_backlog() stuff. But what really makes it infeasible is the
  * locking hierarchy violation. E.g., inet_csk_listen_stop() may try to
- * acquire a child's lock while holding listener's socket lock. A corner
- * case might also exist in tcp_v4_hnd_req() that will trigger this locking
- * order.
+ * acquire a child's lock while holding listener's socket lock.
  *
  * This function also sets "treq->tfo_listener" to false.
  * treq->tfo_listener is used by the listener so it is protected by the
-- 
2.56.1

