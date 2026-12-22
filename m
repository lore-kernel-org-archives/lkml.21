Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935112;
	b=cPF9SUcYgCObBue4RPQJkWRIH6fbdc7uXKXi4VIcsIEQ8t4/EovouDdhJ94SNdN0J2LD
	 1jYwOnrbGJzHbdK7Gz9yvxlZXNaXpoPcdHpl8/HYlsMi0IRyjP+fg4Gnf3xE3Rx4lNaQn
	 1Voc8quTTChl+wO5HYtbYQxas3RhHdll6COI004kMVzdUtf+qv2zZycQpgDAIVB4c+VFg
	 VisASjLEI3eND2E1s7oNHe8OKpb+DD+bO1I5vJG1/FTtP9CmecaTFHcVhTZzqB5L80UF1
	 q+Y3Jwv62rhjBZrdFBwch7itdj3BET3QrLwEF0ODyZ3eEsoe7dZFAl7ffw+Nkw8MNvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zCuDXdfHR8mls3FLGsSQ9SgDdEWE40Lk8EXSdGfrSiU=;
	b=JbMUGO7BnlDkYQNFiIrRSWTRWkkhMjqS7ZLMS4hSw17YijmqksH/Q68dtxB/MGYzz2M1
	 952PlOovFdgtAOmMUGYcjcUgCX6NIxcwI/gEyO0cxsg8ePWaKemIogXUfZMCCwL3fxTMU
	 wG2nuTRjxQseIkzKY651dkglpv0n1ERPJENeeT66qYlqhUjx5eCUkhUwfwcZ3xltoobwb
	 HR/LW0cRTKep5EDK7MPruz3yTmwc4NG0ceyc0QaQBvNEXwGup/1k4i43e1a6gEAhqg8Hr
	 gDzUVGojURwbnCKynZrm3/MtnXgQMNvHagDAPBIXglQgPLL8/lKwo8kz1nRu1FcmLdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5UpjLU9;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1962606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1962606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5UpjLU9
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so373165a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935111; x=1798539911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCuDXdfHR8mls3FLGsSQ9SgDdEWE40Lk8EXSdGfrSiU=;
        b=l5UpjLU95HKkK3C8RvBwE0QWwVBGf+UmbFg1nZSXm0TzuFoPqroKoCXTY3wDBTL9ue
         PBKqj6t5lwEPzM03ygN6B27M/FozmYCUWUUImtGTyFvixr/p/+H2NS/+D0qq7TAQoNlx
         /8eGGH4Sjx8+OdRcyzI2ualb1HvBsEoFOMCGLV39iFxeA0Rb6Frt0AE3juGS7AgUHEQB
         WVD7rfADWGViNERryWuKvZ8Yh/SnyY3zdD+T2vUmXsk7l8oOtv6Vah6xtJrF5FwC6inH
         dvu2F3913+YEKq2+95S74UiW9CuwvrzhGJkUqhTgs8la0czd5P4D4NMzEvjEbRXmShY3
         ct6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935111; x=1798539911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zCuDXdfHR8mls3FLGsSQ9SgDdEWE40Lk8EXSdGfrSiU=;
        b=wEvklAguaKM+yVV62hisxK1FUuL4FGBiXYX2Kfh1LkSoWMA5KwGkdBnAp/FyUHwGXN
         QsQMAKHJrhhz5dSvDcRS6kR4F4gCV8NWwnH9oFfh48xMzogMVQe4XvYWqqcLiMtUn4vU
         OPRdluBx/D/mzBmzb6DE+SPSRNyXy60lkOCko4K9bd9ZJut97gDMO5tqdCoNTyc54AQU
         jGIA7DhbbgLZk2IgtMAeo2ZqjeGJ+Gc3JXBcqZXwlsnmZs6A38D5Ft9Ycau96lcvrlqj
         zvPXvsemvPVcN5qbvlIHpldqquKlkL59ONACkyMa0tH4hP4MFzP4/yDg9Y8FVQinjOd5
         y+Dw==
X-Forwarded-Encrypted: i=1; AL+hErFFy2Ss82IgSDxGA50HKF07x27bXZ1/BQB3GWQ9cZvDMJ4wh2eK2lh6yovFxkpCuf8zFpoTO6NfGLu11Ik=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEaImOdZnHAvAncdZqGtS5/vKCwU2RUTi8cxb+0DWMcND0rCFd
	WnQMjiUUfpRP/BbkCOPW1aWeDDhUioeIN9tCGxBxnds2tTUSde+BdmSc
X-Gm-Gg: AZFdTZdsl7SHnk7uxFCBCI3xbNphpXkwJe4gPdQUiRoyyRVJRhUFNwg6SRZ+owrxLDv
	ZubJo26R8FqrHxZQ5c4mS7IDr/P0eXAX7t8zZxiYoP7UrfMvts1RQqlVr2ZmfIzyIWSMNYan2iH
	I/ov7yJmPqID+FIfGd/H9p1xcwjgmix7AcQiGdwduWlA0zfSuRXfvMs9Bu9SLic8TJFKo4I1/AX
	mX4K6QU2eF/aXGU83tEUMALZSqrLxHYJVxEjkFkiu8rl0ouVLU1Uvf0HXaamDk5shH4fPY+SyIZ
	NjbAL4MfX1AkZHdCkahOkMRrGhZDqVqFppe0eRJAXsJcBN1zcBv63SLMmr+RhSMRGAmqG+PAKzD
	Rvf1gDCffy9CmM8jvpGMlFwKjHRpQMiawHgINMCB4TZTqPfXwqm4m7EEZtCkvxgeoFWaqbRsUXt
	HPSYgct/ECZibV1qjZfyx2b4mRzKvJFNUd+AhKodQ5cFrlIC2SEVUByTgI2uOVNfB6SO5wEy1xC
	vTuQSWIOdu4s4cEFdnm/cIqRU9QKTniyb2ZXJctBJsPSsN8c/futCFTHzh3b4+K739Zuj3mWpxj
	0Lh5oBm4upkU71f/jWk7w/I0vgnkUdj6C0JbaZN/rPJc8w8PlnfGv2c=
X-Received: by 2002:a17:90b:3d8e:b0:3b5:dd3e:91a5 with SMTP id 98e67ed59e1d1-3bbbb4a13b4mr1514533a91.33.1797935111329;
        Tue, 22 Dec 2026 02:25:11 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:11 -0800 (PST)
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
Subject: [RFC v2 08/15] pseries/papr-hvpipe: Hold the RTAS lock for ibm,receive-hvpipe-msg
Date: Tue, 22 Dec 2026 15:53:55 +0530
Message-Id: <744d40facb61f7b1fca6f07abde95344cc6ed21d.1797933993.git.ritesh.list@gmail.com>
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

ibm,receive-hvpipe-msg has a lock in the RTAS function table and
rtas.c expects the caller to hold it:

	/*
	 * If there is a per-function lock, it must be held by the
	 * caller.
	 */
	if (func->lock)
		lockdep_assert_held(func->lock);

The driver takes the lock for the send call but not for the receive
call, so every rtas_ibm_receive_hvpipe_msg() can trip this lockdep
assertion.

Fix it by holding rtas_ibm_receive_hvpipe_msg_lock for the receive
call.

Fixes: cebdb522fd3e ("powerpc/pseries: Receive payload with ibm,receive-hvpipe-msg RTAS")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/include/asm/rtas.h              | 1 +
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/arch/powerpc/include/asm/rtas.h b/arch/powerpc/include/asm/rtas.h
index d046bbd5017d..3883fcfec2fe 100644
--- a/arch/powerpc/include/asm/rtas.h
+++ b/arch/powerpc/include/asm/rtas.h
@@ -527,6 +527,7 @@ extern struct mutex rtas_ibm_get_indices_lock;
 extern struct mutex rtas_ibm_set_dynamic_indicator_lock;
 extern struct mutex rtas_ibm_get_dynamic_sensor_state_lock;
 extern struct mutex rtas_ibm_physical_attestation_lock;
+extern struct mutex rtas_ibm_receive_hvpipe_msg_lock;
 extern struct mutex rtas_ibm_send_hvpipe_msg_lock;
 
 #define GLOBAL_INTERRUPT_QUEUE 9005
diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 8f9a7c11ae16..4151ca345d6d 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -222,7 +222,9 @@ static int hvpipe_rtas_recv_msg(char __user *buf, int size)
 	 * so that pipe is not blocked - this func is called
 	 * with NULL buf.
 	 */
+	mutex_lock(&rtas_ibm_receive_hvpipe_msg_lock);
 	ret = rtas_ibm_receive_hvpipe_msg(work_area, &srcID, &bytes_written);
+	mutex_unlock(&rtas_ibm_receive_hvpipe_msg_lock);
 	if (ret) {
 		pr_err("ibm,receive-hvpipe-msg failed with %d\n", ret);
 		goto out;
-- 
2.39.5

