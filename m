Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141926;
	b=yui1CM6sLrfvYrwpBj4quIznW8dyAKR+fSYlxJa2UfuOExwsOPTrQtmW7YdNH6uZSz0g
	 bSfTpTkfGqAjhmE0nXW+5ul8/sQB6G4yKcezvkB6+KU0+kpwdDJIDtpoVHDfRCyps7nIH
	 m60W95b79tAJxJuMC2nBvfBDnMBrghmmKWURQoLjhrrHtTwQPcgE6VY4ge29tZvm6h8Ea
	 CAyXVd0u0yBxJOkN5Km2C+FXOa8qxWhFEPCdFO8l1B0xfewduHk6TKFKqIgeW+T9N3X2X
	 tj782jpXadPhn2Wc3Oiu7s6JydET2o7RPx4X82SVxIcwL0QxaaopgprVXbB+p7JFG8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKhDmBNbwmS+HjBxTn4WKESXsiYQH9Ugs7ThVMETUnQ=;
	b=oRuuwhMFeay0CgQoGUcE7AjF9W29QeEgrqBQRkEyjv8gQXfnKnFS+D76x69YGTF5xMgc
	 tFivyo1psj0/saj7lC0WnQWwlyRjtf14seDzHX8W6iLdezukrcEJgi4nZSZ/ShUNNv3NR
	 NgQj40xi92Hwe9y05/iSRbdFvL5n7jVk0IiA6wphTlJS4Ezi8gm5Gdsamv4ft2J8MrvRH
	 D+QYXFCeN3JRikDofMMQTNTfsZejZkRp6jL3y0oHT5KBszsgW08SUCqAPRW70UoBn7XWO
	 nMlclraxeIyjVOVPCdgSsWZNw78fMJIZHdE5kuKY31ZsGJ1XEegm7hhPy7StItOf02g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VovyOyPC;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01223606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01223606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VovyOyPC
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386cf1041cdso12059038eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141925; x=1796746725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKhDmBNbwmS+HjBxTn4WKESXsiYQH9Ugs7ThVMETUnQ=;
        b=VovyOyPC1vP9GvkJ9HB2EUYgTO+NhTxiJ4DZlPFTeU26Ov2gEaqFiexG0P0tqW19de
         EQlugdTIHhsYeFXrTmjQmAnfHkKaVN5GYBeqqBhtX+Gh6ad/mIhteVFKVbImFZ+EHk0J
         Ah3w0EhD95fy3QFYfFc+A5dZD8LkzvOW3PqnnZNE/WBcSgb6KxMo+1eAgcyyQt4Vh3Zy
         JUpnJRp0V6GxLxhGJwRZ/E9uF78uhoigoPsF+hMl8UNwMhye5JzUJTXkuJgUl5SBor/9
         ch+j5qZisSQIXIRUFdzubmfdY0axVAZolCujVIdr05spRozd6wELmos7jsYFzxCbUh9L
         tTkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141925; x=1796746725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKhDmBNbwmS+HjBxTn4WKESXsiYQH9Ugs7ThVMETUnQ=;
        b=PgoQ4oRzeQa8RXQfb3q2sFwCZV7rLO/czluAZ6JcVeEHJRFBPlNUD2e89Wf+SXFbOE
         e+OPSTtVCr0Q+BIGgIQIpvXdBw2LsfkwPNUkWqYKn/AxLCYZHcVPjfw3LPjvSzMmANwv
         IdDQ0clryqOA/kcGf890CMOomR2NriS7vEPxku1Nd9bZGMu1uq+li9/jce2OtciAetHH
         orydlDWjtqWlJCA0sGQs61KCjyl1MLTYmCYE+0Kkpj7dinLaYDL3MYZ8ulozhAkPHzgy
         oR9/71dOa0y9NY3TVVY2KTaU+WclZaKUc9G/lEQuyWLbRzkAeZS2LSGAlwgFyUoYGL9/
         WJUg==
X-Forwarded-Encrypted: i=1; AL+hErES3iYEfJz7L114KDcAfY3pbRBguyY5YEKavGB24oNezhGowHUK2cPIrSQjfch2mrF76gZKC4zIFhj8UWU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9W0mf1MaYN7ZIYDVyw6yHcTCZTnSHBnq1GB2FIzIEZ7MXAcxjR
	NmhhdHZhH3i/kU5W83Qip323SSAJfYHcOTc+YJb41uqHStMz+zEp+noL
X-Gm-Gg: AZFdTZcMrFL6zu8GFbs4BDdhCa0eZcf2VqPmlBLRSm9hT/RJEtoK/FI+Ix2BYLma9I2
	MxRQ7UJxu4GKhNnb8MgTeWKQeju3dwnFkrjzh2trSQakVeGW5sPU3DkDmp1LI1JX0yUCJpeZ5Ls
	/hDkh6MfmmDjbTHgp0QPMUIvQKOpK0B5qRs03V+T7X1hXeBIiDJrb69A/6HBdSuOEpvfrHXo9Ea
	t2xe+ZqLFm2EAxchywzc4ZFIElv6vYtFjqoXQgG/iOKb+MhFh+SzFRwbsV4BB7pypfywF97g621
	8H6/GCYwgDKnK+q2qJP2PpjgOHQj3Iq0tAzkVfwrqs7+L+p0gYYKiuow7euhQj/K3A3ZSNypoyS
	eC9yUPOAbbJdDF4aW+Rrf0kVVYA2/rATa/WjEl/06gOZmududlPdpAbmXoqT7auaw7JzrYekxPv
	mvSoW+VGzUbifnNiFKJOowNgd5NmMm/dw3bmnaA+T3NClSnY7hYTlzV2U9I/eRG2rw+knaJ0zUP
	aHi6YowEKGM1wKH04k6frYFUri3haJ84B6rur0pF5TnUjMlvl1PDA8pFYvOWO4EPgXwk0ZvmPfq
	C85q6970IJgo/TMXtn/X1stm7DF40oAXZ3z2TRnp3iHKILHJtdlvdpEFUkDI61/K1Nb6iT/DngY
	hRp7Y2ug=
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr37333796eec.22.1796141924591;
        Tue, 01 Dec 2026 08:18:44 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:18:44 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 01/17] srcu: Move callback mutex acquisition to the GP end wrapper
Date: Wed,  2 Dec 2026 00:17:59 +0800
Message-ID: <20261201161815.1637481-2-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

Move the srcu_cb_mutex acquisition into srcu_gp_end() so callers
that already hold both mutexes can reuse the completion body.
Keep the size-state load and mutex releases in the completion body.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 75ff54c9025e..1ab5a1cdc163 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -983,7 +983,7 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
  */
-static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -999,9 +999,10 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
-	/* Prevent more than one additional grace period. */
-	if (!is_atomic)
-		mutex_lock(&sup->srcu_cb_mutex);
+	if (!is_atomic) {
+		lockdep_assert_held(&sup->srcu_gp_mutex);
+		lockdep_assert_held(&sup->srcu_cb_mutex);
+	}
 
 	/* End the current grace period. */
 	raw_spin_lock_irqsave_rcu_node(sup, flags);
@@ -1089,6 +1090,14 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	}
 }
 
+static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+{
+	/* Prevent more than one additional grace period. */
+	if (!is_atomic)
+		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
+	__srcu_gp_end(ssp, is_atomic);
+}
+
 /*
  * Funnel-locking scheme to scalably mediate many concurrent expedited
  * grace-period requests.  This function is invoked for the first known
-- 
2.43.0

