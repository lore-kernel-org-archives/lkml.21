Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596756;
	b=KghIn/mV+ZTaHlrCIaquFkt8bUb8SujYRKgzxWBU8O5zkQ8qnzeEyrsSUE407b5hLvJN
	 IfzMcOEPaUaCiyPo2ennee0KtlMwjGBTl+RIIdiL6JOPBusayTgypmdrHxQYh8lZxZaPb
	 M0P2U4Qv9DMGm2p1gvxuy5Hb31zbTrh0m8SxfcNwULOJ1pafKfKoZb0pA4axN8k5q+kcI
	 9YXKdg5iLkGi0zYgg8FlS9vsSuZGxt/Upd5vFKqucAQ9qY8DWdkCA2mwhM+tBNOQBjl+u
	 0a7g02Zx1C3oTGgb9X1gxXMe5mv7jxH+Anh38gxvoQRdAHZSmc2DrrOvD096mAM+wWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KEf1dN/48b2iGoKSjsczn5NsZxukE8xzmRLSRR+3N+4=;
	b=TAJXBfIqzBhCfftTKBHX4yWM7uPUrP3+SuYjFr+zHEcvezc9zgr20qxfyx8MPG6AHg+O
	 vBgHXuJNG8iwpjX3kvfrFOhGh+nPzAiFCu2fVWVo/Hz4SwFIpHAGTwpQ2mqwsDRJNrgUS
	 m4rgcvqQEfa4xY6crFVLKydxUh6GVewupuHS3r5djoHIgQ+9LQBgUfSBt3lt+sNqxqBXk
	 0d/m4KEOGCu0e4oWsP1BqlTLmhdDjNBgBMBlTrO4vaMFOcde3oivCW9MI/07UO7EfveSH
	 seiB6kZA0RrJ3J+gmRNk9PV0xW7Df/TKZdp29OG4oSGown5PamBggs7n3wLfZzzgRfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bteza6+U;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906EE60A381B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 906EE60A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bteza6+U
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso16221065e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596755; x=1798201555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KEf1dN/48b2iGoKSjsczn5NsZxukE8xzmRLSRR+3N+4=;
        b=bteza6+UKYBONaT5Ji17reRh1OGH1526D1j8gTw5IDPlyZ5QcgaKLLkbykeICuqJwS
         hyzVc2G/tPC5Ebvqh6iXGp78IfuhMVT1xEbn3sGMWZqRxmVoWD9IsuDYF4+Cot7wav2n
         KolR9jeCmDZqXMC4/VP4foY8MWWbLVpbr54dSsWQuifPvfaex+r2v+j2xsCYmZ39sUoo
         gbZSSCTkCdhdWUg3ceeKx2la4IrclOACEgQKJQOta+d2OJNfRUEGtnTHEvh7MP4a1okm
         9Ps7/PypeVPS8gSfo02yMNiT7mqpXVwjTQENc+yAhFS1+EZnJhqXW0NOvSsia4Y41mvs
         wQTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596755; x=1798201555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KEf1dN/48b2iGoKSjsczn5NsZxukE8xzmRLSRR+3N+4=;
        b=GsZHEXl/ZDmo3GNRu7RZr28tyKOEPbSCyqOMb0HW2BQtiH9SQiyFPi1Udg5uvXirJZ
         tK636Q7wvwaSJzM6Jxvy36BMj0sgGmGle9+dPFNpfHukV9BdTgT8IydTDyBFznP+VpxQ
         9GZ3ffsL01vJdBkiphmHSzHifr3DuVq1q8TpmMVPoLrHAJEeemwOctovlcLyr8JaxgGm
         mpNSlqA09Vhmn2fKa3G6RGZeGz5ZFaaR4n1gIbVN9+QcEhMwWQOf68bjgVBohWzzW/ib
         xliuZkkJYBrEGUotKJfEWkRBpPgAm0ZjbYqyJ5JSjsZ90G7t4czRsh+oC7Wdz8Nhpc0o
         cPwg==
X-Forwarded-Encrypted: i=1; AL+hErHpsTzc/EmcryzFkUaiSY6RvyLjM/+U75qj7F0MyhYjneap9qbDWLPCIsWkf1C56IXmXYr6YmB/haIPBEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo8BZXoUzQ4iwyhkdg0EG0Sq1ilirPi/oDZRrL5IGhIu/DhXtX
	onEd+Sdfv8rTu6EfbLTpCSo7y1uRiTHETKfttGr/BS8eSwIqQMSmLUQpXoFA1Y6kqVY=
X-Gm-Gg: AZFdTZehrdRII9InaULdfIR8/Vevupe5/koPVi0KGt58Brdvr87Mff+BPs0Ue5BmoBR
	mP7j0zI+86bDcGNysX3siIspCIdZFh/+FCdMW0FaZU9S1EaWkrDtQ7oqC8x+zfr7fwSwYT0rOoU
	oN0xolIMqE2/kGM4zq2CN5s6GgTTyQEWd13JCikoJS2DDYL4qifPWodZtP3+QCHWpgBTyd77Bep
	tCN/zRg8pWQeK2/KRn7bbQCryebibjF5rHJ5a/8WS4bdJMyKNzvGiHaEs07sCSkAz+Hjtr/Zq85
	9seljoG5Wm6We14aNeTtk1g1s5DSKKzKaU/TngvrZgDwfTnIBJoe7kdpTwFieITkQgiiiJKqgaW
	sGNMyrPd7QvE1drkXSQq3bx/rTOOWaSExH2uKXTDsxzfxSeP5+lOpV+eCFJLHjxNSYksd8bIfV0
	P6HkZHp5lgnJ7vprbgNwOcMlFbdfBoDH8VkZAVTTzaiXZT/x0FEsyPds2yRkxz5G4Ocx5hTnuwI
	fwLcYNkXmXEA2p3vZOV5CQaoHG2znoYa7AXd3wgvxs2Y6LFsQIT8dZ/dyajmwN/nJ0ExfofJinu
	beHuwdR8PjRzHb9yA4J0+h+MxFFlsYejsQfP8zQpIWMq4fJq7Acb3WPrnbcUt44d+F1WfEQh5or
	LTDCYq6Mo670eVK/xd+3fB5UMCsKO5aWyWKgjQWzUrPr85H5H59k=
X-Received: by 2002:a05:600c:4e0e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bda5f3fea7mr32693595e9.9.1797596755043;
        Fri, 18 Dec 2026 04:25:55 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:54 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 30/51] ceph: don't move the cap of an async create to a torn-down session
Date: Fri, 18 Dec 2026 13:25:04 +0100
Message-ID: <20261218122526.3429257-31-max.kellermann@ionos.com>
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
index e84709ed8a1d..ecae526ce541 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3792,8 +3792,16 @@ static void move_async_create_auth_cap(struct inode *inode,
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
@@ -3807,13 +3815,13 @@ static void move_async_create_auth_cap(struct inode *inode,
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

