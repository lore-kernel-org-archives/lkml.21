Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526825;
	b=VFxqwCSMrNz4IyZGGTq89W/0uFLxGw5YrTVBhOi+o+6zibbUKAaiv+dpOsiN1TWx9G5P
	 aeNahsBxbpvDHXNrfiQbE5g22ZBLJPW870JLBy7xULTwYF9L1UddH3zpshIhcINvxA3B/
	 stMMA0RzlOUS0GbpiAMVTewPIy31sXIn857N34kgawZCEOelzzhsmHWJdkYxiZaMbSdBc
	 N5X6w7dMWH0cF6AWgvkGCIGKVz5J/8CU++rQyd1OSdhFHQjM9+2CJY3CGrNGUNEVRAUz4
	 VMZl0G1HPZIz8imK6bUddOrA7Qag3VJAXYa94cPSnzI7sY1JU8EW0U81lPZCoDTbBPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h+uUsVMC73B5bDVhMeUidWQJzyOmlyhI8MBxaYD962M=;
	b=EjkEXIgO8UZCTG9S7Q9/SHjQt7a+rRr+3PUtvafDd4UYiSJgOb43mYNL0iUMMYfAHv0u
	 nvTstn+4fZyag4KH5kibUKjZrFUszEBCx7fcylz6IsNSMcboJw/BrxIZgWBvvnoCdspJR
	 zoo/D0LaOs95sgP2zj4jkjFrmVXgpa+F1BNsy8HuHpa1og79GVcHVeIqQFeiRqma33KUE
	 yD567bDFynCCwDSX9LDPaH+Og3DzbY8GzEmmExdi19Ki7vEQmoNl/aUE3pkPRz2ny/592
	 2DBLsKYbmn6vA5V7/xQnAyWhkM+W/mtpbeBe3qpdee4inC4sil/1LitqtRhBK5xr7aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CAtj3VXP;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C0560A262E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C0560A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CAtj3VXP
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd999df950so8066615e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526823; x=1798131623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h+uUsVMC73B5bDVhMeUidWQJzyOmlyhI8MBxaYD962M=;
        b=CAtj3VXPs2UgRHgoQId51CjB/REHnjf61en8BD8STbRf8FPkFElOeqVKcnzgYK2Nlh
         xAj6ZIRb4683aRcDYs1l7gUAezK5ijCZusFHKMwZieVWlsvy6M33fuGvNcgyoqKkMuHa
         pKV6wV0qCH+JzDsz67OO93l9eYg9bKxn89O3zOGvp6ANE1CE4i3r2MZEi1/VOHBMVCSZ
         kLTKGzlYnROW2oddXFne0pLySW/djxeBwEi1q3Y0kl4xEJbz6K3wz0N1cczLqxJ0kuCX
         /l0vF1y5Pl468BI6HK0RCymQCFyVksKGdFEz3re4yqXg/ymYfMVrwHfBMQHlDzQ9E/gv
         1oFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526823; x=1798131623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h+uUsVMC73B5bDVhMeUidWQJzyOmlyhI8MBxaYD962M=;
        b=U+tIV4/CpuGSDtkVDhaATq4ATv4PUGwZzqPTG5o2gdKo1R38Z1U6fVHKuZMeAI5aYv
         Gu2UnmPkV/UUpLLPSW4QqdDhDAnC3jTIW+gryGl6/bXJdHB0WTnbOnRACiHajg0y5FmP
         jKqm/yrzr84fYBOWwhqQS/lDH+ZJ9TOX7O0gDrwKL/JaoyvfQLBAUvyv75eoUbQA/tRT
         Fu4cepUU7VV7eqdWjmhGmuz6PgMfmsBrg6wOSu7GpcEwbhHy1AKEw1rJTzDOKeTt1Xzt
         a4Nn9I6PWJEPE4JAc0I7Kghu9Yx98K5JLqG0GJYMNKC0qGyZE32SaZ0m5h1M/S4SE709
         /EAA==
X-Forwarded-Encrypted: i=1; AL+hErH8JG+34lP/DptwM0iu2CuJrmyqLfaxZJeWsCO3Nk/ftVvSbAcDbknlKcMRKJHglCkOyp3bfgkyhOKyLjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKA/ztDsB9e9wLcmxBuNTAcE9bpmnc3sgQ4fyBLqOGVRYAwBZL
	LwbbUEiznCDSARFq8N5Wbpc6clVxfcdULtvnst6h0GXNZNiJvO820BgJy/aIKSwzVaI=
X-Gm-Gg: AZFdTZd5yrtQWS9fQrEKf66kSEAetfBo3XfGYXr2U03j7CRkxMPv8Vqz/LzNxNoYii8
	RxatuCYP1co6l18/x6/ZSgxSKwqscPSWapIGImdhOjm02uaWOnzRceJRUvdOiMVXHUTxD5brkjj
	AGooft3QKRlls5S0UWA7zn3kbOaARkNhtsSICW2dRZeG8OWvxA1RdcRydA5bJbOIGynyhiGkgYO
	drgJ8+vkwXoR1k4PIrtWEqtBqQ/F6XEnH5R/caTZ5jlw1VZoVf4qX6D/w7VBdP40m64MzKVkDng
	8W5ups8t2CZyxBW5Ndtp1m2CWsE78K1JzN7shYnCT1Hb2+H7PvDLD6qR06gQsKvIPe2DkDHGbLi
	voaKoC7HpV4n0KLXKdiFkg8P1lLFNQn6ejb5k3U4JnWYHfVUdoiHtz3a0Uz04tIgo3LTceigD0+
	4zTe1SJLDqiZWmcSyHUEE3NlH7jZOBlTd45jy6YL25m13Nek6dzrEpf4pqaWqLqSb+DHqqQsHZW
	Fa3S7awbLgkZLPv+79yfnz/7I6AZpsfr/9q0ExXSpJzhLmIFLWoKCUN62haUx8rGSielpcxlKEx
	yuuJURl+o1cSP1oq1vmjo9AAhPTjcM7oevcXyPtbA2puWBVhimrqv2aTcLfzfcUdwmZdDwBU96X
	20O7LrrEO0bd5Z3LlAl69EgALprZNZvt0HxTmjx3EO2s7V/9eZ38=
X-Received: by 2002:a05:600c:3e19:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bd9e0b0e20mr42092745e9.6.1797526822261;
        Thu, 17 Dec 2026 09:00:22 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:22 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v4 22/43] ceph: assert s_mutex in ceph_iterate_session_caps()
Date: Thu, 17 Dec 2026 17:59:34 +0100
Message-ID: <20261217165956.2732454-23-max.kellermann@ionos.com>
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

The iteration keeps its position in s_cap_iterator, a single slot per
session, so only one may run at a time, and its callers must hold
s_mutex.  Let lockdep check that.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 025dc7e812b9..839c287f9bdc 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1997,6 +1997,8 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
 	struct ceph_cap *old_cap = NULL;
 	int ret;
 
+	lockdep_assert_held(&session->s_mutex);
+
 	doutc(cl, "%p mds%d\n", session, session->s_mds);
 	spin_lock(&session->s_cap_lock);
 	p = session->s_caps.next;
-- 
2.53.0

