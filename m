Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839567;
	b=ZxPaTNGvdDmIlM4jqwwSUEwrHtUhsZ8LgNYDS1TOnVoRBp6NDLddJr8c7+JyH0ToDZjD
	 9BY5FqBeqIEpvNbYOnuQWwjCXt9MBHSPikV/78YlrsaCk27WUbf/TcAa5pK1vsWdk9id4
	 Z5GcN8uuIxgxWWUvMqQexcPd4hryrttohULRgKa4/bk2R0SzHsfQki2cTJruBsO69y06r
	 ga42JEGLNvTCP6b5euNnqm5m3iFxu/WHTwQuQTRwmCga56iKbvErHTvXl26t4maNGMy05
	 U3Y5Udj97xAXjDr/IzUsTGlsqEoLQd0F4ANx89frwQQSbT7qYDUuWsiPfaOQjBaXU8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ks7CJMd78BiqzGVU6Qt7kZcucoHnpOKniKIZNGnc/EM=;
	b=Uto1Wv81nzKM2OdmhSGRxRuJicEJmVENbPjFsr86h+4JQP9GeRLEvB6mcLEenPHVjri4
	 yy3HqC8NZ1r93ynz1IKla4aDol1hmEo37cMC0/fwYb3yV/OElYra3ac5AIiwV6jWVSnRv
	 zMFrMIO+kWwZMS4i2CakfDkjfdFRR9urZ8ecnCrYDyojC2pPEQkK07ANKA7F5yS15EVUO
	 +EdEhK1wZnN4U3q5DUegcqWW+nP/DvdiQ8olbxfSEeD4Or41MelR1+gbY68dTANDws6H/
	 /QvWyPvzVby8V5bXly3mCtm6+NymZpuPNOhTHij3nwyqHtougM7pCcO9c2itySNWI8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=VZl3s7Ku;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9566160A381C
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9566160A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=VZl3s7Ku
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso452936f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839565; x=1798444365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ks7CJMd78BiqzGVU6Qt7kZcucoHnpOKniKIZNGnc/EM=;
        b=VZl3s7Ku9SPfDjizHVP4omKwGe9l1RW/PdXFxqJuoL5OL0SQXo2yypswVI5z04kGc0
         wq8816tE4hAD4oF6s9UNSFbVdAzT8XXK2ZbCjPUQj3BElADmIF9t9ni2+xpDJi7sWz8T
         Jxlq67UqWYjOgtcS7sUtl1eN4cxv67uLoodzdjIf1j3bmJBZwgdKmDo9oA5RiMFPgD04
         HvAfW4YJmZoNBnVVOA+OvNqQTOT3MKeXdpI+2Ogj67coCXtl1EU1w3e5KglFzgMy8Li+
         4AxEzGThuJnMNHJAaeEYwJxav875eRZguJOnNxGuBO+W4md93ZU+SUXlpCbs0mQXWaVx
         HKVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839565; x=1798444365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ks7CJMd78BiqzGVU6Qt7kZcucoHnpOKniKIZNGnc/EM=;
        b=FjI1+Xr1JK3baH7G6N7PxpqA3kU7hrEp9tFJsn8C84z6L3H9Ou0l87/msSu+mpcAdO
         xoKqZXclEcc3iRd+WUM7nv5KT8MqcqD9vcB/CnFxmfiNiiwxDR++NDLIlUyHp5/915KB
         Q53eJlcpL1bPe3CpGa4lDOXPimIA+duVxNUI+vcgbASG43M60AzvV96Pzntz89Ob/Qj0
         GJZx2EfjNgkgtgksIoHqpMUA8NtNRdbIL/OEt42qy8IjeUdDmDurdAZ2BZFHp/vrcSSZ
         4UVhyDi/zmG3E1UF5oHUl23U3tA+l7v+H40ChZrX62K7aqDM0UvaneeU5hJLHDURBhIg
         fifA==
X-Forwarded-Encrypted: i=1; AL+hErG9PR2HSdC11huWJdbjliZ0gZ0/chM5R/mwW5n0nK+QSCRe6UU9JUXsE/uM7MgYJ5B0HkOVHOrzy43JsBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMLoJf+dkQN0WKb6dqNuP8r7OitIDP4M3ZDjjqB7xCeHdiach0
	3kiPzt1wklQztmNIWkBiRPhqwKOPKTrMLPw6FlLJn3oXAIVXf1CX3tWgSumKkBETpNc=
X-Gm-Gg: AZFdTZdOvADj7agZEVESGQiMz2k383eBKvlKB8TYw/0fbSBO5rLPB/bczxdL8ocDwfA
	rYpoWOrFeid4HQAjmyM3nHphBP3p/w+4wBGtTLHMI1GaAXm6jIzW1/Xv76I9pU/8dR1B1ieOxML
	/mbYTHfZth2ZeQDj0+ZDM9mXlHn+piYDXXwg42aiOZaM+ZpKk/kWxGpDd/5ij7UTu6FYouucKjp
	kLieb36lOkk2W4qEDTb2AXnRJfvmNSdVPvEgkeSZU/UkWTBgfpanyuIXqY/q7QENTwVs7IlxtuK
	Pes+WOVL1k3tIrl0e5M+D+gqNNZwHQz5eiA1vPIrfgOyz4KWynrb4GoyXYlXVhorHg+Nh8EjBbA
	TRn32L/fBr13O4n8Pl5jMfWeF+ewQf+mpNEAIMnnfJFXT4j6IfSxTsZnfOYDjMHMQ7c3K55WVk2
	KjqKrJYSpeAdhv8yUTnpl5wGmjYadFQowQIIxf866pDJFw+BcB0RxnfdQ4K08KUxnD29fxXkIKZ
	EG9faPlEZPZPkFA/cBruiPg4t7xtvXSH5Q5U1agHOeNoKIC60GpXJvELt5P4ZiE+lLwbkWJ5UY8
	hu9CX13p81lSgglp2OZU583J4Mdqodsw7AdKx7bTha+4DI/lkSAS2eGBTo2nXrKwK/OppYwg6Ci
	A/OoXIG2fflAQGvd0tG/1XIehSf9PdbYRfyWjjM9bsEdyyLabEnU=
X-Received: by 2002:a05:6000:26c1:b0:4eb:d1b:e52a with SMTP id ffacd0b85a97d-4eee00d16edmr10025937f8f.6.1797839565098;
        Sun, 20 Dec 2026 23:52:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 27/64] ceph: ignore stale OPEN replies
Date: Mon, 21 Dec 2026 08:51:32 +0100
Message-ID: <20261221075220.308494-28-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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
a duplicate, even if the session was unregistered, closed, rejected or
is restarting meanwhile, and wakes its requests.

Accept it only for a registered session that is opening, reconnecting
or closing, and check and change the state under mdsc->mutex, which
guards the state changes that don't take s_mutex.  The cap auths,
features and TTL are still updated before that.  A later patch relies
on this to admit caps again only after a valid OPEN reply.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 39688c5f22a2..b7a5697bfbcf 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4595,6 +4595,23 @@ static int __decode_session_metadata(void **p, void *end,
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
@@ -4801,7 +4818,15 @@ static void handle_session(struct ceph_mds_session *session,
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

