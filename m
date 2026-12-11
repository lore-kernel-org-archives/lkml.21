Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997415;
	b=yXT4EFG9daXIHogOdy3z2OYxzCJJhIQ6pm7HvQq95OXnUKf/0ARQanUG71n5qv3NiqTA
	 L0FoifVryKPHAEep803f8d2mMoIeq6K9PHhoCA8K0mzAshVxOKkBzVtHFgd7Tp2hMe3FY
	 tMn4HPqKZiYnO0k+/nG1EECwbN4haCJyPwfOrbtOZKKDImA2KY0JM595zlRAF6t3BFiFM
	 UzleIduRzUJwN8Yc5d4XfZAHjRsFqaV1ETpn5rn0B9tjZXoUI2q8uf0Q5oNn2tEYJx0ZK
	 U6yigCUKghMfWJgUvyW0cA5qv+FVvSg+bvs64l6udrgIxq8G/wZjsfvJPc7b4sMbQgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s7zfh/ayLmfZFm/gA0NI+oyunwJsWyLF6Zar/oVsmfg=;
	b=qAXanMWBt6t/2Jt9JK62ZEE4vSBp71q9QJcZAzhyITITp79nz7Zd3wNjrO9J/naNSyIy
	 cJ8oacQoGgNIQ9n1J+0vhVck/XcFQG9mCFfy1GAlx/+eWOQ9znMxa5GhLb0Byv2wwjUMX
	 jbjJx2poFxyA7+bQlOQZEVXwTch5K084mbi7ycXu5uWp4tmp8kAdZ4PAgiujreBCgZ6Dk
	 ZWS5juI1Bk3Eof94YijvBWaGnVVmXRlIoNxrEfMyX/yorwCWIYBMSuuw4GK3EigmWklDm
	 I/enHSjLirLpcAnwqJJfO2go9dIEu6o8AoCzBr4+IvR1hOR1fK/TSpkQEAsHcAHwoPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iiHn81vI;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51C9606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C51C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iiHn81vI
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1553422c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997414; x=1797602214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s7zfh/ayLmfZFm/gA0NI+oyunwJsWyLF6Zar/oVsmfg=;
        b=iiHn81vIXJylWAChEItNc70I64ARhi5/GJwwU7PP4jy1wtru5n/xQR7IHxEaFzzOXy
         xFzBHKCMiZnzesYB5FO7pFWObqKRoH4r9EQuXwIEImScQqJVjFcj0Qm3/U3qy0Oynqq+
         fqYf8NJW3ZDdpzNidoOffM53nU/PgQp2e3bxrLc21BUgELjg+o8JEiwf9Xce4ewNOPBY
         TC6RN9BbrQbuINoa8VjXZ0IwDGNpCrltUCDIW+MvZZ+groHxo5Dz7qhl8kZhyDhZWz13
         2oMmlPbE9SVvAg5D/JlplicVncJUqk45KzQkoEBstf+hl0Zm33pIQ2T+gzmJyFTKizG9
         uu1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997414; x=1797602214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s7zfh/ayLmfZFm/gA0NI+oyunwJsWyLF6Zar/oVsmfg=;
        b=olRXaODUFiSv/dTKQLv1KcJSgmza6e8KP7K/RShKHf0p/YGyvwGt/o1wo+C+/7/sGb
         bM16n6eUwCcj8alO1QODvO7Af9D7U5DCjgqtP5vJzSgr6PyCI3BMUB542BhDyhHFFG07
         8SiFR4dpmrcq5gOdB59U5GNcqRWO0HiLXV557uENX5bP7PplXLj7RISAXm6eK3RQDzi5
         Z3FPE7J1NvaABB3plKrrKPC7OR4PA9q22bkUwTH2I5k0nRho8jSyZ4K/N0kU0g68Z1px
         JFMyNhAczpJzrHtYq7RTusgUxYoKrZ9ANB9l+P4HoPEzw3K4uthdHBf36dAouPPdD3Ha
         Ji6Q==
X-Forwarded-Encrypted: i=1; AL+hErEKCPbD7Uc51uQnJ2aWPVziJ18bnbbjNZPmoY5lmb9HBx7GREzwFo5L5QTtyPeZc/xw2H/OmesSq18vAZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGarFxCWDjr7XYElGiU36BQ0zC39txlGFpvSZGkACt3hI6zbzD6
	ASEHd5MfhWg4IytfAl/CvYFBoCrJfhJBJ3bo/p8X7p27SrnkcnyQwwbZ
X-Gm-Gg: AZFdTZeQlHrzhghEiT8rHQkt6m9vDBnScQoweF7JFa1wWAea2vgDmdMzUi6VigdEJUq
	CjxfePN++2RZx8Cy8HeUOjuWJ1jT9Bk5e1Oz/sikuSpAdicwYHu8J+0vB9dEsdCHrYwCaxCbsfy
	nj0OI24AIc32GQK37r85bMB93RqqZce5x8AEyekxJFWVhKj3N8GBWI3Z7oMj8Foel1eZgUgcUn6
	YMvufBZ9i5GQAxfKI5y1SDBquGcUlQlvAP2tX0XEnRhtb6pfeJKSCjLcEp8h8loZWAoxwHAgTFw
	gb3u8SUQF1jPei356IbUFfEo1KQdhsKhZAGMEceJpdugpRhZXt+9gxWRi2sop0+DMLmvcA+QOnm
	lyQL8KSWYz3Z/P5LDG8ossCsUdikbIR0vJMUguz2woOWfxHUPQXKe1P2mzrG6cY6Mwtx5SZw4EY
	owZLf58HaXoYnsdrALew9gf1HNp67pRpRJHkHfCDPIu7HY78RlI/cDSe2kx1G168igGd5uMUWCB
	dtqByowtEUPwRFXvnpOoBscsZuu5/6YNRfr2V98jtCGJ9bYJFgCu/xogGtzsvW7ZlrR0XtSbYAy
	w6D+Tu1MOurhgEchQzIQ+HxitcmsHCeJgxpts18pGikvSxXA2p8su+RnpeMukS2Zk7WM3vSf/Li
	aGT7b3qKb5vJef7ohxalpV/A8m4rYeIqLcF/Ydi9p525o539GoO1AxW55+p1r+CTd
X-Received: by 2002:a05:7300:3c20:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-389e34b0ae6mr2783707eec.5.1796997413789;
        Fri, 11 Dec 2026 05:56:53 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:56:53 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: dave@stgolabs.net,
	paulmck@kernel.org,
	josh@joshtriplett.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	dwmw2@infradead.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 01/17] srcu: Move callback mutex acquisition to the GP end wrapper
Date: Fri, 11 Dec 2026 21:56:14 +0800
Message-ID: <20261211135630.1294602-2-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135630.1294602-1-kunwu.chan@gmail.com>
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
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
Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
---
 kernel/rcu/srcutree.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 75ff54c9025e5..1ab5a1cdc1635 100644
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

