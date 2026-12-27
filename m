Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384936;
	b=qregAkUJFXx0QRp3kRSOl7CMwPBtZUKcOKpMsVsWwgev+glsY8IMV5UUOjqK5KvF2xMX
	 1OqVr3Upoeq/W/Z0nPF2Ods7PBO3BgHEwQHL2WKtN+rzz80xBcPlzB4lxfnv9TzwyfH6P
	 /9ZI6hDIWDRLZ73KwTY6sZ+DUMapR8AolBQ0cXN7rS3bsItzTtoT3hgyPCwkcR4Dj4rQJ
	 cMhbXy4knPclMcYsygTanMi/LgoS84pPQ+PUr9sm2JHyvNIVFypWmKCDToSmyjxScRUcQ
	 925N+J1ig9tNxVDUTlK3iLOew9XcKuZGBdTStSKXBSdTykwEF2sNs9Ig86YfwpaSYLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MMb2WgRl+UG5R5zt1d9tePCiMHnruNTLHY4HYJ+kpVI=;
	b=SBiWhEbeHvI+9zfnghNj2Pdas01ZDXFYgCScPLsMDaGrkgbAFiRuESrk7jmQAIY31zki
	 2lM+eBtIZ5rYqTZpSy4Gc9hKzLUeKmFasIJgaZ2v7Gm57OcylPL8TE5UtfmQ9lPKdLalF
	 pjHcJi5EVlnNEDqUuNeUfqDO60yHkuu7ad/75VwQiEkRlnWfMGl1J8Sdip17//QuLnSfJ
	 RawIrcQLuYzWHrMxFEULiwhOoGmM3jmWb2lQWU9XaOU/PMzPmwB4P9eQE9qCe/zTeRS9q
	 LgglAJoeii+zJGgLTEEgUAhRZ+rt3N36GsIvWtGJfjqzyKPApTMWsL5iU8+Aoug3q+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2rH0ckM;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32321606A329
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32321606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2rH0ckM
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso43058385e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384934; x=1798989734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MMb2WgRl+UG5R5zt1d9tePCiMHnruNTLHY4HYJ+kpVI=;
        b=O2rH0ckM7uezb3W1U2YFHVvjtUzKFEMqaBlrxgwYMDHgG+HfQYHgutDXuqzxCb0hpn
         5xfeJCwEz8oOhGAk5+9a0zLPY9nyLGroRrIqdh9ic5HeIKM4OmKGW7PTn0690e26kw6B
         EPXBN1Bl/H4SGAF0cgaltfCR325aAbyvd2I9qGcTgrgtv1GKIz6bvpl3J18noExCBtDr
         yX87SFf2THRx/Fd6aTRDBM71NZ7CWzc3U7MdN166E+M6kk0qZy25fRl4TIr95PwQOr3t
         f/3Ap4x59l2patjalhLdSU6aUWQ9FhVOBx4eOJJJuJlRUBYRI0K9Y7k2sblYxAvovhuc
         4hpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384934; x=1798989734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MMb2WgRl+UG5R5zt1d9tePCiMHnruNTLHY4HYJ+kpVI=;
        b=g30MceZkjrDURyD4qVTnpU4zb3Awye/r9fMfJTX0cCnbr6t9U+xhL6NmQNNZlrJp0B
         J0zJFgWZEk0VaI0mS2wm/FIsHH7jb4r0NupoVkjhupwZjDWk+ozKbDQg+nkyNxypnlE8
         vUoP07/FG5/SAgI6OAREphFS1yFO9aY7q0Bm8HRTKZT0PTwZ8X4ImCHlIBNKcx+4Au81
         NiPz/p2+QHG/l90tPqCYiD6FzK5KV/4ljKs1yY8X97eakoxqwlSMj+4CqVJx5pvU6iZY
         FI7W1uMNl7kbzVKfby+YRDW07LPFDDtf3yNBy++bi+rEdN8Q6eogw/X+cCr0swB5KO7B
         whdA==
X-Forwarded-Encrypted: i=1; AL+hErG6PAOtMJ4QB1LsFCMNnHrscIkyKi6BBz68dhvDc8/ML3mimaSDNzAjUn1hTWcxi3rNEHB1WlTF1llSoDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYCao15D+eJ90mgjIxAv4cY0Nspa67OY4M/8bKb/2ACRrmBuAH
	eN713DzDzfJF0pDKC6YnImItFomRjt2/mj0jY8quuyDhaCZ4qO92WcaA
X-Gm-Gg: AZFdTZeLOEO0uxhduUfJR803KA8gNmyP90RJpZG87+bupYoEZlh96J/+bnS9tGYpPdw
	mj3jV8wWwhnOfmIVMNaCE0+s95nNtc39bPSo5/ZaapW7xKSh8WcJFOdO0uNvDE2fSkaxXY4kobs
	8Z1XKAU6rRh3JprhosAdXDGrQME2+tR0+MAS2hZaVJ9WKZ2zpnkJ8Ys+1IgLCxAcDBDL5zACJy/
	dafaouYSkHMifvPz9/bEDRhf34oDa/SnInz3Ry3yhp5V22xwgYzKwXf7BOCXt2Mdvo3GmUW9qcm
	7wOsMLfug+5EXH2Wg92rOVxV67WpAJvRoP41VK7N2CSzBHXyB+2UG+xth36MUMVi0Q2g/l2bGqQ
	mmZ8+N/zmolRVrucTag6BRvWFaSc3WN7jY07QaGh1qD/XyISFsGWynmIuOEvdFZcRMObWXsZP1o
	DtIvSa98tWVs6q/rrokeg1hU+6sEtBy7H7bTpVQSKOKsFGc7VS04r4buiHie3zs5ZhzEemDXSpz
	0AeiNOLD+Ml87uiyOlSKaWY8AWCeYgiBsqt09Snfo3+G9IqsvZf8RvRMtCVOM+TAnm2UGD6I3BD
	Ap5mJ8ugBjXklKmCGMPS1CVkpkCozr3iJpnZqhXSYD5dp5jnHIk96gUULvfCKUesZuqZ5/io5V9
	5I0gET8qYWHmv5hhLiJJF4ZO1T2zRsw40t+olvM3++YccjdSYdnehr3xxQRODnmGTjuYnnkuI42
	PMTFUsWQMy8JUsTL1oMZdH2lLAGfrwZ33K7qQS4gnUo0A6I8pYXpxHltNqx6v6jGXe+/mkzdrgC
	w==
X-Received: by 2002:a05:600c:3ba7:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdcf8b92e8mr288155815e9.10.1798384934531;
        Sun, 27 Dec 2026 07:22:14 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm621942025e9.9.2026.12.27.07.22.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 07:22:14 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] powerpc/64e: Enable KUAP again
Date: Sun, 27 Dec 2026 16:22:12 +0100
Message-ID: <20261227152212.24084-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
References: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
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

Commit 26e041208291 ("powerpc/kuap: Use MMU_FTR_KUAP on all and refactor
disabling kuap") made KUAP depend on MMU_FTR_KUAP. setup_cpu_spec() sets
that feature on 32-bit and setup_kuap() sets it on 64-bit Book3S, but
nothing sets it on 64-bit Book3E. Its setup_kuap() only clears it for
nosmap.

The kernel still prints that it activates KUAP there, but LKDTM shows
that it does not work:

  lkdtm: FAIL: survived bad read

Set the feature in setup_cpu_spec() for 64-bit Book3E, too. On the e6500
this needs the check for KUAP faults from the previous patch.

Fixes: 26e041208291 ("powerpc/kuap: Use MMU_FTR_KUAP on all and refactor disabling kuap")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/cputable.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/kernel/cputable.c b/arch/powerpc/kernel/cputable.c
index 4731e27bb..8046467c2 100644
--- a/arch/powerpc/kernel/cputable.c
+++ b/arch/powerpc/kernel/cputable.c
@@ -67,8 +67,11 @@ static struct cpu_spec * __init setup_cpu_spec(unsigned long offset,
 		t->cpu_features |= old.cpu_features & CPU_FTR_PMAO_BUG;
 	}
 
-	/* Set kuap ON at startup, will be disabled later if cmdline has 'nosmap' */
-	if (IS_ENABLED(CONFIG_PPC_KUAP) && IS_ENABLED(CONFIG_PPC32))
+	/*
+	 * Set kuap ON at startup, will be disabled later if cmdline has 'nosmap'.
+	 * Book3S/64 sets it in setup_kuap().
+	 */
+	if (IS_ENABLED(CONFIG_PPC_KUAP) && !IS_ENABLED(CONFIG_PPC_BOOK3S_64))
 		t->mmu_features |= MMU_FTR_KUAP;
 
 	*PTRRELOC(&cur_cpu_spec) = &the_cpu_spec;
-- 
2.54.0 (Apple Git-157)

