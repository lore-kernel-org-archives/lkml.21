Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839548;
	b=3L98sSSeIrHV+SqvQfIwO0ljIsePMo7ckrq6qCiXv/HQRFhxMDwjDV7dTu/ghwMhUG7+
	 GSzbrZACp6/TCCg1+lbRTSfQ0pTxnJHDxPZdp3OWMOmbzUlqHdsBHfkVd7b/N5jrZRVnL
	 klzdQyb75XVvyJyXn5sbzgaNgRO4TdhzFliA/I5ZBvRpHHCE1kKa4yq9XCi67SPkOwUd5
	 YuiiFtzzf5h3OXe85SpmIMTZAV3zwWre4LOs69sFW27Gf3gOMOImAUgOtVoKDoDhvUCih
	 2xxhPqtD9ghFAO8YNOOcJwVsTzwyunRT9RNrFH0MgREUJMv8On8B5UcVt8MNomrNHtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
	b=1jca7pn5/ZbncDGwyq571U4pAx7Mf0Du5g9Q72vELaJbxOM/MmGVvBF32IyNkFyVXanE
	 b6XWJyhTkRQx6tt3FwQEAmi7nXmIbz8KpZobIrrXCSL2g9M9gAjF/HCjlVhxjj3MKB/bu
	 +yPXF1pC83dFPQu+9VQRp5GkTtj1Yev2zSTCmYGGaT2ujxOH7MvY8H6V5yK9KYGacR//b
	 LR0JeonVPJP1NEFpBKsXGKUqLKAN7bhRxgFH9dmZO4QBRqg+mnncMqgAFWlYHUrvpa/Ih
	 /FqhCPy/BgiHnUVNpKibL6SnMd7uBvRTCFILJ0mJP9Ojoj3kP1y/1Agup5aFOGpi85w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aYU3TuR7;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A2B606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A2B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aYU3TuR7
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so1693074f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839546; x=1798444346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
        b=aYU3TuR7+49d1N5L1URSglxSFmozuOOFlsCrAnlvhSYSsbjV/jR8vFHPnwl3fmlUY9
         gF+VeXlr/GU92aidEsFqRqCydM/uUnrD3rqWQt8WzCxKIUuutlPlJyNP3bzA9REfjmRp
         NsoEm5U1tvy2kRYav+Iz1c6HTpzhdmW34n76gjeFf6Qm814P3+3B/nbxgy8dE/Tvdu+k
         QNHKg9ijFFWucfx/UpikRhCRiCuClI24BVFcupTRdyZYLg4VOLPSpPgY71z/pyxS35AW
         2BEeLGPf5jtVM41DjxugFjCiEBln9y8eQfP0rBcy8oCVe2J7c4aBf/bYXfwq21VAaCKf
         044A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839546; x=1798444346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
        b=LEULNbGTgmz73mI6Iq4duQPUBlm/ikz+hmBlHwkl5shwXRnoGzfaJv5aDz7hS/SY6z
         u/XSI9Z26IJv3t07+p0mctJQELm00cp3r9CJyYqauxNqSgw/2Z9PgzBCDWGE/krRXEnD
         0s0hP9L3TXm1gtrpGGGyxMCiC+ZTcWXDJav/syiUhj/G19/eFjAhxcB/Jro4FZlkJCfa
         g3+tfA9kVvDj2ynoqZJFR/HFZuvnozQs4HZ1rqE7Cpk7DgaWqZ7q4KEDe/BoHc7hL87U
         9njBzLW2is9M/LU6XKLrs7B3uIiUVk71A+FaqC5aIGkDZ4280Mxlav+stsbqXjOYxu50
         8VvA==
X-Forwarded-Encrypted: i=1; AL+hErGIGmGgrZl+hoRw2JtWYXI6CK7G3ZyOBzgR4tcvFw5FKUMrprlSZGU7qF1EiIe7tUkcp+waI/aHeD2jxbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uETNsnvEN4vPupL5V1cIxpQhIKnYTcd94EqfJry4W3Khb4guf5o
	bsUP6NX2VteE8iy4v+DT7aWgtJpnTxjPhfIblmutlMibEaXSwec71N2JScRBTLFgxg0=
X-Gm-Gg: AZFdTZc/Q1Xmy7z5XXm1RJW32gt7DuFPj/ZMm0BEAxqY/hZnIERrZ2nTG2j5VClpXhZ
	cdP0E9cHUex+sBCuxVxRM8kiv7p0mxvjflujzdVp1+P2EXVjDXcCk82dHcLrElpQ7krWBbZ63eZ
	yUqgNIG6RvalBPfHXIs5VeF6agMARcBV1R9IM/w6TWSeF4bILd0jmtHyTPS73WGD/5wsGfaiO6y
	xt5dVlhMdAvsty5RHKXZD7xixazRbo/Vwvb0lBAMEs6kQkhOj8DCGoD7ur2h7AzziWEWzNweeJc
	cfnceOFupQupWz8MqD+rG9JjIS5diM07L6RaVYfIaiFzNPuYbHnaHKr28JAfb51Yfk27etKcg+E
	w5iLLilL5ujoJkP73ydBMkgJCzynXwJwZBEKapzk57TqNvbQgXJJGZrg9aPQ2aysJn5TEbCxcd6
	z99KFQSyUrTzZRNRifbm/x9UXmXVAGKbnI3poDYkv/ESSnJUQz+nUMdtPihY6RjzbIwUAPfTW1B
	Bsm6pcqdPFCmXanis8QPeAjTSPN498rP56ds3XlQYQ43dOnSmP410B8jplufrny1ZcL9G0EB7cr
	LT/PuAMlkjrMSpjyICWzOZzlpT3bJh+iccCfef25uFVg0Mbp6Q7NVjBC0wmetUrgTs5yA+D11Eb
	BOJ13Nwg7uGUqy48Ck05k3Da/4fGjsQqi2UB89c6mdCtieYmL5g==
X-Received: by 2002:a05:6000:4504:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4eee2670b19mr7184668f8f.15.1797839546580;
        Sun, 20 Dec 2026 23:52:26 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:26 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v6 01/64] ceph: assert mdsc->mutex in __verify_registered_session()
Date: Mon, 21 Dec 2026 08:51:06 +0100
Message-ID: <20261221075220.308494-2-max.kellermann@ionos.com>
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

Its callers must hold mdsc->mutex, and this series adds several.  Let
lockdep check that.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..1e704151c675 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1091,6 +1091,8 @@ static bool __have_session(struct ceph_mds_client *mdsc, int mds)
 static int __verify_registered_session(struct ceph_mds_client *mdsc,
 				       struct ceph_mds_session *s)
 {
+	lockdep_assert_held(&mdsc->mutex);
+
 	if (s->s_mds >= mdsc->max_sessions ||
 	    mdsc->sessions[s->s_mds] != s)
 		return -ENOENT;
-- 
2.53.0

