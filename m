Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569728;
	b=OLEPej8Icv1RNyXoqx7tBEKyyPw9XFy3Lwczmsp/JWAlLZV3t960d95LZ0IZUyE1XQi7
	 QR/7OZQ3kePHXYr+ObfKkQ40t2jRU/j0+PF5dh9FjK+nNzn0WOUgJDN2vC8Yl68DTVf87
	 jofyw8vglghliGdpFpbE+4cx3absLlx3IaYA8OiWJwVxqmDElRMhj8ObvjJgRVjeym324
	 sp5kB8rEfteQEd5e5RIzbZqornLHCBQ9mrakgPB3wC7ZqW0syFC0Gl8KV0rIYRyaalP2L
	 1XdG2Jqlm3yqgi+qSfg2zVeOMbXp1hz0MKSBEiR6mdslPsU9eUGK1swKOGCppBuC1Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PaFGknjXVM67oBGKUdW9ZjR+ycsfsCXo+GELI5X/9Bw=;
	b=k9ZUakCRBV4+BUaLz9RUlHtYIGj/STMVUu82i8uZKDMw81HHqONU3bEPONp3GRw1qWn0
	 vJhe3owU4i6rYx5s+XGNGq9wAwTxWM4sTXIlXPJqGKtk2Uncq4VdANy4Q4pQo8Q/2PryG
	 dokWmj5hb4jmUBD4CW0WklyTaBCrwHTg4klW4NEl4kpcdbdwyXj+JpvjVt2HigqtKM3Dp
	 9yNfCxZCDaU7STST0rHb32cH1kChN95aXOTb0lmIrEz9UupDp8UMnkKzu1orRUnW1VFDF
	 WXaf5ZMY0KA2dI31dyVjFzI8ngwADKsLzdQlK7YZbKRMKGQEnG6SjAbzOF4ely7K1/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MKZcNceM;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4D4606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4D4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MKZcNceM
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2710901c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569727; x=1797174527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PaFGknjXVM67oBGKUdW9ZjR+ycsfsCXo+GELI5X/9Bw=;
        b=MKZcNceMOY5JRu7JT/wzljKOBEcR123u2iCfh3QICIsU1JTqNHaQSI/JUGqRmJ6Cqv
         yprS5j7bRfdpyZORPiP91w96wwSu1U+OqX/Yate3z5aTSn0eU5pw8ZBe7jXlE7t4rVP+
         KOM4+xELKUwyAKD9i+X8ae/Zc1A4JbclS8hAY5FCuAhUXDpg4KSklv/e880iViiyKO++
         uYn9WhPPt+ZJ8BD+HmgQVVoc+xdH/K38foqn9ohXUcjb9lTM4uC1S/gFnpHUsWQgfYm1
         H3HVe8u91Ye3jKQ72iAPqKTlpCux68IqX/35ox/STQcrB+M7puQV/KFHpFRwQj2SfvU8
         4GgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569727; x=1797174527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PaFGknjXVM67oBGKUdW9ZjR+ycsfsCXo+GELI5X/9Bw=;
        b=fOrtb2QpIbfNhclZ0hpTtz4wlR56QT6cRxvqQvqSjipXfCTAfWLnQxzLQr6P3KNPxz
         6r8c4tUip3RRcD2cKGpr49uk1gXvquibgWDpJGyvykCOkyW+XthKO5gnEQSI5D0of52I
         JxSArIrpu0pAPi2XW6IgnbPlakjy6c57FGrLEzK2UK7rleneu/2ZsIkuXctk2B2g1i+B
         VR8oEK0UZj2QkxLLjofslMFM2IscfNk84rXFEgdg3kfxNSp/LyrvD3iK3Th7wbk3RzQi
         VOuDJppbZOq7M4eqTu0Z1hrCMqiX+bBPdNUM4VA9dEvDtv5p396RV4CzhbP2nC6MZury
         sI/A==
X-Forwarded-Encrypted: i=1; AL+hErFNJoTUnSPiFIh1IMlZDaPpG0YeQI0QbXezuB5Np8tz4zq9Um3J4ZjM0d6Y58QTMsgp9YgFSgaPXy+EDc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ie0Qp1B9p1sQr+syI/1AhSoch2elvT1hpxSqQMPtsZI2hdUBL
	xwvybJNPgvT+E+uTPotOyWPGoktyuPbhzpQ0duX0LmXKOT+M2v4cMY4B
X-Gm-Gg: AZFdTZdYPvTlSXkhdgQ1nuxsMh30kPvjxxmDHU6EZZXXJygMKX89rvtfHU+MVqq6WgS
	g0HBfrGv3EZCpLYS4JXq7YRunVYAQ+skrMjCjay53iqN2K7YPnkk/YbkI4OsGVuRGWNMVYPbmB1
	6nBwooEG1owidk5Q1vZGqJBwtn3Sb0Cg7/uLpa9GEcIDCtsMcA+NilnTl8t5M0CYZ5wEXYN2HMR
	O8FMt5iJ+ZYxdzwac+PzQtDVEgFO12a246QUZRsNdsGm/2veYJAuQ76FXYc3j4GvIXcKYpHY002
	O3dSB9RXrcuqwm/yeppuj1PEOK9/qxXHBIyNGFwdu1n+w+QQlVHavRXGA5qunPBlp24o8B4r8EN
	WkNVMApD3Q/oueeJcDhusha2vDmXuCorNBQyDKXg79pXiY5i2RaOOijC9vwFVLlJ3TgQhqVIhpY
	frkZUWKJONNQv4kEeRXWVAFht0oX5N9lYXvl9oRyxfLX2NUy2DrKJfLFUpUUBEtzyO2sxhWx6UY
	FaMhoXzB/Sushcs9jeqv4tloEA2NjRdGC9WvjBBGJMrxyJFnLxzo4WS7PMsZa5N5Mw2JjY1iRVn
	QIgkQvskaho9/u8orFQ3VaL2SPrQLmuPoyrObRcv85fJaThYJrZXlWeMB+ivT50Ls73h3m3Dnki
	6x49YCUzyZs2FLznv6756yjURzn8lVUu5+igbv9b0dUCjCu/l60TGtiDLaLqsJ5q6PNjE5N+25H
	lipw==
X-Received: by 2002:a05:701b:204a:10b0:1b2:3497:5998 with SMTP id a92af1059eb24-1b5d7239187mr8048571c88.36.1796569727123;
        Sun, 06 Dec 2026 07:08:47 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm26598298c88.9.2026.12.06.07.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:08:46 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Gui-Dong Han <hanguidong02@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia-Ju Bai <baijiaju1990@gmail.com>
Subject: [PATCH v2 2/2] Input: cyapa - protect PIP command state with a mutex
Date: Sun,  6 Dec 2026 23:08:36 +0800
Message-Id: <20261206150836.1589315-3-hanguidong02@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206150836.1589315-1-hanguidong02@gmail.com>
References: <20261206150836.1589315-1-hanguidong02@gmail.com>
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

cyapa_i2c_pip_cmd_irq_sync() coordinates response buffer setup and
error cleanup with cyapa_pip_irq_cmd_handler() using only an unordered
atomic_t cmd_issued counter. On write error or timeout, the sender
clears the response pointers and returns while the threaded IRQ handler
may still sleep in I2C reads before writing to the caller's stack
buffer, and both paths can decrement cmd_issued to -1.

Replace cmd_issued with a boolean protected by a dedicated mutex,
cmd_state_lock, held across command setup, timeout fallback/teardown,
and cyapa_pip_irq_cmd_handler(), while released during I2C writes,
completion waits, and polling.

Since setup sets cmd_issued for both IRQ and polling modes,
cyapa_do_i2c_pip_cmd_polling() no longer updates cmd_issued. On IRQ
command timeout, recheck cmd_issued under cmd_state_lock before falling
back to polling in case the IRQ handler already completed the command.

Fixes: 6972a859601a ("Input: cyapa - add gen5 trackpad device basic functions support")
Link: https://lore.kernel.org/b416221949886cab1f7c27ad2b5831a0@gmail.com
Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
---
 drivers/input/mouse/cyapa.h      |   4 +-
 drivers/input/mouse/cyapa_gen5.c | 118 ++++++++++++++++---------------
 2 files changed, 63 insertions(+), 59 deletions(-)

diff --git a/drivers/input/mouse/cyapa.h b/drivers/input/mouse/cyapa.h
index ce951fe4516a..40b126fb14c1 100644
--- a/drivers/input/mouse/cyapa.h
+++ b/drivers/input/mouse/cyapa.h
@@ -289,8 +289,10 @@ struct cyapa_dev_ops {
 
 struct cyapa_pip_cmd_states {
 	struct mutex cmd_lock;
+	/* Protects the command state shared with the threaded IRQ handler. */
+	struct mutex cmd_state_lock;
 	struct completion cmd_ready;
-	atomic_t cmd_issued;
+	bool cmd_issued;
 	u8 in_progress_cmd;
 	bool is_irq_mode;
 
diff --git a/drivers/input/mouse/cyapa_gen5.c b/drivers/input/mouse/cyapa_gen5.c
index 512db6cd4e85..36152418b90d 100644
--- a/drivers/input/mouse/cyapa_gen5.c
+++ b/drivers/input/mouse/cyapa_gen5.c
@@ -350,8 +350,9 @@ int cyapa_pip_cmd_state_initialize(struct cyapa *cyapa)
 	struct cyapa_pip_cmd_states *pip = &cyapa->cmd_states.pip;
 
 	init_completion(&pip->cmd_ready);
-	atomic_set(&pip->cmd_issued, 0);
 	mutex_init(&pip->cmd_lock);
+	mutex_init(&pip->cmd_state_lock);
+	pip->cmd_issued = false;
 
 	mutex_init(&pip->pm_stage_lock);
 	pip->pm_stage = CYAPA_PM_DEACTIVE;
@@ -541,23 +542,14 @@ static int cyapa_do_i2c_pip_cmd_irq_sync(
 	struct cyapa_pip_cmd_states *pip = &cyapa->cmd_states.pip;
 	int error;
 
-	/* Wait for interrupt to set ready completion */
-	init_completion(&pip->cmd_ready);
-
-	atomic_inc(&pip->cmd_issued);
 	error = cyapa_i2c_pip_write(cyapa, cmd, cmd_len);
-	if (error) {
-		atomic_dec(&pip->cmd_issued);
-		return (error < 0) ? error : -EIO;
-	}
+	if (error)
+		return error < 0 ? error : -EIO;
 
 	/* Wait for interrupt to indicate command is completed. */
-	timeout = wait_for_completion_timeout(&pip->cmd_ready,
-				msecs_to_jiffies(timeout));
-	if (timeout == 0) {
-		atomic_dec(&pip->cmd_issued);
+	if (!wait_for_completion_timeout(&pip->cmd_ready,
+					 msecs_to_jiffies(timeout)))
 		return -ETIMEDOUT;
-	}
 
 	return 0;
 }
@@ -569,17 +561,13 @@ static int cyapa_do_i2c_pip_cmd_polling(
 		unsigned long timeout,
 		cb_sort func)
 {
-	struct cyapa_pip_cmd_states *pip = &cyapa->cmd_states.pip;
 	int tries;
 	int length;
 	int error;
 
-	atomic_inc(&pip->cmd_issued);
 	error = cyapa_i2c_pip_write(cyapa, cmd, cmd_len);
-	if (error) {
-		atomic_dec(&pip->cmd_issued);
+	if (error)
 		return error < 0 ? error : -EIO;
-	}
 
 	length = resp_len ? *resp_len : 0;
 	if (resp_data && resp_len && length != 0 && func) {
@@ -598,7 +586,6 @@ static int cyapa_do_i2c_pip_cmd_polling(
 			error = error ? error : -ETIMEDOUT;
 	}
 
-	atomic_dec(&pip->cmd_issued);
 	return error;
 }
 
@@ -621,47 +608,61 @@ int cyapa_i2c_pip_cmd_irq_sync(
 	if (error)
 		return error;
 
-	pip->resp_sort_func = func;
-	pip->resp_data = resp_data;
-	pip->resp_len = resp_len;
-
-	if (cmd_len >= PIP_MIN_APP_CMD_LENGTH &&
-			cmd[4] == PIP_APP_CMD_REPORT_ID) {
-		/* Application command */
-		pip->in_progress_cmd = cmd[6] & 0x7f;
-	} else if (cmd_len >= PIP_MIN_BL_CMD_LENGTH &&
-			cmd[4] == PIP_BL_CMD_REPORT_ID) {
-		/* Bootloader command */
-		pip->in_progress_cmd = cmd[7];
+	scoped_guard(mutex, &pip->cmd_state_lock) {
+		reinit_completion(&pip->cmd_ready);
+		pip->resp_sort_func = func;
+		pip->resp_data = resp_data;
+		pip->resp_len = resp_len;
+		pip->is_irq_mode = irq_mode;
+		pip->cmd_issued = true;
+
+		if (cmd_len >= PIP_MIN_APP_CMD_LENGTH &&
+		    cmd[4] == PIP_APP_CMD_REPORT_ID) {
+			/* Application command */
+			pip->in_progress_cmd = cmd[6] & 0x7f;
+		} else if (cmd_len >= PIP_MIN_BL_CMD_LENGTH &&
+			   cmd[4] == PIP_BL_CMD_REPORT_ID) {
+			/* Bootloader command */
+			pip->in_progress_cmd = cmd[7];
+		}
 	}
 
 	/* Send command data, wait and read output response data's length. */
-	if (irq_mode) {
-		pip->is_irq_mode = true;
+	if (irq_mode)
 		error = cyapa_do_i2c_pip_cmd_irq_sync(cyapa, cmd, cmd_len,
-							timeout);
-		if (error == -ETIMEDOUT && resp_data &&
-				resp_len && *resp_len != 0 && func) {
-			/*
-			 * For some old version, there was no interrupt for
-			 * the command response data, so need to poll here
-			 * to try to get the response data.
-			 */
-			error = cyapa_empty_pip_output_data(cyapa,
-					resp_data, resp_len, func);
-			if (error || *resp_len == 0)
-				error = error ? error : -ETIMEDOUT;
-		}
-	} else {
-		pip->is_irq_mode = false;
+						      timeout);
+	else
 		error = cyapa_do_i2c_pip_cmd_polling(cyapa, cmd, cmd_len,
-				resp_data, resp_len, timeout, func);
-	}
+						     resp_data, resp_len,
+						     timeout, func);
+
+	scoped_guard(mutex, &pip->cmd_state_lock) {
+		if (irq_mode && error == -ETIMEDOUT) {
+			if (!pip->cmd_issued) {
+				error = 0;
+			} else if (resp_data && resp_len &&
+				   *resp_len != 0 && func) {
+				/*
+				 * For some old version, there was no interrupt
+				 * for the command response data, so need to
+				 * poll here to try to get the response data.
+				 */
+				pip->cmd_issued = false;
+				error = cyapa_empty_pip_output_data(cyapa,
+								    resp_data,
+								    resp_len,
+								    func);
+				if (error || *resp_len == 0)
+					error = error ? error : -ETIMEDOUT;
+			}
+		}
 
-	pip->resp_sort_func = NULL;
-	pip->resp_data = NULL;
-	pip->resp_len = NULL;
-	pip->in_progress_cmd = PIP_INVALID_CMD;
+		pip->cmd_issued = false;
+		pip->resp_sort_func = NULL;
+		pip->resp_data = NULL;
+		pip->resp_len = NULL;
+		pip->in_progress_cmd = PIP_INVALID_CMD;
+	}
 
 	mutex_unlock(&pip->cmd_lock);
 	return error;
@@ -2608,7 +2609,8 @@ bool cyapa_pip_irq_cmd_handler(struct cyapa *cyapa)
 	struct cyapa_pip_cmd_states *pip = &cyapa->cmd_states.pip;
 	int length;
 
-	if (atomic_read(&pip->cmd_issued)) {
+	guard(mutex)(&pip->cmd_state_lock);
+	if (pip->cmd_issued) {
 		/* Polling command response data. */
 		if (pip->is_irq_mode == false)
 			return false;
@@ -2651,7 +2653,7 @@ bool cyapa_pip_irq_cmd_handler(struct cyapa *cyapa)
 					pip->resp_sort_func);
 			if (pip->resp_len && length != 0) {
 				*pip->resp_len = length;
-				atomic_dec(&pip->cmd_issued);
+				pip->cmd_issued = false;
 				complete(&pip->cmd_ready);
 			}
 			return false;
@@ -2663,7 +2665,7 @@ bool cyapa_pip_irq_cmd_handler(struct cyapa *cyapa)
 			memcpy(pip->resp_data, pip->irq_cmd_buf,
 				*pip->resp_len);
 		}
-		atomic_dec(&pip->cmd_issued);
+		pip->cmd_issued = false;
 		complete(&pip->cmd_ready);
 		return false;
 	}
-- 
2.34.1

