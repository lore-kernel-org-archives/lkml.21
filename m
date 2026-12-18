Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596752;
	b=ELHRwR7j6rIp03CNcOijSJtgMr8M9IBTSKnSCWMS9KAfFg665AHaSruVzij+A7wSyMCI
	 CrMQ6K/N0Wl/cVnOSmMg3XzYJe+7RZ0e4KWs3w8gj2wtkY+dZVQpz791x961V07zD3Xcq
	 6tNd7fUh7Vy1YUWiQ+tPbqjHOieuQcdISNdg77Z97HHwl+v/6GFFKf/JdHDb0/ZZucAbd
	 xDlIiXVZG4/tPXhkP8T/Q/OJsl5pABQQlywCwlT+hkq4DqVhJ6FBEHt1TAGlX05rlcngi
	 euU3oMQmjzhpcHp7C1EnTWsQSXPe16avPxK9U/6UOlmK/GALhwdo4ERZo8Pa5DzlRyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5AZ3FMXSnec/PMs+q4owJBnSnvwjZa9vwB3jQRNFkVs=;
	b=bA5CjuIuZJ+2cwAx/K8ZPIZRE2MSYDNcV6tkfdAVIs8eSKkVgsxBjGfXVHCd4jtiCVsx
	 u63ZNeyVB5T8NOY1Fh3ODt6vLzORUJiy4YS/QaDkpNAXWFowtr5YE5Vca9Bu0FllrTsQA
	 JiZWVRGUc6XLdiIg119RNgoUVa2Z7PvmfP6FnfcYXsz//qbzmn6S8LBNLWRRlKe3okbhQ
	 CoHj8RX9CcsIqeaUQBkfJMUe9UMD/rOV3rPBPPB3I+BPnAIYAD4E4dX41X16cx98dcPJW
	 C6iT7LeL00zOmp1Ld/GbkDhaxhsX39oW+Ql+YeJofJ6OM00X2GQC0aFFO6CpAN6FEgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=JMxkXQm9;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B23606C956
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B23606C956
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=JMxkXQm9
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so4188085e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596751; x=1798201551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5AZ3FMXSnec/PMs+q4owJBnSnvwjZa9vwB3jQRNFkVs=;
        b=JMxkXQm9ghYJs6aahGTdF9cG7fPwOiA/NlNyOH9ZN+1z1RzVYTCxXqVj4EUFekwdCG
         g9uIB9Ag0bkWoqfMuUEzpVKyyfCAGldm0Zp/3uhflOSABzSS1n44taWxroqs9mRghKhp
         VcnFLW8rqSiL0P4+4KbdfirYs3nS36dlWTxmf68D7mnckeQWuVaOYYncgtdWQq7daAKo
         YT5GRpQIoMDJiyZqxPd+AzBc2Pp4aoRKubD9XrmWSHIHI3gDtBYppFhe+AhyUx6m23IJ
         VWBuuua0Ru/TYUUOO/usC+GycQi8yPYZsEV4EHGV9BctMvJqcE8EjtgEc59QMREUcQ8w
         jqMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596751; x=1798201551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5AZ3FMXSnec/PMs+q4owJBnSnvwjZa9vwB3jQRNFkVs=;
        b=Gr6tjCDJsHq1fER9B7Z8C30GSAXzDit2KmCeJWy191+N69tq6pHhetc6iwcOWEK4ms
         XyPQVREnq3TtNziarsZUVtGJpd13kdzxLOyRWX4GIupD9S8fqFTbui5a8L8BjS1NPhXN
         G5Fjcpay48GsTD0KShKnvLcQat6JsspfSOTOZIjXBglasNYQoCy6sAOKX7xIVUBt9jF/
         68eUnKXUPHrcV5zkUTAkApJsT9mu+dqVGqPQTD73yxwF0365pf3nLlRa/yC0Wrw8/na1
         iP/Q1kZ3UQa4KDN86W75/Ij/1l3CfgNv7ufIa5H4SZ/I+btXr94BS6OxJ6A88w6mEpoK
         wo9A==
X-Forwarded-Encrypted: i=1; AL+hErHSXJOB/65ZO8g41Or7dEvbx78oPUzXX3MlZ1RpscQOtSiY4KeA3NKD/rVKssbjbd9MWx0Jg8mEu0JYLew=@vger.kernel.org
X-Gm-Message-State: AB4q+uE84sbmHMFakk9sF5qv6tJi5SlOoAKPjRCD3GU0odFkMB4gz8LC
	3/HGblHHUv8bqp4JiXY4jBldvnM/63oxiSO5fyWpKcod8d/6l7Pfh0FbZ7/RiQEEm9o=
X-Gm-Gg: AZFdTZfoLuXlS4Gqji75A2j5Z6q5eptLhaPMQvEZFXIFzzU+tnw4QT21wpuMKq3RvAJ
	GCrlm5MPojnSaXddohRuIQvWSy77azabJTofTBmD3Zd7jZZAwraRzoQ9CxmaQqVY64uqoJ0S2PT
	8g5UMceU8FW8++ewigwk3H0NJH1iTjZe6rcZq3BPYMMzOO2Ntj3tL5ss/1tpe83mQ4JbpXnl8mU
	vO/cAGoGSrm/4nIjWBYeY4iqFm35DFGp0AlJxaX8PwlG6THEx/N4ijwJDVA0YgPH2e+75Rui0Mp
	SXrDUs6OykrH1VBsM+njg2xP6hwE5ETk/cwusl/bn/T1osR3kp7Ss/BII+0yaqKM5Tz03DFqCmT
	BNm5kC24UE0yjXtl9uUeG/cgSxNv77ITt2jSGrvG1d+U5bkHVbCQE5JAQVpqiw572ToMZYUjrQ3
	wLl0TbjK1SEyp2oEB5gw8sylOY1b06Gy91BRyZxPjaVqrrauGdQab22fVRJVcSIB8J8aqkd/3W7
	8R0ovube3CzGyHqLgI7FlGjIez5GNbgNidifyaYRXfTTGLp77zY8EqFmD1crhz68rYVQFcDLDZX
	vCo9OTE2iSFXdSZCSmo1CsezxgVNetz6pOiWKspjSZx5+51nQDX0twydisWD199K44FrXwMB5Vx
	kmlTvgjykLsMsc2SPioEO+eQB2KC424M6RwZs+Vhxn/ApuMSIAEM=
X-Received: by 2002:a05:600c:3510:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd9e0698f7mr89611055e9.1.1797596750754;
        Fri, 18 Dec 2026 04:25:50 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:50 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 24/51] ceph: ignore stale OPEN replies
Date: Fri, 18 Dec 2026 13:24:58 +0100
Message-ID: <20261218122526.3429257-25-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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
index b0716db87ad0..95bb6d408835 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4584,6 +4584,23 @@ static int __decode_session_metadata(void **p, void *end,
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
@@ -4790,7 +4807,15 @@ static void handle_session(struct ceph_mds_session *session,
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

