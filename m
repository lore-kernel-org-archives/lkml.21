Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526825;
	b=ebE4jF7V0GwjQOsKMqzHcHxhLx5JHd4ojJizYZGwrzIV4FaY9dz3EC9O8BE/Zm6MKtxF
	 koinXwju37abLnr9My/o8ASukkNWlU4sqmOjFpvmr50KFF0NoEc/XhtB/yQbUyagYIW/9
	 u5uXujp8tQU/7CZe7AbyTQ4zmU3vM6ChtdQbnRFetR+0cr2x9eDeybQE7iuvfW3NM2z/H
	 B533Nl5Xwch1uTZttrDOih+3QXWavRz0U8K6UAfjJF1Mf5WC9XXECadiwZKCBhif63zFM
	 Yj4Ao9aEJZVA2xAQBRDn7tIza8FsOiB3T5b7Zl+RgGzf1atOTyXNgnr2RJ6NN5TJQVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wM5Fei/3JzSabsHOIpJhe+HaGPtDUO6ePVCc4oHXlVk=;
	b=HTqZ1FWSyl2r1CPi8+32OsVqRhwcydCZ/8WIqe1fWL8DOCilsb36yZC2DOQw871iqbr+
	 qnt9ciMWq4ZcT2cHr2koyzhTCpvjSNeciOWuiwv8j2LXfudBHZX1kqylyLYRpFUWuMGka
	 dl9x1iWjuOAB+0apprVAP6TApGtqbPdsDIoolRxRysGeBqggWVAPy0pScCRCAqgUJbXtP
	 BOF0wU9lYErsnbzTeWifuXgglHQSJ0HyMhRL3UyZI1Xsthfh+KwciQG4i4XWZXN+8JSQE
	 +12aTLhdKmzThQctaoWUi9ovtNWm6bm21XuGqG94/YEINvSZZiAjMc5NwMeZO+vQEWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AbVf20hM;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68ED8606CC59
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68ED8606CC59
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AbVf20hM
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so574410f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526824; x=1798131624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wM5Fei/3JzSabsHOIpJhe+HaGPtDUO6ePVCc4oHXlVk=;
        b=AbVf20hMxv3Qb4TDDW6ie0EPX1oEz9CGpgsiy0WGE2qyZmDH1dx5W0D4p8Pr5opY8M
         ssEqMHT1aEJcW/C8BDCIwRUqTnvziwgM8tklmxmFcTZlEWwy0kY+9kMHQ+eXIqs7Af7C
         nfAl3ZeiY+6D6agD7lpRO45MwWcQ9ileuWgr+BqB4+Ho7r0cd1bwuSVft6srcwWlezCB
         hYMf/W5aiUM5rRYyw5pvs2RAj5Z+I6+fxgMAsrePzJRyg+aPF4gP7ndNdL+RRLiHXBsm
         QaV18ViVutueINiD0Hrzj80P/m5Qcptk9dmRWMB479fmGrpnU1yZ9Gtifd2s6glKRizL
         +LRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526824; x=1798131624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wM5Fei/3JzSabsHOIpJhe+HaGPtDUO6ePVCc4oHXlVk=;
        b=ruvGt4zTxd5+TjgbMLZvDJxrdGNf6qOjsoou1XqmIbPgQNfd4wBFifvyrgG+u5hZ77
         iBeUjpJQZszkeC1rmGpQ9ladHkjUtY34o88DImKoZgk78wVqmmz4b6nh8qILN8Bsv6u/
         wpKZLlMSogk0FZ53je6EupTykqZam6n4L4/UEDOXi8a+/V1DjV4WB0acmUXfSD66W0la
         KDsJg8pWw7Pf1pnyYl/jJayzGDmCJDWIYcM32ffoG58zWmopMUgULHHocc7yxKyrxS7J
         Z6H+xxm1yU3NtZWro9h4btcZGZRgYQJlhOYxJTFn7W5zKqPdHJE1RfDhVCBKEHLu7zfJ
         TFcg==
X-Forwarded-Encrypted: i=1; AL+hErGhA3eNwQRrqvTCTfYTWYUz3j5zlL84x8BQE0ucLhyDXy0YN2uJQ8w76fYU/d2Iav+fZT55CwPKKvB/Yqc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfiUYhzsproCZ75id/RgT0vk+F/23fGfO2nMCG5I+F/MjNuPp5
	3eAzR2PRGK3gOw212qh6mL4KHWwWNtvz4nSnNOinGyf86AHS4jq7uVoExXQS3kSoYZo=
X-Gm-Gg: AZFdTZf3hft7RhcIhfAbI08oJGUBD2xSMXRM9yidSt5cbtLXTdWIjD7zAndf0WNRntT
	VzpuHMt8rP8/tI9Ipz6FnXil5NKtLk736pLvoYUULBCuTBVh5Ks2+PlF9fJReGKYRykudquWyte
	802J6bxYNxCFqAH9TbfUPUSHobXTpiWblIoY+uzAuCsVujzuPGZXzYIob862iG7vvfGkoX++2F9
	P87dNQpgip1NA6YtFiV6JYG+MYaKe1ByNRsv+TqXyijwDEjSPvmAN1/a5G7W4Qr5Cf+Jd7kK5ev
	G9pzmvtMMo6aCFTsLxvtzISqwWl4YZ3KFhkDW2BK7Oi8i4vQyjHBlUoqmJq1hvazH0WWVb3uXb6
	pP0A8r3sbXJK8cPZ8JC2qnWE9A+8PTUq6cTTXFIemVYxPUbkmFwe6BTpD+wxMsmldRlgtQZRqup
	TQ5sKI4y3BEW0JE7Z8S/UX/T/mtVpfHHciSVODtEEffKikzyMcr6g+46RjlyRuwQ7QunN5vFAjM
	Wg+50rCMBu8qi+THNsGr2cuRnL2T1xrdq6MXiZU1GucBxygn2oeft5Mf+yzTy5q4YgkpE517wTH
	u9+tK7Y2d1OlN5MI5hc2OwQQJaOSP1wjFqK1madFw4I+JcLWlnxY4TvIzxJJXkWwXX26Ro1iq5r
	mySs8Jvyd8qzHe/lycvOXLpxye6RS6OPQxfmCUOvL+VRMMeoPdiI=
X-Received: by 2002:a05:6000:1a86:b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4ec1e424c50mr4474670f8f.42.1797526823855;
        Thu, 17 Dec 2026 09:00:23 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:23 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 24/43] ceph: don't move the cap of an async create to a torn-down session
Date: Thu, 17 Dec 2026 17:59:36 +0100
Message-ID: <20261217165956.2732454-25-max.kellermann@ionos.com>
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

__do_request() checks that the session of a forwarded async create is
open before moving the auth cap of the new inode to it, but a forced
unmount closes and tears down sessions without mdsc->mutex.  If the
cap is moved after remove_session_caps() has iterated over the
session, the cap stays and the BUG_ON() there triggers.

Move the cap with both s_cap_locks held, and only if the caps of the
new session have not been removed.  Only these moves take two
s_cap_locks, and they are serialized by mdsc->mutex.

Fixes: 0006164589ec ("ceph: update the auth cap when the async create req is forwarded")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index d6b3cc7ef0fd..c9b368f3e3a2 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3782,8 +3782,16 @@ static void move_async_create_auth_cap(struct inode *inode,
 		doutc(cl, "session changed for auth cap %d -> %d\n",
 		      cap->session->s_mds, session->s_mds);
 
-		/* Remove the auth cap from old session */
 		spin_lock(&cap->session->s_cap_lock);
+		spin_lock_nested(&session->s_cap_lock, SINGLE_DEPTH_NESTING);
+		/* torn down, see remove_session_caps() */
+		if (session->s_caps_removed) {
+			spin_unlock(&session->s_cap_lock);
+			spin_unlock(&cap->session->s_cap_lock);
+			goto out;
+		}
+
+		/* Remove the auth cap from old session */
 		cap->session->s_nr_caps--;
 		/* keep the position of an iteration */
 		if (cap->session->s_cap_iterator == cap) {
@@ -3797,13 +3805,13 @@ static void move_async_create_auth_cap(struct inode *inode,
 		/* Add the auth cap to the new session */
 		cap->mds = mds;
 		cap->session = session;
-		spin_lock(&session->s_cap_lock);
 		session->s_nr_caps++;
 		list_add_tail(&cap->session_caps, &session->s_caps);
 		spin_unlock(&session->s_cap_lock);
 
 		change_auth_cap_ses(ci, session);
 	}
+out:
 	spin_unlock(&ci->i_ceph_lock);
 }
 
-- 
2.53.0

