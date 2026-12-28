Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461076;
	b=a+wcSC8dBQMcEXiK2rbtUu4EM46Ug4pTAP1kvGdppducFsrnnsB4KB9mCrdahupA3Bww
	 FJm4Obm3C4xhYWZ71M5HVJMry7PuXcxQRAFnONW39GW6shFhM0/6k3Y3sLffstBKwxxII
	 2qhlMgIOMdLL9k6cLrPBAWpjKk8NKXbVsWjZaIHvuxNIVHNlgwCGMm/vP8ONjMsrT5IwF
	 Yyp2BULsLrbWD6u7MsHIZElryOtBzVaYGtYrp+7gs9xABqYH+O2xTXcrVkfxVdFHnI0Mf
	 OSjoLwHLV3nNUO4GYE/C+6MCipTIXX16bN9FRQ4EGIFjOu2g+dD6gHl1QgpiZzrBRTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XgLQl+OKI9kY5EcSZHI3CAuIHgVXrpKlJ0PlwRk9n+c=;
	b=K4KxcENh+sE1qz8imeC8BAGDZMeh6raroFjaGhSCoGZKBJHKn7YKpFu5t0YVE5hkAYYP
	 Ebd9G1SeR65yzn9HF1lzcLgNxotGvQbgYfgWbrKQQ+aw2TldeGT21nmtRf027Pc3Zj+m8
	 hzDDSiPfITAxISFl455TT2gqLcmuUHXTyY2+fLxSFfVrzApt3Xc0f94um7/VYvOw3I5HS
	 6QrMVJ6BILfFkWyoFmOOi3zM1y4KLjO3odO1Mqi/yJHiH3pNH4N7hUK8/tyw6nOhFXkKy
	 ac0ua5kXYYvsq/mrGHtyJA6FQaLpjbBqbKHas0xcx8rxLSicTg+BUNTYKngRZ2/3MhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blokas.io;
	spf=pass smtp.mailfrom=blokas.io;
	dkim=pass header.d=blokas.io header.i=@blokas.io header.a=rsa-sha256 header.s=google header.b=DxpjD3uU;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0AA606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0AA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=blokas.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blokas.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blokas.io header.i=@blokas.io header.a=rsa-sha256 header.s=google header.b=DxpjD3uU
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so8337217a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blokas.io; s=google; t=1798461074; x=1799065874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XgLQl+OKI9kY5EcSZHI3CAuIHgVXrpKlJ0PlwRk9n+c=;
        b=DxpjD3uUvbmlNHquafSNfKkUkqL6GxKwyw6+QFtkMoIpyrHRYJiLjbZRpcL45Tzf2c
         pdJLJ85ecWsoLpRCcN7sckRqT1bcXLii8zmPcWCy2zlsZXd1XBGwhtejz7uyh+yxb5TO
         8lwXx1e11U2vijiFci4DufES/CipgkF4ePNnjlurXTYqblUoRb2aMia5DkZC3060jhJs
         lrAtF6wSrSXJK25UICUZNT9LwuOf3/FPB1kU/9eJzXqGMt0uyDzyuXyflR3yH287XAnl
         DF2G+BHJzeVb0BdjvP280dPXfJuv5MF3EhkhDJZHse9SctolOUjFWALSs9Av8QslgUfj
         lI5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461074; x=1799065874;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XgLQl+OKI9kY5EcSZHI3CAuIHgVXrpKlJ0PlwRk9n+c=;
        b=ZZyDNylSlgi7OfU5plNSM+dh6vS8ZSB5la1+Wyv8pYn8vO8HP/+oxWPkBIK/mhzSZl
         jUe/0VdFYB/kwsHWEGl0MT4IlagxmZounAtE8FwNRxfxqrbZxi3LICx3IRjIvBZf3Qvw
         0yF2nziq2JDUyALWbET498+IL4XEnuK+cXDzQCC0Us0zQFkUEAxKnKlkOBZU69FIXuJ9
         i0LAHHIDE3lJgLPGCLruzX+fzs2VF+oyZzxyvyx2TLeb8WmILPSbFgUBkMBB4dJlgEvo
         h9SdjP9iEbV7Wt+Q9m0khySqCtyyykJCdLC6BbdAjoQZRpW2zKY5M0xhTQ/iT0E2MEP4
         qHRw==
X-Forwarded-Encrypted: i=1; AL+hErFlw1oSRZj9UB4pTWBChbxXljy9G9QGbpPsAnKRiPR2tFnd+G4s9cbaxTDMhsKUyhJdnxYH5t9gRAgvVGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSD1PKDZaxZdSbHsMVRq3h5OGohiWbKOv+41xSQepYx60HMevb
	pO/6TC+Nq+U676haEtLYGg8MKYBDf2AMenRG9a0paY6+CiJiadghSZDLQLiXvSBBjAE=
X-Gm-Gg: AZFdTZd+4pvrf7yH27K9HmNs/66VnZbwQnkyIAxOZmYa7rPhd7nwqT9LpovrrLeFqqV
	f6A6SE7d9LPxugrcQn0RTlgJmvn3IbIExJgIPAdHW+7cMCNqrrf2oqB9fHR9cn6WozCFHnKHwNh
	DfxM+eeMFiYD7eufeHKxHqGkUAoCzNI+b8FEIoIeQIgBlEmL/XVm61zwZsshpu1Vq+w4L59jb6n
	a7mpZ2NcThL4Jhec5wxF61Es3OH766Ej3cL80zKfuo622TDL/gLcBHr8bLaamjlC/EfbyMbi23m
	j9etiiL5OaN+BVh5r1aWbGlZICq8KuoGpQwFP/yXhoZrnaGnYYsQPxi0bmOyk7hTjLEMzzuUHgO
	6A5KOuQfsQA/Lv+vgNHOhBSXuwM95SNKtGSKltaLFj8BhEBmd2PraYoNUOT8TxbHbYS2uv9Tgjf
	0r1SeSZGR8EBvIZlBObo9MGYX4EQwiBLAw6O0ULRC2WGSfBInutuz8eFMh4rtjRdfuw2TWLWu87
	TPsEJ8tQf14cPrYGNAJmgp7/LoaX4uukBIwwO1ZOLbjWsDVXha8a/MkokH0Izs32QAmpP50q0fH
	reCTTdBBd2v4zapw9AiAbFLUstz2ztba+kBTt1FvwFXlHF/4vGM9K1l7TlwRpVOwW+U006tArcE
	szbiKWA7LjH14W0a54Ik=
X-Received: by 2002:a05:6402:1d48:b0:6d0:4530:eab with SMTP id 4fb4d7f45d1cf-6d2ff8cdb83mr9702711a12.32.1798461073669;
        Mon, 28 Dec 2026 04:31:13 -0800 (PST)
Received: from uber-komputer.darbogrupe ([88.118.175.87])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5edbbe824sm3819196a12.23.2026.12.28.04.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:31:12 -0800 (PST)
From: =?UTF-8?q?Giedrius=20Trainavi=C4=8Dius?= <giedrius@blokas.io>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Giedrius=20Trainavi=C4=8Dius?= <giedrius@blokas.io>
Subject: [PATCH] ALSA: rawmidi: Publish output only after copying user data
Date: Mon, 28 Dec 2026 14:31:01 +0200
Message-ID: <20261228123101.1719172-1-giedrius@blokas.io>
X-Mailer: git-send-email 2.47.3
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

A driver polling the output ring can consume stale bytes while
snd_rawmidi_kernel_write1() drops the lock for copy_from_user().
The write has already advanced appl_ptr and reduced avail.

In a DIN MIDI loopback test, four corrupted bytes matched data written
exactly 16384 bytes earlier, one full traversal of the RawMIDI output
ring (PAGE_SIZE on the test system). The Pisound driver requests four
bytes per call to snd_rawmidi_transmit_peek().

Stage the user data before publishing it through the locked kernel
write path. Limit staging to available space and keep append writes
atomic. Short writes use a stack buffer. A copy fault leaves the ring
unchanged for that chunk.

Signed-off-by: Giedrius Trainavičius <giedrius@blokas.io>
---
 sound/core/rawmidi.c | 62 +++++++++++++++++++++++---------------------
 1 file changed, 32 insertions(+), 30 deletions(-)

diff --git a/sound/core/rawmidi.c b/sound/core/rawmidi.c
index 630d9fc8e..598374872 100644
--- a/sound/core/rawmidi.c
+++ b/sound/core/rawmidi.c
@@ -1571,17 +1571,14 @@ int snd_rawmidi_proceed(struct snd_rawmidi_substream *substream)
 }
 EXPORT_SYMBOL(snd_rawmidi_proceed);
 
-static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
-				      const unsigned char __user *userbuf,
-				      const unsigned char *kernelbuf,
-				      long count)
+long snd_rawmidi_kernel_write(struct snd_rawmidi_substream *substream,
+			      const unsigned char *buf, long count)
 {
 	unsigned long flags;
 	long count1, result;
 	struct snd_rawmidi_runtime *runtime = substream->runtime;
-	unsigned long appl_ptr;
 
-	if (!kernelbuf && !userbuf)
+	if (!buf)
 		return -EINVAL;
 	if (snd_BUG_ON(!runtime->buffer))
 		return -EINVAL;
@@ -1594,7 +1591,6 @@ static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
 			return -EAGAIN;
 		}
 	}
-	snd_rawmidi_buffer_ref(runtime);
 	while (count > 0 && runtime->avail > 0) {
 		count1 = runtime->buffer_size - runtime->appl_ptr;
 		if (count1 > count)
@@ -1602,48 +1598,53 @@ static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
 		if (count1 > (long)runtime->avail)
 			count1 = runtime->avail;
 
-		/* update runtime->appl_ptr before unlocking for userbuf */
-		appl_ptr = runtime->appl_ptr;
+		memcpy(runtime->buffer + runtime->appl_ptr, buf + result, count1);
 		runtime->appl_ptr += count1;
 		runtime->appl_ptr %= runtime->buffer_size;
 		runtime->avail -= count1;
-
-		if (kernelbuf)
-			memcpy(runtime->buffer + appl_ptr,
-			       kernelbuf + result, count1);
-		else if (userbuf) {
-			spin_unlock_irqrestore(&substream->lock, flags);
-			if (copy_from_user(runtime->buffer + appl_ptr,
-					   userbuf + result, count1)) {
-				spin_lock_irqsave(&substream->lock, flags);
-				result = result > 0 ? result : -EFAULT;
-				goto __end;
-			}
-			spin_lock_irqsave(&substream->lock, flags);
-		}
 		result += count1;
 		count -= count1;
 	}
-      __end:
 	count1 = runtime->avail < runtime->buffer_size;
-	snd_rawmidi_buffer_unref(runtime);
 	spin_unlock_irqrestore(&substream->lock, flags);
 	if (count1)
 		snd_rawmidi_output_trigger(substream, 1);
 	return result;
 }
+EXPORT_SYMBOL(snd_rawmidi_kernel_write);
 
-long snd_rawmidi_kernel_write(struct snd_rawmidi_substream *substream,
-			      const unsigned char *buf, long count)
+/*
+ * A driver may already be polling the output ring. Stage user data before
+ * publishing it so that even a concurrent transmit_peek() sees only bytes
+ * we have copied. Keep short MIDI writes allocation-free. Stage an entire
+ * append request together so another writer cannot split its message.
+ */
+static long snd_rawmidi_write_user(struct snd_rawmidi_substream *substream,
+				   const unsigned char __user *buf, size_t count)
 {
-	return snd_rawmidi_kernel_write1(substream, NULL, buf, count);
+	unsigned char tmp[256];
+	void *data;
+	long ret;
+
+	if (count <= sizeof(tmp)) {
+		if (copy_from_user(tmp, buf, count))
+			return -EFAULT;
+		return snd_rawmidi_kernel_write(substream, tmp, count);
+	}
+
+	data = vmemdup_user(buf, count);
+	if (IS_ERR(data))
+		return PTR_ERR(data);
+	ret = snd_rawmidi_kernel_write(substream, data, count);
+	kvfree(data);
+	return ret;
 }
-EXPORT_SYMBOL(snd_rawmidi_kernel_write);
 
 static ssize_t snd_rawmidi_write(struct file *file, const char __user *buf,
 				 size_t count, loff_t *offset)
 {
 	long result, timeout;
+	size_t chunk;
 	int count1;
 	struct snd_rawmidi_file *rfile;
 	struct snd_rawmidi_runtime *runtime;
@@ -1681,8 +1682,9 @@ static ssize_t snd_rawmidi_write(struct file *file, const char __user *buf,
 				return result > 0 ? result : -EIO;
 			}
 		}
+		chunk = min(count, runtime->avail);
 		spin_unlock_irq(&substream->lock);
-		count1 = snd_rawmidi_kernel_write1(substream, buf, NULL, count);
+		count1 = snd_rawmidi_write_user(substream, buf, chunk);
 		if (count1 < 0)
 			return result > 0 ? result : count1;
 		result += count1;
-- 
2.47.3

