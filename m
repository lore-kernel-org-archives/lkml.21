Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935129;
	b=4I0dmpFlEsXU2DHS5Ne1q8XvLzZ0WVMrmf9V8+2mG6pZDqCJNT4Hum7A+oQw7hqqXtm2
	 KcJnpisIxm02j1c4jr4KvFuxJRGOoNBFYtCnAnsutmxlcPWO5RptijlzWHf8DtJsQSBQ9
	 hcfjGdwaCJ0j9wxuv+M3DD5o7qyngW2GNnvLDlyCAAWtZfCMGHKzSjXvDpTihga2N6RN5
	 XY7fu+1/MPL23o9PUBHcpiNmJAZVgYAnmUrNCpYTwP4tWQQQ+1OSkQ9ODKBgAgB4rF4fA
	 gLd5Y2UA1beZLOUFD0EzMPMf1zWoVki4rI72/HO9vAVsIzfn65qn1qgEfSGweiEWBRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j/Cxhf59i05YgWVm6SqwLaLGbueLV0mUuVSHyEIqkng=;
	b=Vyx7WYIm2eXy5POH6fAdEXLFthHkUtPaOAXMLrIU8YxSkVTs/U7Na9IIar9kYAbvBwWg
	 EPwsJ+1Rou1r4pSRIMRBiZADhY5/HOBxNr8dunOlP1PwPJrvgEFs97XEukIe9GfuUpW3B
	 mTNPSP3IrFlfQiYQIqpgOclkNIBY0oyJeo2Km3SRTRgoMNqaYT5bKCeUmrYuPeQJISHsU
	 M/6Apr8HCFvO9RIIJthNdYKinpiwZ1ydTKpshnUFFe/N6LUQLLojq+0nFOPP01Eu9br5G
	 TEeISCRYvdr0AKVzgTXKBRcqgqpAdJBaNBGW8MKDkfmDSfn00FIVGUABb3+rSYNvapg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6ghD2Ej;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA03606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA03606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6ghD2Ej
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b586179dso370341a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935129; x=1798539929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j/Cxhf59i05YgWVm6SqwLaLGbueLV0mUuVSHyEIqkng=;
        b=p6ghD2Ej9d0IC82Haer9T2mjsfFKbsLZPo8AIBEkIMu+FuQIlhKvr8N8VM7V+H4MOs
         PBvIANDqyiQTNpTCFZ+lvfeGPR+pJa++ALaar+/m0FfLxxtmrXxYoGe2+JTWO3PS3WLL
         x4OfxYZoEd9GhX91xp48YNXBUz/SCk470LQ3qmM95r4cehbvOir35f/Wikxav2V3FEB0
         LMHK1XhRrT1pqUMzb93GEULVqK4n2EgpqKvTFebfILs6Hlv7Ft5vnzbK1LnX8YPkOl3j
         A2NqPT37+i0aT2RMOpMrTDtwVF2W4xH3m9XIj0POsVnDHEt7ndSLPrBH8GdKwdD2PTSX
         /Xag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935129; x=1798539929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j/Cxhf59i05YgWVm6SqwLaLGbueLV0mUuVSHyEIqkng=;
        b=GXj0vpYvv//YYQHQWIsEoWEAfD2TWTRPj7PREVT3HhBkkhXu45dI99Ven/7J+suhte
         eDYPYqr6XFBAs9nMV9IWXtNzhCHZ32lvqwhmRLpb/dI/hDfEjZT8AkOHUUVOMa4vP1/c
         xfC6skkRJMfWHZR3X8ipWTiNlFKHxNxShueRJjs2pTN6di3DvQjT4QhCus5K8hI/OdW1
         I2qkCnBhkypBwYT34f3Gf2jPUitUNe700sSYrePbEbB/Qcc/s8rYB8BPiNTi4zCTe6AD
         FnYOQs42FOBc3H0GopIq0ZC0j42Do0sXDZ5vt4VzWQ6Zjt53N1IHl8HXw8Mos+cHEQu1
         5uVg==
X-Forwarded-Encrypted: i=1; AL+hErENmpEcy6qySBmyAJMP8Vb8QIkJK7LWwt9pptYY5A4JqVOWJv2MEmZMVVGNtnsGAW6LDzrm72ntMqi4PC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoOyFXLcXpZLI4DJRDVJmqe57ZfqM3TQ1ipv/BQz2s6Jg5Yl6h
	H1xoF7HXM0+Li4pdep23f0NQ7sm8Kac56GqCVrejrPXkkVuCCDP8G0Gs
X-Gm-Gg: AZFdTZfu4Kg9TRSoIcR4cBhb6IzCjO+7pcHGzu/771i+SboZkSWBS1A9YgwtKGY1S1J
	tuRXVB5FRWodfxAjbaLdC0txpRe8XPd+ubaovP6RTcyTwumqOBasFo+5yAGnvOYexI4BxPfY0Do
	ghMLKoRdD9UyQ/8vBVAlv0exu3SEmJkaN0IzurI94TQybsgZmwv1jnxzeg7I/JJ7H2hvTKNv6W8
	1SAXaB0+1y6u1pSOSxWIOdLW982/5MNW3OBTMVe4uRZhsLUmgMUIl1K6/sfBl8azH3yp+1ZhAqV
	qM1m7kkCuiY0z6GzH+4NwjU/2aKN7K51iV9qg2HwmC7Ao7xRaIn8feeh926A1wJlOHzNh7O290T
	p3QS8ZWJGn7REWOLTJzMriBJ6iAAV9wtxdhj72DPrc3JnEh+z1VF8smkZo9zyrfX28tn4CuHJut
	bki3gzipnqjmpu3JLo+1oBt/alODaP+FNFQ+Vg7e77oRe1pLhHnwkV2D6gPqPEtzlvRDBuDhCeu
	zqOO6QOl/MELaPqQwg4b7hyKxfThHt6nfYbCaauyUDtZ0VVkz0b58xUNbEuwIFjPV79c+kMNHn/
	u4ydmswU8I6ORX+oQ87xAvF9LErEY7oobpUxcxslEWn+va0q6q7nlRI=
X-Received: by 2002:a17:90b:3f87:b0:3bb:8751:43db with SMTP id 98e67ed59e1d1-3bbbaead3bdmr1056691a91.2.1797935128668;
        Tue, 22 Dec 2026 02:25:28 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:28 -0800 (PST)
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
Subject: [RFC v2 13/15] pseries/papr_scm: Read the health bitmap under health_mutex in flags_show()
Date: Tue, 22 Dec 2026 15:54:00 +0530
Message-Id: <64e4f8ae8191f2bffa2009ee30d87ff3d8b91217.1797933993.git.ritesh.list@gmail.com>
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

flags_show() already calls drc_pmem_query_health(), which refreshes
the cached health bitmap under health_mutex. flags_show() then reads
p->health_bitmap again on its own with READ_ONCE(), after the mutex
is dropped.

Since flags_show() is the only caller of drc_pmem_query_health(), we
may as well let it return the health bitmap which it has read under
the mutex.

This then allows us to drop the WRITE_ONCE() when updating
health_bitmap, since there is no lockless reader remaining for it.

Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr_scm.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr_scm.c b/arch/powerpc/platforms/pseries/papr_scm.c
index 2a04bf59b853..0bebc7e90081 100644
--- a/arch/powerpc/platforms/pseries/papr_scm.c
+++ b/arch/powerpc/platforms/pseries/papr_scm.c
@@ -521,7 +521,7 @@ static int __drc_pmem_query_health(struct papr_scm_priv *p)
 	if (p->health_bitmap_inject_mask)
 		bitmap = (bitmap & ~p->health_bitmap_inject_mask) |
 			p->health_bitmap_inject_mask;
-	WRITE_ONCE(p->health_bitmap, bitmap);
+	p->health_bitmap = bitmap;
 	dev_dbg(&p->pdev->dev,
 		"Queried dimm health info. Bitmap:0x%016lx Mask:0x%016lx\n",
 		ret[0], ret[1]);
@@ -532,8 +532,11 @@ static int __drc_pmem_query_health(struct papr_scm_priv *p)
 /* Min interval in seconds for assuming stable dimm health */
 #define MIN_HEALTH_QUERY_INTERVAL 60

-/* Query cached health info and if needed call drc_pmem_query_health */
-static int drc_pmem_query_health(struct papr_scm_priv *p)
+/*
+ * Query cached health info and if needed call __drc_pmem_query_health().
+ * On success the health bitmap is returned in @health.
+ */
+static int drc_pmem_query_health(struct papr_scm_priv *p, u64 *health)
 {
 	unsigned long cache_timeout;
 	int rc;
@@ -554,6 +557,9 @@ static int drc_pmem_query_health(struct papr_scm_priv *p)
 		/* Assume cached health data is valid */
 		rc = 0;

+	if (!rc)
+		*health = p->health_bitmap;
+
 	mutex_unlock(&p->health_mutex);
 	return rc;
 }
@@ -1126,13 +1132,11 @@ static ssize_t flags_show(struct device *dev,
 	u64 health;
 	int rc;

-	rc = drc_pmem_query_health(p);
+	/* Get the health bitmap, check masks & update out buffer */
+	rc = drc_pmem_query_health(p, &health);
 	if (rc)
 		return rc;

-	/* Copy health_bitmap locally, check masks & update out buffer */
-	health = READ_ONCE(p->health_bitmap);
-
 	seq_buf_init(&s, buf, PAGE_SIZE);
 	if (health & PAPR_PMEM_UNARMED_MASK)
 		seq_buf_printf(&s, "not_armed ");
--
2.39.5

