Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958006;
	b=ZY2xTyCAsb+FBNFMxPGiZq32oOsWzPAtVQFQhhEQo24EjQTxqGcwt6kwIl/+tM5jKKOf
	 58dR/+YSmJOl/0Wm3fLDi6cYa6CE5JhWBYN6IbmLXnSmzClBz0cKYn2DdOPEf/hyJzaXJ
	 biaaQrQdEJOROb/7Pcx5uGmhm79DdO833I9HMMwafLh9QE+3h8LSNl7SpzxtaRVJJ8F7T
	 P5H67zgPWqtpdqwZ6/1dY2oU8npNqBKwzxps5gkdWTuV5/rjrV88m1n9KyGHGF1Gwn90T
	 mMAGNP7rz/vAUac9PNnjhmmo/TfB3PDsIbOvveSmgPSv8Bbdk2PJIWRSKJpTEu938iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eNMwEOwS6i6iUdPgDkR+UfSes1GHOvWjToCv6Y3Iaww=;
	b=ystm5dpVv6qB8bZ+9d4Y6IT5uCM5UVSrX/fT2c360Mn9ldcpxZR3CH53WZH8FhePbpV6
	 78fu3mnnswcBdmCcfvAb1xm/xZtST1Sl3/f7vkz2k/agu4G0xSupFX0I2+F7eIzMcHktC
	 lyoyIW0KHKD7nRjwYuLwM0AhYW7fwAqDw3VfGi77Elgmha1MROrUsNyZarJWsoQo4kICp
	 BYqHZ4fSrBAefRIVvHU+VnLEmvTrqLpmvsr3LKFsgyyiWNvTzmFRgCiDqbyHrXA+LFbMZ
	 rr9QTUmF7fXr7U9265YQPnaTcX+IcEPOjZzAJYgss+5x0GmrCDNpuGGfActMs3cZ4NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zujM6egC;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5ED60A6F5A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA5ED60A6F5A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zujM6egC
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bb12855c71so40971a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958004; x=1797562804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eNMwEOwS6i6iUdPgDkR+UfSes1GHOvWjToCv6Y3Iaww=;
        b=zujM6egCwGLr+UyyWn5h7kjeD9XmwtHMNuaZ+2lK75MlbOFL3SDTHKaJIjEQw7Tlpw
         M/jYoWg53weucPznT88QqXWO+HZUOxRLuRLeCx/NA30kOi1x2TKWAfut/oJLGUhMr7UE
         nGAysa03+RqOBrxrzOaL/vXiuLXIgEF/iNOkqMxz98krKVVLGHRxjc5Jzd1u/owI2sw+
         +HQS26ULA0AC+0TI3XO2ffVMCi/crjJPFsf8IAjul4iFc4Y7SjEf+jHIdVIElLvwiLXZ
         PoZ/gMmqslsfUklgGGMPCBoFRNqkQUePjYFbE7+HPnCNdX+/+l7v1ykHtzaU5rYCcpxR
         sVbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958004; x=1797562804;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eNMwEOwS6i6iUdPgDkR+UfSes1GHOvWjToCv6Y3Iaww=;
        b=O7oCHYCcbL/vXi7Fzo/UutgwV4hzrd+h4Tkk6XfshMjJQ2m5RK+ZzH6ofG+DtDQLAa
         f2DpxWIqlScWxPRMmMXeGWillxHYGd3absgVQ1SlFIJaqljygIVt6dnaTxlZqvvq3b6r
         x2frFw3TPZHFAWhlmuiEJo1l9GoE1KRegqM6IBN+ZdK+W3myb16GW/QEbtQwXkkvSS7P
         Q4OHeI+IuDoWmV4f2Pcavdq6afd4UruX3Gc5nQFWXA5ujwVpE8TZg59MzdrTXXd2cNXf
         uq48cCVGphLmAOiTl7TxoRJgyEakfBiaPv7dt9s3UjE5odXq24rNqZe8wQTboYBYYYBe
         UVlw==
X-Forwarded-Encrypted: i=1; AL+hErGnG9AsqKR32P/j4t6KItsrTYrXy3HSvjo6WB8ypNUS0BX9HmqrYpy1Q1gazkSWRoKoAyUGdjte6SJJPfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGSv8QxvGnD57TqaFXD4GqDfvrJUKa/u3zFO8VP5xnek8i7Gta
	LFOdx2hZe6ozKHgi5KeGKQOjbVTXQcYp3n+dG6TT1rj5E/C/rEls6mPoe2NwYg==
X-Gm-Gg: AZFdTZe3pz0FKxQYTvdiJwa4PzZPzo5Gbk/sKfy0PTtIdd3evktXC6IiuCYxgnTkWoH
	OObakWwaK6PX6XuXl/skfe9IsxJBMQcNqsHSVWyX2buawZ7GcATLnxG7lW+lhAjaaL3G46yPwpu
	akKcvQH6/Hw8oo1U/VelTwJbDpgN+Izo+G4ltxCMDM4ySdk8XuscVaeh5KEKD1iQez/pQXtRtft
	MPmjOqMbOdlU1wLX+TtOysT+hCIm3TAdn9XcWG6TCSSp9y99KNrHdK4ehqm0bDsM0lsnnP+tktt
	vQgN+e4yQ77vDbS6UfGUSCBV/lEQTQATjtOJ1NULiVrHcih3Z3/HXHhjyRAQZ5Jcgl72d/j44cX
	j8EQd0qZLdBnWbglM3wTdF8Pl06gab1Ehrs9U/uFPh8nmnaWgrqkz74yYUbyPJBY0Aop83TKqBL
	KbKmI0w8cPNf9bxZvQt2X44XAdU3cmL2ohFZIDwjfeRx1EKcUS2xgflkg/JxRnGzbptOdAeriSd
	GOpjCeteCJ/S493/K1fhFH06p3FkunDoe5du9KQViAklTbeaIDEy0ddCNf9mX1Pc0+z/3KnxZV7
	MoOMySjwrtQOvwW5dx4CPGniuAeE7iUUszicdUxqPS+p+M8JJcGdpw415b1HZr2J9JfqjRhSF/3
	Bu2xrmUc=
X-Received: by 2002:a17:906:704f:b0:c52:3341:b4f1 with SMTP id a640c23a62f3a-c55d0ccf3d5mr68551966b.1.1796958004254;
        Thu, 10 Dec 2026 19:00:04 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:03 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 34/44] HID: pidff: Refactor effect playback
Date: Fri, 11 Dec 2026 03:59:07 +0100
Message-ID: <20261211025917.2662277-35-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use helpers to clean up the code.
There's no harm in sending loop count = 0 when sending PID_EFFECT_STOP.

It would be nice in, the future, if FF api could separate the loop count
from effect state, as with PID it's possible to set a new loop count
without starting an effect.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 1cb21bb3d7ff..608c0e770acd 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1012,6 +1012,10 @@ static int pidff_request_effect_upload(struct pidff_device *pidff, int efnum)
 	return -EIO;
 }
 
+/*
+ * Effect needs playback if it's not infinite or if loop_count for an infinite
+ * effect has changed (may be going from n -> 0)
+ */
 static bool pidff_needs_playback(struct pidff_device *pidff, int effect_id, int n)
 {
 	return !pidff->effect[effect_id].is_infinite ||
@@ -1019,27 +1023,18 @@ static bool pidff_needs_playback(struct pidff_device *pidff, int effect_id, int
 }
 
 /*
- * Play the effect with PID id n times
+ * Play the effect with @pid_id @n times
  */
 static void pidff_playback_pid(struct pidff_device *pidff, int pid_id, int n)
 {
-	pidff->effect_operation[PID_EFFECT_BLOCK_INDEX].value[0] = pid_id;
+	const u8 op = n ? PID_EFFECT_START : PID_EFFECT_STOP;
 
-	hid_dbg(pidff->hid, "%s PID effect %d", n == 0 ? "stopping" : "playing",
-		pid_id);
+	pidff_set(&pidff->effect_operation[PID_EFFECT_BLOCK_INDEX], pid_id);
+	pidff_set(&pidff->effect_operation_status, pidff->operation_id[op]);
+	pidff_set_clamped(&pidff->effect_operation[PID_LOOP_COUNT], n);
 
-	if (n == 0) {
-		pidff->effect_operation_status.field->value[0] =
-			pidff->operation_id[PID_EFFECT_STOP];
-	} else {
-		pidff->effect_operation_status.field->value[0] =
-			pidff->operation_id[PID_EFFECT_START];
-		pidff->effect_operation[PID_LOOP_COUNT].value[0] =
-			pidff_clamp(n, pidff->effect_operation[PID_LOOP_COUNT].field);
-	}
-
-	hid_hw_request(pidff->hid, pidff->reports[PID_EFFECT_OPERATION],
-		       HID_REQ_SET_REPORT);
+	pidff_hw_set(pidff, PID_EFFECT_OPERATION, false);
+	hid_dbg(pidff->hid, "%s PID effect %d", n ? "play" : "stop", pid_id);
 }
 
 /*
@@ -1048,6 +1043,7 @@ static void pidff_playback_pid(struct pidff_device *pidff, int pid_id, int n)
 static int pidff_playback(struct input_dev *dev, int effect_id, int value)
 {
 	struct pidff_device *pidff = dev->ff->private;
+	struct pidff_effect *effect = &pidff->effect[effect_id];
 
 	if (!pidff_needs_playback(pidff, effect_id, value))
 		return 0;
@@ -1055,8 +1051,8 @@ static int pidff_playback(struct input_dev *dev, int effect_id, int value)
 	hid_dbg(pidff->hid, "requesting %s on FF effect %d",
 		value == 0 ? "stop" : "playback", effect_id);
 
-	pidff->effect[effect_id].loop_count = value;
-	pidff_playback_pid(pidff, pidff->effect[effect_id].pid_id, value);
+	effect->loop_count = value;
+	pidff_playback_pid(pidff, effect->pid_id, value);
 	return 0;
 }
 
-- 
2.56.1

