Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521460;
	b=1q7+JmpEqWix8gUtq/ELmjLL9IMoGlDWVmKPiQIui907EF69S+FHBDZghxVlvq+rByl2
	 XH62pRmSP0w+LixkJi4sQJlH90P1JPPvkFkejBpzV5t0ODdpZE5xgAgaJZMAn5Eo05f2w
	 5lRy61dhDZcjpdlu07wlaGP7rI4zRgPuvZdQHj2EPsYt1RHBlZ2bSNAoD5Sx6ievciNRn
	 tmwYUqr7C3q38/2C0xAx0XuL9TUf2f73jUZmBHujfin1NZf97xJyjQ1W9vJh0wU6c45RE
	 6kN4urtbpOPNHX5R9GgZCscrMSb7jp4RFzcQ1PqM9FTABGNWIUaj7iSlMOumLvtrdKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lB9tvqG4YN+JD3LemvT292xXmk/Q4tpujc6B+rnao1k=;
	b=XrGR9ejzaADYxoX5y5nm/40qzZmv7KzEQdabZp7sUmQkDbqBC2pz7t7swWZtOCYhwO/h
	 nTrkP1BQFR0wUlhIe8LpAx9OF108wx4+T9ZfaTHaO9fODP9X/a23X3FSgUkt7DTSfM4LZ
	 yNsDq8edq7wzhEI4IuCrTNR972dloDMniVF/byZdnrljCvy9G7AKoeFvURLBcBzjgUXLb
	 2yVKR10gxeM+0dE2/dKPDliNUrD8CMjri4jMOaTmJBOWOLsuPix4eWAPEd7Hb6/FZlIxA
	 uMwOhOsAgJFBpir1YtbV62tnnaRSHL6dE7xBMT1QB1vO1P72hyNpOk5qZqI2ED9RN5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Of7WPyIa;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CA0606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8CA0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Of7WPyIa
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce47a0fa3b2so204937a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521459; x=1799126259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lB9tvqG4YN+JD3LemvT292xXmk/Q4tpujc6B+rnao1k=;
        b=Of7WPyIa+tL2g/Htg++EJ+j7iWDBD1nNAsnF6wNmhCcBQTx66+3Z2EHLlkyX2M6ssB
         bvRL8OhVGeBh6KS4FbmJvqcHX3D2FVoSZULwxjB0NTZedzbGQu1BlcY7xzUVwxBzqMLE
         c8d08RxKmclftU1JlE7KK4iqgmttUPO/Pkat46zZEMW0vcZnhPDzUtOkULvBnMcI5VIB
         JTrO+ooDN5sKeDr2aiFj6pJSBImFaDdE5jqgZHlWEalFodSV5i5lC/9Bygh0w02SZdND
         HAdbBIUSJZTRus/++y8NJ5OV531VrQ7S2XWnyfdNt3T0hDh2nOUYO6zyGgWCXeEMEJyb
         1dQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521459; x=1799126259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lB9tvqG4YN+JD3LemvT292xXmk/Q4tpujc6B+rnao1k=;
        b=cz/PNRqE4OtY2sP2kgO9gKLkJyM6Q17VUhkuQ2/xKg+nB4KiEYEil7wRjTXp0JgqDy
         jcUbNwsICJvc6hhUBGfoAW5ZWLINn3SVT9BSlE6VJA02h21fp1di4jN98A7GUKtMdAbX
         3ENu3gn1A17oOYadqp56mU+INvlXwRUEMebWdbGLF0vE9O37b2h1rOSIxH5Kt8EGRIvL
         pRqHqyk4taMsEn/7q/FHAuCYM2yFGX5oRTXpUHPSqYlW23eam2uiT+buQi2ePveTCsY9
         YtMeTqMqN3gKW8EMkuFaXiMzkHfx+fWjwxYx5evRt0VQHA9WgyKHZTPrQtMsQWzScx+J
         IaRg==
X-Forwarded-Encrypted: i=1; AL+hErGSCSlARLomFG++u3F9gZi6ZhyLC90+KUZKvFjixdYZcYN2c7X88mKtNnC8A4BAoVaJEYNxuFWqW7e/yPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwVnI74bIaGojAJ3MJzaVOOzpT7HlZWfo0xjkQI58CzZlZXd2d
	JsKxWyGVZ2XcMREKbjB0jbuRoVcHSUuk8AmrTsWc90JVGjjcPuFbDKSP
X-Gm-Gg: AZFdTZdHVzhzg9nAllB/SCCvNjhJMkitttazrE9/yCKD+0f1jvI3gWLGX+NJWji89Bi
	yBD+i6woUSi/KGUa1dFsfrkuuObqMgHJQN7iqY/Qv2MnDg9PqszSIIHro2cyJvHmRBpgqtYUTfd
	0CSN6KHe66ndcnvBGFCXVIW5LzuIU8uyIpJMGeSN2Z0kbDfeSBgzelVrWx+UGot90EyjWGGBM19
	eGaCkLurjdiG2HbfXtSOTs9E+GIABl5mmehJZD+9t/3fCH5MWrc4OM05tL1glJYeuGs24D8Fmp9
	Yg240M6ZFZsPnpF7+812k3UsnxevV/vJtNgdQkdTRnzu/g5KU4EaI2Kn8s+5b8LVFJLmjYO9VVq
	hiFywYEK2d/ik80so/kahuuXw0EY0wzTcqgZGxdJjd+fXnGy+LxGe9x3R9At+Ivju02Fqk6A1xH
	rWQR4xgwuQDllZx4QhhXlaLDKNfUXv64E/N5cNINuE7eNuTs17xWB6yQPyBZWS3Sec7xdkkM60c
	/nAcPWbESkufD4TJbDx+Upq1WmtkAseEpykdsL06ma/CuBZ2FF0qlN6KauMsOTyF0KfWtFU8sbD
	ghSnSwRn71Hq2BMy2vLO+7JYQLaZj2O0gkUzTnRMRKOXhFbNAoEDJ74CVC9Bww==
X-Received: by 2002:a17:90b:1b0e:b0:3bb:c9da:5225 with SMTP id 98e67ed59e1d1-3bbc9da546cmr29042256a91.5.1798521459068;
        Mon, 28 Dec 2026 21:17:39 -0800 (PST)
Received: from gmail.com ([219.142.237.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm41223602a91.4.2026.12.28.21.17.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 21:17:38 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"K . Y . Srinivasan" <kys@microsoft.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	Ziyu Zhang <ziyuzhang201@gmail.com>
Subject: [PATCH] Drivers: hv: vmbus: Avoid channel_mutex deadlock during GPADL teardown
Date: Tue, 29 Dec 2026 13:17:22 +0800
Message-Id: <20261229051722.47042-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

vmbus_disconnect_ring() holds channel_mutex while waiting for
CHANNELMSG_GPADL_TORNDOWN. If the host rescinds the channel instead,
vmbus_rescind_cleanup() must wake the waiter, but the rescind handler
first needs channel_mutex, resulting in a deadlock:

  vmbus_disconnect_ring           vmbus_onoffer_rescind
  ---------------------           ---------------------
  mutex_lock(&channel_mutex)
  vmbus_close_internal()
    vmbus_teardown_gpadl()
      wait_for_completion(
          &info->waitevent)
                                  mutex_lock(&channel_mutex) /* blocks */
                                  ...
                                  vmbus_rescind_cleanup()    /* never */

send_modifychannel_with_ack() already drops channel_mutex across its
wait on info->waitevent for the same reason.

Add CHANNEL_CLOSING_STATE and set channel->state to it before sending
Drop channel_mutex around vmbus_teardown_gpadl(). Introduce
CHANNEL_CLOSING_STATE to prevent CPU reassignment and concurrent
sub-channel removal while the mutex is dropped. Wait for any
in-progress sub-channel rescind before finishing close, and use
complete_all() to allow repeated waits on rescind_event.

Fixes: 192b2d78722f ("Drivers: hv: vmbus: Fix bugs in rescind handling")
Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/hv/channel.c      | 22 +++++++++++++++++++++-
 drivers/hv/channel_mgmt.c |  2 +-
 include/linux/hyperv.h    |  1 +
 3 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
index 997e78182f8d..2abbddf7a1f9 100644
--- a/drivers/hv/channel.c
+++ b/drivers/hv/channel.c
@@ -1119,7 +1119,7 @@ static int vmbus_close_internal(struct vmbus_channel *channel)
 	if (channel->state != CHANNEL_OPENED_STATE)
 		return -EINVAL;
 
-	channel->state = CHANNEL_OPEN_STATE;
+	channel->state = CHANNEL_CLOSING_STATE;
 
 	/* Send a closing message */
 
@@ -1143,7 +1143,14 @@ static int vmbus_close_internal(struct vmbus_channel *channel)
 
 	/* Tear down the gpadl for the channel's ring buffer */
 	else if (channel->ringbuffer_gpadlhandle.gpadl_handle) {
+		/*
+		 * Release channel_mutex while waiting for GPADL_TORNDOWN;
+		 * otherwise vmbus_onoffer_rescind() could block on it and
+		 * fail to signal the completion if the channel is rescinded.
+		 */
+		mutex_unlock(&vmbus_connection.channel_mutex);
 		ret = vmbus_teardown_gpadl(channel, &channel->ringbuffer_gpadlhandle);
+		mutex_lock(&vmbus_connection.channel_mutex);
 		if (ret) {
 			pr_err("Close failed: teardown gpadl return %d\n", ret);
 			/*
@@ -1153,9 +1160,22 @@ static int vmbus_close_internal(struct vmbus_channel *channel)
 		}
 	}
 
+	/*
+	 * If a rescind for a sub-channel is in progress, wait for
+	 * vmbus_onoffer_rescind() to finish before transitioning to
+	 * CHANNEL_OPEN_STATE and letting vmbus_disconnect_ring() free it.
+	 */
+	if (channel->primary_channel && channel->rescind_ref) {
+		mutex_unlock(&vmbus_connection.channel_mutex);
+		wait_for_completion(&channel->rescind_event);
+		mutex_lock(&vmbus_connection.channel_mutex);
+	}
+
 	if (!ret)
 		vmbus_free_requestor(&channel->requestor);
 
+	channel->state = CHANNEL_OPEN_STATE;
+
 	return ret;
 }
 
diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
index c42def04ac41..ab61a60352b1 100644
--- a/drivers/hv/channel_mgmt.c
+++ b/drivers/hv/channel_mgmt.c
@@ -1291,7 +1291,7 @@ static void vmbus_onoffer_rescind(struct vmbus_channel_message_header *hdr)
 			 */
 			hv_process_channel_removal(channel);
 		} else {
-			complete(&channel->rescind_event);
+			complete_all(&channel->rescind_event);
 		}
 		mutex_unlock(&vmbus_connection.channel_mutex);
 	}
diff --git a/include/linux/hyperv.h b/include/linux/hyperv.h
index 2c1cbd56fbcb..29d262503246 100644
--- a/include/linux/hyperv.h
+++ b/include/linux/hyperv.h
@@ -723,6 +723,7 @@ enum vmbus_channel_state {
 	CHANNEL_OPENING_STATE,
 	CHANNEL_OPEN_STATE,
 	CHANNEL_OPENED_STATE,
+	CHANNEL_CLOSING_STATE,
 };
 
 /*
-- 
2.34.1

