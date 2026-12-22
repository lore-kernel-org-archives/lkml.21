Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983207;
	b=idP+5CRoG4UyuE96C4GsJ9dWwow86C3hxAhRJX2CzSQ7DARO6FKV8NJQGfEoqBkbW+bT
	 O2s4BY8uFItdXCB6Y7ULUm/0+LMj8tU5+S7hxIx1xayYxsVtebZJSOtyEpTEV3iywaDbc
	 CRh2NV62TyKmqJ0MNaRmRnGmZ2jyXSXWwGKQs7keYc7cPZU7xt42PQhDZve1u+nf9jHnk
	 IA42lyOcxK75j+Jc843jH+/7BUPj6Ot9FUMD9BVln/P0p+9MgZn9E2G3V/Uw79TCuKG5H
	 yoP7W5OlpFhv40LsEinvYVuOLa/a91l31MZNWx7UFysMQeHCF/eCwEo68BK22iUzJwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jTkTZVyi1RFfnqTEQPkl7oDi5RaA7Lt7ORZYlw3fDGw=;
	b=b9IMkEWTCow0kE3m7TweDVpyLFAYgmACZQHQ4cd4NcdZsXx4P9f20Y9p8j3xGc5W4KHZ
	 5Rjy2vlR/nzw2n0eVHRwGeZzZZrFZKPbS204VsnVqzoTq/6g2sGZd1YMcQH9SdV1k+cUq
	 8lM2JkU24Nt6zAxYg/RIFBkXmbYj8GYR/MIsZTY8H4Xws19iNrRAFY2BwyBiTXb8Yj5o7
	 cQ9Ae8aDblRIVQ25wVw3BZ9bchIbzmrhASqU1aPbO7GgOp46DRYFeMyNpYXHkV0331IN1
	 2/6rKvXq2uNCyoheWPEUMqTq5cN1ceGkWzFaARrnes8yZr0LBCHBX6iMsaPTfxvN97w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drr1FQht;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A2D606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A2D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drr1FQht
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so1590181eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983206; x=1798588006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jTkTZVyi1RFfnqTEQPkl7oDi5RaA7Lt7ORZYlw3fDGw=;
        b=drr1FQht2g1AG1MrdYTO4wrN9u4RnTkMkavMn1dMzyygn9gPj/AhHQgc7AbKKPXZCN
         6AyYq0jaN2AG+UHqLhE9BwnvdFpqIlhsd5ssKbAM5KGPKZCnoaswQcAHivq0ORd56RTx
         PnCdObZGMlqzovSfNS6IYv5QdbvKWoGWkuStbKaWO5E0Sk1mQybclRv0zmcc8b0x4auu
         ZrDNsr1C8U6TKv7yBJW6XqWPeKj21I/BuVVMJE7ZNBlse/NLB654zURjiIfvg+J8XM7F
         Aq93Fsd67oRj9okjRRcCrvamozWZ94zlhkBE1gM2BJEPADr5EdM7vGQmPby15PCZlWac
         /fgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983206; x=1798588006;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jTkTZVyi1RFfnqTEQPkl7oDi5RaA7Lt7ORZYlw3fDGw=;
        b=EqlzNEb1SEbCXiONP+n8g9g5h+vO5J1uarN4uego2hZ2T+lrTOvitUAbq2EmB5NC1J
         aJW9x00aDwhuvJ21Oq06+t2UKckK3K+s6tADKMcs/sDf9M8VeiVPf+r5TmMAyzvKt8dv
         fhIDfgOo2sb2YoeGcx1e2SG4Mbyq1xth+HincQTK2yREYq4CCLlo/nAhfD7Mfo/woxkS
         9t76CXJxfPEa5Vnsa2sNHVhKC5QGaO2hHIfiyJd+DRO2rGt4p91X96o70aP3Dbw4Lvfi
         WmzAxHFJErIR1vgxub3SiSrDdt2EGWAXwCVTSk+/cPo31ryVUcByl6c5hlZ7UbFYXbHZ
         75vA==
X-Forwarded-Encrypted: i=1; AL+hErFfmYDTI8Pxx7t6sUnoCd8vHLLEFZkrpxddgMAoSb3Yy6UW9N+W0CRdCo9oy93XEE3LHA+MVqJ31FU/EE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFOby6uc3CPLbsbXcPI4KlHKzzCQ24SEkgRXGPh1zvg5V8Czih
	PhloUB0hw1NiMGHhZlIFRWNEWy/OvrTkmNgfpwn8VbXAYKQyPymrkTmWHcir/cIpsxB3Fw==
X-Gm-Gg: AZFdTZe79NVJ1Ts/X2A5QR+DYSFDKL/ii1MXiyxo6rUnNCaLMw3NdAQbaIvCrBK3qCh
	ge1Htg2KRg2IQlPXxjm2/t1UiDlC8rut7Uh9zgA75o00tX11HVqaifLKJvc7HyPJXJVuZ+QCwkb
	PMrPvN7BaENzTTf5jTSzSMjpzqByJfGUwBK2y3h90zeBjPs4vUmpXfYU9v0o3Xi3GxbQMiuMbwR
	qB+judF1NaFYrY0mslq8ZbFzA3ZjLu3qf5AOkuhMzuvqKsp91bT3SNZmsc0/8D2eDFLhrgnL9uq
	UuqmtclD6N3GVgisrT7FaFKyOLdcRub/GgbInh8/CUhkEuG4p8iHVuakGVT+qOkFaM8OwO4BPa/
	/umxN2Y7/NgQvOYCx6otjMf2fYz2hcsYZZyhumTJqLXvuTtHnwO1D0uW+X5XsAE5zCZa6Y1GEHC
	Pd7J2kDeexQeoTLW+WPjTFcaHPHqAYHp61Vb0dwCNrgds1E0CHxA1INdRk4J9c4uAtFW/w3NZ0I
	Z5ghaph3qddymV0VtPl+vo9m77itR0/zE+8uXIZgoBF7o0ii3Ffah7EiqvwKeTmQQknM4d8Wjl6
	6FwWvG8iT4yjH+1VHAnTkvr7UmqpDs+xO10XJ+dl367oaHVirZ4FmPjenPUfEnHOZCviDXPfBTV
	+X+pFyjSkBgnIFvqZ2Q==
X-Received: by 2002:a05:693c:2211:10b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38b2790ab01mr3540794eec.20.1797983206068;
        Tue, 22 Dec 2026 15:46:46 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm11322573eec.15.2026.12.22.15.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:45 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 2/3] scsi: target: core: Release ALL_TG_PT registrations on SPEC_I_PT failure
Date: Tue, 22 Dec 2026 20:44:55 -0300
Message-ID: <71411351-4cc8-4a07-ba79-6e41575c569f@gmail.com>
In-Reply-To: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
References: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a SPEC_I_PT REGISTER with ALL_TG_PT=1, the registration of the I_T
nexus that received the command comes back from
__core_scsi3_alloc_registration() with a list of registrations for the
other target ports of the same initiator. Each of those holds a pr_kref
on its se_dev_entry and, for an explicit mapped LUN, a configfs
dependency on its se_lun_acl.

If core_scsi3_lunacl_depend_item() then fails for the receiving I_T
nexus, core_scsi3_decode_spec_i_port() drops the pr_kref of the main
registration and frees it, but leaks the registrations on its
pr_reg_atp_list together with their references. The mapped LUNs of the
initiator on the other ports can then no longer be removed: rmdir of
the lun_acl fails with -EBUSY, and target_core_mod cannot be unloaded.

Release the ALL_TG_PT registrations the same way as the error path at
the end of the function does.

Fixes: f32ba612ef0f ("scsi: target: Fix crash during SPEC_I_PT handling")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 1b2d100c7c..40b919e78e 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1556,6 +1556,13 @@ core_scsi3_decode_spec_i_port(
 
 	if (core_scsi3_lunacl_depend_item(local_pr_reg->pr_reg_deve)) {
 		kfree(tidh_new);
+		list_for_each_entry_safe(pr_reg_tmp, pr_reg_tmp_safe,
+					 &local_pr_reg->pr_reg_atp_list,
+					 pr_reg_atp_mem_list) {
+			list_del(&pr_reg_tmp->pr_reg_atp_mem_list);
+			core_scsi3_lunacl_undepend_item(pr_reg_tmp->pr_reg_deve);
+			kmem_cache_free(t10_pr_reg_cache, pr_reg_tmp);
+		}
 		kref_put(&local_pr_reg->pr_reg_deve->pr_kref,
 			 target_pr_kref_release);
 		kmem_cache_free(t10_pr_reg_cache, local_pr_reg);
-- 
2.55.0

