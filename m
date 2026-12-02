Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235262;
	b=yHzD+ZjGMnpxh8AxkcnuNjuHxN4Z9uSv7Fk1WQeWAhNEV8U3BPRyFdU78NJpJBBhMAdI
	 N7ipSsTVqxkHOM82rMFkvGxalCwrOM1a8rZk/aXK8yfTdchslS6/4CAgXNy2pnU2Z/gdW
	 Ie6d0e3/kZ6Wf1wgGzQtU/1MDGGR862RuvsEG+TAat8121zGo5pngHHFBILQ72+hew3HS
	 FIbZDd1zAF5JhdKZ2VRbqI1fsj8P4RVjIpvw4UC7QNNjydtgXN0sAF80N9f6zuEwGPeA5
	 BUEwAWdiu17/3wfklnAgP6vndm+bMSBJunu3JEBbpTs+d5Amfe+GA7YfiS6VtHZIfKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sTY8ydXUhsX7YMeByv2J/KlFzGYfEpCYqEkfH5bDxiA=;
	b=y+/degMFQlTC2HN28GvgU8JSO7ZbgWXH8TmZJieCThdtsUiD07BZzdW6X1T62q9fPryZ
	 cI00jo5eqLI0nxOon94fKl2pBFpB4ZNHh/P+YvfSJJVa1PMapZvu0pp4hFd8dLCLLYGI8
	 SaR+uf0zalRjZTr3vWKltJgN+cmc8MVrS027JecaaakywpWmJJ97kFZ0hRVUyOCLhPEh1
	 tm/vmOLYeL84FA8vcyROn9MnFguBg1NeenGgrM947jeVoRuiY8GhKX9ifxiBYEeePr4/F
	 j58BpBVASCGBQ8buF2O/FAYG0vw8mF4qId4WK2Im4exdU/Z8mCodFUF/cK2fejQ/bJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M98HLkyC;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7556A606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7556A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M98HLkyC
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so3812309a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235261; x=1796840061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sTY8ydXUhsX7YMeByv2J/KlFzGYfEpCYqEkfH5bDxiA=;
        b=M98HLkyCGcZZ8Wuowrr/et+Z3L88KDRI2fZmhadwbnGS+SUIPiKPYXMHRDERMa4dFg
         ylTnfWAbLlfHnxGJocMRpevwCYu86iz+q0sBMW7SkEf265LZzQnQrFThlGR2dwzBZfdy
         FbrJ80xSEL5trUB1L8yYJSbX97oyGHMA5WXCtyNk3I4edI4HIlDAlW/BzcvQD2stgE1R
         k4IhfjRmIEHNvjeaWtwrH7RRP50ZBIMYf6IznQR9NEXsU4WFtFHGX6hi6A35GZRoV2s4
         m78gh4HAZtjFs5onWN0JvHGcJYpxFNHjMAGLTRJX2bU5bcwttGmnXKo4TP8UMOUw6jOA
         A2Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235261; x=1796840061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sTY8ydXUhsX7YMeByv2J/KlFzGYfEpCYqEkfH5bDxiA=;
        b=ExDGmFR77jlhZ2VSl9WsQKgQd4G1A18BnIlon0miURleYL4hBn4dOc9/uh+iiAci8q
         vbLNMPf1tTn1jYQ/p5XXDm+yZIXlKEfp874vQMvLOfJraofwgIH7zd3ryr9Em638l1gE
         FARxKU0TCD8DvGHiDdY71aoQK9jbZISYPlknD2UMz/dZb8qhs0n+tl/N68/GXsrAMh6e
         n1jZWMrwKibXGCbRuzE8OJkVdFkExgIIXe1eD1NM9Dx7yy+JAkxXGnNqYW04KwXvHtyI
         +9PBRkryVG6DfPgf1Heq01yKIEliv7XmajFvWOzXqNHz/d4+sxJ87uRo++sZjuutCPfh
         jmVg==
X-Forwarded-Encrypted: i=1; AL+hErFxB/i5lPg+GpRJ7AFdbG+ZvYJP9R0Z7TUtK+KrR723n+PqIW6WTqZ7HqvDKwcV3tMSM/CJ1k+HF/4/sJk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RwYh9TQRQNh+w+qUmQEnGNqBiPi2lcFhFD7WHwfcbVNDCtOaJ
	FF+7li2OiLIk3Bbkfz3Us2t9ab/BtDlCyzy9teva9JNqrcfb3vd6T6th
X-Gm-Gg: AZFdTZfOpNdRzU6eU/pkwYfnX86P42snEUNYLesORn/nNWHrLBRVokwlNOmvi+9TPZh
	6gBEGW9MR6bBFzAd8EsUPcKufB7ho93n1HgWkxn8Oocjfp5QDVrWRoeneTXUR/RiPo3Ykzl5hrX
	q9hO+zCyp97a/JoCmmlDbLzPXVsOsdesGkM8RGuhdf+MNlLqURU3H5BHs0dq7b/hyazYpXCdLG3
	HhTj7Ca4p++yb16MBtRQA99gAk4zyzG1sBOpktAli/TpP4Sa69954ojf3hLbZFfUTcKHAC8M3O4
	04sxbT5EEvVWULltJHsrn1NaLWXmEwadk6YypvZGTxhUnyojSBs+Gxkx5rm1NkNLa8jtCr7R6cI
	J04WR6T1LrC+cpTDJUV1dh6nfoL7+u+KjkZMrXekkWqqz65z8OyIsyDFSe2w1IkX0D6FxI82Unl
	mA35GiF66CKlNTGMdVbu29j3yhttOUlA/+bC6SHQiMf+OfvMcZ76X0ww4oOSr1HhvdSUMH/aRZl
	JKjQyBlqZOKjP2Pzmp5Vuhb+HTlll9B1TNzcCktoNnnOuKkqQeX1G/Dy01b2hKAB4O3YjYAH3SM
	M+ic0ttSWYKrzqc0v/CsJ9YmDawKXGZ9M3IUiKOGObTod9KFv73o/HYB
X-Received: by 2002:a17:90b:4ec4:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b41c900858mr38296995a91.15.1796235260793;
        Wed, 02 Dec 2026 10:14:20 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9c004sm205418a91.17.2026.12.02.10.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:14:20 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Eric Paris <eparis@redhat.com>
Cc: Jan Kara <jack@suse.cz>,
	audit@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] audit: use rcu_access_pointer() to test inode->i_fsnotify_marks
Date: Wed,  2 Dec 2026 18:14:12 +0000
Message-ID: <20261202181412.4163569-1-zhangjiayi1014@gmail.com>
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

handle_one() and handle_path() test inode->i_fsnotify_marks for NULL to
skip inodes that have no marks before they look up an audit tree chunk. The pointer is an __rcu
pointer that fsnotify_detach_connector_from_object() clears with
rcu_assign_pointer() when the last mark of the inode goes away, but the
tests read it with a plain load. syzbot reports the same race on this
pointer in fsnotify(), which does the same test:

  BUG: KCSAN: data-race in fsnotify / fsnotify_detach_connector_from_object

The race has no functional effect: the tests only compare the pointer
with NULL, and audit_tree_lookup() then searches the chunk hash under
RCU and finds no chunk if the mark is gone.
The plain loads still let the compiler tear or reload them.

Use rcu_access_pointer(), the accessor for testing an __rcu pointer
without dereferencing it.

Fixes: 08991e83b728 ("fsnotify: Free fsnotify_mark_connector when there is no mark attached")
Link: https://syzkaller.appspot.com/bug?extid=f968afcac117a84b7f14
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The syzbot report (in moderation, not sent to the lists) is about the
same test in fsnotify(); its fix is sent to the fsnotify maintainers
separately as "fsnotify: use rcu_access_pointer() to test the mark
connector pointers". This audit part was not tested on its own: the
test program for that report does not run audited syscalls with audit
trees.

AI tools assisted with the analysis, the code and the changelog.

 kernel/auditsc.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/auditsc.c b/kernel/auditsc.c
index 552ba9f..ed5e70f 100644
--- a/kernel/auditsc.c
+++ b/kernel/auditsc.c
@@ -2065,7 +2065,7 @@ static inline void handle_one(const struct inode *inode)
 	struct audit_chunk *chunk;
 	int count;
 
-	if (likely(!inode->i_fsnotify_marks))
+	if (likely(!rcu_access_pointer(inode->i_fsnotify_marks)))
 		return;
 	context = audit_context();
 	p = context->trees;
@@ -2107,7 +2107,7 @@ retry:
 	for (;;) {
 		struct inode *inode = d_backing_inode(d);
 
-		if (inode && unlikely(inode->i_fsnotify_marks)) {
+		if (inode && unlikely(rcu_access_pointer(inode->i_fsnotify_marks))) {
 			struct audit_chunk *chunk;
 
 			chunk = audit_tree_lookup(inode);
-- 
2.53.0

