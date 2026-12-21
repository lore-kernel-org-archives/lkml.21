Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839551;
	b=vjcAHMf8OaaTV04NoZavtX0oztxfXAhSGGBXfDPGJ9fdQ5JR6ckboq8FzVQlI8YXO0xj
	 RwUO2F7S8wFEoZWsz7yD5CvA9U9eFGcYnmqqa2N7ROGZ3kNJSJ2QfF4k0g7Or2R1jjbdE
	 EBv5A9l7QAIeAzyUH7aUducWseq9nX+UizR5cF3I0i4ATabieZMPCnuwe3rV14dAdz059
	 C+8xuBD4apFYirSF6GrUbIY12WHSnKpLl+s/7acJVGYwLiQ2es2yQlVrum06/BwbX+DYE
	 gNzq8q+sEWPcBqWL3T2RSStxzGRVyNZXLxR2Ss6XqVa2+4dGIIl25KBmYoDvnUXSpBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LAo/2zheMxB88NKIRJIgsgYMJnZKHTKNLOzAOGtFEa8=;
	b=tXt4H5o5eQ6K9Gfm8lIwfG0pnWn1a4nHrClLESqoUvdTd7AV8CU4NLc+q2cqcBkB7PrL
	 acda9zrS89AqnTi3KI44vnMjSVCHZVRwZtRRVq0r0MWRFEHoSpGckMWD47yC4+2wK5NkP
	 wf2r7sG2KtggwdFSW9bPF+p8Q4vcf4mFfEE0w55BF3AUoapXJDT+GfJ+w9VrkioWBVPvU
	 LYN+SJIineT6cyouQ31cfqSio5MWMh8OQtiToyThl+HJ3ZHKdo3rBVKrfLxUB/8bY155w
	 bjkFrg68BddkSA1EdBdKzPHGs/ajUa6aSbAE+x9PQbZccRMr/oYU+vllsAWABxCA+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AwLxjqdU;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3745606A6B3
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3745606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AwLxjqdU
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef23c94113so880649f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839549; x=1798444349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAo/2zheMxB88NKIRJIgsgYMJnZKHTKNLOzAOGtFEa8=;
        b=AwLxjqdUilPEsX4AvHfyN2q/GqNkjwgskxMpq1Czv6MnPgcosm3UooVaNcHxY9mpmt
         3pZ1pU/bz4UU2Ftq3KqiLne4VtsDZ4wkJ5PoVGJkFFkzl2BWCPzELPC4EoLmeukJKNqJ
         tT1QvuCIdmvNWw28BkUXrSQ/oUvpwKhzGgHoZECdkD2/2Ful8ZwwjwQIfjENrNh+unaQ
         Ihp83xBlFMiNc6P6lIjFObPgOAA/nu+TQ+Uzguk+mLWAf3TL3X4B4tRDLo/oiLAnQ6OG
         Tc0pW/nhwdGtRxAVys4PJxHRQjgdAMrwpZXFCqIKwOzIRCW7nZhcFSIZJmw+Liln9vMP
         vZPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839549; x=1798444349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAo/2zheMxB88NKIRJIgsgYMJnZKHTKNLOzAOGtFEa8=;
        b=Jjmak+zFHdJwZXBpp6dzk9IAAMOC+k77w4a2Dg2WIb0NGoyW15vUqhXjqugmwFiqd1
         qIT+XXp58+iB+4x+1kUeyfqehKgQVFXYrKoh0vbvIeo5en9zzA3HJ1+jT6uPpWV44PKv
         hVDe17obLqr5o6EjwGtrbwxC78+hliBZrXOLp/WcGVR1GwDvlceHZmZJ4Ml1e4+VGjk7
         tKIN8xzcPCVFor78tExoXkSbXXBGXJ72yolOgcD0/KKPIbWTfRwddFYUZ+OeFfqQpolX
         JHMTe7DxeYG394iYk1RD3itfvMwofmSnoEWGki2RnD3Yc79tU35bQ26EsSXraafkrEz8
         xdDg==
X-Forwarded-Encrypted: i=1; AL+hErFkzJxL2ovdGWQy8MU3ySADf6CsytUQTRIBG/fIkGtHbL89yesDbUY+DJlnvl3om3i7bO3tEkMud8FVveU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGxHVfPnjJ7oxgT0BcPbkHi9Z3TYdmUModQjzJvW6bU0Nq2tM3
	Pd8+uET0BhTKzAoWFC5hY+yPwL2rq+aIdbFvSlfUmQFXnSgNsQsQzfUmk62WqlCEggs=
X-Gm-Gg: AZFdTZeUQPGrmmOEewZWO3PlgLdqrqBcUtslMjnbX7rKJWOzBC2akF2vsKVp7VMR0R/
	NLkSOpM8WNCJlQ9D9Enanu5gyWrpBkf5j8o36zaWJalzGYfYgbUsKCjxNEQebvvY0jALp85v4bw
	1bc0Lq4RdZ0ChjCiFWp2LWFgNVlDt9DzLRDo2UK17Knz9iNoDFLlghK4ydHIqFvwI5yKVdVnWQv
	9gmrxPWl6xT2TOXtUxpsS0nUJN4vT/HgYpIEbgquU7SgD/IBgOlWPd4nCIAWiVG5IkBNFgS6nuA
	GLQu1B/TyJna36D+ApKxdi+K4TjzHSVQvVpa2hEjsnkcQNtJEEbfL/e9mCMbiGXZo6v8rT5aST+
	s9/IuZqv6qtSmCOYYtXBR5bPh0gZVnXYP6XrisOWkdMfYli8ruhtHkf5aa5+rSee5CKNkWyVFSY
	AGMZriFvy6DqdYhlv3D/qrwQbpDDN6iF86BsiB15cNltuXQp23K9PDxCXt5wLjk930h5vk+9w+I
	yS2vtWjkJCyjeG6gv3DFJ397uD4YiZrB+3c/T5JgEPIuPPzEGpqfzb0wbI0hOHEo1NE4gXLuPpo
	TGfz2ArSO7eAwcPX5TUaGi38lsiw+8Dm8leqJ9nUIN/8cx9SXQ7vQfsRCsZUYtijLEyF7YyvDRV
	PD2d5BuTX5vi3g94Ckqm3wcVQLils4wqwSpEidt/4DEBtSmXMEg==
X-Received: by 2002:a05:6000:4555:b0:4ef:e7b2:e045 with SMTP id ffacd0b85a97d-4efe7b2f138mr1192544f8f.0.1797839549319;
        Sun, 20 Dec 2026 23:52:29 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:29 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 05/64] ceph: wake unmount when the last request is unregistered
Date: Mon, 21 Dec 2026 08:51:10 +0100
Message-ID: <20261221075220.308494-6-max.kellermann@ionos.com>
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

wait_requests() waits for safe_umount_waiters while requests are
outstanding during unmount, but only handle_reply() completes it, when
a safe reply unregisters the last request.  Requests unregistered in
other ways, e.g. aborted requests that get forwarded, the unsafe
requests of a closed session or requests that fail when they are
kicked, empty the request tree without waking unmount, which then
waits for mount_timeout, or forever with mount_timeout=0.

Complete safe_umount_waiters in __unregister_request() instead.

Fixes: 2a8e5e3637e2 ("ceph: clean up on forwarded aborted mds request")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- Fixes: the commit that unregistered aborted forwarded requests
---
 fs/ceph/mds_client.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index bcce96444cf5..0ec37d065be4 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1370,6 +1370,10 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 
 	erase_request(&mdsc->request_tree, req);
 
+	/* last request during umount? */
+	if (mdsc->stopping && RB_EMPTY_ROOT(&mdsc->request_tree))
+		complete_all(&mdsc->safe_umount_waiters);
+
 	if (req->r_unsafe_dir) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_unsafe_dir);
 		spin_lock(&ci->i_unsafe_lock);
@@ -4235,10 +4239,6 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		set_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags);
 		__unregister_request(mdsc, req);
 
-		/* last request during umount? */
-		if (mdsc->stopping && !__get_oldest_req(mdsc))
-			complete_all(&mdsc->safe_umount_waiters);
-
 		if (test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			/*
 			 * We already handled the unsafe response, now do the
-- 
2.53.0

