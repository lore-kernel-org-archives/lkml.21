Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075988;
	b=0QfYOOzMR5qDeTbWqWZJHe07prc5KW4ezlTEgN2f8kMhPjSNsP4Qy1JkLLM48xPK0+m4
	 0zt0bhyB17k9r72i/zn1yrsxZE+d7Lv/8FEaqRGgGRWW8pWhkW4yUU0FicUVCZYzuZpMx
	 gDivGtNf5+ry2eLFU0/4L/lZ1Dy0ZDubpOl3AoO3JafIFCAH+ZWFGB4HavjMpIWrrQbea
	 wihGuG1EoYs1+RACm+kI3nbaI0+996IWou0txXe7KsBOlnEa0XZ3Ra437zDYA5+lsdVhJ
	 Tr1CT+GAgSfhkaXILL/hjv7L6/MaGbjbxcSCTnuhMAh6+r+TLCTobeal2kYZKgBpLdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=531IzUdQlQN9AoHTwUOHj38X3yvaMLFTiJf/usdb1+Q=;
	b=PtkqdQzdQloWtj3mEr50Ft5tpu38rZfjASmtdGL6+Ps0AkuVEjOW5AWjOUw3//nEP0U7
	 yaQGjp0FU0UkhCvWtaIn5+5WJ8JCbrgzJgUz+TuyL1ZT5lono/O3u7OskgIKTJUJOlJPh
	 v6nMstQjdYRqzIth4A/wykKn60szGrY4JcYqVFCXVaL8vXaosgDO18LlU7ktvgGpzCFgu
	 aHM+y/QXjIKsYzSkCmhGTRCaDZeHHDS16jJJpU3BYF3fr2SnBGY43LklZXqAiw6IoRPRP
	 HNJVB7E33Wb6bWHb6FIPlt67qODo1IqjTMHKhvdeQ9HWiYCCoLYBbjVyWerx35/3IiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY2uyyfy;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A96606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A96606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY2uyyfy
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1393888b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075988; x=1798680788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=531IzUdQlQN9AoHTwUOHj38X3yvaMLFTiJf/usdb1+Q=;
        b=UY2uyyfyKVeLmuJjsA8swAM3nM9nZNqoEuFqEhZNKx1gxvNSU0i48XRMFMkEGYNacQ
         45mcLFnC696NxvNjXaQcILQAsk/IjLWITz04SGhl3CmOU1elbsjlVrK3zN2ny0zu1Qi3
         evwKCN3h8/qDmQzFzYD/AXfRQxU4EHBmjHVg7ArW6BHE0WBpEsyDywdi7CsAvgeGvHEa
         TqdluRkbYeCxmYhezBu4MZbxHcLF8J84b9afck2u5V5Vy4e+BlaZHPOwLT2fIIzZBYe4
         1bLALETM2wrsqtvCV4mxNKqI9+XqftY1qcULblvzS6Tmbmt5SoNQBWF5iCzq+FfW4xYE
         Ub2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075988; x=1798680788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=531IzUdQlQN9AoHTwUOHj38X3yvaMLFTiJf/usdb1+Q=;
        b=nCVa5btn1u2Gvla3kD6djMN8s3A37HY2PVo0yYOi1Dbj6TlDzMG00h9m4NQxVYEf/2
         S8QI8sBseYcgh3eNnXmaoy9WCrl60NenfOzrZS303SUiBaWeKCVeTzBTzRk0lcOhxmZQ
         9z53p/pb2iCll2B4RtNSBI/F4+YGLZpovnOcI2TdLLkGaCuB4qsixelf79V3ce2zcQqE
         M9nOiaL+PhJs2Q6Ym8Ybt4On44FS5eBMay1idpKj63QBhwdTt4R6aVQXA6q/lOEsZu3d
         3D9SROO4ApeMdwes5QVh5c4+e1QVFn25fmJwjiO7c/VugAs0Q3evF/P7cR04PELg7hSp
         2jBA==
X-Forwarded-Encrypted: i=1; AL+hErHVTXUffsR/o8FwLVVJTlpP9clRXuor4YBMv25tJuHuliU0FG+gKvrgA1fSYIz9UKidj2XHXfsC/pmSU24=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9oxEB0zCewSN6qwiCLMHL5M3lZxD/Npht37ayxd5es8LllyaE
	3D+rle5fFv7q3jBrLb6iwRgtU5dg5IPvf5J2FuwFEgJ6nGpZPI3j89u2
X-Gm-Gg: AZFdTZcQU1Mbmm3N3fzkTlyhTG437lHWDM4Ggh4Px95WkEuKat7iPK4/zB4WbhnV4m9
	WiBcI+aR76roFW61tIiTsvhsFVQci+zX+o0rEopN+1LMoviri6atIjsht4TKvbR6oo/oGoozEmA
	rzVoF8o/7RIj2WnTjSa1nQ5KsmuCqWeg508uamb67CZ57AZ9/nwfAFuj6H9X0ddM+sDKd0KBEyI
	wACrtrMgkH5AKYblDdhVBnGHhNvAPfgW7X6wPWaRxxgsykd/GFef+J+VNhCUY2JWKGalm6Wqvsi
	4phOdT4Zto5pLAWQ1GUsfjpNLthE8x4hUtmLYplve4CfTFEmgruyNTLLrUcVwlznBJhAgC0pCJA
	IisIcAvkEf49E00HtBMIO3qqy0EGk4i6bjX5Uy8vLsOPxxYeV1mgwTvu0vNqAlTWyuWUTl1H0XR
	L2zJ45IYq+qvgH+DVGxzQo//PX7V0ZDoAHMamYI1w02Ia+StJU0/0CsSsx6+dMo59VsE5CfAsm1
	ecyCr7y/9VSfEVSwmUuJ2ZmO2dFLr5cGLRdYfjj6jA+UgYAwI5/AWNRrxiSNnP+LT38oCP85swz
	ELMwwN1MLmC2u+AlsBGptA/BXzQ32XYRdKC2nzaQ6dYD3EwIZux6OUlfMpB8MtFpW2Ok9ELMenL
	5wRp0gBcwusiBR0EoIi/Ha+TXk3ELms6LBCn6OGAR69AETfTbT6jYYoY4rNKAEKN7qqRbL0CwY7
	Hn5UazVlCYs64ozgZxTsQ79PvnxKhU0/7QI7Ar1BpGoo1TOCcQYzs+CZxrUCiI84CoO8mvOh7a+
	MbuxprKhmFrJTi1rNXsYbmDPHQfPJ19QFeQKNEXQ0Q8tT2zd0IiiKsk1C67h9xzFX9H1PQlOd1k
X-Received: by 2002:a17:90b:3ec3:b0:3bc:368:cde1 with SMTP id 98e67ed59e1d1-3bc0368d064mr1082032a91.8.1798075987690;
        Wed, 23 Dec 2026 17:33:07 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm22905370a91.10.2026.12.23.17.33.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:33:07 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Maurizio Lombardi <mlombard@redhat.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sujal Tuladhar <sujaltuladhar1231@gmail.com>,
	Rongen Wang <security@nitrohex.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/3] scsi: target: iscsi: don't expire a session that a login is joining
Date: Thu, 24 Dec 2026 12:02:40 +1030
Message-Id: <b926f822dfa5d6761820d36c9b7e9370e468c9c2.1798073391.git.danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
In-Reply-To: <cover.1798073391.git.danjwade95@gmail.com>
References: <cover.1798073391.git.danjwade95@gmail.com>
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

A non-leading login holds a usage count on the session until the login
is done. If the last connection logs out while the login is pending, the
session goes to TARG_SESS_STATE_FAILED and the Time2Retain timer starts.
When it expires, iscsit_close_session() sees the usage count and returns
without freeing the session. The timer isn't restarted because
ISCSI_TF_RUNNING is still set, and nothing else frees the session, so it
leaks and removing the ACL hangs.

Leave the session alone while something holds a usage count. The login
stops the timer if it succeeds and restarts it if it fails.

A failing login now restarts the timer and drops its usage count under
the same session_lock. Otherwise the timer can expire in between, see
the count and skip the session just before the login lets go of it.

Also stop the timer before the new connection can go away. It was
stopped last, which could cancel the timer that connection had just
started by logging out.

Reported-by: Sashiko Bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-215433@kernel.org/
Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
---
 drivers/target/iscsi/iscsi_target_erl0.c  | 13 +++++++
 drivers/target/iscsi/iscsi_target_login.c | 43 +++++++++++++----------
 2 files changed, 38 insertions(+), 18 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl0.c b/drivers/target/iscsi/iscsi_target_erl0.c
index 036ddc1..695404e 100644
--- a/drivers/target/iscsi/iscsi_target_erl0.c
+++ b/drivers/target/iscsi/iscsi_target_erl0.c
@@ -747,6 +747,7 @@ void iscsit_time2retain_work(struct work_struct *work)
 						   time2retain_work);
 	struct iscsi_portal_group *tpg = sess->tpg;
 	struct se_portal_group *se_tpg = &tpg->tpg_se_tpg;
+	bool in_use;
 
 	spin_lock_bh(&se_tpg->session_lock);
 	/* A stop after the timer fired takes ->time2retain_fired back. */
@@ -761,6 +762,18 @@ void iscsit_time2retain_work(struct work_struct *work)
 		spin_unlock_bh(&se_tpg->session_lock);
 		return;
 	}
+	/*
+	 * A pending login holds a usage count. It stops the timer if it
+	 * succeeds and restarts it if it fails, so leave the session to it.
+	 */
+	spin_lock(&sess->session_usage_lock);
+	in_use = sess->session_usage_count != 0;
+	spin_unlock(&sess->session_usage_lock);
+	if (in_use) {
+		sess->time2retain_timer_flags &= ~ISCSI_TF_RUNNING;
+		spin_unlock_bh(&se_tpg->session_lock);
+		return;
+	}
 	sess->time2retain_timer_flags |= ISCSI_TF_EXPIRED;
 
 	pr_err("Time2Retain timer expired for SID: %u, cleaning up"
diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target/iscsi/iscsi_target_login.c
index 77d4d0e..52cb29d 100644
--- a/drivers/target/iscsi/iscsi_target_login.c
+++ b/drivers/target/iscsi/iscsi_target_login.c
@@ -710,6 +710,16 @@ void iscsi_post_login_handler(
 			sess->sess_ops->InitiatorName);
 		spin_unlock_bh(&sess->conn_lock);
 
+		/*
+		 * Stop the old timer before @conn can go away and start a new
+		 * one.
+		 */
+		if (stop_timer) {
+			spin_lock_bh(&se_tpg->session_lock);
+			iscsit_stop_time2retain_timer(sess);
+			spin_unlock_bh(&se_tpg->session_lock);
+		}
+
 		iscsi_post_login_start_timers(conn);
 		/*
 		 * Determine CPU mask to ensure connection's RX and TX kthreads
@@ -724,12 +734,6 @@ void iscsi_post_login_handler(
 		 */
 		complete(&conn->rx_login_comp);
 		iscsit_dec_conn_usage_count(conn);
-
-		if (stop_timer) {
-			spin_lock_bh(&se_tpg->session_lock);
-			iscsit_stop_time2retain_timer(sess);
-			spin_unlock_bh(&se_tpg->session_lock);
-		}
 		iscsit_dec_session_usage_count(sess);
 		return;
 	}
@@ -1127,19 +1131,22 @@ old_sess_out:
 	 * needs to be restarted.
 	 */
 	if (!zero_tsih && conn->sess) {
-		spin_lock_bh(&conn->sess->conn_lock);
-		if (conn->sess->session_state == TARG_SESS_STATE_FAILED) {
-			struct se_portal_group *se_tpg =
-					&conn->tpg->tpg_se_tpg;
+		struct iscsit_session *sess = conn->sess;
+		struct se_portal_group *se_tpg = &sess->tpg->tpg_se_tpg;
 
-			atomic_set(&conn->sess->session_continuation, 0);
-			spin_unlock_bh(&conn->sess->conn_lock);
-			spin_lock_bh(&se_tpg->session_lock);
-			iscsit_start_time2retain_handler(conn->sess);
-			spin_unlock_bh(&se_tpg->session_lock);
-		} else
-			spin_unlock_bh(&conn->sess->conn_lock);
-		iscsit_dec_session_usage_count(conn->sess);
+		/*
+		 * iscsit_time2retain_work() skips a session with a usage count,
+		 * so it must not run between the restart and dropping ours.
+		 */
+		spin_lock_bh(&se_tpg->session_lock);
+		spin_lock(&sess->conn_lock);
+		if (sess->session_state == TARG_SESS_STATE_FAILED) {
+			atomic_set(&sess->session_continuation, 0);
+			iscsit_start_time2retain_handler(sess);
+		}
+		spin_unlock(&sess->conn_lock);
+		iscsit_dec_session_usage_count(sess);
+		spin_unlock_bh(&se_tpg->session_lock);
 	}
 
 	if (conn->param_list) {
-- 
2.39.0.windows.2

