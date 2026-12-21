Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882760;
	b=iXtF7NSIFDBZ0Co4GgzG9jNOXjZXSgxMVPf70DvwFl5IkodLm2ZHMbe69XZh2lKJ+HWT
	 q6lVIweuIn/gr7C1Ycdap/GfddLD9jvt6QLPFxCJkfH5U9lORFZZm5/7s7Fr45/tU5vZ9
	 mldqZ59afsrWoG21z6fFokpBaovsEJvVn0mEV0/E7jArsA8RhBvGqpQkv8Y/Tatan+WPr
	 /wYp3RPjz28vkqihMHRFviAwxMtmRxlfbk79jeoLDPf672PqXUkuSV/tUFuix5tcVeW1w
	 MWVR9rNovFm5NS+tIHg2eYxGjIvSaNYx5KPPCZaqzJZq6omJ/z82fa7fjPq/t5oNFmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AWGnhN2aJcq5EU1BWNDIynxlyBNCiFyfQa/m9LulSok=;
	b=EFn+ezkSYbH6+ujdpRl52i4FIpHAIJKXG9Bta6Jlx5ThinOasrDBR/wSpFCt2MmpjH/9
	 0csg5HsSc5AzrP8lnb4nXqRBejw34fSzfH2+viJxVPLhcDV/zrpDpgqC8+Ui46EzliVvT
	 NIt80+cwZCxrDdyXdvtYdWOKjY48zW5SOHgEsxzqF7mDkyCKxJU4Y7j+NwF2fsyeSE6nZ
	 66SThnXumrOA0JEeW2vh7d5zlhTuSQYkuoVbsjoekOn8iZhMMveo6Lg9t1nyr1EN7zI1A
	 ngDMHUXKUZ7a2qY95h2Axn8G4CwfT5d1Ey9HrFVfUA7R6u4w1eAyMS0gdEb4ybBagJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=soLIMCxt;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A043E606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A043E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=soLIMCxt
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso6825a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882759; x=1798487559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWGnhN2aJcq5EU1BWNDIynxlyBNCiFyfQa/m9LulSok=;
        b=soLIMCxtu6QiF+p89TyGCpO6iwz7+DViYZ7McQxbv02+eR85v79TVfCKqk9pvC2csp
         1Pb3gNm0cmNopExlxRqPwAvB7dTLFY+H3mWeGSpgAfzbIu+e60o9QIpgELKfs5WTsRx3
         qUdxZrBow0VzzbFIv8qHaxE32jFhMwAN0UHSOfQBdvb/Y8k1sfaDEk5fzho4NAqSCV4U
         Vk9ttIMIWL81InYyySSSezf2kOV6sWeOKnSorUowP4YFltx6KezCGW3L0I/+92pMAYht
         K7lJUNc6migk4h+h6oApWaox5icOpNdwMKx23IzLgZEin5zQjnQ7Lkk/8UUpaeh/9vX5
         V1bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882759; x=1798487559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AWGnhN2aJcq5EU1BWNDIynxlyBNCiFyfQa/m9LulSok=;
        b=x2nQtZbDtmR0ujCn0L1x9tky2nj5LWmND97lxsFLStRsnx/TbRSUAOQkihvhLLq2cB
         2mZgnpPfZ98e/sW7kQQeoYX30/VINsrA5SU1ydVd0WATecbKHyoUwSFBdCuXoR0Vv2Gx
         MirDt9YBcZ8gAoDdICBGqgrciB0SE1zBwhJyuVF1VSoHjx1g/DjNTGtbkDIrmnrYqWW0
         2PTU7nRBEOAXAZ59qkBDbrpYSQZUm1su0J64o16nen2ELcUidxENfv7GSTiktmlUYJmH
         u6TUaKoVB1ayRzadNhlzuXwOS1txQHW74hDQgIIgzEPYEUxdTUY8UPpWbvMNcnyI/mEQ
         sSIw==
X-Forwarded-Encrypted: i=1; AL+hErHmme0uWlB+uObpptqas6RKWEv4j6n1+endK7Eb8qeYH6PtnnaiXMDAeGYswVwd23eVp+DmbIU9d5lMUbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7pC4WoajbzScux3XccZrpqkZQOJPtrmfuca9vXWER1nhZeEGJ
	NOgPXIp5wko3zedANQ7nnK78UE8QBvlmMM7utPX+e4VohtrEhLr5p2k2
X-Gm-Gg: AZFdTZcS/lsplIC3fiK9HOON13fIfpEDUn47OP3CCqldPga8tNPgPZx+RdEjwBgK+9N
	F6zuV7lBHxI4+RgjeWkkkLwwZ9uvWj9T7CnZO6MSUScPi9CUaqZSnzkn9V2zmIW4tHNGohr5AEu
	bkJ86iMxLCfG1A5zc6xWrRWldZsD4JY/7YE0KE0iIdczPuMD7TzJ8A2jv/XP8QEkhwsa81NbT2+
	nTa4jp0fzjWdzKWe9V0ikP6xZB/lHSzSYv8BLGnxjKMPpmRX90HD+DqXkSA+dGM5hhTaa8S8Jo1
	y9KUGsMUWFmpuBtYi4EDXdItBQExCUcZiFis8eH4DYOofvPT3/Xxe6b/uVlGXx3vm5+w6mUZ9wm
	qn9yzXZBp8xWXI0HV4rBa78fW7/aLMwK67aS2BpO6zgw44WFVPJNY8rXf44uEisoRYfV5x+1GVK
	2DjV6UCiUUCwQLElooUkW9p8AIbUGwHHI8bcTromu2XhQ3UyRlyI/DuyIVkF0fvTrtTttYz27rk
	94SDpSq4TZfLFpN/ouvIKCPIBEAa+qK0y6Hz9/bI195Yow6PDkM2+zTo+xmjIz/Xwykt62LCNrn
	EihL7XFz5V4+RO8MGZ/YQrwZ84stlUFXjJdLBMQQalt1LRZc8wbQ2Uz+
X-Received: by 2002:a17:90b:2d90:b0:3bb:8a5a:f7dd with SMTP id 98e67ed59e1d1-3bb8a5af8ccmr2942473a91.64.1797882758901;
        Mon, 21 Dec 2026 11:52:38 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:38 -0800 (PST)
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
Subject: [RFC 05/10] pseries/papr-hvpipe: Check for NULL return from get_pseries_errorlog()
Date: Tue, 22 Dec 2026 01:21:15 +0530
Message-Id: <3e74c595f12d19b2ec805a3d50966e97d344de3c.1797881986.git.ritesh.list@gmail.com>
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

hvpipe_event_interrupt() gets the event log with the check-exception
RTAS call and then looks for the hvpipe event section in it:

	pseries_log = get_pseries_errorlog(elog,
				PSERIES_ELOG_SECT_ID_HVPIPE_EVENT);
	hvpipe_event = (struct hvpipe_event_buf *)pseries_log->data;

get_pseries_errorlog() can return NULL here which is then
dereferenced in the next line. Fix it by checking for NULL and
returning from the handler in that case.

Fixes: b48b6cc8c655 ("powerpc/pseries: Enable HVPIPE event message interrupt")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 0c40bdde45e2..08bc6ef655fc 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -616,6 +616,10 @@ static irqreturn_t hvpipe_event_interrupt(int irq, void *dev_id)
 
 	pseries_log = get_pseries_errorlog(elog,
 				PSERIES_ELOG_SECT_ID_HVPIPE_EVENT);
+	if (unlikely(!pseries_log)) {
+		pr_warn_ratelimited("No hvpipe event section in the event log\n");
+		return IRQ_HANDLED;
+	}
 	hvpipe_event = (struct hvpipe_event_buf *)pseries_log->data;
 
 	/*
-- 
2.39.5

