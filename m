Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839571;
	b=kI3ZDfv/JumZLW6ctw54w07CdQ07jtat7FU6fBL5Ysp8+nXv/svQPncCqFdlTH3iI6zc
	 7H0tqMmSnmkAFza3DZVP4fYh8TXdb//ThLQxTGlddwn0P9V0r22O0ZmWn4ZbZu1EHg/XS
	 oVJIHFVfBf1FmFiNZp29sg6mG2rlHNY1qR3K14qoTwOaVo/dCsQ+5jYJ5JU/jdJF8rlG2
	 nYZ+Yc1V92N7pkf4XjKmVFRK6Iu+0F//C3szYzB7EMjUYdtbFk5thBUrSZ+c8uduIn364
	 Rv2TbZeqQvmZ5D37KkFYNy5rFZIG69wAgqW4sagi/lvmKJ9YD3RWGvMrzAcEQkkUzHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5QI0GKHF84/bUiMwaOplvwWgmaJLYjJR0KcyHyR7BAQ=;
	b=JAObuSEGQEWXO5oO7hUYlzrRa6ieioUIRU9EAlwPr4PpSKmnslc5ofZX3Co6mwNG25+9
	 H1X9SLFkVbKbf8ckuc/nTmUw9lbDsE6trurXH5sA8oPFIynvJVnz09p4RvkGaj9Abikrv
	 LOBT7wYRKBLf3PsFmbxjEnfzl3YpsweI44COiXm6GUAn1QO3Luu5v3qUE1SJpO0ZAmxkP
	 5+Za3rfZlm4aUeOdipdZdnYcIIz0+Rjwdaa7Lfsb/UMIxFzctF3es9Lt/+3FlQpkhFxaY
	 a2VWG5K/7KmraXIE+BG/bFhClcl9p/0W6hxwgjuNeyf8ldFVfIzDn9Eq0tbPXyEpYvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CMwVbUzq;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AEF60A383B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6AEF60A383B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CMwVbUzq
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1773620f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839569; x=1798444369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5QI0GKHF84/bUiMwaOplvwWgmaJLYjJR0KcyHyR7BAQ=;
        b=CMwVbUzqGq7m4/Ar5fhDkno3LeXuLd219r4jmsoa0Owpy+FF7KEAnIp0kuF7iKwtZo
         Wc4rqxPsaR6VhwPKwEtAPKFFfE6b4jvb3evuxFoywoNml1NfkBYanDhcHIq/eIluT/eg
         MpBTBqlDVQTOtlUvydaXYX5kaoueNKf5j8uaKbUJ0ZcdDQzPHiWeLT6DJv4lPjHEfoWE
         fS+hmYBbD60LJl8mCs+Mh1hs3VbdfXHv4TCHp1Pr/xOGKuerr742yclVHKwrDwljTS88
         e/7HlphC3MTvfhPO3NblyS93QN9fDisK4zZa0XayCpVEzW6c6s60KDzgYVTBPZb8YN8E
         rQgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839569; x=1798444369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5QI0GKHF84/bUiMwaOplvwWgmaJLYjJR0KcyHyR7BAQ=;
        b=QhfOhmcKAW5FgvIcx4uPV0GS2ZX/1Vwvp1H10ESI3/JjatqXtPKUNuX/hchOknyiYD
         JPTV8JV2Ly+08PXIiH9hUbbqugGwmluBkmNutwSTonbGOD3MCe5ClTKNRm+S0ToQEFwR
         Ml2UiJUASu33STnDP0icumz7gEPZyh5939Z1dg3pB7u0y8+7wCC/MAejPedsMOAOa0CA
         NX9bkRYBmhEoGYoxmqsgDXtvLHAqVBO08BJH1yU1r1qF+npRiycJwyK4uKmaQahdzQ13
         YsyNY12WIDR878llfpZyIPitCIreiXuiF8sLho71MV5nuBTl5Z2xqJ6FBIa6GPWQXtNf
         7d/g==
X-Forwarded-Encrypted: i=1; AL+hErF04i4Iizbih6HsRSk2eQk7zCo737ZDzyp4MzK0W6UJdNLfHf+DdQYtiM1N4coX4dMmblhkNIFJcqhlywQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq+yf3D3V+UWzOmh0JuRT+Hy3maaZd7JoYS6FNgpDF3t/tzneE
	rsDUYSi9YUqbZauF42wvQwryqxlLBogpeysGbT3IEafLw42QBq8L+uSqJ/goNYCsFPU=
X-Gm-Gg: AZFdTZcCh3eL4UZ/R7d1ADqodl08gKfGKdXwKzLMSyvgAXXELqXGpv44UlDjZ6UYAbQ
	feTcZodIFAzvHEQsKhHNcE/HEUR5coEbvM9B8isTHpXabfPK6kJwlbA6u4hOs1tVYlvZyt9AFr5
	raJaTXM3jXRbR/bN5oCWOH9ttQnMd5pGNrqR6TnJyKnIgjtoUeXjBC3xsTgYrjMppDfe2pE4a0D
	jrMUIzuwBsAq27OM3pUjRNV4zETRbHpv+DCQkw73mmU2lHYJIoTOGXNCb/8nifSfet2eyRyxVNv
	CEEz90lC2DFcAlmuVwx7yT5RSqJq6RAg6BGU1gufug++Y3lMHJNEQeSUnVAnOj4VNdtDIp/24lv
	bBZR2buX7FQ8t4NXnPamyvr49WCjBoFLB79WKunNgeKQOwjhZUIQl1gOW0iNgsf70cLay4MClCI
	C+N8Vt7vUzVQPo5H2y3hscDWWXAgzTsb0ELg6QBrW4q0fPk37K+RWDdRJ3oSqlIxL0OFuW32pOt
	LVytKXVyGQtoXvWhNPKES2FEGydchc9n7K0z+8jUdjf5PWuU9NrXWyjACCeeWZMk96gS1SHqQ1W
	5sesbrTStlOPMWacyHsSyVodMXFTzRpfTSlFfR5vU9KvgS9O0QHWjlwMRR7dPaia8PmJKXsN3Jc
	FLsNZ0SQ6fH4+UOwZCBpZBnWI15iDrKoWli9A9qjKpKJugHDaaQ==
X-Received: by 2002:a05:6000:2005:b0:4ef:a36f:ce5b with SMTP id ffacd0b85a97d-4efa36fd4edmr6696451f8f.15.1797839569169;
        Sun, 20 Dec 2026 23:52:49 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:48 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 33/64] ceph: add no caps to a shut-down inode
Date: Mon, 21 Dec 2026 08:51:38 +0100
Message-ID: <20261221075220.308494-34-max.kellermann@ionos.com>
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

ceph_inode_shutdown() purges the caps of an inode for good, but a
reply or a cap IMPORT may add a new one afterwards.

Let ceph_add_cap() add no cap to a shut-down inode, as to a session
whose caps were removed.  handle_cap_import() checks for that itself,
also after dropping i_ceph_lock to allocate the cap, and fails the
IMPORT; the caller then queues a cap release, as for an unknown inode.

Fixes: 5d6451b1489a ("ceph: shut down access to inode when async create fails")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index da1f56e62e5b..c25461042b3e 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -717,8 +717,9 @@ void ceph_add_cap(struct inode *inode,
 	cap = __get_cap_for_mds(ci, mds);
 	if (!cap) {
 		spin_lock(&session->s_cap_lock);
-		/* torn down, see remove_session_caps() */
-		if (session->s_caps_removed) {
+		/* torn down, see remove_session_caps(), or shut down */
+		if (session->s_caps_removed ||
+		    test_bit(CEPH_I_SHUTDOWN_BIT, &ci->i_ceph_flags)) {
 			spin_unlock(&session->s_cap_lock);
 			return;
 		}
@@ -4712,6 +4713,13 @@ static void handle_cap_import(struct ceph_mds_client *mdsc,
 	doutc(cl, " cap %llx.%llx import from peer %d piseq %u pmseq %u\n",
 	      ceph_vinop(inode), peer, piseq, pmseq);
 retry:
+	/* gets no cap, see ceph_add_cap(); also after dropping the lock */
+	if (test_bit(CEPH_I_SHUTDOWN_BIT, &ci->i_ceph_flags)) {
+		if (new_cap)
+			ceph_put_cap(mdsc, new_cap);
+		*target_cap = NULL;
+		return;
+	}
 	cap = __get_cap_for_mds(ci, mds);
 	if (!cap) {
 		if (!new_cap) {
@@ -5003,6 +5011,14 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 		spin_lock(&ci->i_ceph_lock);
 		handle_cap_import(mdsc, inode, h, peer, session,
 				  &cap, &extra_info.issued);
+		if (!cap) {
+			spin_unlock(&ci->i_ceph_lock);
+			up_read(&mdsc->snap_rwsem);
+			if (realm)
+				ceph_put_snap_realm(mdsc, realm);
+			do_cap_release = true;
+			goto flush_cap_releases;
+		}
 		handle_cap_grant(inode, session, cap,
 				 h, msg->middle, &extra_info);
 		if (realm)
-- 
2.53.0

