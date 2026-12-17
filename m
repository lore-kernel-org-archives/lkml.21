Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526821;
	b=Hkvk/23QvTQ2oCAZOKZ0WvivGezu+pgdOvnrSsYW+pDYXd1gH59UsGeGvCsqBotTCm91
	 fuWwPknRv3Z+1Wc5LZR1vxCWxyikzF8mz604cgBn+NNYAGr6lPMMul+54OMKhEp+FRKm+
	 BZ95hHpZhKzYfgQMjEdX0xeWi56Mf8WHvwY+WMKGmKu7UPVwgSF32gUI6tV8dqEYOKoGv
	 9yh/DtRRlUmvYeMvl2YKbBrmqnaFuRqP6YIBNQ0Q4jH7rKaBkEtFlNP+CTx0LgX0VrnTD
	 2kXBlEai63cUY4GNRRmAzJaSC13CC/VKBHXdfQ6YAkZoDiBjAvSXV4CxoNPtPgaq23g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fE2y3t7SKC66O7GKUxQrcH4sDQL6XPUFLNJg0wX/Eco=;
	b=wBgR1AT5MmUiLXkfk9+kzwuofDbnHsYj6hupkhMHU0W6b3axjqiAaw+qbkQklTMgoCcC
	 UNTPVZqfuab5r30JBOL5lIfATxnHwMXgVwUK8NsueRjbw/eB9eG93lAGE//nQ101Gki5h
	 asmYajxtx9pizwtNRl1lM3kfBsYLwHfBW01ZPs7sP8LbOkDMvUtuojqe028CJHOd2AmbF
	 2qjwyazXkzxLq6+7D8bweFmfB2/63rXhxDPRpuJCEgwK+AnmarajIQsV2UDblHJsQeykP
	 38+5HAFF3beAUciiDG4L6dhPqAthbZYTpdvIW/ipUi/hi/RCuheNNr5u0S4SuoN4NZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LEUhl1wM;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEA9606AFF0
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BEA9606AFF0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LEUhl1wM
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491971ac844so801551f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526819; x=1798131619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fE2y3t7SKC66O7GKUxQrcH4sDQL6XPUFLNJg0wX/Eco=;
        b=LEUhl1wM/TrP1lhSuyXjzefyvwwLkJ2/Q+35YvS4ffOpd/0R+z/0ArVlQyWe2ihNW2
         d4N6edY3W7qoTjsMAgT6gilp8VH7uUhNq9Cc1+FRxYTxc4J2vSjihlPjDEHPxuTO5qd8
         Exx12/PuHJPsyNfAvlQqLlxaXur0DLmbgLcgRLflTz7ofwPDfS1VxkAR22lHLtog7KkY
         GERaHTj5HVjTq5XGLM6wszA8R/vHabpgwOADZq0azjY+mTgvtGLw/+EG740PsA+7i3NE
         4jmFLWJqo7SJ/Fc9ny1FTHb02OWoItYHirbfshl9HvudEpwzUjsi+mzBqbQk5RlMUUlI
         HhnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526819; x=1798131619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fE2y3t7SKC66O7GKUxQrcH4sDQL6XPUFLNJg0wX/Eco=;
        b=XRqECxMorJvJEgXMXrQowjPDlPCV3oXCQedWZrXRqlscyeB1z6IbKxlkpSmMEbnH94
         2RovqIkUeTFEEEfeh8p0bofWEJ+bHVQuiacryJ/XuvEoVUxLPlbeFkaWn/ChwdjCRdMT
         3ZeZQbnKdsITpzKC8qRWr+hiT0K5u84egLdAU8HkmLGxh5ZwSFoxgYdIWDem1gdxHTYK
         SfaXtAb6WB6pWXOa5BvR6PqkPa3TQLdPj1Hf4zMCrFL+CYnYafBZrpKVsVXmoTzP7ULv
         uuB0zylP4mel/PQoQf80Mu4JqAmIjru3UaOcF5cN6u16KpvIaJ1abV2t/pkGzQH2oEmd
         yi9Q==
X-Forwarded-Encrypted: i=1; AL+hErGHG7EcFMjvmEN0vUhz3YmJGmV46ugoyCAE6UHWfrnAymI8WDpHq904kozN8ZNx+BjxDiViWPTXkKzi3zU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT5BPccoTnwDs4XvMZzTuS7ctsNlll2/RJ2V3neHzrkzgdEsyI
	VG0FZwNrjcXQXasjnbBGJg84RBtMJHYG9t0sBioQukR4o9ErJqnS2yp/IQg4mvUf5z8=
X-Gm-Gg: AZFdTZfnqKoHhJCLAOunicMXGzyz2Voje7zhfd1QdPVctb/0Ol2lhEoV2LPi3TBjYRe
	gVmiNOOvLeAJKSeJt2R0F3GIJ0C/YaCH5eNL2QnovawrecYb2aE6ffiy8k7T4ZrHzH6KQ7dUeoe
	ymYIbY+hT6j/CU8urzZzjqCNgPnQxiWy0/JZxKx5ZvgLVwaTImBPbuaamZRJZSVQ0LzVB1t54AI
	iNZeyXB4/cz8wCIQT7PheiMsCEbnl2MeSbBVjKZNlMxx8ZCOLaFga5sAjN2ZARU5Zw5UcsbWWVq
	9AvhzTMEkllq1kcX8wD29mQVEkByFBc7UO/+PMfBRJrsU0V6ET2FIwhnjvpHL0f6JsMkP+VtxUH
	+vDFziloqlz7uJePK6pcUmqIOlEwHJfjpZQO6Kb/pezyd7xY3k8CHM6PDzheFuG6rgCjB4xhArN
	IO5PzrwmVO16MnPrj64bGktvBBp0tBYbHMXoLMn1nO4NhtA693CwZ9CcnJI5hCdVKZLyrC2+Dnf
	cn3Osn5nbFe/BE7qDBX1QR0gSF6dLpW7tFWHe1291ZbdDOahH6i33y+kNG/sz8LOKl/5R3sIfTF
	++OFOzM8VDdvH+mRZdXQgbpDhD0uTRdapYm72PPn06OpAQYEDvsNPYFkv3RI+I6wRS7rjJDfi3Z
	6hXdt/at6B4MBtHIAGW/7a5prMnlaxStdD1oMaU8akH9heI3gRd0=
X-Received: by 2002:a05:6000:2c05:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4ec2001b1cdmr4874999f8f.39.1797526819549;
        Thu, 17 Dec 2026 09:00:19 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:19 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 18/43] ceph: ignore stale OPEN replies
Date: Thu, 17 Dec 2026 17:59:30 +0100
Message-ID: <20261217165956.2732454-19-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

handle_session() marks the session open on any OPEN reply that is not
a duplicate, even if the session was torn down and unregistered,
closed or rejected meanwhile, or is restarting, and wakes its
requests.

Accept it only for a registered session that is opening, reconnecting
or closing, and check and change the state under mdsc->mutex.  The
authorization info, TTL and features of the session are still updated
before that.  A later patch relies on this to admit caps again only
after a valid OPEN reply.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index ccc7ee162fab..71778ed6387e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4576,6 +4576,23 @@ static int __decode_session_metadata(void **p, void *end,
 	return -1;
 }
 
+/*
+ * Called under s_mutex and mdsc->mutex: whether an OPEN reply is
+ * expected, i.e. the session is registered and opening, reconnecting or
+ * closing.
+ */
+static bool __session_open_expected(struct ceph_mds_client *mdsc,
+				    struct ceph_mds_session *s)
+{
+	lockdep_assert_held(&s->s_mutex);
+	lockdep_assert_held(&mdsc->mutex);
+
+	return (s->s_state == CEPH_MDS_SESSION_OPENING ||
+		s->s_state == CEPH_MDS_SESSION_RECONNECTING ||
+		s->s_state == CEPH_MDS_SESSION_CLOSING) &&
+	       !__verify_registered_session(mdsc, s);
+}
+
 /*
  * handle a mds session control message
  */
@@ -4782,7 +4799,15 @@ static void handle_session(struct ceph_mds_session *session,
 			pr_notice_client(cl, "mds%d is already opened\n",
 					 session->s_mds);
 		} else {
+			mutex_lock(&mdsc->mutex);
+			if (!__session_open_expected(mdsc, session)) {
+				mutex_unlock(&mdsc->mutex);
+				doutc(cl, "mds%d stale open ignored\n",
+				      session->s_mds);
+				break;
+			}
 			session->s_state = CEPH_MDS_SESSION_OPEN;
+			mutex_unlock(&mdsc->mutex);
 			renewed_caps(mdsc, session, 0);
 			if (test_bit(CEPHFS_FEATURE_METRIC_COLLECT,
 				     &session->s_features))
-- 
2.53.0

