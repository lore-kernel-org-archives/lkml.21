Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836085;
	b=cBc91wBuYV3hpk8Ch7WzCu1OOgS/mBcKzY6PgK5wXWyE+GOTGSFuNu3xTnNYXv8hp34v
	 gjYO1BMtJYYas4VWQfqrFExWtEXuEyObcniaxg2WXD3ASMXxhIxq1AOmUtZAV03QNwByS
	 fLMfvoJ6NnuPVUgC08L4aYp6qkewXew1DZRSWUblTDVBOd8CGuxKYNkNDAOfOcFi9v36n
	 Nmvnr4+j/1KfdarkwkHJumctFUJDGgoleY/HElPdlCj7ukauK7EtjEV5RQczSgoJbBIOL
	 xxKFq1h2z6DDEDKxXa6ERkwtJQG3Q3dsemQJrKnkjZVOU7jCc+t6mO3osE9plHBLlww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=afAhEZDGyaSdxT7UkaNvv+hr5BKuRkz+55lbsrvvhNw=;
	b=JpFEJs2QkN2kgWjuAj+rOQWdGG/Ty0dzskbHKjPZdbCmZP9TJ7vqvRZTV3AbDy4ejwig
	 7q7oT5dQcDX7veItcTu3L7i+EfPI3QxsIA/qLNUEyS7kVop1dAtRWFOLOJzMKR/fG03Go
	 e0CiUV+a89bOzy0wdOes881PWsmQt1vBDf+Udi5/AV6H+cocjwPCdgZZiE0zmRC5uignp
	 YCrpB+BaFpTQznHDHoixTwO1WP/yJVFYXVA1Z9T+TAzq0YlBmdfPgzV5Ie5/MX7ncRK2v
	 3GF11m75YO40wpCP1dU50Ex9r4vQRbVWJHJSkvvyBfhhWeSA1D08vgJI4nIEJwGRJlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=t5DIysma;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819D7606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 20:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=t5DIysma
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9266fa1334fso57506536d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 12:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798836084; x=1799440884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=afAhEZDGyaSdxT7UkaNvv+hr5BKuRkz+55lbsrvvhNw=;
        b=t5DIysmaWRGNsnAuz9Q7dqFavXU+zzPyhem9Eg2dGMJcOLnGWrgrquMfbeXIICDHKI
         tV+xmBXkbtpz0/9IDIUMTPjqF/d4+Q7tdJWD8rFVphIEKmSkpTQLKUbWtUccwXtY/nyy
         kQ29Fvb9h1IG7Zz5tKHEHQaur3xpNKI3FYhinO9SodrfB9hpnl/KZeHGU+2Sv5zcBGyO
         CTPJjGPjY/FX2CDwnEl/lUDhX4IIxCJbdw4xSXcYY7TJd1DCQjF3QnzA40IXNHMaC5l5
         qr9vpzG/kecLiON9bNHPqdwYrZdFio48M5BEAWzhebK5JUEirZt3TzY61mz81SIQiYVa
         M7yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798836084; x=1799440884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afAhEZDGyaSdxT7UkaNvv+hr5BKuRkz+55lbsrvvhNw=;
        b=GZu+BrMMKlmlbRhNGktysuSocHDrcmLqtUE9e+oYRfneXPUCot3Xq0WRJbDNubM7eN
         hJzSmC/V4lvc+AFJnDJIGaP6dB+rlkIAnZAU0DhqlFRcjTEE/zEmIkXyTL7R9KC8yOpg
         3hnmtPAgrdfOUGMttlkjXJa43JJDnj7f0VV5+mljIBOjMdDmmIbaR1cPJkigxMic4Ag2
         JAOXQQr2NTl0GiYrUoBNYeF852kJTmjZBtsmHfxUvMWO8rSBj89oegyrb10MxgIVCzZ+
         eRLLtLREuFExdYQj+CKLR0sRQRpHc8yo9Ju91nshP73n6qxpyZaYiw7PaFzyYqRGw654
         X5Xw==
X-Forwarded-Encrypted: i=1; AL+hErGeM9lSZP6CHiltV1v3eROuRq+TODlpgX/QLmyiVHp07dC/ydn9k51jxMiLVCLML4330AcrJq/EsajgUIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaSmdItF9cIb0ghweINpDuatsY1HaVgg89PlgD1o0E/XKPNjwT
	9lc4lXpGWpnT89YhEWFFQEiskKEGH42bd3iZoZEYZ+fB9iSiAAMB7fGqekGlz5yJRBk=
X-Gm-Gg: AZFdTZfQF57Wlmc5jpE7yNgscaQdPOEmTDGpqa0iG2DjDIm8DEFl9HlzUCibPj3a+ce
	nCV7wfMzApWfPFqQBZpMVcy8XJDXA1U3cT61BTCR4+2eH/nxzbdUoisjzXxngqNXi1VyWk57TIs
	ZnCAilCcLmiu58gwCqhZzQ9ygYSUm4Jf96QfPs44j06qpn7V2ASnAP6dBXtqzn9sIAwDNoJo25L
	YzjoI6bRWL3SmIW8jE3JkO+wpOeprTA4v9ys8MDzL2Bn29AJYWVg5pP3rpeqtopXbSxALP5zbey
	N/ENryg1vuJgcUcq40Pkv9lcxrmVpuTCvxit2w0ZNY9ce+kudKG6805FiJALdYhDGWqtTe6kPHs
	7BRyRqdJ/x+T9lbPNL6W4jURDdAzqrQvQP3WHOxbK/avK0OtXMPdsXmPnrIoxA/AtT4q5INiIym
	COC5ps2r9n0/BwO//biQtTwI3AgmJa8wmJmWAsyDQBLI0Cp0AvL7mXbKtuLf64k8AkSTnrjiQSe
	FNZV4n6/M/FJFoD7u6MEb3Hmzr8gc45TwHqH/Cejyd/MfAT9JEGtWya0HhzcoSJLY0p3pw3qIJt
	IoQSQeCfADAYDVnCrVToFjvAejJe6jzEvkgXQvYzBmeWouTk9R5Al15jivxoQXtsd0jHnV4zy9p
	yDkHZJFTMgBDy2GWqiRjgw9DBXxnSpoaG2OPdc7FQ
X-Received: by 2002:a05:6214:62d:b0:924:9eec:645c with SMTP id 6a1803df08f44-9249fb797d4mr610787676d6.3.1798836084395;
        Fri, 01 Jan 2027 12:41:24 -0800 (PST)
Received: from localhost.localdomain ([2605:d580:1408:89ec:f9e4:54ba:f382:9dff])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660132145sm204523166d6.33.2027.01.01.12.41.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 12:41:24 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] libceph: reject service tickets without an AUTH session key
Date: Fri,  1 Jan 2027 15:41:23 -0500
Message-ID: <20270101204123.16746-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

An msgr1 monitor peer can answer the first authentication with a
session-key reply that has no AUTH ticket, or with an early principal
session-key reply. ceph_x_handle_reply() then accepts service tickets
decoded with an empty NONE key.

Require that the client has an AUTH ticket after the session-key reply
and a nonempty AUTH session key for the principal reply.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: ec0994e48ea2 ("ceph: add support for auth_x authentication protocol")
Fixes: 285ea34fc876 ("libceph, ceph: incorporate nautilus cephx changes")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline f69035c81d74, arm64 QEMU/KASAN, fake msgr1 monitor:
both bad replies installed a NONE-key OSD ticket before the fix, none
after.

A reproducer is available on request.

 net/ceph/auth_x.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/ceph/auth_x.c b/net/ceph/auth_x.c
index 14371fa233ba0..5f62945f4dd84 100644
--- a/net/ceph/auth_x.c
+++ b/net/ceph/auth_x.c
@@ -679,6 +679,12 @@ static int handle_auth_session_key(struct ceph_auth_client *ac, u64 global_id,
 	if (ret)
 		return ret;
 
+	th = get_ticket_handler(ac, CEPH_ENTITY_TYPE_AUTH);
+	if (IS_ERR(th))
+		return PTR_ERR(th);
+	if (!th->have_key)
+		return -EINVAL;
+
 	ceph_auth_set_global_id(ac, global_id);
 	if (*p == end) {
 		/* pre-nautilus (or didn't request service tickets!) */
@@ -686,10 +692,6 @@ static int handle_auth_session_key(struct ceph_auth_client *ac, u64 global_id,
 		return 0;
 	}
 
-	th = get_ticket_handler(ac, CEPH_ENTITY_TYPE_AUTH);
-	if (IS_ERR(th))
-		return PTR_ERR(th);
-
 	if (session_key) {
 		memcpy(session_key, th->session_key.key, th->session_key.len);
 		*session_key_len = th->session_key.len;
@@ -775,6 +777,8 @@ static int ceph_x_handle_reply(struct ceph_auth_client *ac, u64 global_id,
 		th = get_ticket_handler(ac, CEPH_ENTITY_TYPE_AUTH);
 		if (IS_ERR(th))
 			return PTR_ERR(th);
+		if (!th->session_key.len)
+			return -EINVAL;
 
 		/* service tickets */
 		ret = ceph_x_proc_ticket_reply(ac, &th->session_key, &p, end);
